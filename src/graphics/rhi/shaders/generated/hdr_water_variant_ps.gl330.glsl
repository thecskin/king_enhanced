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
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _17496 = false;
    bool _14349 = false;
    bool _14142 = false;
    bool _13437 = false;
    bool _11620 = false;
    bool _11413 = false;
    bool _10708 = false;
    bool _8891 = false;
    bool _8684 = false;
    bool _7979 = false;
    vec3 _5386 = dFdx(vView.xyz);
    vec3 _5389 = dFdy(vView.xyz);
    vec3 _5361 = normalize(cross(_5386, _5389));
    vec3 _5355;
    if (dot(_5361, vView.xyz) > 0.0)
    {
        _5355 = -_5361;
    }
    else
    {
        _5355 = _5361;
    }
    float _5368 = length(vNormal.xyz);
    if (_5368 > 9.9999999747524270787835121154785e-07)
    {
        _5355 = vNormal.xyz / vec3(_5368);
    }
    else
    {
        _5355 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5355, _5355) < (-0.89999997615814208984375))
    {
        _5355 = -_5355;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5391;
    do
    {
        int _5392;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5392 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5392 = -1;
        }
        bool _5393;
        if (_5392 >= 0)
        {
            _5393 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5393 = false;
        }
        if (_5393)
        {
            float _5427 = (SceneMaterial_1.gMatParams.z * float(_5392)) * 0.0039215688593685626983642578125;
            float _5394;
            if (_5427 > 0.9900000095367431640625)
            {
                _5394 = 1.0;
            }
            else
            {
                _5394 = _5427;
            }
            _5391 = _5394;
            break;
        }
        _5391 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5391);
    bool _5456 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5663 = dFdx(vView.xyz);
    vec3 _5666 = dFdy(vView.xyz);
    vec3 _5461 = cross(_5663, _5666);
    bool _5462 = STAGES > 0;
    vec4 _5439;
    if (_5462)
    {
        if (S0_TEX != 0)
        {
            vec2 _5667;
            if (S0_UV == 1)
            {
                _5667 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5667 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5667 = vUv3;
                    }
                    else
                    {
                        _5667 = vUv0;
                    }
                }
            }
            _5439 = texture(tex0, _5667);
        }
        else
        {
            _5439 = vec4(1.0);
        }
    }
    else
    {
        _5439 = vec4(1.0);
    }
    bool _5474 = STAGES > 1;
    vec4 _5440;
    vec2 _5441;
    if (_5474)
    {
        if (S1_TEX != 0)
        {
            vec2 _5687;
            if (S1_UV == 1)
            {
                _5687 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5687 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5687 = vUv3;
                    }
                    else
                    {
                        _5687 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5707;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5726 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5729 = cos(_5726) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5731 = sin(_5726) * SceneMaterial_1.gStageBump.data[0].x;
                        _5707 = vec4(_5729, _5731, -_5731, _5729);
                    }
                    else
                    {
                        _5707 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5743 = ((_5439.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5745 = _5743.x;
                    float _5748 = _5743.y;
                    _5441 = _5687 + vec2((_5707.x * _5745) + (_5707.z * _5748), (_5707.y * _5745) + (_5707.w * _5748));
                }
                else
                {
                    _5441 = _5687;
                }
            }
            else
            {
                _5441 = _5687;
            }
            _5440 = texture(tex1, _5441);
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
    bool _5499 = STAGES > 2;
    vec4 _5442;
    if (_5499)
    {
        if (S2_TEX != 0)
        {
            vec2 _5757;
            if (S2_UV == 1)
            {
                _5757 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5757 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5757 = vUv3;
                    }
                    else
                    {
                        _5757 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5777;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5796 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5799 = cos(_5796) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5801 = sin(_5796) * SceneMaterial_1.gStageBump.data[1].x;
                        _5777 = vec4(_5799, _5801, -_5801, _5799);
                    }
                    else
                    {
                        _5777 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5813 = ((_5440.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5815 = _5813.x;
                    float _5818 = _5813.y;
                    _5441 = _5757 + vec2((_5777.x * _5815) + (_5777.z * _5818), (_5777.y * _5815) + (_5777.w * _5818));
                }
                else
                {
                    _5441 = _5757;
                }
            }
            else
            {
                _5441 = _5757;
            }
            _5442 = texture(tex2, _5441);
        }
        else
        {
            _5442 = vec4(1.0);
        }
    }
    else
    {
        _5442 = vec4(1.0);
    }
    bool _5524 = STAGES > 3;
    vec4 _5443;
    if (_5524)
    {
        if (S3_TEX != 0)
        {
            vec2 _5827;
            if (S3_UV == 1)
            {
                _5827 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5827 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5827 = vUv3;
                    }
                    else
                    {
                        _5827 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5847;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5866 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5869 = cos(_5866) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5871 = sin(_5866) * SceneMaterial_1.gStageBump.data[2].x;
                        _5847 = vec4(_5869, _5871, -_5871, _5869);
                    }
                    else
                    {
                        _5847 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5883 = ((_5442.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5885 = _5883.x;
                    float _5888 = _5883.y;
                    _5441 = _5827 + vec2((_5847.x * _5885) + (_5847.z * _5888), (_5847.y * _5885) + (_5847.w * _5888));
                }
                else
                {
                    _5441 = _5827;
                }
            }
            else
            {
                _5441 = _5827;
            }
            _5443 = texture(tex3, _5441);
        }
        else
        {
            _5443 = vec4(1.0);
        }
    }
    else
    {
        _5443 = vec4(1.0);
    }
    if (_5462)
    {
        if (S0_TEX == 2)
        {
            if (_5439.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5474)
    {
        if (S1_TEX == 2)
        {
            if (_5440.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5499)
    {
        if (S2_TEX == 2)
        {
            if (_5442.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5524)
    {
        if (S3_TEX == 2)
        {
            if (_5443.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5444;
    if (_5456)
    {
        _5444 = S0_COLOR_OP != 22;
    }
    else
    {
        _5444 = false;
    }
    vec4 _5897;
    if (_5444)
    {
        vec3 _5946 = clamp(_5439.xyz, vec3(0.0), vec3(1.0));
        vec3 _5914 = _5946 * 12.9200000762939453125;
        vec3 _5918 = (pow(_5946, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5908;
        if (_5946.x <= 0.003130800090730190277099609375)
        {
            _5908 = _5914.x;
        }
        else
        {
            _5908 = _5918.x;
        }
        float _5909;
        if (_5946.y <= 0.003130800090730190277099609375)
        {
            _5909 = _5914.y;
        }
        else
        {
            _5909 = _5918.y;
        }
        float _5910;
        if (_5946.z <= 0.003130800090730190277099609375)
        {
            _5910 = _5914.z;
        }
        else
        {
            _5910 = _5918.z;
        }
        _5897 = vec4(vec3(_5908, _5909, _5910), _5439.w);
    }
    else
    {
        _5897 = _5439;
    }
    bool _5947;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5947 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5947 = false;
    }
    vec4 _5948;
    if (_5947)
    {
        _5948 = vec4(0.0, 0.0, 0.0, _5897.w);
    }
    else
    {
        _5948 = _5897;
    }
    if (_5456)
    {
        _5444 = S1_COLOR_OP != 22;
    }
    else
    {
        _5444 = false;
    }
    vec4 _5975;
    if (_5444)
    {
        vec3 _6024 = clamp(_5440.xyz, vec3(0.0), vec3(1.0));
        vec3 _5992 = _6024 * 12.9200000762939453125;
        vec3 _5996 = (pow(_6024, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5986;
        if (_6024.x <= 0.003130800090730190277099609375)
        {
            _5986 = _5992.x;
        }
        else
        {
            _5986 = _5996.x;
        }
        float _5987;
        if (_6024.y <= 0.003130800090730190277099609375)
        {
            _5987 = _5992.y;
        }
        else
        {
            _5987 = _5996.y;
        }
        float _5988;
        if (_6024.z <= 0.003130800090730190277099609375)
        {
            _5988 = _5992.z;
        }
        else
        {
            _5988 = _5996.z;
        }
        _5975 = vec4(vec3(_5986, _5987, _5988), _5440.w);
    }
    else
    {
        _5975 = _5440;
    }
    bool _6025;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6025 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6025 = false;
    }
    vec4 _6026;
    if (_6025)
    {
        _6026 = vec4(0.0, 0.0, 0.0, _5975.w);
    }
    else
    {
        _6026 = _5975;
    }
    vec4 _5445 = _6026;
    if (_5456)
    {
        _5444 = S2_COLOR_OP != 22;
    }
    else
    {
        _5444 = false;
    }
    vec4 _6053;
    if (_5444)
    {
        vec3 _6102 = clamp(_5442.xyz, vec3(0.0), vec3(1.0));
        vec3 _6070 = _6102 * 12.9200000762939453125;
        vec3 _6074 = (pow(_6102, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6064;
        if (_6102.x <= 0.003130800090730190277099609375)
        {
            _6064 = _6070.x;
        }
        else
        {
            _6064 = _6074.x;
        }
        float _6065;
        if (_6102.y <= 0.003130800090730190277099609375)
        {
            _6065 = _6070.y;
        }
        else
        {
            _6065 = _6074.y;
        }
        float _6066;
        if (_6102.z <= 0.003130800090730190277099609375)
        {
            _6066 = _6070.z;
        }
        else
        {
            _6066 = _6074.z;
        }
        _6053 = vec4(vec3(_6064, _6065, _6066), _5442.w);
    }
    else
    {
        _6053 = _5442;
    }
    bool _6103;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6103 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6103 = false;
    }
    vec4 _6104;
    if (_6103)
    {
        _6104 = vec4(0.0, 0.0, 0.0, _6053.w);
    }
    else
    {
        _6104 = _6053;
    }
    vec4 _5446 = _6104;
    vec4 _6131;
    if (_5456)
    {
        vec3 _6180 = clamp(_5443.xyz, vec3(0.0), vec3(1.0));
        vec3 _6148 = _6180 * 12.9200000762939453125;
        vec3 _6152 = (pow(_6180, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6142;
        if (_6180.x <= 0.003130800090730190277099609375)
        {
            _6142 = _6148.x;
        }
        else
        {
            _6142 = _6152.x;
        }
        float _6143;
        if (_6180.y <= 0.003130800090730190277099609375)
        {
            _6143 = _6148.y;
        }
        else
        {
            _6143 = _6152.y;
        }
        float _6144;
        if (_6180.z <= 0.003130800090730190277099609375)
        {
            _6144 = _6148.z;
        }
        else
        {
            _6144 = _6152.z;
        }
        _6131 = vec4(vec3(_6142, _6143, _6144), _5443.w);
    }
    else
    {
        _6131 = _5443;
    }
    bool _6181;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6181 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6181 = false;
    }
    vec4 _6182;
    if (_6181)
    {
        _6182 = vec4(0.0, 0.0, 0.0, _6131.w);
    }
    else
    {
        _6182 = _6131;
    }
    vec4 _5447 = _6182;
    vec3 _5448 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6225 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6210;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6293;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6312 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6315 = cos(_6312) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6317 = sin(_6312) * SceneMaterial_1.gStageBump.data[0].x;
                    _6293 = vec4(_6315, _6317, -_6317, _6315);
                }
                else
                {
                    _6293 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6329 = ((_5439.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6331 = _6329.x;
                float _6334 = _6329.y;
                _6210 = vec2((_6293.x * _6331) + (_6293.z * _6334), (_6293.y * _6331) + (_6293.w * _6334));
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
        vec2 _6211;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6343;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6362 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6365 = cos(_6362) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6367 = sin(_6362) * SceneMaterial_1.gStageBump.data[1].x;
                    _6343 = vec4(_6365, _6367, -_6367, _6365);
                }
                else
                {
                    _6343 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6379 = ((_5440.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6381 = _6379.x;
                float _6384 = _6379.y;
                _6211 = vec2((_6343.x * _6381) + (_6343.z * _6384), (_6343.y * _6381) + (_6343.w * _6384));
            }
            else
            {
                _6211 = vec2(0.0);
            }
        }
        else
        {
            _6211 = vec2(0.0);
        }
        vec2 _6212;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6393;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6412 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6415 = cos(_6412) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6417 = sin(_6412) * SceneMaterial_1.gStageBump.data[2].x;
                    _6393 = vec4(_6415, _6417, -_6417, _6415);
                }
                else
                {
                    _6393 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6429 = ((_5442.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6431 = _6429.x;
                float _6434 = _6429.y;
                _6212 = vec2((_6393.x * _6431) + (_6393.z * _6434), (_6393.y * _6431) + (_6393.w * _6434));
            }
            else
            {
                _6212 = vec2(0.0);
            }
        }
        else
        {
            _6212 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6225 == 1)
                {
                    vec3 _6443;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6443 = vNormal.xyz;
                    }
                    else
                    {
                        _6443 = _5461;
                    }
                    if (dot(_6443, vView.xyz) > 0.0)
                    {
                        _6443 = -_6443;
                    }
                    vec3 _6647 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6684 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6688 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6692 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6693 = cross(_6688, _6692);
                    vec3 _6702 = vec3(dot(_6647, _6693), dot(_6647, cross(_6692, _6684)), dot(_6647, cross(_6684, _6688))) / vec3(dot(_6684, _6693));
                    vec3 _6468 = -vView.xyz;
                    vec3 _6793 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6797 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6801 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6802 = cross(_6797, _6801);
                    vec3 _6470 = normalize(vec3(dot(_6468, _6802), dot(_6468, cross(_6801, _6793)), dot(_6468, cross(_6793, _6797))) / vec3(dot(_6793, _6802)));
                    vec3 _6902 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6906 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6910 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6911 = cross(_6906, _6910);
                    vec3 _6473 = normalize(vec3(dot(_6443, _6911), dot(_6443, cross(_6910, _6902)), dot(_6443, cross(_6902, _6906))) / vec3(dot(_6902, _6911)));
                    vec3 _6478 = normalize(vec3(_6473.xy * 0.00999999977648258209228515625, _6473.z));
                    vec3 _6444;
                    if (abs(_6478.z) < 0.89999997615814208984375)
                    {
                        _6444 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6444 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6487 = normalize(cross(_6444, _6478));
                    vec2 _6491 = _6210 * SceneWater_1.gWaterParams.x;
                    vec3 _6499 = normalize((_6478 + (_6487 * _6491.x)) + (cross(_6478, _6487) * _6491.y));
                    vec3 _6501 = reflect(-_6470, _6499);
                    float _6502 = dot(_6501, _6478);
                    vec3 _6445;
                    if (_6502 < 0.0)
                    {
                        _6445 = normalize(_6501 - (_6478 * (2.0 * _6502)));
                    }
                    else
                    {
                        _6445 = _6501;
                    }
                    float _7010 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7032 = vec4(_6702, 1.0);
                    vec3 _7040 = vec3(dot(_7032, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7032, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7032, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7079 = _7040 + (vec3(dot(_6478, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6478, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6478, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7040.z))));
                    vec3 _6526 = normalize(vec3(dot(_6445, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6445, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6445, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7117 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20027;
                    float _20028;
                    float _20029;
                    float _20030;
                    float _20031;
                    do
                    {
                        vec2 _20063 = vec2(0.0);
                        float _20064 = 0.0;
                        float _20065 = 0.0;
                        float _20066 = 0.0;
                        float _20067 = 0.0;
                        bool _7139;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7139 = true;
                        }
                        else
                        {
                            _7139 = _7010 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7139)
                        {
                            _7139 = true;
                        }
                        else
                        {
                            _7139 = _7079.z <= 0.0500000007450580596923828125;
                        }
                        if (_7139)
                        {
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            _20030 = _20066;
                            _20031 = _20067;
                            break;
                        }
                        float _7194 = _6526.z;
                        float _7140;
                        if (_7194 < 0.0)
                        {
                            _7140 = min(SceneWater_1.gWaterSsr.params.z, (_7079.z - 0.0500000007450580596923828125) / (-_7194));
                        }
                        else
                        {
                            _7140 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7140 <= 0.0)
                        {
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            _20030 = _20066;
                            _20031 = _20067;
                            break;
                        }
                        vec3 _7211 = _7079 + (_6526 * _7140);
                        float _7500 = _7079.z;
                        vec3 _7521 = vec3((((vec2(((_7079.x * SceneWater_1.gWaterSsr.projection.x) / _7500) + SceneWater_1.gWaterSsr.projection.z, -(((_7079.y * SceneWater_1.gWaterSsr.projection.y) / _7500) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7500);
                        float _7528 = _7211.z;
                        vec3 _7549 = vec3((((vec2(((_7211.x * SceneWater_1.gWaterSsr.projection.x) / _7528) + SceneWater_1.gWaterSsr.projection.z, -(((_7211.y * SceneWater_1.gWaterSsr.projection.y) / _7528) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7528);
                        vec2 _7221 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7223 = _7521.xy;
                        vec2 _7224 = _7549.xy - _7223;
                        float _7225 = length(_7224);
                        float _7553 = _7224.x;
                        float _7550;
                        if (_7553 > 0.0)
                        {
                            _7550 = min(1.0, (_7221.x - _7521.x) / _7553);
                        }
                        else
                        {
                            if (_7553 < 0.0)
                            {
                                _7550 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7521.x) / _7553);
                            }
                            else
                            {
                                _7550 = 1.0;
                            }
                        }
                        float _7572 = _7224.y;
                        if (_7572 > 0.0)
                        {
                            _7550 = min(_7550, (_7221.y - _7521.y) / _7572);
                        }
                        else
                        {
                            if (_7572 < 0.0)
                            {
                                _7550 = min(_7550, (SceneWater_1.gWaterSsr.viewport.y - _7521.y) / _7572);
                            }
                        }
                        float _7593 = max(_7550, 0.0);
                        if ((_7225 * _7593) < 1.5)
                        {
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            _20030 = _20066;
                            _20031 = _20067;
                            break;
                        }
                        int _7234 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7143 = -1.0;
                        _7139 = true;
                        bool _7141 = false;
                        float _7144 = _7079.z;
                        float _7145 = 0.0;
                        bool _7142 = true;
                        float _7146 = 0.0;
                        int _7147 = 0;
                        int _7148 = 0;
                        float _7236 = _7521.z;
                        float _7241 = float(_7234);
                        float _7245 = _7549.z - _7236;
                        float _7149;
                        float _7150;
                        bool _7151;
                        bool _7152;
                        bool _7153;
                        bool _7154;
                        bool _7155;
                        bool _7156;
                        bool _7157;
                        bool _7161;
                        float _7162;
                        float _7163;
                        for (;;)
                        {
                            if (!(_7147 < 128))
                            {
                                _7149 = -1.0;
                                break;
                            }
                            if (_7148 >= _7234)
                            {
                                _7149 = -1.0;
                                break;
                            }
                            float _7264 = (((float(_7148) + 1.0) - _7117) / _7241) * _7593;
                            float _7266 = 1.0 / mix(_7236, _7549.z, _7264);
                            float _7269 = (_7143 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7139)
                            {
                                _7151 = !_7141;
                            }
                            else
                            {
                                _7151 = false;
                            }
                            if (_7151)
                            {
                                _7152 = _7143 > 0.0;
                            }
                            else
                            {
                                _7152 = false;
                            }
                            if (_7152)
                            {
                                _7153 = _7144 < _7269;
                            }
                            else
                            {
                                _7153 = false;
                            }
                            if (_7153)
                            {
                                _7154 = _7269 < _7266;
                            }
                            else
                            {
                                _7154 = false;
                            }
                            if (_7154)
                            {
                                float _7299 = ((1.0 / _7269) - _7236) / _7245;
                                if (_7299 > _7145)
                                {
                                    _7155 = _7299 < _7264;
                                }
                                else
                                {
                                    _7155 = false;
                                }
                                if (_7155)
                                {
                                    _7149 = _7299;
                                    _7150 = _7269;
                                }
                                else
                                {
                                    _7149 = _7264;
                                    _7150 = _7266;
                                }
                            }
                            else
                            {
                                _7155 = _7154;
                                _7149 = _7264;
                                _7150 = _7266;
                            }
                            if (!_7155)
                            {
                                _7148++;
                            }
                            if ((_7149 * _7225) >= 1.5)
                            {
                                float _7321 = _7149;
                                vec2 _7323 = mix(_7223, _7549.xy, vec2(_7321));
                                vec4 _7603 = texelFetch(tex11, ivec2(int(_7323.x), int(_7323.y)), 0);
                                float _7605 = _7603.w;
                                float _7326 = _7150 - _7605;
                                if (_7326 > 0.0)
                                {
                                    _7156 = _7139;
                                }
                                else
                                {
                                    _7156 = false;
                                }
                                if (_7156)
                                {
                                    _7157 = _7326 < (SceneWater_1.gWaterSsr.params.y + abs(_7150 - _7144));
                                }
                                else
                                {
                                    _7157 = false;
                                }
                                if (_7157)
                                {
                                    float _7158 = _7145;
                                    float _7159 = _7149;
                                    int _7160 = 0;
                                    for (;;)
                                    {
                                        if (!(_7160 < 5))
                                        {
                                            break;
                                        }
                                        float _7357 = (_7158 + _7159) * 0.5;
                                        vec2 _7361 = mix(_7223, _7549.xy, vec2(_7357));
                                        if ((1.0 / mix(_7236, _7549.z, _7357)) > texelFetch(tex11, ivec2(int(_7361.x), int(_7361.y)), 0).w)
                                        {
                                            _7162 = _7158;
                                            _7163 = _7357;
                                        }
                                        else
                                        {
                                            _7162 = _7357;
                                            _7163 = _7159;
                                        }
                                        _7158 = _7162;
                                        _7159 = _7163;
                                        _7160++;
                                        continue;
                                    }
                                    float _7379 = 1.0 / mix(_7236, _7549.z, _7158);
                                    float _7382 = 1.0 / mix(_7236, _7549.z, _7159);
                                    vec2 _7387 = mix(_7223, _7549.xy, vec2(_7159));
                                    if ((_7382 - texelFetch(tex11, ivec2(int(_7387.x), int(_7387.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7382 - _7379)))
                                    {
                                        vec2 _7633 = mix(_7223, _7549.xy, vec2(_7158)) - vec2(0.5);
                                        vec2 _7634 = floor(_7633);
                                        vec2 _7635 = _7633 - _7634;
                                        vec2 _7637 = _7634 + vec2(0.5);
                                        vec2 _7639 = _7634 + vec2(1.5, 0.5);
                                        float _7641 = _7635.x;
                                        vec2 _7643 = _7634 + vec2(0.5, 1.5);
                                        vec2 _7645 = _7634 + vec2(1.5);
                                        float _7397 = _7379 - mix(mix(texelFetch(tex11, ivec2(int(_7637.x), int(_7637.y)), 0).w, texelFetch(tex11, ivec2(int(_7639.x), int(_7639.y)), 0).w, _7641), mix(texelFetch(tex11, ivec2(int(_7643.x), int(_7643.y)), 0).w, texelFetch(tex11, ivec2(int(_7645.x), int(_7645.y)), 0).w, _7641), _7635.y);
                                        vec2 _7701 = mix(_7223, _7549.xy, vec2(_7159)) - vec2(0.5);
                                        vec2 _7702 = floor(_7701);
                                        vec2 _7703 = _7701 - _7702;
                                        vec2 _7705 = _7702 + vec2(0.5);
                                        vec2 _7707 = _7702 + vec2(1.5, 0.5);
                                        float _7709 = _7703.x;
                                        vec2 _7711 = _7702 + vec2(0.5, 1.5);
                                        vec2 _7713 = _7702 + vec2(1.5);
                                        float _7402 = _7382 - mix(mix(texelFetch(tex11, ivec2(int(_7705.x), int(_7705.y)), 0).w, texelFetch(tex11, ivec2(int(_7707.x), int(_7707.y)), 0).w, _7709), mix(texelFetch(tex11, ivec2(int(_7711.x), int(_7711.y)), 0).w, texelFetch(tex11, ivec2(int(_7713.x), int(_7713.y)), 0).w, _7709), _7703.y);
                                        if (_7402 > _7397)
                                        {
                                            _7143 = max(_7158 + ((_7159 - _7158) * clamp((-_7397) / (_7402 - _7397), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7143 = _7159;
                                        }
                                        _7149 = _7143;
                                        break;
                                    }
                                }
                                bool _7422 = _7326 <= 0.0;
                                if (_7142)
                                {
                                    _7161 = _7422;
                                }
                                else
                                {
                                    _7161 = false;
                                }
                                _7142 = _7161;
                                _7143 = _7605;
                                _7139 = _7422;
                            }
                            if (_7142)
                            {
                                _7146 = _7149;
                            }
                            _7141 = _7155;
                            _7144 = _7150;
                            _7145 = _7149;
                            _7147++;
                            continue;
                        }
                        if (_7149 < 0.0)
                        {
                            float _7772 = _7079.z;
                            float _7773 = _7211.z - _7772;
                            float _7766;
                            if (abs(_7773) > 9.9999997473787516355514526367188e-05)
                            {
                                _7766 = clamp(((1.0 / mix(_7236, _7549.z, _7146)) - _7772) / _7773, 0.0, 1.0);
                            }
                            else
                            {
                                _7766 = _7146;
                            }
                            float _7783 = _7766 * _7140;
                            _20067 = _7783;
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            _20030 = _20066;
                            _20031 = _7783;
                            break;
                        }
                        vec2 _20092 = mix(_7223, _7549.xy, vec2(_7149));
                        float _20093 = 1.0 / mix(_7236, _7549.z, _7149);
                        float _7790 = _7079.z;
                        float _7791 = _7211.z - _7790;
                        float _7784;
                        if (abs(_7791) > 9.9999997473787516355514526367188e-05)
                        {
                            _7784 = clamp(((1.0 / mix(_7236, _7549.z, _7149)) - _7790) / _7791, 0.0, 1.0);
                        }
                        else
                        {
                            _7784 = _7149;
                        }
                        float _7801 = _7784 * _7140;
                        float _20094 = _7801;
                        float _20096 = _7801;
                        vec2 _7468 = min(_20092 - SceneWater_1.gWaterSsr.viewport.xy, _7221 - _20092) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7150 = clamp(min(_7468.x, _7468.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7150 = 1.0;
                        }
                        _20027 = _20092;
                        _20028 = _20093;
                        _20029 = _20094;
                        _20030 = ((_7150 * clamp((_7194 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20094 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7010));
                        _20031 = _20096;
                        break;
                    } while(false);
                    vec3 _19993;
                    bool _19994;
                    do
                    {
                        vec3 _20006 = _6445;
                        bool _20007 = false;
                        if (_20029 > 0.0)
                        {
                            vec3 _7815 = (_6702 + (_6445 * _20029)) - SceneWater_1.gWaterProbe.xyz;
                            float _7816 = length(_7815);
                            if (_7816 > 0.5)
                            {
                                vec3 _7820 = _7815 / vec3(_7816);
                                _20006 = _7820;
                                _19993 = _7820;
                                _19994 = _20007;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7848;
                            do
                            {
                                vec3 _7849 = _6702;
                                int _7858 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7858 == 1)
                                {
                                    vec3 _7868 = _7849;
                                    vec2 _7874 = abs(_7868.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7879 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7874.x, _7874.y));
                                    if (_7879 <= 0.0)
                                    {
                                        _7848 = _6445;
                                        break;
                                    }
                                    vec3 _7884 = _7849;
                                    _7884.z = clamp(_7884.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7849 = _7884;
                                    float _7850;
                                    if (abs(_6445.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7850 = _6445.x;
                                    }
                                    else
                                    {
                                        _7850 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7851;
                                    if (abs(_6445.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7851 = _6445.y;
                                    }
                                    else
                                    {
                                        _7851 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7852;
                                    if (abs(_6445.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7852 = _6445.z;
                                    }
                                    else
                                    {
                                        _7852 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7909 = _7850;
                                    vec3 _7912 = vec3(_7909, _7851, _7852);
                                    vec3 _7919 = max((SceneWater_1.gWaterBoxMax.xyz - _7849) / _7912, (SceneWater_1.gWaterBoxMin.xyz - _7849) / _7912);
                                    float _7924 = min(_7919.x, min(_7919.y, _7919.z));
                                    if (_7924 <= 0.0)
                                    {
                                        _7848 = _6445;
                                        break;
                                    }
                                    vec3 _7932 = normalize((_7849 + (_6445 * _7924)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6445.z > 0.0)
                                    {
                                        _7850 = _7879 * clamp((_7932.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7850 = _7879;
                                    }
                                    _7848 = normalize(mix(_6445, _7932, vec3(_7850)));
                                    break;
                                }
                                if (_7858 == 2)
                                {
                                    vec3 _7956;
                                    do
                                    {
                                        vec3 _7960 = _7849 - SceneWater_1.gWaterProbe.xyz;
                                        float _7961 = dot(_7960, _6445);
                                        float _7964 = dot(_7960, _7960) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_7964 >= 0.0)
                                        {
                                            _7956 = _6445;
                                            break;
                                        }
                                        _7956 = normalize(_7960 + (_6445 * ((-_7961) + sqrt(max((_7961 * _7961) - _7964, 0.0)))));
                                        break;
                                    } while(false);
                                    _7848 = _7956;
                                    break;
                                }
                                _7848 = _6445;
                                break;
                            } while(false);
                            _20006 = _7848;
                            _19993 = _7848;
                            _19994 = _20007;
                            break;
                        }
                        _7979 = false;
                        vec3 _7805;
                        bool _7980;
                        do
                        {
                            _7805 = _6445;
                            float _8130 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _7994 = _6702 - SceneWater_1.gWaterProbe.xyz;
                            float _7996 = max(length(_7994), 0.5);
                            float _7981;
                            if (length(_7994) > 0.5)
                            {
                                _7981 = length(_7994) - textureLod(tex10, vec3(_7994.xzy), 0.0).w;
                            }
                            else
                            {
                                _7981 = -1.0;
                            }
                            float _7982;
                            if (_20031 > 0.0)
                            {
                                vec3 _8008 = _7994 + (_6445 * _20031);
                                vec3 _8161 = vec3(_8008.xzy);
                                vec3 _8163;
                                do
                                {
                                    vec3 _8167 = abs(_8161);
                                    float _8168 = _8167.x;
                                    float _8169 = _8167.y;
                                    float _8172 = max(_8168, max(_8169, _8167.z));
                                    vec3 _8174 = _8161 / vec3(_8172);
                                    vec3 _8189 = (((min(floor(((_8174 * 0.5) + vec3(0.5)) * _8130), vec3(_8130 - 1.0)) + vec3(0.5)) / vec3(_8130)) * 2.0) - vec3(1.0);
                                    if (_8168 >= _8172)
                                    {
                                        _8163 = vec3(_8174.x, _8189.yz);
                                        break;
                                    }
                                    if (_8169 >= _8172)
                                    {
                                        _8163 = vec3(_8189.x, _8174.y, _8189.z);
                                        break;
                                    }
                                    _8163 = vec3(_8189.xy, _8174.z);
                                    break;
                                } while(false);
                                _7981 = _20031;
                                _7982 = length(_8008) - textureLod(tex10, _8163, 0.0).w;
                            }
                            else
                            {
                                float _8005 = _7981;
                                _7981 = 0.0;
                                _7982 = _8005;
                            }
                            int _7983 = 1;
                            bool _7984;
                            float _7989;
                            vec3 _8227;
                            vec3 _8291;
                            for (;;)
                            {
                                bool _8013_ladder_break = false;
                                do
                                {
                                    if (!(_7983 <= 12))
                                    {
                                        _8013_ladder_break = true;
                                        break;
                                    }
                                    float _8022 = float(_7983) * 0.07916666567325592041015625;
                                    float _8025 = (_7996 * _8022) / (1.0 - _8022);
                                    if (_8025 <= _7981)
                                    {
                                        break;
                                    }
                                    vec3 _8031 = _7994 + (_6445 * _8025);
                                    vec3 _8225 = vec3(_8031.xzy);
                                    do
                                    {
                                        vec3 _8231 = abs(_8225);
                                        float _8232 = _8231.x;
                                        float _8233 = _8231.y;
                                        float _8236 = max(_8232, max(_8233, _8231.z));
                                        vec3 _8238 = _8225 / vec3(_8236);
                                        vec3 _8253 = (((min(floor(((_8238 * 0.5) + vec3(0.5)) * _8130), vec3(_8130 - 1.0)) + vec3(0.5)) / vec3(_8130)) * 2.0) - vec3(1.0);
                                        if (_8232 >= _8236)
                                        {
                                            _8227 = vec3(_8238.x, _8253.yz);
                                            break;
                                        }
                                        if (_8233 >= _8236)
                                        {
                                            _8227 = vec3(_8253.x, _8238.y, _8253.z);
                                            break;
                                        }
                                        _8227 = vec3(_8253.xy, _8238.z);
                                        break;
                                    } while(false);
                                    float _8219 = length(_8031) - textureLod(tex10, _8227, 0.0).w;
                                    if (_8219 >= 0.0)
                                    {
                                        _7984 = _7982 < 0.0;
                                    }
                                    else
                                    {
                                        _7984 = false;
                                    }
                                    if (_7984)
                                    {
                                        float _7985 = _7981;
                                        float _7986 = _8025;
                                        float _7987 = _8219;
                                        int _7988 = 0;
                                        for (;;)
                                        {
                                            if (!(_7988 < 5))
                                            {
                                                break;
                                            }
                                            float _8051 = _7986;
                                            float _8053 = (_7985 + _8051) * 0.5;
                                            vec3 _8055 = _7994 + (_6445 * _8053);
                                            vec3 _8289 = vec3(_8055.xzy);
                                            do
                                            {
                                                vec3 _8295 = abs(_8289);
                                                float _8296 = _8295.x;
                                                float _8297 = _8295.y;
                                                float _8300 = max(_8296, max(_8297, _8295.z));
                                                vec3 _8302 = _8289 / vec3(_8300);
                                                vec3 _8317 = (((min(floor(((_8302 * 0.5) + vec3(0.5)) * _8130), vec3(_8130 - 1.0)) + vec3(0.5)) / vec3(_8130)) * 2.0) - vec3(1.0);
                                                if (_8296 >= _8300)
                                                {
                                                    _8291 = vec3(_8302.x, _8317.yz);
                                                    break;
                                                }
                                                if (_8297 >= _8300)
                                                {
                                                    _8291 = vec3(_8317.x, _8302.y, _8317.z);
                                                    break;
                                                }
                                                _8291 = vec3(_8317.xy, _8302.z);
                                                break;
                                            } while(false);
                                            float _8283 = length(_8055) - textureLod(tex10, _8291, 0.0).w;
                                            if (_8283 >= 0.0)
                                            {
                                                _7986 = _8053;
                                                _7987 = _8283;
                                            }
                                            else
                                            {
                                                _7985 = _8053;
                                            }
                                            _7988++;
                                            continue;
                                        }
                                        vec3 _8069 = _7994 + (_6445 * _7986);
                                        if (_7987 <= ((0.5 + ((length(_8069) * 12.0) / _8130)) + (_7986 - _7985)))
                                        {
                                            vec3 _8084 = _7994 + (_6445 * _7985);
                                            float _8346 = length(_8084) - textureLod(tex10, vec3(_8084.xzy), 0.0).w;
                                            float _8361 = length(_8069) - textureLod(tex10, vec3(_8069.xzy), 0.0).w;
                                            if (_8361 > _8346)
                                            {
                                                _7989 = max(_7985 + ((_7986 - _7985) * clamp((-_8346) / (_8361 - _8346), -1.0, 2.0)), 0.5 * _7986);
                                            }
                                            else
                                            {
                                                _7989 = _7986;
                                            }
                                            _7805 = _7994 + (_6445 * _7989);
                                            _7979 = true;
                                            _7980 = true;
                                            _8013_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _7981 = _8025;
                                    _7982 = _8219;
                                    break;
                                } while(false);
                                if (_8013_ladder_break)
                                {
                                    break;
                                }
                                _7983++;
                                continue;
                            }
                            if (_7979)
                            {
                                break;
                            }
                            _7979 = true;
                            _7980 = false;
                            break;
                        } while(false);
                        if (_7980)
                        {
                            vec3 _7835 = normalize(_7805);
                            _20006 = _7835;
                            _19993 = _7835;
                            _19994 = _20007;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20007 = true;
                            vec3 _8369;
                            do
                            {
                                vec3 _8373 = _6702 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8374 = dot(_8373, _6445);
                                float _8377 = dot(_8373, _8373) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8377 >= 0.0)
                                {
                                    _8369 = _6445;
                                    break;
                                }
                                _8369 = normalize(_8373 + (_6445 * ((-_8374) + sqrt(max((_8374 * _8374) - _8377, 0.0)))));
                                break;
                            } while(false);
                            _20006 = _8369;
                        }
                        _19993 = _20006;
                        _19994 = _20007;
                        break;
                    } while(false);
                    vec3 _8397 = vec3(_19993.xzy);
                    float _8412 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8414;
                    do
                    {
                        if (_19994)
                        {
                            _8414 = textureLod(tex14, _8397, _8412);
                            break;
                        }
                        _8414 = textureLod(tex10, _8397, _8412);
                        break;
                    } while(false);
                    vec3 _6446;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8434 = vec2(max(_7010, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19966 = _6445;
                        vec3 _19967 = _6478;
                        vec2 _19970 = _8434 * _8434;
                        vec3 _8441 = _6478 - (_6445 * dot(_6478, _6445));
                        float _8442 = length(_8441);
                        vec3 _8429;
                        if (_8442 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6445.z) < 0.89999997615814208984375)
                            {
                                _8429 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8429 = vec3(1.0, 0.0, 0.0);
                            }
                            _8429 = normalize(cross(cross(_6445, _8429), _6445));
                        }
                        else
                        {
                            _8429 = _8441 / vec3(_8442);
                        }
                        vec3 _8463 = cross(_6445, _8429);
                        int _6447 = 0;
                        _6446 = _8414.xyz;
                        vec3 _8473;
                        bool _8474;
                        vec3 _8475;
                        for (;;)
                        {
                            if (!(_6447 < 32))
                            {
                                break;
                            }
                            if (_6447 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8480 = SceneWater_1.gWaterLights.data[_6447].xyz - _6702;
                                float _8481 = length(_8480);
                                if (_8481 < 0.00999999977648258209228515625)
                                {
                                    _8473 = vec3(0.0);
                                    break;
                                }
                                vec3 _8486 = _8480 / vec3(_8481);
                                float _8488 = dot(_8486, _19966);
                                float _8492 = clamp(dot(_8486, _19967) * 20.0, 0.0, 1.0);
                                if (_8488 < 0.001000000047497451305389404296875)
                                {
                                    _8474 = true;
                                }
                                else
                                {
                                    _8474 = _8492 <= 0.0;
                                }
                                if (_8474)
                                {
                                    _8473 = vec3(0.0);
                                    break;
                                }
                                float _8504 = atan(SceneWater_1.gWaterLights.data[_6447].w / max(_8481, 5.0));
                                float _8505 = _8504 * _8504;
                                vec2 _8508 = _19970 + vec2(_8505);
                                vec2 _8515 = vec2(dot(_8486, _8463), dot(_8486, _8429)) / vec2(_8488);
                                float _8516 = _8515.x;
                                float _8518 = _8508.x;
                                float _8521 = _8515.y;
                                float _8523 = _8508.y;
                                float _8525 = (1.0 + ((_8516 * _8516) / _8518)) + ((_8521 * _8521) / _8523);
                                vec3 _8536 = SceneWater_1.gWaterLightColors.data[_6447].xyz * ((_8505 * _8492) / (((((sqrt(_8518 * _8523) * _8525) * _8525) * _8488) * _8488) * _8488));
                                if (max(_8536.x, max(_8536.y, _8536.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8473 = vec3(0.0);
                                    break;
                                }
                                vec3 _8545 = SceneWater_1.gWaterLights.data[_6447].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8546 = length(_8545);
                                if (_8546 > 0.00999999977648258209228515625)
                                {
                                    _8475 = _8536 * clamp(((textureLod(tex10, vec3((_8545 / vec3(_8546)).xzy), 0.0).w - _8546) / max(SceneWater_1.gWaterLightColors.data[_6447].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8475 = _8536;
                                }
                                _8473 = _8475;
                                break;
                            } while(false);
                            _6447++;
                            _6446 += _8473;
                            continue;
                        }
                    }
                    else
                    {
                        _6446 = _8414.xyz;
                    }
                    vec4 _8593;
                    do
                    {
                        if (_20030 <= 0.0)
                        {
                            _8593 = vec4(0.0);
                            break;
                        }
                        float _8610 = ((_7010 * SceneWater_1.gWaterSsr.fade.y) * _20029) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20028, 0.0500000007450580596923828125)));
                        vec3 _8594;
                        if (false)
                        {
                            float _8626 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8635 = clamp(log2(max(max(_8610, _8610 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8595 = 0;
                            _8594 = vec3(0.0);
                            vec3 _8892;
                            float _9047;
                            float _9064;
                            float _9081;
                            for (;;)
                            {
                                if (!(_8595 < 4))
                                {
                                    break;
                                }
                                vec2 _8656 = vec2(_20027.x, clamp(_20027.y + ((((float(_8595) + _7117) * 0.5) - 1.0) * _8610), SceneWater_1.gWaterSsr.viewport.y, _8626));
                                _8891 = false;
                                do
                                {
                                    float _8905 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20028, 0.0500000007450580596923828125)));
                                    vec2 _8908 = _8656 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8893 = 0;
                                    float _8894 = _8635;
                                    float _8895 = 1.0;
                                    vec3 _8896 = vec3(0.0);
                                    vec2 _8910 = _8656 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8893 < 8))
                                        {
                                            break;
                                        }
                                        if (_8894 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8924 = _8894;
                                        vec4 _8925 = textureLod(tex11, _8908, _8924);
                                        float _9052 = (0.25 + (0.0500000007450580596923828125 * _20028)) + (exp2(_8924) * _8905);
                                        float _9054 = abs(_8925.w - _20028);
                                        if (_9054 < (2.0 * _9052))
                                        {
                                            _9047 = clamp(2.0 - (_9054 / _9052), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9047 = 0.0;
                                        }
                                        float _8932 = _8895;
                                        float _8933 = _9047 * _8932;
                                        vec3 _8937 = _8896 + (_8925.xyz * _8933);
                                        float _8939 = _8932 - _8933;
                                        if (_8939 <= 0.001000000047497451305389404296875)
                                        {
                                            _8891 = true;
                                            _8892 = _8937;
                                            break;
                                        }
                                        _8893++;
                                        _8894 -= 1.0;
                                        _8895 = _8939;
                                        _8896 = _8937;
                                        continue;
                                    }
                                    if (_8891)
                                    {
                                        break;
                                    }
                                    vec4 _8954 = textureLod(tex11, _8908, 0.0);
                                    vec4 _8897 = _8954;
                                    float _9069 = (0.25 + (0.0500000007450580596923828125 * _20028)) + _8905;
                                    float _9071 = abs(_8954.w - _20028);
                                    if (_9071 < (2.0 * _9069))
                                    {
                                        _9064 = clamp(2.0 - (_9071 / _9069), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9064 = 0.0;
                                    }
                                    if (_9064 < 1.0)
                                    {
                                        vec2 _8960 = floor(_8910);
                                        vec2 _8961 = _8910 - _8960;
                                        int _8898 = 0;
                                        vec3 _8900 = vec3(0.0);
                                        float _8899 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8898 < 4))
                                            {
                                                break;
                                            }
                                            int _8970 = _8898;
                                            vec2 _8976 = vec2(float(_8970 & 1), float(_8970 >> 1));
                                            vec2 _8979 = (_8960 + _8976) + vec2(0.5);
                                            vec4 _8987 = texelFetch(tex11, ivec2(int(_8979.x), int(_8979.y)), 0);
                                            vec2 _8991 = mix(vec2(1.0) - _8961, _8961, _8976);
                                            float _9086 = (0.25 + (0.0500000007450580596923828125 * _20028)) + _8905;
                                            float _9088 = abs(_8987.w - _20028);
                                            if (_9088 < (2.0 * _9086))
                                            {
                                                _9081 = clamp(2.0 - (_9088 / _9086), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9081 = 0.0;
                                            }
                                            float _8997 = (_8991.x * _8991.y) * _9081;
                                            _8898++;
                                            _8900 += (_8987.xyz * _8997);
                                            _8899 += _8997;
                                            continue;
                                        }
                                        if (_8899 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9017 = _8897;
                                            vec3 _9020 = mix(_8900 / vec3(_8899), _9017.xyz, vec3(_9064));
                                            vec4 _20372 = _9017;
                                            _20372.x = _9020.x;
                                            _20372.y = _9020.y;
                                            _20372.z = _9020.z;
                                            _8897 = _20372;
                                        }
                                    }
                                    _8891 = true;
                                    _8892 = _8896 + (_8897.xyz * _8895);
                                    break;
                                } while(false);
                                _8595++;
                                _8594 += _8892;
                                continue;
                            }
                            _8594 *= vec3(0.25);
                        }
                        else
                        {
                            _8684 = false;
                            vec3 _8685;
                            do
                            {
                                float _8698 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20028, 0.0500000007450580596923828125)));
                                vec2 _8701 = _20027 / SceneWater_1.gWaterSsr.target.xy;
                                int _8686 = 0;
                                float _8687 = clamp(log2(max(_8610, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8688 = 1.0;
                                vec3 _8689 = vec3(0.0);
                                vec2 _8703 = _20027 - vec2(0.5);
                                float _8840;
                                for (;;)
                                {
                                    if (!(_8686 < 8))
                                    {
                                        break;
                                    }
                                    if (_8687 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8717 = _8687;
                                    vec4 _8718 = textureLod(tex11, _8701, _8717);
                                    float _8845 = (0.25 + (0.0500000007450580596923828125 * _20028)) + (exp2(_8717) * _8698);
                                    float _8847 = abs(_8718.w - _20028);
                                    if (_8847 < (2.0 * _8845))
                                    {
                                        _8840 = clamp(2.0 - (_8847 / _8845), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8840 = 0.0;
                                    }
                                    float _8725 = _8688;
                                    float _8726 = _8840 * _8725;
                                    vec3 _8730 = _8689 + (_8718.xyz * _8726);
                                    float _8732 = _8725 - _8726;
                                    if (_8732 <= 0.001000000047497451305389404296875)
                                    {
                                        _8684 = true;
                                        _8685 = _8730;
                                        break;
                                    }
                                    _8686++;
                                    _8687 -= 1.0;
                                    _8688 = _8732;
                                    _8689 = _8730;
                                    continue;
                                }
                                if (_8684)
                                {
                                    break;
                                }
                                vec4 _8747 = textureLod(tex11, _8701, 0.0);
                                vec4 _8690 = _8747;
                                float _8862 = (0.25 + (0.0500000007450580596923828125 * _20028)) + _8698;
                                float _8864 = abs(_8747.w - _20028);
                                float _8857;
                                if (_8864 < (2.0 * _8862))
                                {
                                    _8857 = clamp(2.0 - (_8864 / _8862), 0.0, 1.0);
                                }
                                else
                                {
                                    _8857 = 0.0;
                                }
                                if (_8857 < 1.0)
                                {
                                    vec2 _8753 = floor(_8703);
                                    vec2 _8754 = _8703 - _8753;
                                    int _8691 = 0;
                                    vec3 _8693 = vec3(0.0);
                                    float _8692 = 0.0;
                                    float _8874;
                                    for (;;)
                                    {
                                        if (!(_8691 < 4))
                                        {
                                            break;
                                        }
                                        int _8763 = _8691;
                                        vec2 _8769 = vec2(float(_8763 & 1), float(_8763 >> 1));
                                        vec2 _8772 = (_8753 + _8769) + vec2(0.5);
                                        vec4 _8780 = texelFetch(tex11, ivec2(int(_8772.x), int(_8772.y)), 0);
                                        vec2 _8784 = mix(vec2(1.0) - _8754, _8754, _8769);
                                        float _8879 = (0.25 + (0.0500000007450580596923828125 * _20028)) + _8698;
                                        float _8881 = abs(_8780.w - _20028);
                                        if (_8881 < (2.0 * _8879))
                                        {
                                            _8874 = clamp(2.0 - (_8881 / _8879), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8874 = 0.0;
                                        }
                                        float _8790 = (_8784.x * _8784.y) * _8874;
                                        _8691++;
                                        _8693 += (_8780.xyz * _8790);
                                        _8692 += _8790;
                                        continue;
                                    }
                                    if (_8692 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8810 = _8690;
                                        vec3 _8813 = mix(_8693 / vec3(_8692), _8810.xyz, vec3(_8857));
                                        vec4 _20366 = _8810;
                                        _20366.x = _8813.x;
                                        _20366.y = _8813.y;
                                        _20366.z = _8813.z;
                                        _8690 = _20366;
                                    }
                                }
                                _8684 = true;
                                _8685 = _8689 + (_8690.xyz * _8688);
                                break;
                            } while(false);
                            _8594 = _8685;
                        }
                        _8593 = vec4(_8594, _20030);
                        break;
                    } while(false);
                    vec3 _9117;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9117 = _8593.xyz * _8593.w;
                            break;
                        }
                        _9117 = mix(_6446, _8593.xyz, vec3(_8593.w));
                        break;
                    } while(false);
                    float _6609 = 1.0 - clamp(dot(_6499, _6470), 0.0, 1.0);
                    float _6610 = _6609 * _6609;
                    float _6448;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6448 = 1.0;
                    }
                    else
                    {
                        _6448 = _5445.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6610) * _6610) * _6609), SceneWater_1.gWaterParams.y);
                    }
                    _5448 = max(_9117 - vec3(1.0), vec3(0.0)) * _6448;
                    vec3 _9173 = clamp(_9117, vec3(0.0), vec3(1.0));
                    vec3 _9141 = _9173 * 12.9200000762939453125;
                    vec3 _9145 = (pow(_9173, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9135;
                    if (_9173.x <= 0.003130800090730190277099609375)
                    {
                        _9135 = _9141.x;
                    }
                    else
                    {
                        _9135 = _9145.x;
                    }
                    float _9136;
                    if (_9173.y <= 0.003130800090730190277099609375)
                    {
                        _9136 = _9141.y;
                    }
                    else
                    {
                        _9136 = _9145.y;
                    }
                    float _9137;
                    if (_9173.z <= 0.003130800090730190277099609375)
                    {
                        _9137 = _9141.z;
                    }
                    else
                    {
                        _9137 = _9145.z;
                    }
                    _5445 = vec4(vec3(_9135, _9136, _9137), _6448);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6225 == 2)
                {
                    vec3 _9174;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9174 = vNormal.xyz;
                    }
                    else
                    {
                        _9174 = _5461;
                    }
                    if (dot(_9174, vView.xyz) > 0.0)
                    {
                        _9174 = -_9174;
                    }
                    vec3 _9378 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9414 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9418 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9422 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9423 = cross(_9418, _9422);
                    vec3 _9432 = vec3(dot(_9378, _9423), dot(_9378, cross(_9422, _9414)), dot(_9378, cross(_9414, _9418))) / vec3(dot(_9414, _9423));
                    vec3 _9199 = -vView.xyz;
                    vec3 _9523 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9527 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9531 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9532 = cross(_9527, _9531);
                    vec3 _9201 = normalize(vec3(dot(_9199, _9532), dot(_9199, cross(_9531, _9523)), dot(_9199, cross(_9523, _9527))) / vec3(dot(_9523, _9532)));
                    vec3 _9632 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9636 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9640 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9641 = cross(_9636, _9640);
                    vec3 _9204 = normalize(vec3(dot(_9174, _9641), dot(_9174, cross(_9640, _9632)), dot(_9174, cross(_9632, _9636))) / vec3(dot(_9632, _9641)));
                    vec3 _9209 = normalize(vec3(_9204.xy * 0.00999999977648258209228515625, _9204.z));
                    vec3 _9175;
                    if (abs(_9209.z) < 0.89999997615814208984375)
                    {
                        _9175 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9175 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9218 = normalize(cross(_9175, _9209));
                    vec2 _9222 = _6211 * SceneWater_1.gWaterParams.x;
                    vec3 _9230 = normalize((_9209 + (_9218 * _9222.x)) + (cross(_9209, _9218) * _9222.y));
                    vec3 _9232 = reflect(-_9201, _9230);
                    float _9233 = dot(_9232, _9209);
                    vec3 _9176;
                    if (_9233 < 0.0)
                    {
                        _9176 = normalize(_9232 - (_9209 * (2.0 * _9233)));
                    }
                    else
                    {
                        _9176 = _9232;
                    }
                    float _9740 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9761 = vec4(_9432, 1.0);
                    vec3 _9769 = vec3(dot(_9761, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9761, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9761, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9808 = _9769 + (vec3(dot(_9209, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9209, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9209, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9769.z))));
                    vec3 _9257 = normalize(vec3(dot(_9176, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9176, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9176, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9846 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19769;
                    float _19770;
                    float _19771;
                    float _19772;
                    float _19773;
                    do
                    {
                        vec2 _19805 = vec2(0.0);
                        float _19806 = 0.0;
                        float _19807 = 0.0;
                        float _19808 = 0.0;
                        float _19809 = 0.0;
                        bool _9868;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9868 = true;
                        }
                        else
                        {
                            _9868 = _9740 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9868)
                        {
                            _9868 = true;
                        }
                        else
                        {
                            _9868 = _9808.z <= 0.0500000007450580596923828125;
                        }
                        if (_9868)
                        {
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            _19772 = _19808;
                            _19773 = _19809;
                            break;
                        }
                        float _9923 = _9257.z;
                        float _9869;
                        if (_9923 < 0.0)
                        {
                            _9869 = min(SceneWater_1.gWaterSsr.params.z, (_9808.z - 0.0500000007450580596923828125) / (-_9923));
                        }
                        else
                        {
                            _9869 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9869 <= 0.0)
                        {
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            _19772 = _19808;
                            _19773 = _19809;
                            break;
                        }
                        vec3 _9940 = _9808 + (_9257 * _9869);
                        float _10229 = _9808.z;
                        vec3 _10250 = vec3((((vec2(((_9808.x * SceneWater_1.gWaterSsr.projection.x) / _10229) + SceneWater_1.gWaterSsr.projection.z, -(((_9808.y * SceneWater_1.gWaterSsr.projection.y) / _10229) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10229);
                        float _10257 = _9940.z;
                        vec3 _10278 = vec3((((vec2(((_9940.x * SceneWater_1.gWaterSsr.projection.x) / _10257) + SceneWater_1.gWaterSsr.projection.z, -(((_9940.y * SceneWater_1.gWaterSsr.projection.y) / _10257) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10257);
                        vec2 _9950 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9952 = _10250.xy;
                        vec2 _9953 = _10278.xy - _9952;
                        float _9954 = length(_9953);
                        float _10282 = _9953.x;
                        float _10279;
                        if (_10282 > 0.0)
                        {
                            _10279 = min(1.0, (_9950.x - _10250.x) / _10282);
                        }
                        else
                        {
                            if (_10282 < 0.0)
                            {
                                _10279 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10250.x) / _10282);
                            }
                            else
                            {
                                _10279 = 1.0;
                            }
                        }
                        float _10301 = _9953.y;
                        if (_10301 > 0.0)
                        {
                            _10279 = min(_10279, (_9950.y - _10250.y) / _10301);
                        }
                        else
                        {
                            if (_10301 < 0.0)
                            {
                                _10279 = min(_10279, (SceneWater_1.gWaterSsr.viewport.y - _10250.y) / _10301);
                            }
                        }
                        float _10322 = max(_10279, 0.0);
                        if ((_9954 * _10322) < 1.5)
                        {
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            _19772 = _19808;
                            _19773 = _19809;
                            break;
                        }
                        int _9963 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9872 = -1.0;
                        _9868 = true;
                        bool _9870 = false;
                        float _9873 = _9808.z;
                        float _9874 = 0.0;
                        bool _9871 = true;
                        float _9875 = 0.0;
                        int _9876 = 0;
                        int _9877 = 0;
                        float _9965 = _10250.z;
                        float _9970 = float(_9963);
                        float _9974 = _10278.z - _9965;
                        float _9878;
                        float _9879;
                        bool _9880;
                        bool _9881;
                        bool _9882;
                        bool _9883;
                        bool _9884;
                        bool _9885;
                        bool _9886;
                        bool _9890;
                        float _9891;
                        float _9892;
                        for (;;)
                        {
                            if (!(_9876 < 128))
                            {
                                _9878 = -1.0;
                                break;
                            }
                            if (_9877 >= _9963)
                            {
                                _9878 = -1.0;
                                break;
                            }
                            float _9993 = (((float(_9877) + 1.0) - _9846) / _9970) * _10322;
                            float _9995 = 1.0 / mix(_9965, _10278.z, _9993);
                            float _9998 = (_9872 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9868)
                            {
                                _9880 = !_9870;
                            }
                            else
                            {
                                _9880 = false;
                            }
                            if (_9880)
                            {
                                _9881 = _9872 > 0.0;
                            }
                            else
                            {
                                _9881 = false;
                            }
                            if (_9881)
                            {
                                _9882 = _9873 < _9998;
                            }
                            else
                            {
                                _9882 = false;
                            }
                            if (_9882)
                            {
                                _9883 = _9998 < _9995;
                            }
                            else
                            {
                                _9883 = false;
                            }
                            if (_9883)
                            {
                                float _10028 = ((1.0 / _9998) - _9965) / _9974;
                                if (_10028 > _9874)
                                {
                                    _9884 = _10028 < _9993;
                                }
                                else
                                {
                                    _9884 = false;
                                }
                                if (_9884)
                                {
                                    _9878 = _10028;
                                    _9879 = _9998;
                                }
                                else
                                {
                                    _9878 = _9993;
                                    _9879 = _9995;
                                }
                            }
                            else
                            {
                                _9884 = _9883;
                                _9878 = _9993;
                                _9879 = _9995;
                            }
                            if (!_9884)
                            {
                                _9877++;
                            }
                            if ((_9878 * _9954) >= 1.5)
                            {
                                float _10050 = _9878;
                                vec2 _10052 = mix(_9952, _10278.xy, vec2(_10050));
                                vec4 _10332 = texelFetch(tex11, ivec2(int(_10052.x), int(_10052.y)), 0);
                                float _10334 = _10332.w;
                                float _10055 = _9879 - _10334;
                                if (_10055 > 0.0)
                                {
                                    _9885 = _9868;
                                }
                                else
                                {
                                    _9885 = false;
                                }
                                if (_9885)
                                {
                                    _9886 = _10055 < (SceneWater_1.gWaterSsr.params.y + abs(_9879 - _9873));
                                }
                                else
                                {
                                    _9886 = false;
                                }
                                if (_9886)
                                {
                                    float _9887 = _9874;
                                    float _9888 = _9878;
                                    int _9889 = 0;
                                    for (;;)
                                    {
                                        if (!(_9889 < 5))
                                        {
                                            break;
                                        }
                                        float _10086 = (_9887 + _9888) * 0.5;
                                        vec2 _10090 = mix(_9952, _10278.xy, vec2(_10086));
                                        if ((1.0 / mix(_9965, _10278.z, _10086)) > texelFetch(tex11, ivec2(int(_10090.x), int(_10090.y)), 0).w)
                                        {
                                            _9891 = _9887;
                                            _9892 = _10086;
                                        }
                                        else
                                        {
                                            _9891 = _10086;
                                            _9892 = _9888;
                                        }
                                        _9887 = _9891;
                                        _9888 = _9892;
                                        _9889++;
                                        continue;
                                    }
                                    float _10108 = 1.0 / mix(_9965, _10278.z, _9887);
                                    float _10111 = 1.0 / mix(_9965, _10278.z, _9888);
                                    vec2 _10116 = mix(_9952, _10278.xy, vec2(_9888));
                                    if ((_10111 - texelFetch(tex11, ivec2(int(_10116.x), int(_10116.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10111 - _10108)))
                                    {
                                        vec2 _10362 = mix(_9952, _10278.xy, vec2(_9887)) - vec2(0.5);
                                        vec2 _10363 = floor(_10362);
                                        vec2 _10364 = _10362 - _10363;
                                        vec2 _10366 = _10363 + vec2(0.5);
                                        vec2 _10368 = _10363 + vec2(1.5, 0.5);
                                        float _10370 = _10364.x;
                                        vec2 _10372 = _10363 + vec2(0.5, 1.5);
                                        vec2 _10374 = _10363 + vec2(1.5);
                                        float _10126 = _10108 - mix(mix(texelFetch(tex11, ivec2(int(_10366.x), int(_10366.y)), 0).w, texelFetch(tex11, ivec2(int(_10368.x), int(_10368.y)), 0).w, _10370), mix(texelFetch(tex11, ivec2(int(_10372.x), int(_10372.y)), 0).w, texelFetch(tex11, ivec2(int(_10374.x), int(_10374.y)), 0).w, _10370), _10364.y);
                                        vec2 _10430 = mix(_9952, _10278.xy, vec2(_9888)) - vec2(0.5);
                                        vec2 _10431 = floor(_10430);
                                        vec2 _10432 = _10430 - _10431;
                                        vec2 _10434 = _10431 + vec2(0.5);
                                        vec2 _10436 = _10431 + vec2(1.5, 0.5);
                                        float _10438 = _10432.x;
                                        vec2 _10440 = _10431 + vec2(0.5, 1.5);
                                        vec2 _10442 = _10431 + vec2(1.5);
                                        float _10131 = _10111 - mix(mix(texelFetch(tex11, ivec2(int(_10434.x), int(_10434.y)), 0).w, texelFetch(tex11, ivec2(int(_10436.x), int(_10436.y)), 0).w, _10438), mix(texelFetch(tex11, ivec2(int(_10440.x), int(_10440.y)), 0).w, texelFetch(tex11, ivec2(int(_10442.x), int(_10442.y)), 0).w, _10438), _10432.y);
                                        if (_10131 > _10126)
                                        {
                                            _9872 = max(_9887 + ((_9888 - _9887) * clamp((-_10126) / (_10131 - _10126), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9872 = _9888;
                                        }
                                        _9878 = _9872;
                                        break;
                                    }
                                }
                                bool _10151 = _10055 <= 0.0;
                                if (_9871)
                                {
                                    _9890 = _10151;
                                }
                                else
                                {
                                    _9890 = false;
                                }
                                _9871 = _9890;
                                _9872 = _10334;
                                _9868 = _10151;
                            }
                            if (_9871)
                            {
                                _9875 = _9878;
                            }
                            _9870 = _9884;
                            _9873 = _9879;
                            _9874 = _9878;
                            _9876++;
                            continue;
                        }
                        if (_9878 < 0.0)
                        {
                            float _10501 = _9808.z;
                            float _10502 = _9940.z - _10501;
                            float _10495;
                            if (abs(_10502) > 9.9999997473787516355514526367188e-05)
                            {
                                _10495 = clamp(((1.0 / mix(_9965, _10278.z, _9875)) - _10501) / _10502, 0.0, 1.0);
                            }
                            else
                            {
                                _10495 = _9875;
                            }
                            float _10512 = _10495 * _9869;
                            _19809 = _10512;
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            _19772 = _19808;
                            _19773 = _10512;
                            break;
                        }
                        vec2 _19834 = mix(_9952, _10278.xy, vec2(_9878));
                        float _19835 = 1.0 / mix(_9965, _10278.z, _9878);
                        float _10519 = _9808.z;
                        float _10520 = _9940.z - _10519;
                        float _10513;
                        if (abs(_10520) > 9.9999997473787516355514526367188e-05)
                        {
                            _10513 = clamp(((1.0 / mix(_9965, _10278.z, _9878)) - _10519) / _10520, 0.0, 1.0);
                        }
                        else
                        {
                            _10513 = _9878;
                        }
                        float _10530 = _10513 * _9869;
                        float _19836 = _10530;
                        float _19838 = _10530;
                        vec2 _10197 = min(_19834 - SceneWater_1.gWaterSsr.viewport.xy, _9950 - _19834) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9879 = clamp(min(_10197.x, _10197.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9879 = 1.0;
                        }
                        _19769 = _19834;
                        _19770 = _19835;
                        _19771 = _19836;
                        _19772 = ((_9879 * clamp((_9923 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19836 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9740));
                        _19773 = _19838;
                        break;
                    } while(false);
                    vec3 _19735;
                    bool _19736;
                    do
                    {
                        vec3 _19748 = _9176;
                        bool _19749 = false;
                        if (_19771 > 0.0)
                        {
                            vec3 _10544 = (_9432 + (_9176 * _19771)) - SceneWater_1.gWaterProbe.xyz;
                            float _10545 = length(_10544);
                            if (_10545 > 0.5)
                            {
                                vec3 _10549 = _10544 / vec3(_10545);
                                _19748 = _10549;
                                _19735 = _10549;
                                _19736 = _19749;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10577;
                            do
                            {
                                vec3 _10578 = _9432;
                                int _10587 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10587 == 1)
                                {
                                    vec3 _10597 = _10578;
                                    vec2 _10603 = abs(_10597.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10608 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10603.x, _10603.y));
                                    if (_10608 <= 0.0)
                                    {
                                        _10577 = _9176;
                                        break;
                                    }
                                    vec3 _10613 = _10578;
                                    _10613.z = clamp(_10613.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10578 = _10613;
                                    float _10579;
                                    if (abs(_9176.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10579 = _9176.x;
                                    }
                                    else
                                    {
                                        _10579 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10580;
                                    if (abs(_9176.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10580 = _9176.y;
                                    }
                                    else
                                    {
                                        _10580 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10581;
                                    if (abs(_9176.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10581 = _9176.z;
                                    }
                                    else
                                    {
                                        _10581 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10638 = _10579;
                                    vec3 _10641 = vec3(_10638, _10580, _10581);
                                    vec3 _10648 = max((SceneWater_1.gWaterBoxMax.xyz - _10578) / _10641, (SceneWater_1.gWaterBoxMin.xyz - _10578) / _10641);
                                    float _10653 = min(_10648.x, min(_10648.y, _10648.z));
                                    if (_10653 <= 0.0)
                                    {
                                        _10577 = _9176;
                                        break;
                                    }
                                    vec3 _10661 = normalize((_10578 + (_9176 * _10653)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9176.z > 0.0)
                                    {
                                        _10579 = _10608 * clamp((_10661.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10579 = _10608;
                                    }
                                    _10577 = normalize(mix(_9176, _10661, vec3(_10579)));
                                    break;
                                }
                                if (_10587 == 2)
                                {
                                    vec3 _10685;
                                    do
                                    {
                                        vec3 _10689 = _10578 - SceneWater_1.gWaterProbe.xyz;
                                        float _10690 = dot(_10689, _9176);
                                        float _10693 = dot(_10689, _10689) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10693 >= 0.0)
                                        {
                                            _10685 = _9176;
                                            break;
                                        }
                                        _10685 = normalize(_10689 + (_9176 * ((-_10690) + sqrt(max((_10690 * _10690) - _10693, 0.0)))));
                                        break;
                                    } while(false);
                                    _10577 = _10685;
                                    break;
                                }
                                _10577 = _9176;
                                break;
                            } while(false);
                            _19748 = _10577;
                            _19735 = _10577;
                            _19736 = _19749;
                            break;
                        }
                        _10708 = false;
                        vec3 _10534;
                        bool _10709;
                        do
                        {
                            _10534 = _9176;
                            float _10859 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10723 = _9432 - SceneWater_1.gWaterProbe.xyz;
                            float _10725 = max(length(_10723), 0.5);
                            float _10710;
                            if (length(_10723) > 0.5)
                            {
                                _10710 = length(_10723) - textureLod(tex10, vec3(_10723.xzy), 0.0).w;
                            }
                            else
                            {
                                _10710 = -1.0;
                            }
                            float _10711;
                            if (_19773 > 0.0)
                            {
                                vec3 _10737 = _10723 + (_9176 * _19773);
                                vec3 _10890 = vec3(_10737.xzy);
                                vec3 _10892;
                                do
                                {
                                    vec3 _10896 = abs(_10890);
                                    float _10897 = _10896.x;
                                    float _10898 = _10896.y;
                                    float _10901 = max(_10897, max(_10898, _10896.z));
                                    vec3 _10903 = _10890 / vec3(_10901);
                                    vec3 _10918 = (((min(floor(((_10903 * 0.5) + vec3(0.5)) * _10859), vec3(_10859 - 1.0)) + vec3(0.5)) / vec3(_10859)) * 2.0) - vec3(1.0);
                                    if (_10897 >= _10901)
                                    {
                                        _10892 = vec3(_10903.x, _10918.yz);
                                        break;
                                    }
                                    if (_10898 >= _10901)
                                    {
                                        _10892 = vec3(_10918.x, _10903.y, _10918.z);
                                        break;
                                    }
                                    _10892 = vec3(_10918.xy, _10903.z);
                                    break;
                                } while(false);
                                _10710 = _19773;
                                _10711 = length(_10737) - textureLod(tex10, _10892, 0.0).w;
                            }
                            else
                            {
                                float _10734 = _10710;
                                _10710 = 0.0;
                                _10711 = _10734;
                            }
                            int _10712 = 1;
                            bool _10713;
                            float _10718;
                            vec3 _10956;
                            vec3 _11020;
                            for (;;)
                            {
                                bool _10742_ladder_break = false;
                                do
                                {
                                    if (!(_10712 <= 12))
                                    {
                                        _10742_ladder_break = true;
                                        break;
                                    }
                                    float _10751 = float(_10712) * 0.07916666567325592041015625;
                                    float _10754 = (_10725 * _10751) / (1.0 - _10751);
                                    if (_10754 <= _10710)
                                    {
                                        break;
                                    }
                                    vec3 _10760 = _10723 + (_9176 * _10754);
                                    vec3 _10954 = vec3(_10760.xzy);
                                    do
                                    {
                                        vec3 _10960 = abs(_10954);
                                        float _10961 = _10960.x;
                                        float _10962 = _10960.y;
                                        float _10965 = max(_10961, max(_10962, _10960.z));
                                        vec3 _10967 = _10954 / vec3(_10965);
                                        vec3 _10982 = (((min(floor(((_10967 * 0.5) + vec3(0.5)) * _10859), vec3(_10859 - 1.0)) + vec3(0.5)) / vec3(_10859)) * 2.0) - vec3(1.0);
                                        if (_10961 >= _10965)
                                        {
                                            _10956 = vec3(_10967.x, _10982.yz);
                                            break;
                                        }
                                        if (_10962 >= _10965)
                                        {
                                            _10956 = vec3(_10982.x, _10967.y, _10982.z);
                                            break;
                                        }
                                        _10956 = vec3(_10982.xy, _10967.z);
                                        break;
                                    } while(false);
                                    float _10948 = length(_10760) - textureLod(tex10, _10956, 0.0).w;
                                    if (_10948 >= 0.0)
                                    {
                                        _10713 = _10711 < 0.0;
                                    }
                                    else
                                    {
                                        _10713 = false;
                                    }
                                    if (_10713)
                                    {
                                        float _10714 = _10710;
                                        float _10715 = _10754;
                                        float _10716 = _10948;
                                        int _10717 = 0;
                                        for (;;)
                                        {
                                            if (!(_10717 < 5))
                                            {
                                                break;
                                            }
                                            float _10780 = _10715;
                                            float _10782 = (_10714 + _10780) * 0.5;
                                            vec3 _10784 = _10723 + (_9176 * _10782);
                                            vec3 _11018 = vec3(_10784.xzy);
                                            do
                                            {
                                                vec3 _11024 = abs(_11018);
                                                float _11025 = _11024.x;
                                                float _11026 = _11024.y;
                                                float _11029 = max(_11025, max(_11026, _11024.z));
                                                vec3 _11031 = _11018 / vec3(_11029);
                                                vec3 _11046 = (((min(floor(((_11031 * 0.5) + vec3(0.5)) * _10859), vec3(_10859 - 1.0)) + vec3(0.5)) / vec3(_10859)) * 2.0) - vec3(1.0);
                                                if (_11025 >= _11029)
                                                {
                                                    _11020 = vec3(_11031.x, _11046.yz);
                                                    break;
                                                }
                                                if (_11026 >= _11029)
                                                {
                                                    _11020 = vec3(_11046.x, _11031.y, _11046.z);
                                                    break;
                                                }
                                                _11020 = vec3(_11046.xy, _11031.z);
                                                break;
                                            } while(false);
                                            float _11012 = length(_10784) - textureLod(tex10, _11020, 0.0).w;
                                            if (_11012 >= 0.0)
                                            {
                                                _10715 = _10782;
                                                _10716 = _11012;
                                            }
                                            else
                                            {
                                                _10714 = _10782;
                                            }
                                            _10717++;
                                            continue;
                                        }
                                        vec3 _10798 = _10723 + (_9176 * _10715);
                                        if (_10716 <= ((0.5 + ((length(_10798) * 12.0) / _10859)) + (_10715 - _10714)))
                                        {
                                            vec3 _10813 = _10723 + (_9176 * _10714);
                                            float _11075 = length(_10813) - textureLod(tex10, vec3(_10813.xzy), 0.0).w;
                                            float _11090 = length(_10798) - textureLod(tex10, vec3(_10798.xzy), 0.0).w;
                                            if (_11090 > _11075)
                                            {
                                                _10718 = max(_10714 + ((_10715 - _10714) * clamp((-_11075) / (_11090 - _11075), -1.0, 2.0)), 0.5 * _10715);
                                            }
                                            else
                                            {
                                                _10718 = _10715;
                                            }
                                            _10534 = _10723 + (_9176 * _10718);
                                            _10708 = true;
                                            _10709 = true;
                                            _10742_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10710 = _10754;
                                    _10711 = _10948;
                                    break;
                                } while(false);
                                if (_10742_ladder_break)
                                {
                                    break;
                                }
                                _10712++;
                                continue;
                            }
                            if (_10708)
                            {
                                break;
                            }
                            _10708 = true;
                            _10709 = false;
                            break;
                        } while(false);
                        if (_10709)
                        {
                            vec3 _10564 = normalize(_10534);
                            _19748 = _10564;
                            _19735 = _10564;
                            _19736 = _19749;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19749 = true;
                            vec3 _11098;
                            do
                            {
                                vec3 _11102 = _9432 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11103 = dot(_11102, _9176);
                                float _11106 = dot(_11102, _11102) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11106 >= 0.0)
                                {
                                    _11098 = _9176;
                                    break;
                                }
                                _11098 = normalize(_11102 + (_9176 * ((-_11103) + sqrt(max((_11103 * _11103) - _11106, 0.0)))));
                                break;
                            } while(false);
                            _19748 = _11098;
                        }
                        _19735 = _19748;
                        _19736 = _19749;
                        break;
                    } while(false);
                    vec3 _11126 = vec3(_19735.xzy);
                    float _11141 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11143;
                    do
                    {
                        if (_19736)
                        {
                            _11143 = textureLod(tex14, _11126, _11141);
                            break;
                        }
                        _11143 = textureLod(tex10, _11126, _11141);
                        break;
                    } while(false);
                    vec3 _9177;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11163 = vec2(max(_9740, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19708 = _9176;
                        vec3 _19709 = _9209;
                        vec2 _19712 = _11163 * _11163;
                        vec3 _11170 = _9209 - (_9176 * dot(_9209, _9176));
                        float _11171 = length(_11170);
                        vec3 _11158;
                        if (_11171 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9176.z) < 0.89999997615814208984375)
                            {
                                _11158 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11158 = vec3(1.0, 0.0, 0.0);
                            }
                            _11158 = normalize(cross(cross(_9176, _11158), _9176));
                        }
                        else
                        {
                            _11158 = _11170 / vec3(_11171);
                        }
                        vec3 _11192 = cross(_9176, _11158);
                        int _9178 = 0;
                        _9177 = _11143.xyz;
                        vec3 _11202;
                        bool _11203;
                        vec3 _11204;
                        for (;;)
                        {
                            if (!(_9178 < 32))
                            {
                                break;
                            }
                            if (_9178 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11209 = SceneWater_1.gWaterLights.data[_9178].xyz - _9432;
                                float _11210 = length(_11209);
                                if (_11210 < 0.00999999977648258209228515625)
                                {
                                    _11202 = vec3(0.0);
                                    break;
                                }
                                vec3 _11215 = _11209 / vec3(_11210);
                                float _11217 = dot(_11215, _19708);
                                float _11221 = clamp(dot(_11215, _19709) * 20.0, 0.0, 1.0);
                                if (_11217 < 0.001000000047497451305389404296875)
                                {
                                    _11203 = true;
                                }
                                else
                                {
                                    _11203 = _11221 <= 0.0;
                                }
                                if (_11203)
                                {
                                    _11202 = vec3(0.0);
                                    break;
                                }
                                float _11233 = atan(SceneWater_1.gWaterLights.data[_9178].w / max(_11210, 5.0));
                                float _11234 = _11233 * _11233;
                                vec2 _11237 = _19712 + vec2(_11234);
                                vec2 _11244 = vec2(dot(_11215, _11192), dot(_11215, _11158)) / vec2(_11217);
                                float _11245 = _11244.x;
                                float _11247 = _11237.x;
                                float _11250 = _11244.y;
                                float _11252 = _11237.y;
                                float _11254 = (1.0 + ((_11245 * _11245) / _11247)) + ((_11250 * _11250) / _11252);
                                vec3 _11265 = SceneWater_1.gWaterLightColors.data[_9178].xyz * ((_11234 * _11221) / (((((sqrt(_11247 * _11252) * _11254) * _11254) * _11217) * _11217) * _11217));
                                if (max(_11265.x, max(_11265.y, _11265.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11202 = vec3(0.0);
                                    break;
                                }
                                vec3 _11274 = SceneWater_1.gWaterLights.data[_9178].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11275 = length(_11274);
                                if (_11275 > 0.00999999977648258209228515625)
                                {
                                    _11204 = _11265 * clamp(((textureLod(tex10, vec3((_11274 / vec3(_11275)).xzy), 0.0).w - _11275) / max(SceneWater_1.gWaterLightColors.data[_9178].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11204 = _11265;
                                }
                                _11202 = _11204;
                                break;
                            } while(false);
                            _9178++;
                            _9177 += _11202;
                            continue;
                        }
                    }
                    else
                    {
                        _9177 = _11143.xyz;
                    }
                    vec4 _11322;
                    do
                    {
                        if (_19772 <= 0.0)
                        {
                            _11322 = vec4(0.0);
                            break;
                        }
                        float _11339 = ((_9740 * SceneWater_1.gWaterSsr.fade.y) * _19771) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19770, 0.0500000007450580596923828125)));
                        vec3 _11323;
                        if (false)
                        {
                            float _11355 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11364 = clamp(log2(max(max(_11339, _11339 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11324 = 0;
                            _11323 = vec3(0.0);
                            vec3 _11621;
                            float _11776;
                            float _11793;
                            float _11810;
                            for (;;)
                            {
                                if (!(_11324 < 4))
                                {
                                    break;
                                }
                                vec2 _11385 = vec2(_19769.x, clamp(_19769.y + ((((float(_11324) + _9846) * 0.5) - 1.0) * _11339), SceneWater_1.gWaterSsr.viewport.y, _11355));
                                _11620 = false;
                                do
                                {
                                    float _11634 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19770, 0.0500000007450580596923828125)));
                                    vec2 _11637 = _11385 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11622 = 0;
                                    float _11623 = _11364;
                                    float _11624 = 1.0;
                                    vec3 _11625 = vec3(0.0);
                                    vec2 _11639 = _11385 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11622 < 8))
                                        {
                                            break;
                                        }
                                        if (_11623 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11653 = _11623;
                                        vec4 _11654 = textureLod(tex11, _11637, _11653);
                                        float _11781 = (0.25 + (0.0500000007450580596923828125 * _19770)) + (exp2(_11653) * _11634);
                                        float _11783 = abs(_11654.w - _19770);
                                        if (_11783 < (2.0 * _11781))
                                        {
                                            _11776 = clamp(2.0 - (_11783 / _11781), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11776 = 0.0;
                                        }
                                        float _11661 = _11624;
                                        float _11662 = _11776 * _11661;
                                        vec3 _11666 = _11625 + (_11654.xyz * _11662);
                                        float _11668 = _11661 - _11662;
                                        if (_11668 <= 0.001000000047497451305389404296875)
                                        {
                                            _11620 = true;
                                            _11621 = _11666;
                                            break;
                                        }
                                        _11622++;
                                        _11623 -= 1.0;
                                        _11624 = _11668;
                                        _11625 = _11666;
                                        continue;
                                    }
                                    if (_11620)
                                    {
                                        break;
                                    }
                                    vec4 _11683 = textureLod(tex11, _11637, 0.0);
                                    vec4 _11626 = _11683;
                                    float _11798 = (0.25 + (0.0500000007450580596923828125 * _19770)) + _11634;
                                    float _11800 = abs(_11683.w - _19770);
                                    if (_11800 < (2.0 * _11798))
                                    {
                                        _11793 = clamp(2.0 - (_11800 / _11798), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11793 = 0.0;
                                    }
                                    if (_11793 < 1.0)
                                    {
                                        vec2 _11689 = floor(_11639);
                                        vec2 _11690 = _11639 - _11689;
                                        int _11627 = 0;
                                        vec3 _11629 = vec3(0.0);
                                        float _11628 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11627 < 4))
                                            {
                                                break;
                                            }
                                            int _11699 = _11627;
                                            vec2 _11705 = vec2(float(_11699 & 1), float(_11699 >> 1));
                                            vec2 _11708 = (_11689 + _11705) + vec2(0.5);
                                            vec4 _11716 = texelFetch(tex11, ivec2(int(_11708.x), int(_11708.y)), 0);
                                            vec2 _11720 = mix(vec2(1.0) - _11690, _11690, _11705);
                                            float _11815 = (0.25 + (0.0500000007450580596923828125 * _19770)) + _11634;
                                            float _11817 = abs(_11716.w - _19770);
                                            if (_11817 < (2.0 * _11815))
                                            {
                                                _11810 = clamp(2.0 - (_11817 / _11815), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11810 = 0.0;
                                            }
                                            float _11726 = (_11720.x * _11720.y) * _11810;
                                            _11627++;
                                            _11629 += (_11716.xyz * _11726);
                                            _11628 += _11726;
                                            continue;
                                        }
                                        if (_11628 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11746 = _11626;
                                            vec3 _11749 = mix(_11629 / vec3(_11628), _11746.xyz, vec3(_11793));
                                            vec4 _20386 = _11746;
                                            _20386.x = _11749.x;
                                            _20386.y = _11749.y;
                                            _20386.z = _11749.z;
                                            _11626 = _20386;
                                        }
                                    }
                                    _11620 = true;
                                    _11621 = _11625 + (_11626.xyz * _11624);
                                    break;
                                } while(false);
                                _11324++;
                                _11323 += _11621;
                                continue;
                            }
                            _11323 *= vec3(0.25);
                        }
                        else
                        {
                            _11413 = false;
                            vec3 _11414;
                            do
                            {
                                float _11427 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19770, 0.0500000007450580596923828125)));
                                vec2 _11430 = _19769 / SceneWater_1.gWaterSsr.target.xy;
                                int _11415 = 0;
                                float _11416 = clamp(log2(max(_11339, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11417 = 1.0;
                                vec3 _11418 = vec3(0.0);
                                vec2 _11432 = _19769 - vec2(0.5);
                                float _11569;
                                for (;;)
                                {
                                    if (!(_11415 < 8))
                                    {
                                        break;
                                    }
                                    if (_11416 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11446 = _11416;
                                    vec4 _11447 = textureLod(tex11, _11430, _11446);
                                    float _11574 = (0.25 + (0.0500000007450580596923828125 * _19770)) + (exp2(_11446) * _11427);
                                    float _11576 = abs(_11447.w - _19770);
                                    if (_11576 < (2.0 * _11574))
                                    {
                                        _11569 = clamp(2.0 - (_11576 / _11574), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11569 = 0.0;
                                    }
                                    float _11454 = _11417;
                                    float _11455 = _11569 * _11454;
                                    vec3 _11459 = _11418 + (_11447.xyz * _11455);
                                    float _11461 = _11454 - _11455;
                                    if (_11461 <= 0.001000000047497451305389404296875)
                                    {
                                        _11413 = true;
                                        _11414 = _11459;
                                        break;
                                    }
                                    _11415++;
                                    _11416 -= 1.0;
                                    _11417 = _11461;
                                    _11418 = _11459;
                                    continue;
                                }
                                if (_11413)
                                {
                                    break;
                                }
                                vec4 _11476 = textureLod(tex11, _11430, 0.0);
                                vec4 _11419 = _11476;
                                float _11591 = (0.25 + (0.0500000007450580596923828125 * _19770)) + _11427;
                                float _11593 = abs(_11476.w - _19770);
                                float _11586;
                                if (_11593 < (2.0 * _11591))
                                {
                                    _11586 = clamp(2.0 - (_11593 / _11591), 0.0, 1.0);
                                }
                                else
                                {
                                    _11586 = 0.0;
                                }
                                if (_11586 < 1.0)
                                {
                                    vec2 _11482 = floor(_11432);
                                    vec2 _11483 = _11432 - _11482;
                                    int _11420 = 0;
                                    vec3 _11422 = vec3(0.0);
                                    float _11421 = 0.0;
                                    float _11603;
                                    for (;;)
                                    {
                                        if (!(_11420 < 4))
                                        {
                                            break;
                                        }
                                        int _11492 = _11420;
                                        vec2 _11498 = vec2(float(_11492 & 1), float(_11492 >> 1));
                                        vec2 _11501 = (_11482 + _11498) + vec2(0.5);
                                        vec4 _11509 = texelFetch(tex11, ivec2(int(_11501.x), int(_11501.y)), 0);
                                        vec2 _11513 = mix(vec2(1.0) - _11483, _11483, _11498);
                                        float _11608 = (0.25 + (0.0500000007450580596923828125 * _19770)) + _11427;
                                        float _11610 = abs(_11509.w - _19770);
                                        if (_11610 < (2.0 * _11608))
                                        {
                                            _11603 = clamp(2.0 - (_11610 / _11608), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11603 = 0.0;
                                        }
                                        float _11519 = (_11513.x * _11513.y) * _11603;
                                        _11420++;
                                        _11422 += (_11509.xyz * _11519);
                                        _11421 += _11519;
                                        continue;
                                    }
                                    if (_11421 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11539 = _11419;
                                        vec3 _11542 = mix(_11422 / vec3(_11421), _11539.xyz, vec3(_11586));
                                        vec4 _20380 = _11539;
                                        _20380.x = _11542.x;
                                        _20380.y = _11542.y;
                                        _20380.z = _11542.z;
                                        _11419 = _20380;
                                    }
                                }
                                _11413 = true;
                                _11414 = _11418 + (_11419.xyz * _11417);
                                break;
                            } while(false);
                            _11323 = _11414;
                        }
                        _11322 = vec4(_11323, _19772);
                        break;
                    } while(false);
                    vec3 _11846;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11846 = _11322.xyz * _11322.w;
                            break;
                        }
                        _11846 = mix(_9177, _11322.xyz, vec3(_11322.w));
                        break;
                    } while(false);
                    float _9340 = 1.0 - clamp(dot(_9230, _9201), 0.0, 1.0);
                    float _9341 = _9340 * _9340;
                    float _9179;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9179 = 1.0;
                    }
                    else
                    {
                        _9179 = _5446.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9341) * _9341) * _9340), SceneWater_1.gWaterParams.y);
                    }
                    _5448 = max(_11846 - vec3(1.0), vec3(0.0)) * _9179;
                    vec3 _11902 = clamp(_11846, vec3(0.0), vec3(1.0));
                    vec3 _11870 = _11902 * 12.9200000762939453125;
                    vec3 _11874 = (pow(_11902, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11864;
                    if (_11902.x <= 0.003130800090730190277099609375)
                    {
                        _11864 = _11870.x;
                    }
                    else
                    {
                        _11864 = _11874.x;
                    }
                    float _11865;
                    if (_11902.y <= 0.003130800090730190277099609375)
                    {
                        _11865 = _11870.y;
                    }
                    else
                    {
                        _11865 = _11874.y;
                    }
                    float _11866;
                    if (_11902.z <= 0.003130800090730190277099609375)
                    {
                        _11866 = _11870.z;
                    }
                    else
                    {
                        _11866 = _11874.z;
                    }
                    _5446 = vec4(vec3(_11864, _11865, _11866), _9179);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6225 == 3)
                {
                    vec3 _11903;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11903 = vNormal.xyz;
                    }
                    else
                    {
                        _11903 = _5461;
                    }
                    if (dot(_11903, vView.xyz) > 0.0)
                    {
                        _11903 = -_11903;
                    }
                    vec3 _12107 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12143 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12147 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12151 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12152 = cross(_12147, _12151);
                    vec3 _12161 = vec3(dot(_12107, _12152), dot(_12107, cross(_12151, _12143)), dot(_12107, cross(_12143, _12147))) / vec3(dot(_12143, _12152));
                    vec3 _11928 = -vView.xyz;
                    vec3 _12252 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12256 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12260 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12261 = cross(_12256, _12260);
                    vec3 _11930 = normalize(vec3(dot(_11928, _12261), dot(_11928, cross(_12260, _12252)), dot(_11928, cross(_12252, _12256))) / vec3(dot(_12252, _12261)));
                    vec3 _12361 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12365 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12369 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12370 = cross(_12365, _12369);
                    vec3 _11933 = normalize(vec3(dot(_11903, _12370), dot(_11903, cross(_12369, _12361)), dot(_11903, cross(_12361, _12365))) / vec3(dot(_12361, _12370)));
                    vec3 _11938 = normalize(vec3(_11933.xy * 0.00999999977648258209228515625, _11933.z));
                    vec3 _11904;
                    if (abs(_11938.z) < 0.89999997615814208984375)
                    {
                        _11904 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11904 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11947 = normalize(cross(_11904, _11938));
                    vec2 _11951 = _6212 * SceneWater_1.gWaterParams.x;
                    vec3 _11959 = normalize((_11938 + (_11947 * _11951.x)) + (cross(_11938, _11947) * _11951.y));
                    vec3 _11961 = reflect(-_11930, _11959);
                    float _11962 = dot(_11961, _11938);
                    vec3 _11905;
                    if (_11962 < 0.0)
                    {
                        _11905 = normalize(_11961 - (_11938 * (2.0 * _11962)));
                    }
                    else
                    {
                        _11905 = _11961;
                    }
                    float _12469 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12490 = vec4(_12161, 1.0);
                    vec3 _12498 = vec3(dot(_12490, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12490, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12490, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12537 = _12498 + (vec3(dot(_11938, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11938, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11938, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12498.z))));
                    vec3 _11986 = normalize(vec3(dot(_11905, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11905, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11905, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12575 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19511;
                    float _19512;
                    float _19513;
                    float _19514;
                    float _19515;
                    do
                    {
                        vec2 _19547 = vec2(0.0);
                        float _19548 = 0.0;
                        float _19549 = 0.0;
                        float _19550 = 0.0;
                        float _19551 = 0.0;
                        bool _12597;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12597 = true;
                        }
                        else
                        {
                            _12597 = _12469 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12597)
                        {
                            _12597 = true;
                        }
                        else
                        {
                            _12597 = _12537.z <= 0.0500000007450580596923828125;
                        }
                        if (_12597)
                        {
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            _19514 = _19550;
                            _19515 = _19551;
                            break;
                        }
                        float _12652 = _11986.z;
                        float _12598;
                        if (_12652 < 0.0)
                        {
                            _12598 = min(SceneWater_1.gWaterSsr.params.z, (_12537.z - 0.0500000007450580596923828125) / (-_12652));
                        }
                        else
                        {
                            _12598 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12598 <= 0.0)
                        {
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            _19514 = _19550;
                            _19515 = _19551;
                            break;
                        }
                        vec3 _12669 = _12537 + (_11986 * _12598);
                        float _12958 = _12537.z;
                        vec3 _12979 = vec3((((vec2(((_12537.x * SceneWater_1.gWaterSsr.projection.x) / _12958) + SceneWater_1.gWaterSsr.projection.z, -(((_12537.y * SceneWater_1.gWaterSsr.projection.y) / _12958) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12958);
                        float _12986 = _12669.z;
                        vec3 _13007 = vec3((((vec2(((_12669.x * SceneWater_1.gWaterSsr.projection.x) / _12986) + SceneWater_1.gWaterSsr.projection.z, -(((_12669.y * SceneWater_1.gWaterSsr.projection.y) / _12986) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12986);
                        vec2 _12679 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12681 = _12979.xy;
                        vec2 _12682 = _13007.xy - _12681;
                        float _12683 = length(_12682);
                        float _13011 = _12682.x;
                        float _13008;
                        if (_13011 > 0.0)
                        {
                            _13008 = min(1.0, (_12679.x - _12979.x) / _13011);
                        }
                        else
                        {
                            if (_13011 < 0.0)
                            {
                                _13008 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _12979.x) / _13011);
                            }
                            else
                            {
                                _13008 = 1.0;
                            }
                        }
                        float _13030 = _12682.y;
                        if (_13030 > 0.0)
                        {
                            _13008 = min(_13008, (_12679.y - _12979.y) / _13030);
                        }
                        else
                        {
                            if (_13030 < 0.0)
                            {
                                _13008 = min(_13008, (SceneWater_1.gWaterSsr.viewport.y - _12979.y) / _13030);
                            }
                        }
                        float _13051 = max(_13008, 0.0);
                        if ((_12683 * _13051) < 1.5)
                        {
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            _19514 = _19550;
                            _19515 = _19551;
                            break;
                        }
                        int _12692 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12601 = -1.0;
                        _12597 = true;
                        bool _12599 = false;
                        float _12602 = _12537.z;
                        float _12603 = 0.0;
                        bool _12600 = true;
                        float _12604 = 0.0;
                        int _12605 = 0;
                        int _12606 = 0;
                        float _12694 = _12979.z;
                        float _12699 = float(_12692);
                        float _12703 = _13007.z - _12694;
                        float _12607;
                        float _12608;
                        bool _12609;
                        bool _12610;
                        bool _12611;
                        bool _12612;
                        bool _12613;
                        bool _12614;
                        bool _12615;
                        bool _12619;
                        float _12620;
                        float _12621;
                        for (;;)
                        {
                            if (!(_12605 < 128))
                            {
                                _12607 = -1.0;
                                break;
                            }
                            if (_12606 >= _12692)
                            {
                                _12607 = -1.0;
                                break;
                            }
                            float _12722 = (((float(_12606) + 1.0) - _12575) / _12699) * _13051;
                            float _12724 = 1.0 / mix(_12694, _13007.z, _12722);
                            float _12727 = (_12601 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12597)
                            {
                                _12609 = !_12599;
                            }
                            else
                            {
                                _12609 = false;
                            }
                            if (_12609)
                            {
                                _12610 = _12601 > 0.0;
                            }
                            else
                            {
                                _12610 = false;
                            }
                            if (_12610)
                            {
                                _12611 = _12602 < _12727;
                            }
                            else
                            {
                                _12611 = false;
                            }
                            if (_12611)
                            {
                                _12612 = _12727 < _12724;
                            }
                            else
                            {
                                _12612 = false;
                            }
                            if (_12612)
                            {
                                float _12757 = ((1.0 / _12727) - _12694) / _12703;
                                if (_12757 > _12603)
                                {
                                    _12613 = _12757 < _12722;
                                }
                                else
                                {
                                    _12613 = false;
                                }
                                if (_12613)
                                {
                                    _12607 = _12757;
                                    _12608 = _12727;
                                }
                                else
                                {
                                    _12607 = _12722;
                                    _12608 = _12724;
                                }
                            }
                            else
                            {
                                _12613 = _12612;
                                _12607 = _12722;
                                _12608 = _12724;
                            }
                            if (!_12613)
                            {
                                _12606++;
                            }
                            if ((_12607 * _12683) >= 1.5)
                            {
                                float _12779 = _12607;
                                vec2 _12781 = mix(_12681, _13007.xy, vec2(_12779));
                                vec4 _13061 = texelFetch(tex11, ivec2(int(_12781.x), int(_12781.y)), 0);
                                float _13063 = _13061.w;
                                float _12784 = _12608 - _13063;
                                if (_12784 > 0.0)
                                {
                                    _12614 = _12597;
                                }
                                else
                                {
                                    _12614 = false;
                                }
                                if (_12614)
                                {
                                    _12615 = _12784 < (SceneWater_1.gWaterSsr.params.y + abs(_12608 - _12602));
                                }
                                else
                                {
                                    _12615 = false;
                                }
                                if (_12615)
                                {
                                    float _12616 = _12603;
                                    float _12617 = _12607;
                                    int _12618 = 0;
                                    for (;;)
                                    {
                                        if (!(_12618 < 5))
                                        {
                                            break;
                                        }
                                        float _12815 = (_12616 + _12617) * 0.5;
                                        vec2 _12819 = mix(_12681, _13007.xy, vec2(_12815));
                                        if ((1.0 / mix(_12694, _13007.z, _12815)) > texelFetch(tex11, ivec2(int(_12819.x), int(_12819.y)), 0).w)
                                        {
                                            _12620 = _12616;
                                            _12621 = _12815;
                                        }
                                        else
                                        {
                                            _12620 = _12815;
                                            _12621 = _12617;
                                        }
                                        _12616 = _12620;
                                        _12617 = _12621;
                                        _12618++;
                                        continue;
                                    }
                                    float _12837 = 1.0 / mix(_12694, _13007.z, _12616);
                                    float _12840 = 1.0 / mix(_12694, _13007.z, _12617);
                                    vec2 _12845 = mix(_12681, _13007.xy, vec2(_12617));
                                    if ((_12840 - texelFetch(tex11, ivec2(int(_12845.x), int(_12845.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12840 - _12837)))
                                    {
                                        vec2 _13091 = mix(_12681, _13007.xy, vec2(_12616)) - vec2(0.5);
                                        vec2 _13092 = floor(_13091);
                                        vec2 _13093 = _13091 - _13092;
                                        vec2 _13095 = _13092 + vec2(0.5);
                                        vec2 _13097 = _13092 + vec2(1.5, 0.5);
                                        float _13099 = _13093.x;
                                        vec2 _13101 = _13092 + vec2(0.5, 1.5);
                                        vec2 _13103 = _13092 + vec2(1.5);
                                        float _12855 = _12837 - mix(mix(texelFetch(tex11, ivec2(int(_13095.x), int(_13095.y)), 0).w, texelFetch(tex11, ivec2(int(_13097.x), int(_13097.y)), 0).w, _13099), mix(texelFetch(tex11, ivec2(int(_13101.x), int(_13101.y)), 0).w, texelFetch(tex11, ivec2(int(_13103.x), int(_13103.y)), 0).w, _13099), _13093.y);
                                        vec2 _13159 = mix(_12681, _13007.xy, vec2(_12617)) - vec2(0.5);
                                        vec2 _13160 = floor(_13159);
                                        vec2 _13161 = _13159 - _13160;
                                        vec2 _13163 = _13160 + vec2(0.5);
                                        vec2 _13165 = _13160 + vec2(1.5, 0.5);
                                        float _13167 = _13161.x;
                                        vec2 _13169 = _13160 + vec2(0.5, 1.5);
                                        vec2 _13171 = _13160 + vec2(1.5);
                                        float _12860 = _12840 - mix(mix(texelFetch(tex11, ivec2(int(_13163.x), int(_13163.y)), 0).w, texelFetch(tex11, ivec2(int(_13165.x), int(_13165.y)), 0).w, _13167), mix(texelFetch(tex11, ivec2(int(_13169.x), int(_13169.y)), 0).w, texelFetch(tex11, ivec2(int(_13171.x), int(_13171.y)), 0).w, _13167), _13161.y);
                                        if (_12860 > _12855)
                                        {
                                            _12601 = max(_12616 + ((_12617 - _12616) * clamp((-_12855) / (_12860 - _12855), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12601 = _12617;
                                        }
                                        _12607 = _12601;
                                        break;
                                    }
                                }
                                bool _12880 = _12784 <= 0.0;
                                if (_12600)
                                {
                                    _12619 = _12880;
                                }
                                else
                                {
                                    _12619 = false;
                                }
                                _12600 = _12619;
                                _12601 = _13063;
                                _12597 = _12880;
                            }
                            if (_12600)
                            {
                                _12604 = _12607;
                            }
                            _12599 = _12613;
                            _12602 = _12608;
                            _12603 = _12607;
                            _12605++;
                            continue;
                        }
                        if (_12607 < 0.0)
                        {
                            float _13230 = _12537.z;
                            float _13231 = _12669.z - _13230;
                            float _13224;
                            if (abs(_13231) > 9.9999997473787516355514526367188e-05)
                            {
                                _13224 = clamp(((1.0 / mix(_12694, _13007.z, _12604)) - _13230) / _13231, 0.0, 1.0);
                            }
                            else
                            {
                                _13224 = _12604;
                            }
                            float _13241 = _13224 * _12598;
                            _19551 = _13241;
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            _19514 = _19550;
                            _19515 = _13241;
                            break;
                        }
                        vec2 _19576 = mix(_12681, _13007.xy, vec2(_12607));
                        float _19577 = 1.0 / mix(_12694, _13007.z, _12607);
                        float _13248 = _12537.z;
                        float _13249 = _12669.z - _13248;
                        float _13242;
                        if (abs(_13249) > 9.9999997473787516355514526367188e-05)
                        {
                            _13242 = clamp(((1.0 / mix(_12694, _13007.z, _12607)) - _13248) / _13249, 0.0, 1.0);
                        }
                        else
                        {
                            _13242 = _12607;
                        }
                        float _13259 = _13242 * _12598;
                        float _19578 = _13259;
                        float _19580 = _13259;
                        vec2 _12926 = min(_19576 - SceneWater_1.gWaterSsr.viewport.xy, _12679 - _19576) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12608 = clamp(min(_12926.x, _12926.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12608 = 1.0;
                        }
                        _19511 = _19576;
                        _19512 = _19577;
                        _19513 = _19578;
                        _19514 = ((_12608 * clamp((_12652 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19578 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12469));
                        _19515 = _19580;
                        break;
                    } while(false);
                    vec3 _19477;
                    bool _19478;
                    do
                    {
                        vec3 _19490 = _11905;
                        bool _19491 = false;
                        if (_19513 > 0.0)
                        {
                            vec3 _13273 = (_12161 + (_11905 * _19513)) - SceneWater_1.gWaterProbe.xyz;
                            float _13274 = length(_13273);
                            if (_13274 > 0.5)
                            {
                                vec3 _13278 = _13273 / vec3(_13274);
                                _19490 = _13278;
                                _19477 = _13278;
                                _19478 = _19491;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13306;
                            do
                            {
                                vec3 _13307 = _12161;
                                int _13316 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13316 == 1)
                                {
                                    vec3 _13326 = _13307;
                                    vec2 _13332 = abs(_13326.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13337 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13332.x, _13332.y));
                                    if (_13337 <= 0.0)
                                    {
                                        _13306 = _11905;
                                        break;
                                    }
                                    vec3 _13342 = _13307;
                                    _13342.z = clamp(_13342.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13307 = _13342;
                                    float _13308;
                                    if (abs(_11905.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13308 = _11905.x;
                                    }
                                    else
                                    {
                                        _13308 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13309;
                                    if (abs(_11905.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13309 = _11905.y;
                                    }
                                    else
                                    {
                                        _13309 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13310;
                                    if (abs(_11905.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13310 = _11905.z;
                                    }
                                    else
                                    {
                                        _13310 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13367 = _13308;
                                    vec3 _13370 = vec3(_13367, _13309, _13310);
                                    vec3 _13377 = max((SceneWater_1.gWaterBoxMax.xyz - _13307) / _13370, (SceneWater_1.gWaterBoxMin.xyz - _13307) / _13370);
                                    float _13382 = min(_13377.x, min(_13377.y, _13377.z));
                                    if (_13382 <= 0.0)
                                    {
                                        _13306 = _11905;
                                        break;
                                    }
                                    vec3 _13390 = normalize((_13307 + (_11905 * _13382)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11905.z > 0.0)
                                    {
                                        _13308 = _13337 * clamp((_13390.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13308 = _13337;
                                    }
                                    _13306 = normalize(mix(_11905, _13390, vec3(_13308)));
                                    break;
                                }
                                if (_13316 == 2)
                                {
                                    vec3 _13414;
                                    do
                                    {
                                        vec3 _13418 = _13307 - SceneWater_1.gWaterProbe.xyz;
                                        float _13419 = dot(_13418, _11905);
                                        float _13422 = dot(_13418, _13418) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13422 >= 0.0)
                                        {
                                            _13414 = _11905;
                                            break;
                                        }
                                        _13414 = normalize(_13418 + (_11905 * ((-_13419) + sqrt(max((_13419 * _13419) - _13422, 0.0)))));
                                        break;
                                    } while(false);
                                    _13306 = _13414;
                                    break;
                                }
                                _13306 = _11905;
                                break;
                            } while(false);
                            _19490 = _13306;
                            _19477 = _13306;
                            _19478 = _19491;
                            break;
                        }
                        _13437 = false;
                        vec3 _13263;
                        bool _13438;
                        do
                        {
                            _13263 = _11905;
                            float _13588 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13452 = _12161 - SceneWater_1.gWaterProbe.xyz;
                            float _13454 = max(length(_13452), 0.5);
                            float _13439;
                            if (length(_13452) > 0.5)
                            {
                                _13439 = length(_13452) - textureLod(tex10, vec3(_13452.xzy), 0.0).w;
                            }
                            else
                            {
                                _13439 = -1.0;
                            }
                            float _13440;
                            if (_19515 > 0.0)
                            {
                                vec3 _13466 = _13452 + (_11905 * _19515);
                                vec3 _13619 = vec3(_13466.xzy);
                                vec3 _13621;
                                do
                                {
                                    vec3 _13625 = abs(_13619);
                                    float _13626 = _13625.x;
                                    float _13627 = _13625.y;
                                    float _13630 = max(_13626, max(_13627, _13625.z));
                                    vec3 _13632 = _13619 / vec3(_13630);
                                    vec3 _13647 = (((min(floor(((_13632 * 0.5) + vec3(0.5)) * _13588), vec3(_13588 - 1.0)) + vec3(0.5)) / vec3(_13588)) * 2.0) - vec3(1.0);
                                    if (_13626 >= _13630)
                                    {
                                        _13621 = vec3(_13632.x, _13647.yz);
                                        break;
                                    }
                                    if (_13627 >= _13630)
                                    {
                                        _13621 = vec3(_13647.x, _13632.y, _13647.z);
                                        break;
                                    }
                                    _13621 = vec3(_13647.xy, _13632.z);
                                    break;
                                } while(false);
                                _13439 = _19515;
                                _13440 = length(_13466) - textureLod(tex10, _13621, 0.0).w;
                            }
                            else
                            {
                                float _13463 = _13439;
                                _13439 = 0.0;
                                _13440 = _13463;
                            }
                            int _13441 = 1;
                            bool _13442;
                            float _13447;
                            vec3 _13685;
                            vec3 _13749;
                            for (;;)
                            {
                                bool _13471_ladder_break = false;
                                do
                                {
                                    if (!(_13441 <= 12))
                                    {
                                        _13471_ladder_break = true;
                                        break;
                                    }
                                    float _13480 = float(_13441) * 0.07916666567325592041015625;
                                    float _13483 = (_13454 * _13480) / (1.0 - _13480);
                                    if (_13483 <= _13439)
                                    {
                                        break;
                                    }
                                    vec3 _13489 = _13452 + (_11905 * _13483);
                                    vec3 _13683 = vec3(_13489.xzy);
                                    do
                                    {
                                        vec3 _13689 = abs(_13683);
                                        float _13690 = _13689.x;
                                        float _13691 = _13689.y;
                                        float _13694 = max(_13690, max(_13691, _13689.z));
                                        vec3 _13696 = _13683 / vec3(_13694);
                                        vec3 _13711 = (((min(floor(((_13696 * 0.5) + vec3(0.5)) * _13588), vec3(_13588 - 1.0)) + vec3(0.5)) / vec3(_13588)) * 2.0) - vec3(1.0);
                                        if (_13690 >= _13694)
                                        {
                                            _13685 = vec3(_13696.x, _13711.yz);
                                            break;
                                        }
                                        if (_13691 >= _13694)
                                        {
                                            _13685 = vec3(_13711.x, _13696.y, _13711.z);
                                            break;
                                        }
                                        _13685 = vec3(_13711.xy, _13696.z);
                                        break;
                                    } while(false);
                                    float _13677 = length(_13489) - textureLod(tex10, _13685, 0.0).w;
                                    if (_13677 >= 0.0)
                                    {
                                        _13442 = _13440 < 0.0;
                                    }
                                    else
                                    {
                                        _13442 = false;
                                    }
                                    if (_13442)
                                    {
                                        float _13443 = _13439;
                                        float _13444 = _13483;
                                        float _13445 = _13677;
                                        int _13446 = 0;
                                        for (;;)
                                        {
                                            if (!(_13446 < 5))
                                            {
                                                break;
                                            }
                                            float _13509 = _13444;
                                            float _13511 = (_13443 + _13509) * 0.5;
                                            vec3 _13513 = _13452 + (_11905 * _13511);
                                            vec3 _13747 = vec3(_13513.xzy);
                                            do
                                            {
                                                vec3 _13753 = abs(_13747);
                                                float _13754 = _13753.x;
                                                float _13755 = _13753.y;
                                                float _13758 = max(_13754, max(_13755, _13753.z));
                                                vec3 _13760 = _13747 / vec3(_13758);
                                                vec3 _13775 = (((min(floor(((_13760 * 0.5) + vec3(0.5)) * _13588), vec3(_13588 - 1.0)) + vec3(0.5)) / vec3(_13588)) * 2.0) - vec3(1.0);
                                                if (_13754 >= _13758)
                                                {
                                                    _13749 = vec3(_13760.x, _13775.yz);
                                                    break;
                                                }
                                                if (_13755 >= _13758)
                                                {
                                                    _13749 = vec3(_13775.x, _13760.y, _13775.z);
                                                    break;
                                                }
                                                _13749 = vec3(_13775.xy, _13760.z);
                                                break;
                                            } while(false);
                                            float _13741 = length(_13513) - textureLod(tex10, _13749, 0.0).w;
                                            if (_13741 >= 0.0)
                                            {
                                                _13444 = _13511;
                                                _13445 = _13741;
                                            }
                                            else
                                            {
                                                _13443 = _13511;
                                            }
                                            _13446++;
                                            continue;
                                        }
                                        vec3 _13527 = _13452 + (_11905 * _13444);
                                        if (_13445 <= ((0.5 + ((length(_13527) * 12.0) / _13588)) + (_13444 - _13443)))
                                        {
                                            vec3 _13542 = _13452 + (_11905 * _13443);
                                            float _13804 = length(_13542) - textureLod(tex10, vec3(_13542.xzy), 0.0).w;
                                            float _13819 = length(_13527) - textureLod(tex10, vec3(_13527.xzy), 0.0).w;
                                            if (_13819 > _13804)
                                            {
                                                _13447 = max(_13443 + ((_13444 - _13443) * clamp((-_13804) / (_13819 - _13804), -1.0, 2.0)), 0.5 * _13444);
                                            }
                                            else
                                            {
                                                _13447 = _13444;
                                            }
                                            _13263 = _13452 + (_11905 * _13447);
                                            _13437 = true;
                                            _13438 = true;
                                            _13471_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13439 = _13483;
                                    _13440 = _13677;
                                    break;
                                } while(false);
                                if (_13471_ladder_break)
                                {
                                    break;
                                }
                                _13441++;
                                continue;
                            }
                            if (_13437)
                            {
                                break;
                            }
                            _13437 = true;
                            _13438 = false;
                            break;
                        } while(false);
                        if (_13438)
                        {
                            vec3 _13293 = normalize(_13263);
                            _19490 = _13293;
                            _19477 = _13293;
                            _19478 = _19491;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19491 = true;
                            vec3 _13827;
                            do
                            {
                                vec3 _13831 = _12161 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13832 = dot(_13831, _11905);
                                float _13835 = dot(_13831, _13831) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13835 >= 0.0)
                                {
                                    _13827 = _11905;
                                    break;
                                }
                                _13827 = normalize(_13831 + (_11905 * ((-_13832) + sqrt(max((_13832 * _13832) - _13835, 0.0)))));
                                break;
                            } while(false);
                            _19490 = _13827;
                        }
                        _19477 = _19490;
                        _19478 = _19491;
                        break;
                    } while(false);
                    vec3 _13855 = vec3(_19477.xzy);
                    float _13870 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13872;
                    do
                    {
                        if (_19478)
                        {
                            _13872 = textureLod(tex14, _13855, _13870);
                            break;
                        }
                        _13872 = textureLod(tex10, _13855, _13870);
                        break;
                    } while(false);
                    vec3 _11906;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13892 = vec2(max(_12469, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19450 = _11905;
                        vec3 _19451 = _11938;
                        vec2 _19454 = _13892 * _13892;
                        vec3 _13899 = _11938 - (_11905 * dot(_11938, _11905));
                        float _13900 = length(_13899);
                        vec3 _13887;
                        if (_13900 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11905.z) < 0.89999997615814208984375)
                            {
                                _13887 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13887 = vec3(1.0, 0.0, 0.0);
                            }
                            _13887 = normalize(cross(cross(_11905, _13887), _11905));
                        }
                        else
                        {
                            _13887 = _13899 / vec3(_13900);
                        }
                        vec3 _13921 = cross(_11905, _13887);
                        int _11907 = 0;
                        _11906 = _13872.xyz;
                        vec3 _13931;
                        bool _13932;
                        vec3 _13933;
                        for (;;)
                        {
                            if (!(_11907 < 32))
                            {
                                break;
                            }
                            if (_11907 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13938 = SceneWater_1.gWaterLights.data[_11907].xyz - _12161;
                                float _13939 = length(_13938);
                                if (_13939 < 0.00999999977648258209228515625)
                                {
                                    _13931 = vec3(0.0);
                                    break;
                                }
                                vec3 _13944 = _13938 / vec3(_13939);
                                float _13946 = dot(_13944, _19450);
                                float _13950 = clamp(dot(_13944, _19451) * 20.0, 0.0, 1.0);
                                if (_13946 < 0.001000000047497451305389404296875)
                                {
                                    _13932 = true;
                                }
                                else
                                {
                                    _13932 = _13950 <= 0.0;
                                }
                                if (_13932)
                                {
                                    _13931 = vec3(0.0);
                                    break;
                                }
                                float _13962 = atan(SceneWater_1.gWaterLights.data[_11907].w / max(_13939, 5.0));
                                float _13963 = _13962 * _13962;
                                vec2 _13966 = _19454 + vec2(_13963);
                                vec2 _13973 = vec2(dot(_13944, _13921), dot(_13944, _13887)) / vec2(_13946);
                                float _13974 = _13973.x;
                                float _13976 = _13966.x;
                                float _13979 = _13973.y;
                                float _13981 = _13966.y;
                                float _13983 = (1.0 + ((_13974 * _13974) / _13976)) + ((_13979 * _13979) / _13981);
                                vec3 _13994 = SceneWater_1.gWaterLightColors.data[_11907].xyz * ((_13963 * _13950) / (((((sqrt(_13976 * _13981) * _13983) * _13983) * _13946) * _13946) * _13946));
                                if (max(_13994.x, max(_13994.y, _13994.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13931 = vec3(0.0);
                                    break;
                                }
                                vec3 _14003 = SceneWater_1.gWaterLights.data[_11907].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14004 = length(_14003);
                                if (_14004 > 0.00999999977648258209228515625)
                                {
                                    _13933 = _13994 * clamp(((textureLod(tex10, vec3((_14003 / vec3(_14004)).xzy), 0.0).w - _14004) / max(SceneWater_1.gWaterLightColors.data[_11907].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13933 = _13994;
                                }
                                _13931 = _13933;
                                break;
                            } while(false);
                            _11907++;
                            _11906 += _13931;
                            continue;
                        }
                    }
                    else
                    {
                        _11906 = _13872.xyz;
                    }
                    vec4 _14051;
                    do
                    {
                        if (_19514 <= 0.0)
                        {
                            _14051 = vec4(0.0);
                            break;
                        }
                        float _14068 = ((_12469 * SceneWater_1.gWaterSsr.fade.y) * _19513) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19512, 0.0500000007450580596923828125)));
                        vec3 _14052;
                        if (false)
                        {
                            float _14084 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14093 = clamp(log2(max(max(_14068, _14068 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14053 = 0;
                            _14052 = vec3(0.0);
                            vec3 _14350;
                            float _14505;
                            float _14522;
                            float _14539;
                            for (;;)
                            {
                                if (!(_14053 < 4))
                                {
                                    break;
                                }
                                vec2 _14114 = vec2(_19511.x, clamp(_19511.y + ((((float(_14053) + _12575) * 0.5) - 1.0) * _14068), SceneWater_1.gWaterSsr.viewport.y, _14084));
                                _14349 = false;
                                do
                                {
                                    float _14363 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19512, 0.0500000007450580596923828125)));
                                    vec2 _14366 = _14114 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14351 = 0;
                                    float _14352 = _14093;
                                    float _14353 = 1.0;
                                    vec3 _14354 = vec3(0.0);
                                    vec2 _14368 = _14114 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14351 < 8))
                                        {
                                            break;
                                        }
                                        if (_14352 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14382 = _14352;
                                        vec4 _14383 = textureLod(tex11, _14366, _14382);
                                        float _14510 = (0.25 + (0.0500000007450580596923828125 * _19512)) + (exp2(_14382) * _14363);
                                        float _14512 = abs(_14383.w - _19512);
                                        if (_14512 < (2.0 * _14510))
                                        {
                                            _14505 = clamp(2.0 - (_14512 / _14510), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14505 = 0.0;
                                        }
                                        float _14390 = _14353;
                                        float _14391 = _14505 * _14390;
                                        vec3 _14395 = _14354 + (_14383.xyz * _14391);
                                        float _14397 = _14390 - _14391;
                                        if (_14397 <= 0.001000000047497451305389404296875)
                                        {
                                            _14349 = true;
                                            _14350 = _14395;
                                            break;
                                        }
                                        _14351++;
                                        _14352 -= 1.0;
                                        _14353 = _14397;
                                        _14354 = _14395;
                                        continue;
                                    }
                                    if (_14349)
                                    {
                                        break;
                                    }
                                    vec4 _14412 = textureLod(tex11, _14366, 0.0);
                                    vec4 _14355 = _14412;
                                    float _14527 = (0.25 + (0.0500000007450580596923828125 * _19512)) + _14363;
                                    float _14529 = abs(_14412.w - _19512);
                                    if (_14529 < (2.0 * _14527))
                                    {
                                        _14522 = clamp(2.0 - (_14529 / _14527), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14522 = 0.0;
                                    }
                                    if (_14522 < 1.0)
                                    {
                                        vec2 _14418 = floor(_14368);
                                        vec2 _14419 = _14368 - _14418;
                                        int _14356 = 0;
                                        vec3 _14358 = vec3(0.0);
                                        float _14357 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14356 < 4))
                                            {
                                                break;
                                            }
                                            int _14428 = _14356;
                                            vec2 _14434 = vec2(float(_14428 & 1), float(_14428 >> 1));
                                            vec2 _14437 = (_14418 + _14434) + vec2(0.5);
                                            vec4 _14445 = texelFetch(tex11, ivec2(int(_14437.x), int(_14437.y)), 0);
                                            vec2 _14449 = mix(vec2(1.0) - _14419, _14419, _14434);
                                            float _14544 = (0.25 + (0.0500000007450580596923828125 * _19512)) + _14363;
                                            float _14546 = abs(_14445.w - _19512);
                                            if (_14546 < (2.0 * _14544))
                                            {
                                                _14539 = clamp(2.0 - (_14546 / _14544), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14539 = 0.0;
                                            }
                                            float _14455 = (_14449.x * _14449.y) * _14539;
                                            _14356++;
                                            _14358 += (_14445.xyz * _14455);
                                            _14357 += _14455;
                                            continue;
                                        }
                                        if (_14357 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14475 = _14355;
                                            vec3 _14478 = mix(_14358 / vec3(_14357), _14475.xyz, vec3(_14522));
                                            vec4 _20400 = _14475;
                                            _20400.x = _14478.x;
                                            _20400.y = _14478.y;
                                            _20400.z = _14478.z;
                                            _14355 = _20400;
                                        }
                                    }
                                    _14349 = true;
                                    _14350 = _14354 + (_14355.xyz * _14353);
                                    break;
                                } while(false);
                                _14053++;
                                _14052 += _14350;
                                continue;
                            }
                            _14052 *= vec3(0.25);
                        }
                        else
                        {
                            _14142 = false;
                            vec3 _14143;
                            do
                            {
                                float _14156 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19512, 0.0500000007450580596923828125)));
                                vec2 _14159 = _19511 / SceneWater_1.gWaterSsr.target.xy;
                                int _14144 = 0;
                                float _14145 = clamp(log2(max(_14068, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14146 = 1.0;
                                vec3 _14147 = vec3(0.0);
                                vec2 _14161 = _19511 - vec2(0.5);
                                float _14298;
                                for (;;)
                                {
                                    if (!(_14144 < 8))
                                    {
                                        break;
                                    }
                                    if (_14145 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14175 = _14145;
                                    vec4 _14176 = textureLod(tex11, _14159, _14175);
                                    float _14303 = (0.25 + (0.0500000007450580596923828125 * _19512)) + (exp2(_14175) * _14156);
                                    float _14305 = abs(_14176.w - _19512);
                                    if (_14305 < (2.0 * _14303))
                                    {
                                        _14298 = clamp(2.0 - (_14305 / _14303), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14298 = 0.0;
                                    }
                                    float _14183 = _14146;
                                    float _14184 = _14298 * _14183;
                                    vec3 _14188 = _14147 + (_14176.xyz * _14184);
                                    float _14190 = _14183 - _14184;
                                    if (_14190 <= 0.001000000047497451305389404296875)
                                    {
                                        _14142 = true;
                                        _14143 = _14188;
                                        break;
                                    }
                                    _14144++;
                                    _14145 -= 1.0;
                                    _14146 = _14190;
                                    _14147 = _14188;
                                    continue;
                                }
                                if (_14142)
                                {
                                    break;
                                }
                                vec4 _14205 = textureLod(tex11, _14159, 0.0);
                                vec4 _14148 = _14205;
                                float _14320 = (0.25 + (0.0500000007450580596923828125 * _19512)) + _14156;
                                float _14322 = abs(_14205.w - _19512);
                                float _14315;
                                if (_14322 < (2.0 * _14320))
                                {
                                    _14315 = clamp(2.0 - (_14322 / _14320), 0.0, 1.0);
                                }
                                else
                                {
                                    _14315 = 0.0;
                                }
                                if (_14315 < 1.0)
                                {
                                    vec2 _14211 = floor(_14161);
                                    vec2 _14212 = _14161 - _14211;
                                    int _14149 = 0;
                                    vec3 _14151 = vec3(0.0);
                                    float _14150 = 0.0;
                                    float _14332;
                                    for (;;)
                                    {
                                        if (!(_14149 < 4))
                                        {
                                            break;
                                        }
                                        int _14221 = _14149;
                                        vec2 _14227 = vec2(float(_14221 & 1), float(_14221 >> 1));
                                        vec2 _14230 = (_14211 + _14227) + vec2(0.5);
                                        vec4 _14238 = texelFetch(tex11, ivec2(int(_14230.x), int(_14230.y)), 0);
                                        vec2 _14242 = mix(vec2(1.0) - _14212, _14212, _14227);
                                        float _14337 = (0.25 + (0.0500000007450580596923828125 * _19512)) + _14156;
                                        float _14339 = abs(_14238.w - _19512);
                                        if (_14339 < (2.0 * _14337))
                                        {
                                            _14332 = clamp(2.0 - (_14339 / _14337), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14332 = 0.0;
                                        }
                                        float _14248 = (_14242.x * _14242.y) * _14332;
                                        _14149++;
                                        _14151 += (_14238.xyz * _14248);
                                        _14150 += _14248;
                                        continue;
                                    }
                                    if (_14150 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14268 = _14148;
                                        vec3 _14271 = mix(_14151 / vec3(_14150), _14268.xyz, vec3(_14315));
                                        vec4 _20394 = _14268;
                                        _20394.x = _14271.x;
                                        _20394.y = _14271.y;
                                        _20394.z = _14271.z;
                                        _14148 = _20394;
                                    }
                                }
                                _14142 = true;
                                _14143 = _14147 + (_14148.xyz * _14146);
                                break;
                            } while(false);
                            _14052 = _14143;
                        }
                        _14051 = vec4(_14052, _19514);
                        break;
                    } while(false);
                    vec3 _14575;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14575 = _14051.xyz * _14051.w;
                            break;
                        }
                        _14575 = mix(_11906, _14051.xyz, vec3(_14051.w));
                        break;
                    } while(false);
                    float _12069 = 1.0 - clamp(dot(_11959, _11930), 0.0, 1.0);
                    float _12070 = _12069 * _12069;
                    float _11908;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11908 = 1.0;
                    }
                    else
                    {
                        _11908 = _5447.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12070) * _12070) * _12069), SceneWater_1.gWaterParams.y);
                    }
                    _5448 = max(_14575 - vec3(1.0), vec3(0.0)) * _11908;
                    vec3 _14631 = clamp(_14575, vec3(0.0), vec3(1.0));
                    vec3 _14599 = _14631 * 12.9200000762939453125;
                    vec3 _14603 = (pow(_14631, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14593;
                    if (_14631.x <= 0.003130800090730190277099609375)
                    {
                        _14593 = _14599.x;
                    }
                    else
                    {
                        _14593 = _14603.x;
                    }
                    float _14594;
                    if (_14631.y <= 0.003130800090730190277099609375)
                    {
                        _14594 = _14599.y;
                    }
                    else
                    {
                        _14594 = _14603.y;
                    }
                    float _14595;
                    if (_14631.z <= 0.003130800090730190277099609375)
                    {
                        _14595 = _14599.z;
                    }
                    else
                    {
                        _14595 = _14603.z;
                    }
                    _5447 = vec4(vec3(_14593, _14594, _14595), _11908);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5439 = _203;
    }
    else
    {
        _5439 = vDiffuse;
    }
    vec4 _14632;
    if (STAGES > 0)
    {
        int _14672 = S0_COLOR_ARG1 & 15;
        vec4 _14669;
        if (_14672 == 0)
        {
            _14669 = _5439;
        }
        else
        {
            if (_14672 == 2)
            {
                _14669 = _5948;
            }
            else
            {
                if (_14672 == 3)
                {
                    _14669 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14669 = _5439;
                }
            }
        }
        int _14689 = S0_COLOR_ARG2 & 15;
        vec4 _14686;
        if (_14689 == 0)
        {
            _14686 = _5439;
        }
        else
        {
            if (_14689 == 2)
            {
                _14686 = _5948;
            }
            else
            {
                if (_14689 == 3)
                {
                    _14686 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14686 = _5439;
                }
            }
        }
        vec4 _14703;
        if (S0_COLOR_OP == 2)
        {
            _14703 = _14669;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14703 = _14686;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14703 = _14669 * _14686;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14703 = (_14669 * _14686) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14703 = _14669 + _14686;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14703 = mix(_14686, _14669, vec4(_5948.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14703 = mix(_14686, _14669, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14703 = mix(_14686, _14669, vec4(_5439.w));
                                    }
                                    else
                                    {
                                        _14703 = _5439;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14755 = S0_ALPHA_ARG1 & 15;
        vec4 _14752;
        if (_14755 == 0)
        {
            _14752 = _5439;
        }
        else
        {
            if (_14755 == 2)
            {
                _14752 = _5948;
            }
            else
            {
                if (_14755 == 3)
                {
                    _14752 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14752 = _5439;
                }
            }
        }
        int _14772 = S0_ALPHA_ARG2 & 15;
        vec4 _14769;
        if (_14772 == 0)
        {
            _14769 = _5439;
        }
        else
        {
            if (_14772 == 2)
            {
                _14769 = _5948;
            }
            else
            {
                if (_14772 == 3)
                {
                    _14769 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14769 = _5439;
                }
            }
        }
        vec4 _14786;
        if (S0_ALPHA_OP == 2)
        {
            _14786 = _14752;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14786 = _14769;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14786 = _14752 * _14769;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14786 = (_14752 * _14769) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14786 = _14752 + _14769;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14786 = mix(_14769, _14752, vec4(_5948.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14786 = mix(_14769, _14752, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14786 = mix(_14769, _14752, vec4(_5439.w));
                                    }
                                    else
                                    {
                                        _14786 = _5439;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14632 = vec4(_14703.xyz, _14786.w);
    }
    else
    {
        _14632 = _5439;
    }
    if (STAGES > 1)
    {
        int _14849 = S1_COLOR_ARG1 & 15;
        vec4 _14846;
        if (_14849 == 0)
        {
            _14846 = _5439;
        }
        else
        {
            if (_14849 == 2)
            {
                _14846 = _5445;
            }
            else
            {
                if (_14849 == 3)
                {
                    _14846 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14846 = _14632;
                }
            }
        }
        int _14866 = S1_COLOR_ARG2 & 15;
        vec4 _14863;
        if (_14866 == 0)
        {
            _14863 = _5439;
        }
        else
        {
            if (_14866 == 2)
            {
                _14863 = _5445;
            }
            else
            {
                if (_14866 == 3)
                {
                    _14863 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14863 = _14632;
                }
            }
        }
        vec4 _14880;
        if (S1_COLOR_OP == 2)
        {
            _14880 = _14846;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14880 = _14863;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14880 = _14846 * _14863;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14880 = (_14846 * _14863) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14880 = _14846 + _14863;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14880 = mix(_14863, _14846, vec4(_5445.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14880 = mix(_14863, _14846, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14880 = mix(_14863, _14846, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _14880 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14932 = S1_ALPHA_ARG1 & 15;
        vec4 _14929;
        if (_14932 == 0)
        {
            _14929 = _5439;
        }
        else
        {
            if (_14932 == 2)
            {
                _14929 = _5445;
            }
            else
            {
                if (_14932 == 3)
                {
                    _14929 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14929 = _14632;
                }
            }
        }
        int _14949 = S1_ALPHA_ARG2 & 15;
        vec4 _14946;
        if (_14949 == 0)
        {
            _14946 = _5439;
        }
        else
        {
            if (_14949 == 2)
            {
                _14946 = _5445;
            }
            else
            {
                if (_14949 == 3)
                {
                    _14946 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14946 = _14632;
                }
            }
        }
        vec4 _14963;
        if (S1_ALPHA_OP == 2)
        {
            _14963 = _14929;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _14963 = _14946;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _14963 = _14929 * _14946;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _14963 = (_14929 * _14946) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _14963 = _14929 + _14946;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _14963 = mix(_14946, _14929, vec4(_5445.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _14963 = mix(_14946, _14929, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _14963 = mix(_14946, _14929, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _14963 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14632 = vec4(_14880.xyz, _14963.w);
    }
    if (STAGES > 2)
    {
        int _15026 = S2_COLOR_ARG1 & 15;
        vec4 _15023;
        if (_15026 == 0)
        {
            _15023 = _5439;
        }
        else
        {
            if (_15026 == 2)
            {
                _15023 = _5446;
            }
            else
            {
                if (_15026 == 3)
                {
                    _15023 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15023 = _14632;
                }
            }
        }
        int _15043 = S2_COLOR_ARG2 & 15;
        vec4 _15040;
        if (_15043 == 0)
        {
            _15040 = _5439;
        }
        else
        {
            if (_15043 == 2)
            {
                _15040 = _5446;
            }
            else
            {
                if (_15043 == 3)
                {
                    _15040 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15040 = _14632;
                }
            }
        }
        vec4 _15057;
        if (S2_COLOR_OP == 2)
        {
            _15057 = _15023;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15057 = _15040;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15057 = _15023 * _15040;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15057 = (_15023 * _15040) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15057 = _15023 + _15040;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15057 = mix(_15040, _15023, vec4(_5446.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15057 = mix(_15040, _15023, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15057 = mix(_15040, _15023, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _15057 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15109 = S2_ALPHA_ARG1 & 15;
        vec4 _15106;
        if (_15109 == 0)
        {
            _15106 = _5439;
        }
        else
        {
            if (_15109 == 2)
            {
                _15106 = _5446;
            }
            else
            {
                if (_15109 == 3)
                {
                    _15106 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15106 = _14632;
                }
            }
        }
        int _15126 = S2_ALPHA_ARG2 & 15;
        vec4 _15123;
        if (_15126 == 0)
        {
            _15123 = _5439;
        }
        else
        {
            if (_15126 == 2)
            {
                _15123 = _5446;
            }
            else
            {
                if (_15126 == 3)
                {
                    _15123 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15123 = _14632;
                }
            }
        }
        vec4 _15140;
        if (S2_ALPHA_OP == 2)
        {
            _15140 = _15106;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15140 = _15123;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15140 = _15106 * _15123;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15140 = (_15106 * _15123) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15140 = _15106 + _15123;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15140 = mix(_15123, _15106, vec4(_5446.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15140 = mix(_15123, _15106, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15140 = mix(_15123, _15106, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _15140 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14632 = vec4(_15057.xyz, _15140.w);
    }
    if (STAGES > 3)
    {
        int _15203 = S3_COLOR_ARG1 & 15;
        vec4 _15200;
        if (_15203 == 0)
        {
            _15200 = _5439;
        }
        else
        {
            if (_15203 == 2)
            {
                _15200 = _5447;
            }
            else
            {
                if (_15203 == 3)
                {
                    _15200 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15200 = _14632;
                }
            }
        }
        int _15220 = S3_COLOR_ARG2 & 15;
        vec4 _15217;
        if (_15220 == 0)
        {
            _15217 = _5439;
        }
        else
        {
            if (_15220 == 2)
            {
                _15217 = _5447;
            }
            else
            {
                if (_15220 == 3)
                {
                    _15217 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15217 = _14632;
                }
            }
        }
        vec4 _15234;
        if (S3_COLOR_OP == 2)
        {
            _15234 = _15200;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15234 = _15217;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15234 = _15200 * _15217;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15234 = (_15200 * _15217) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15234 = _15200 + _15217;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15234 = mix(_15217, _15200, vec4(_5447.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15234 = mix(_15217, _15200, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15234 = mix(_15217, _15200, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _15234 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15286 = S3_ALPHA_ARG1 & 15;
        vec4 _15283;
        if (_15286 == 0)
        {
            _15283 = _5439;
        }
        else
        {
            if (_15286 == 2)
            {
                _15283 = _5447;
            }
            else
            {
                if (_15286 == 3)
                {
                    _15283 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15283 = _14632;
                }
            }
        }
        int _15303 = S3_ALPHA_ARG2 & 15;
        vec4 _15300;
        if (_15303 == 0)
        {
            _15300 = _5439;
        }
        else
        {
            if (_15303 == 2)
            {
                _15300 = _5447;
            }
            else
            {
                if (_15303 == 3)
                {
                    _15300 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15300 = _14632;
                }
            }
        }
        vec4 _15317;
        if (S3_ALPHA_OP == 2)
        {
            _15317 = _15283;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15317 = _15300;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15317 = _15283 * _15300;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15317 = (_15283 * _15300) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15317 = _15283 + _15300;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15317 = mix(_15300, _15283, vec4(_5447.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15317 = mix(_15300, _15283, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15317 = mix(_15300, _15283, vec4(_14632.w));
                                    }
                                    else
                                    {
                                        _15317 = _14632;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14632 = vec4(_15234.xyz, _15317.w);
    }
    vec4 _20187 = _14632;
    vec4 _20188 = _14632;
    vec4 _20189 = _14632;
    vec3 _20190 = _5448;
    if (lit)
    {
        vec4 _5637 = vec4(0.0, 0.0, 0.0, _5391);
        vec4 _15366;
        if (STAGES > 0)
        {
            int _15406 = S0_COLOR_ARG1 & 15;
            vec4 _15403;
            if (_15406 == 0)
            {
                _15403 = _5637;
            }
            else
            {
                if (_15406 == 2)
                {
                    _15403 = _5948;
                }
                else
                {
                    if (_15406 == 3)
                    {
                        _15403 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15403 = _5637;
                    }
                }
            }
            int _15423 = S0_COLOR_ARG2 & 15;
            vec4 _15420;
            if (_15423 == 0)
            {
                _15420 = _5637;
            }
            else
            {
                if (_15423 == 2)
                {
                    _15420 = _5948;
                }
                else
                {
                    if (_15423 == 3)
                    {
                        _15420 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15420 = _5637;
                    }
                }
            }
            vec4 _15437;
            if (S0_COLOR_OP == 2)
            {
                _15437 = _15403;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15437 = _15420;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15437 = _15403 * _15420;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15437 = (_15403 * _15420) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15437 = _15403 + _15420;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15437 = mix(_15420, _15403, vec4(_5948.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15437 = mix(_15420, _15403, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15437 = mix(_15420, _15403, vec4(_5391));
                                        }
                                        else
                                        {
                                            _15437 = _5637;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15489 = S0_ALPHA_ARG1 & 15;
            vec4 _15486;
            if (_15489 == 0)
            {
                _15486 = _5637;
            }
            else
            {
                if (_15489 == 2)
                {
                    _15486 = _5948;
                }
                else
                {
                    if (_15489 == 3)
                    {
                        _15486 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15486 = _5637;
                    }
                }
            }
            int _15506 = S0_ALPHA_ARG2 & 15;
            vec4 _15503;
            if (_15506 == 0)
            {
                _15503 = _5637;
            }
            else
            {
                if (_15506 == 2)
                {
                    _15503 = _5948;
                }
                else
                {
                    if (_15506 == 3)
                    {
                        _15503 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15503 = _5637;
                    }
                }
            }
            vec4 _15520;
            if (S0_ALPHA_OP == 2)
            {
                _15520 = _15486;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15520 = _15503;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15520 = _15486 * _15503;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15520 = (_15486 * _15503) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15520 = _15486 + _15503;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15520 = mix(_15503, _15486, vec4(_5948.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15520 = mix(_15503, _15486, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15520 = mix(_15503, _15486, vec4(_5391));
                                        }
                                        else
                                        {
                                            _15520 = _5637;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15366 = vec4(_15437.xyz, _15520.w);
        }
        else
        {
            _15366 = _5637;
        }
        if (STAGES > 1)
        {
            int _15583 = S1_COLOR_ARG1 & 15;
            vec4 _15580;
            if (_15583 == 0)
            {
                _15580 = _5637;
            }
            else
            {
                if (_15583 == 2)
                {
                    _15580 = _5445;
                }
                else
                {
                    if (_15583 == 3)
                    {
                        _15580 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15580 = _15366;
                    }
                }
            }
            int _15600 = S1_COLOR_ARG2 & 15;
            vec4 _15597;
            if (_15600 == 0)
            {
                _15597 = _5637;
            }
            else
            {
                if (_15600 == 2)
                {
                    _15597 = _5445;
                }
                else
                {
                    if (_15600 == 3)
                    {
                        _15597 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15597 = _15366;
                    }
                }
            }
            vec4 _15614;
            if (S1_COLOR_OP == 2)
            {
                _15614 = _15580;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15614 = _15597;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15614 = _15580 * _15597;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15614 = (_15580 * _15597) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15614 = _15580 + _15597;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15614 = mix(_15597, _15580, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15614 = mix(_15597, _15580, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15614 = mix(_15597, _15580, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _15614 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15666 = S1_ALPHA_ARG1 & 15;
            vec4 _15663;
            if (_15666 == 0)
            {
                _15663 = _5637;
            }
            else
            {
                if (_15666 == 2)
                {
                    _15663 = _5445;
                }
                else
                {
                    if (_15666 == 3)
                    {
                        _15663 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15663 = _15366;
                    }
                }
            }
            int _15683 = S1_ALPHA_ARG2 & 15;
            vec4 _15680;
            if (_15683 == 0)
            {
                _15680 = _5637;
            }
            else
            {
                if (_15683 == 2)
                {
                    _15680 = _5445;
                }
                else
                {
                    if (_15683 == 3)
                    {
                        _15680 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15680 = _15366;
                    }
                }
            }
            vec4 _15697;
            if (S1_ALPHA_OP == 2)
            {
                _15697 = _15663;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15697 = _15680;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15697 = _15663 * _15680;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15697 = (_15663 * _15680) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15697 = _15663 + _15680;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15697 = mix(_15680, _15663, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15697 = mix(_15680, _15663, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15697 = mix(_15680, _15663, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _15697 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15366 = vec4(_15614.xyz, _15697.w);
        }
        if (STAGES > 2)
        {
            int _15760 = S2_COLOR_ARG1 & 15;
            vec4 _15757;
            if (_15760 == 0)
            {
                _15757 = _5637;
            }
            else
            {
                if (_15760 == 2)
                {
                    _15757 = _5446;
                }
                else
                {
                    if (_15760 == 3)
                    {
                        _15757 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15757 = _15366;
                    }
                }
            }
            int _15777 = S2_COLOR_ARG2 & 15;
            vec4 _15774;
            if (_15777 == 0)
            {
                _15774 = _5637;
            }
            else
            {
                if (_15777 == 2)
                {
                    _15774 = _5446;
                }
                else
                {
                    if (_15777 == 3)
                    {
                        _15774 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15774 = _15366;
                    }
                }
            }
            vec4 _15791;
            if (S2_COLOR_OP == 2)
            {
                _15791 = _15757;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15791 = _15774;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15791 = _15757 * _15774;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15791 = (_15757 * _15774) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15791 = _15757 + _15774;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15791 = mix(_15774, _15757, vec4(_5446.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15791 = mix(_15774, _15757, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15791 = mix(_15774, _15757, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _15791 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15843 = S2_ALPHA_ARG1 & 15;
            vec4 _15840;
            if (_15843 == 0)
            {
                _15840 = _5637;
            }
            else
            {
                if (_15843 == 2)
                {
                    _15840 = _5446;
                }
                else
                {
                    if (_15843 == 3)
                    {
                        _15840 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15840 = _15366;
                    }
                }
            }
            int _15860 = S2_ALPHA_ARG2 & 15;
            vec4 _15857;
            if (_15860 == 0)
            {
                _15857 = _5637;
            }
            else
            {
                if (_15860 == 2)
                {
                    _15857 = _5446;
                }
                else
                {
                    if (_15860 == 3)
                    {
                        _15857 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15857 = _15366;
                    }
                }
            }
            vec4 _15874;
            if (S2_ALPHA_OP == 2)
            {
                _15874 = _15840;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15874 = _15857;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15874 = _15840 * _15857;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15874 = (_15840 * _15857) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15874 = _15840 + _15857;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15874 = mix(_15857, _15840, vec4(_5446.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15874 = mix(_15857, _15840, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15874 = mix(_15857, _15840, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _15874 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15366 = vec4(_15791.xyz, _15874.w);
        }
        if (STAGES > 3)
        {
            int _15937 = S3_COLOR_ARG1 & 15;
            vec4 _15934;
            if (_15937 == 0)
            {
                _15934 = _5637;
            }
            else
            {
                if (_15937 == 2)
                {
                    _15934 = _5447;
                }
                else
                {
                    if (_15937 == 3)
                    {
                        _15934 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15934 = _15366;
                    }
                }
            }
            int _15954 = S3_COLOR_ARG2 & 15;
            vec4 _15951;
            if (_15954 == 0)
            {
                _15951 = _5637;
            }
            else
            {
                if (_15954 == 2)
                {
                    _15951 = _5447;
                }
                else
                {
                    if (_15954 == 3)
                    {
                        _15951 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15951 = _15366;
                    }
                }
            }
            vec4 _15968;
            if (S3_COLOR_OP == 2)
            {
                _15968 = _15934;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15968 = _15951;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15968 = _15934 * _15951;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15968 = (_15934 * _15951) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15968 = _15934 + _15951;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15968 = mix(_15951, _15934, vec4(_5447.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15968 = mix(_15951, _15934, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15968 = mix(_15951, _15934, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _15968 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16020 = S3_ALPHA_ARG1 & 15;
            vec4 _16017;
            if (_16020 == 0)
            {
                _16017 = _5637;
            }
            else
            {
                if (_16020 == 2)
                {
                    _16017 = _5447;
                }
                else
                {
                    if (_16020 == 3)
                    {
                        _16017 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16017 = _15366;
                    }
                }
            }
            int _16037 = S3_ALPHA_ARG2 & 15;
            vec4 _16034;
            if (_16037 == 0)
            {
                _16034 = _5637;
            }
            else
            {
                if (_16037 == 2)
                {
                    _16034 = _5447;
                }
                else
                {
                    if (_16037 == 3)
                    {
                        _16034 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16034 = _15366;
                    }
                }
            }
            vec4 _16051;
            if (S3_ALPHA_OP == 2)
            {
                _16051 = _16017;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16051 = _16034;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16051 = _16017 * _16034;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16051 = (_16017 * _16034) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16051 = _16017 + _16034;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16051 = mix(_16034, _16017, vec4(_5447.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16051 = mix(_16034, _16017, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16051 = mix(_16034, _16017, vec4(_15366.w));
                                        }
                                        else
                                        {
                                            _16051 = _15366;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15366 = vec4(_15968.xyz, _16051.w);
        }
        _20188 = _15366;
        vec4 _16101;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16101 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5391);
                break;
            }
            _16101 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5391);
            break;
        } while(false);
        vec4 _16145;
        if (STAGES > 0)
        {
            int _16185 = S0_COLOR_ARG1 & 15;
            vec4 _16182;
            if (_16185 == 0)
            {
                _16182 = _16101;
            }
            else
            {
                if (_16185 == 2)
                {
                    _16182 = _5948;
                }
                else
                {
                    if (_16185 == 3)
                    {
                        _16182 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16182 = _16101;
                    }
                }
            }
            int _16202 = S0_COLOR_ARG2 & 15;
            vec4 _16199;
            if (_16202 == 0)
            {
                _16199 = _16101;
            }
            else
            {
                if (_16202 == 2)
                {
                    _16199 = _5948;
                }
                else
                {
                    if (_16202 == 3)
                    {
                        _16199 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16199 = _16101;
                    }
                }
            }
            vec4 _16216;
            if (S0_COLOR_OP == 2)
            {
                _16216 = _16182;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16216 = _16199;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16216 = _16182 * _16199;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16216 = (_16182 * _16199) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16216 = _16182 + _16199;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16216 = mix(_16199, _16182, vec4(_5948.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16216 = mix(_16199, _16182, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16216 = mix(_16199, _16182, vec4(_16101.w));
                                        }
                                        else
                                        {
                                            _16216 = _16101;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16268 = S0_ALPHA_ARG1 & 15;
            vec4 _16265;
            if (_16268 == 0)
            {
                _16265 = _16101;
            }
            else
            {
                if (_16268 == 2)
                {
                    _16265 = _5948;
                }
                else
                {
                    if (_16268 == 3)
                    {
                        _16265 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16265 = _16101;
                    }
                }
            }
            int _16285 = S0_ALPHA_ARG2 & 15;
            vec4 _16282;
            if (_16285 == 0)
            {
                _16282 = _16101;
            }
            else
            {
                if (_16285 == 2)
                {
                    _16282 = _5948;
                }
                else
                {
                    if (_16285 == 3)
                    {
                        _16282 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16282 = _16101;
                    }
                }
            }
            vec4 _16299;
            if (S0_ALPHA_OP == 2)
            {
                _16299 = _16265;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16299 = _16282;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16299 = _16265 * _16282;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16299 = (_16265 * _16282) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16299 = _16265 + _16282;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16299 = mix(_16282, _16265, vec4(_5948.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16299 = mix(_16282, _16265, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16299 = mix(_16282, _16265, vec4(_16101.w));
                                        }
                                        else
                                        {
                                            _16299 = _16101;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16145 = vec4(_16216.xyz, _16299.w);
        }
        else
        {
            _16145 = _16101;
        }
        if (STAGES > 1)
        {
            int _16362 = S1_COLOR_ARG1 & 15;
            vec4 _16359;
            if (_16362 == 0)
            {
                _16359 = _16101;
            }
            else
            {
                if (_16362 == 2)
                {
                    _16359 = _5445;
                }
                else
                {
                    if (_16362 == 3)
                    {
                        _16359 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16359 = _16145;
                    }
                }
            }
            int _16379 = S1_COLOR_ARG2 & 15;
            vec4 _16376;
            if (_16379 == 0)
            {
                _16376 = _16101;
            }
            else
            {
                if (_16379 == 2)
                {
                    _16376 = _5445;
                }
                else
                {
                    if (_16379 == 3)
                    {
                        _16376 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16376 = _16145;
                    }
                }
            }
            vec4 _16393;
            if (S1_COLOR_OP == 2)
            {
                _16393 = _16359;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16393 = _16376;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16393 = _16359 * _16376;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16393 = (_16359 * _16376) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16393 = _16359 + _16376;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16393 = mix(_16376, _16359, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16393 = mix(_16376, _16359, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16393 = mix(_16376, _16359, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16393 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16445 = S1_ALPHA_ARG1 & 15;
            vec4 _16442;
            if (_16445 == 0)
            {
                _16442 = _16101;
            }
            else
            {
                if (_16445 == 2)
                {
                    _16442 = _5445;
                }
                else
                {
                    if (_16445 == 3)
                    {
                        _16442 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16442 = _16145;
                    }
                }
            }
            int _16462 = S1_ALPHA_ARG2 & 15;
            vec4 _16459;
            if (_16462 == 0)
            {
                _16459 = _16101;
            }
            else
            {
                if (_16462 == 2)
                {
                    _16459 = _5445;
                }
                else
                {
                    if (_16462 == 3)
                    {
                        _16459 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16459 = _16145;
                    }
                }
            }
            vec4 _16476;
            if (S1_ALPHA_OP == 2)
            {
                _16476 = _16442;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16476 = _16459;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16476 = _16442 * _16459;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16476 = (_16442 * _16459) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16476 = _16442 + _16459;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16476 = mix(_16459, _16442, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16476 = mix(_16459, _16442, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16476 = mix(_16459, _16442, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16476 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16145 = vec4(_16393.xyz, _16476.w);
        }
        if (STAGES > 2)
        {
            int _16539 = S2_COLOR_ARG1 & 15;
            vec4 _16536;
            if (_16539 == 0)
            {
                _16536 = _16101;
            }
            else
            {
                if (_16539 == 2)
                {
                    _16536 = _5446;
                }
                else
                {
                    if (_16539 == 3)
                    {
                        _16536 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16536 = _16145;
                    }
                }
            }
            int _16556 = S2_COLOR_ARG2 & 15;
            vec4 _16553;
            if (_16556 == 0)
            {
                _16553 = _16101;
            }
            else
            {
                if (_16556 == 2)
                {
                    _16553 = _5446;
                }
                else
                {
                    if (_16556 == 3)
                    {
                        _16553 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16553 = _16145;
                    }
                }
            }
            vec4 _16570;
            if (S2_COLOR_OP == 2)
            {
                _16570 = _16536;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16570 = _16553;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16570 = _16536 * _16553;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16570 = (_16536 * _16553) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16570 = _16536 + _16553;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16570 = mix(_16553, _16536, vec4(_5446.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16570 = mix(_16553, _16536, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16570 = mix(_16553, _16536, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16570 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16622 = S2_ALPHA_ARG1 & 15;
            vec4 _16619;
            if (_16622 == 0)
            {
                _16619 = _16101;
            }
            else
            {
                if (_16622 == 2)
                {
                    _16619 = _5446;
                }
                else
                {
                    if (_16622 == 3)
                    {
                        _16619 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16619 = _16145;
                    }
                }
            }
            int _16639 = S2_ALPHA_ARG2 & 15;
            vec4 _16636;
            if (_16639 == 0)
            {
                _16636 = _16101;
            }
            else
            {
                if (_16639 == 2)
                {
                    _16636 = _5446;
                }
                else
                {
                    if (_16639 == 3)
                    {
                        _16636 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16636 = _16145;
                    }
                }
            }
            vec4 _16653;
            if (S2_ALPHA_OP == 2)
            {
                _16653 = _16619;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16653 = _16636;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16653 = _16619 * _16636;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16653 = (_16619 * _16636) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16653 = _16619 + _16636;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16653 = mix(_16636, _16619, vec4(_5446.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16653 = mix(_16636, _16619, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16653 = mix(_16636, _16619, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16653 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16145 = vec4(_16570.xyz, _16653.w);
        }
        if (STAGES > 3)
        {
            int _16716 = S3_COLOR_ARG1 & 15;
            vec4 _16713;
            if (_16716 == 0)
            {
                _16713 = _16101;
            }
            else
            {
                if (_16716 == 2)
                {
                    _16713 = _5447;
                }
                else
                {
                    if (_16716 == 3)
                    {
                        _16713 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16713 = _16145;
                    }
                }
            }
            int _16733 = S3_COLOR_ARG2 & 15;
            vec4 _16730;
            if (_16733 == 0)
            {
                _16730 = _16101;
            }
            else
            {
                if (_16733 == 2)
                {
                    _16730 = _5447;
                }
                else
                {
                    if (_16733 == 3)
                    {
                        _16730 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16730 = _16145;
                    }
                }
            }
            vec4 _16747;
            if (S3_COLOR_OP == 2)
            {
                _16747 = _16713;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16747 = _16730;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16747 = _16713 * _16730;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16747 = (_16713 * _16730) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16747 = _16713 + _16730;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16747 = mix(_16730, _16713, vec4(_5447.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16747 = mix(_16730, _16713, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16747 = mix(_16730, _16713, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16747 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16799 = S3_ALPHA_ARG1 & 15;
            vec4 _16796;
            if (_16799 == 0)
            {
                _16796 = _16101;
            }
            else
            {
                if (_16799 == 2)
                {
                    _16796 = _5447;
                }
                else
                {
                    if (_16799 == 3)
                    {
                        _16796 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16796 = _16145;
                    }
                }
            }
            int _16816 = S3_ALPHA_ARG2 & 15;
            vec4 _16813;
            if (_16816 == 0)
            {
                _16813 = _16101;
            }
            else
            {
                if (_16816 == 2)
                {
                    _16813 = _5447;
                }
                else
                {
                    if (_16816 == 3)
                    {
                        _16813 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16813 = _16145;
                    }
                }
            }
            vec4 _16830;
            if (S3_ALPHA_OP == 2)
            {
                _16830 = _16796;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16830 = _16813;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16830 = _16796 * _16813;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16830 = (_16796 * _16813) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16830 = _16796 + _16813;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16830 = mix(_16813, _16796, vec4(_5447.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16830 = mix(_16813, _16796, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16830 = mix(_16813, _16796, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16830 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16145 = vec4(_16747.xyz, _16830.w);
        }
        _20189 = _16145;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20187.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20196 = _20187;
    vec4 _20197 = _20188;
    vec4 _20198 = _20189;
    vec3 _20199 = _20190;
    vec4 _16880;
    do
    {
        float _17040;
        if (vView.w != 0.0)
        {
            _17040 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17040 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17065 = clamp(_20196.xyz, vec3(0.0), vec3(1.0));
            vec3 _16903 = _17065 * clamp(_20196.w, 0.0, 1.0);
            vec3 _17071 = abs(_16903);
            vec3 _17073 = _17071 * vec3(0.077399380505084991455078125);
            vec3 _17078 = pow((_17071 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17066;
            if (_17071.x <= 0.040449999272823333740234375)
            {
                _17066 = _17073.x;
            }
            else
            {
                _17066 = _17078.x;
            }
            float _17067;
            if (_17071.y <= 0.040449999272823333740234375)
            {
                _17067 = _17073.y;
            }
            else
            {
                _17067 = _17078.y;
            }
            float _17068;
            if (_17071.z <= 0.040449999272823333740234375)
            {
                _17068 = _17073.z;
            }
            else
            {
                _17068 = _17078.z;
            }
            vec3 _17113 = abs(_17065);
            vec3 _17115 = _17113 * vec3(0.077399380505084991455078125);
            vec3 _17120 = pow((_17113 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17108;
            if (_17113.x <= 0.040449999272823333740234375)
            {
                _17108 = _17115.x;
            }
            else
            {
                _17108 = _17120.x;
            }
            float _17109;
            if (_17113.y <= 0.040449999272823333740234375)
            {
                _17109 = _17115.y;
            }
            else
            {
                _17109 = _17120.y;
            }
            float _17110;
            if (_17113.z <= 0.040449999272823333740234375)
            {
                _17110 = _17115.z;
            }
            else
            {
                _17110 = _17120.z;
            }
            _16880 = vec4(min((vec3(ivec3(sign(_16903))) * vec3(_17066, _17067, _17068)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17065))) * vec3(_17108, _17109, _17110)) * _17040, 1.0);
            break;
        }
        vec3 _17152 = clamp(_20196.xyz, vec3(0.0), vec3(1.0));
        vec3 _17158 = abs(_17152);
        vec3 _17160 = _17158 * vec3(0.077399380505084991455078125);
        vec3 _17165 = pow((_17158 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17153;
        if (_17158.x <= 0.040449999272823333740234375)
        {
            _17153 = _17160.x;
        }
        else
        {
            _17153 = _17165.x;
        }
        float _17154;
        if (_17158.y <= 0.040449999272823333740234375)
        {
            _17154 = _17160.y;
        }
        else
        {
            _17154 = _17165.y;
        }
        float _17155;
        if (_17158.z <= 0.040449999272823333740234375)
        {
            _17155 = _17160.z;
        }
        else
        {
            _17155 = _17165.z;
        }
        vec3 _17194 = vec3(ivec3(sign(_17152))) * vec3(_17153, _17154, _17155);
        vec3 _16881;
        vec3 _16882;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17197 = clamp(_20197.xyz, vec3(0.0), vec3(1.0));
            vec3 _17203 = abs(_17197);
            vec3 _17205 = _17203 * vec3(0.077399380505084991455078125);
            vec3 _17210 = pow((_17203 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17198;
            if (_17203.x <= 0.040449999272823333740234375)
            {
                _17198 = _17205.x;
            }
            else
            {
                _17198 = _17210.x;
            }
            float _17199;
            if (_17203.y <= 0.040449999272823333740234375)
            {
                _17199 = _17205.y;
            }
            else
            {
                _17199 = _17210.y;
            }
            float _17200;
            if (_17203.z <= 0.040449999272823333740234375)
            {
                _17200 = _17205.z;
            }
            else
            {
                _17200 = _17210.z;
            }
            vec3 _17239 = vec3(ivec3(sign(_17197))) * vec3(_17198, _17199, _17200);
            vec3 _16932 = normalize(-vView.xyz);
            float _16936 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16883 = vec3(0.0);
            vec3 _16884 = vec3(0.0);
            float _16885 = 1.0;
            int _16886 = 0;
            vec3 _17242 = clamp(_20198.xyz, vec3(0.0), vec3(1.0));
            vec3 _17248 = abs(_17242);
            vec3 _17250 = _17248 * vec3(0.077399380505084991455078125);
            vec3 _17255 = pow((_17248 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17243;
            if (_17248.x <= 0.040449999272823333740234375)
            {
                _17243 = _17250.x;
            }
            else
            {
                _17243 = _17255.x;
            }
            float _17244;
            if (_17248.y <= 0.040449999272823333740234375)
            {
                _17244 = _17250.y;
            }
            else
            {
                _17244 = _17255.y;
            }
            float _17245;
            if (_17248.z <= 0.040449999272823333740234375)
            {
                _17245 = _17250.z;
            }
            else
            {
                _17245 = _17255.z;
            }
            vec3 _17284 = vec3(ivec3(sign(_17242))) * vec3(_17243, _17244, _17245);
            float _16887;
            float _17299;
            bool _17303;
            float _17304;
            float _17454;
            bool _17455;
            float _17484;
            bool _17497;
            bool _17499;
            float _17500;
            float _17592;
            bool _17611;
            int _17612;
            float _17613;
            float _17698;
            bool _17699;
            float _17743;
            bool _17744;
            float _17773;
            bool _17814;
            int _17815;
            float _17816;
            float _17901;
            bool _17902;
            float _17946;
            bool _17947;
            float _17976;
            float _18018;
            float _18035;
            bool _18036;
            float _18136;
            float _18158;
            float _18180;
            float _18202;
            float _18224;
            vec4 _18245;
            vec4 _18246;
            vec4 _18247;
            vec4 _18248;
            float _18447;
            float _18521;
            float _18543;
            float _18565;
            float _18582;
            bool _18583;
            float _18683;
            float _18705;
            float _18727;
            float _18749;
            float _18771;
            vec4 _18792;
            vec4 _18793;
            vec4 _18794;
            vec4 _18795;
            float _18994;
            float _19068;
            float _19090;
            float _19112;
            float _19113;
            vec3 _19114;
            vec2 _19332;
            float _19333;
            int _19334;
            float _19335;
            float _19336;
            vec2 _19359;
            float _19360;
            int _19361;
            float _19362;
            float _19363;
            vec4 _20209;
            float _20210;
            float _20211;
            vec4 _20230;
            float _20231;
            float _20232;
            for (;;)
            {
                if (!(_16886 < 10))
                {
                    break;
                }
                if (_16886 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16886].shadow.x > 0.5)
                {
                    do
                    {
                        int _17312 = int(SceneLights_1.gObjectLights.data[_16886].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16886].shadow.y <= 0.0)
                        {
                            _17299 = 1.0;
                            break;
                        }
                        float _17302 = 0.0;
                        if (_17312 == 16)
                        {
                            _17496 = false;
                            do
                            {
                                int _17508 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17302 = 0.0;
                                int _17498 = 0;
                                for (;;)
                                {
                                    bool _17516_ladder_break = false;
                                    do
                                    {
                                        if (!(_17498 < 4))
                                        {
                                            _17516_ladder_break = true;
                                            break;
                                        }
                                        if (_17498 >= _17508)
                                        {
                                            _17516_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17592 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17498].xyz);
                                        }
                                        else
                                        {
                                            _17592 = vView.z;
                                        }
                                        if (_17592 > DeferredShadows_1.gCascadeSplit[_17498])
                                        {
                                            _17499 = true;
                                        }
                                        else
                                        {
                                            int _17620 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17699 = true;
                                                }
                                                else
                                                {
                                                    _17699 = DeferredShadows_1.gCascadeTexel[_17498] <= 0.0;
                                                }
                                                if (_17699)
                                                {
                                                    _17698 = 1.0;
                                                    break;
                                                }
                                                _17698 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17498]);
                                                break;
                                            } while(false);
                                            if (_17620 >= 3)
                                            {
                                                _17611 = _17620 <= 5;
                                            }
                                            else
                                            {
                                                _17611 = false;
                                            }
                                            if (_17611)
                                            {
                                                _17612 = clamp(int(floor((((float(3 + (2 * (_17620 - 3))) * _17698) - 1.0) * 0.5) + 0.5)), 1, _17620 + (-2)) + 2;
                                                _17613 = 1.0;
                                            }
                                            else
                                            {
                                                _17612 = _17620;
                                                _17613 = _17698;
                                            }
                                            do
                                            {
                                                if (_17612 == 1)
                                                {
                                                    _17743 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17612 == 2)
                                                {
                                                    _17744 = true;
                                                }
                                                else
                                                {
                                                    _17744 = _17612 == 6;
                                                }
                                                if (_17744)
                                                {
                                                    _17743 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17612 >= 3)
                                                {
                                                    _17744 = _17612 <= 5;
                                                }
                                                else
                                                {
                                                    _17744 = false;
                                                }
                                                if (_17744)
                                                {
                                                    _17743 = float(_17612 - 3) + 1.5;
                                                    break;
                                                }
                                                _17743 = 0.0;
                                                break;
                                            } while(false);
                                            float _17636 = _17613;
                                            float _17637 = _17743 * _17636;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17773 = max(1.0, _17637);
                                            }
                                            else
                                            {
                                                _17773 = 1.0;
                                            }
                                            vec3 _17645 = vView.xyz + (_5355 * ((SceneLights_1.gObjectLights.data[_16886].shadow.z * _17773) * DeferredShadows_1.gCascadeTexel[_17498]));
                                            int _17787 = _17498 * 4;
                                            vec3 _17813 = (((DeferredShadows_1.gCascadeMatrix.data[_17787].xyz * _17645.x) + (DeferredShadows_1.gCascadeMatrix.data[_17787 + 1].xyz * _17645.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17787 + 2].xyz * _17645.z)) + DeferredShadows_1.gCascadeMatrix.data[_17787 + 3].xyz;
                                            float _17651 = (_17637 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17652 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17654 = 1.0 - _17652;
                                            float _17657 = _17813.z;
                                            _20209 = vec4(_17652, _17652, _17654, _17654);
                                            _20210 = float(_17498);
                                            _20211 = _17657;
                                            _19332 = _17813.xy;
                                            _19333 = DeferredShadows_1.gCascadeParams.z * _17613;
                                            _19334 = _17612;
                                            _19335 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17657 >= 1.0)
                                            {
                                                _17613 = 1.0;
                                            }
                                            else
                                            {
                                                _17613 = -1.0;
                                            }
                                            _19336 = _17613;
                                            float _17675 = _17813.x;
                                            if (_17675 < _17651)
                                            {
                                                _17611 = true;
                                            }
                                            else
                                            {
                                                _17611 = _17813.y < _17651;
                                            }
                                            if (_17611)
                                            {
                                                _17611 = true;
                                            }
                                            else
                                            {
                                                _17611 = _17675 > (1.0 - _17651);
                                            }
                                            if (_17611)
                                            {
                                                _17611 = true;
                                            }
                                            else
                                            {
                                                _17611 = _17813.y > (1.0 - _17651);
                                            }
                                            _17499 = !(!_17611);
                                        }
                                        if (_17499)
                                        {
                                            break;
                                        }
                                        _20230 = _20209;
                                        _20231 = _20210;
                                        _20232 = _20211;
                                        _19359 = _19332;
                                        _19360 = _19333;
                                        _19361 = _19334;
                                        _19362 = _19335;
                                        _19363 = _19336;
                                        if (_17498 > 0)
                                        {
                                            _17500 = DeferredShadows_1.gCascadeSplit[_17498 - 1];
                                        }
                                        else
                                        {
                                            _17500 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17557 = (DeferredShadows_1.gCascadeSplit[_17498] - _17500) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17557 > 0.0)
                                        {
                                            _17500 = clamp((_17592 - (DeferredShadows_1.gCascadeSplit[_17498] - _17557)) / _17557, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17500 = 0.0;
                                        }
                                        _17302 = _17500;
                                        if (_17500 > 0.0)
                                        {
                                            if ((_17498 + 1) >= _17508)
                                            {
                                                _19363 = 1.0;
                                            }
                                            else
                                            {
                                                int _17574 = _17498 + 1;
                                                int _17823 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17902 = true;
                                                    }
                                                    else
                                                    {
                                                        _17902 = DeferredShadows_1.gCascadeTexel[_17574] <= 0.0;
                                                    }
                                                    if (_17902)
                                                    {
                                                        _17901 = 1.0;
                                                        break;
                                                    }
                                                    _17901 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17574]);
                                                    break;
                                                } while(false);
                                                if (_17823 >= 3)
                                                {
                                                    _17814 = _17823 <= 5;
                                                }
                                                else
                                                {
                                                    _17814 = false;
                                                }
                                                if (_17814)
                                                {
                                                    _17815 = clamp(int(floor((((float(3 + (2 * (_17823 - 3))) * _17901) - 1.0) * 0.5) + 0.5)), 1, _17823 + (-2)) + 2;
                                                    _17816 = 1.0;
                                                }
                                                else
                                                {
                                                    _17815 = _17823;
                                                    _17816 = _17901;
                                                }
                                                do
                                                {
                                                    if (_17815 == 1)
                                                    {
                                                        _17946 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17815 == 2)
                                                    {
                                                        _17947 = true;
                                                    }
                                                    else
                                                    {
                                                        _17947 = _17815 == 6;
                                                    }
                                                    if (_17947)
                                                    {
                                                        _17946 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17815 >= 3)
                                                    {
                                                        _17947 = _17815 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17947 = false;
                                                    }
                                                    if (_17947)
                                                    {
                                                        _17946 = float(_17815 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17946 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17839 = _17816;
                                                float _17840 = _17946 * _17839;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _17976 = max(1.0, _17840);
                                                }
                                                else
                                                {
                                                    _17976 = 1.0;
                                                }
                                                vec3 _17848 = vView.xyz + (_5355 * ((SceneLights_1.gObjectLights.data[_16886].shadow.z * _17976) * DeferredShadows_1.gCascadeTexel[_17574]));
                                                int _17990 = _17574 * 4;
                                                vec3 _18016 = (((DeferredShadows_1.gCascadeMatrix.data[_17990].xyz * _17848.x) + (DeferredShadows_1.gCascadeMatrix.data[_17990 + 1].xyz * _17848.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17990 + 2].xyz * _17848.z)) + DeferredShadows_1.gCascadeMatrix.data[_17990 + 3].xyz;
                                                float _17854 = (_17840 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17855 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17857 = 1.0 - _17855;
                                                float _17860 = _18016.z;
                                                _20230 = vec4(_17855, _17855, _17857, _17857);
                                                _20231 = float(_17574);
                                                _20232 = _17860;
                                                _19359 = _18016.xy;
                                                _19360 = DeferredShadows_1.gCascadeParams.z * _17816;
                                                _19361 = _17815;
                                                _19362 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17860 >= 1.0)
                                                {
                                                    _17816 = 1.0;
                                                }
                                                else
                                                {
                                                    _17816 = -1.0;
                                                }
                                                _19363 = _17816;
                                                float _17878 = _18016.x;
                                                if (_17878 < _17854)
                                                {
                                                    _17814 = true;
                                                }
                                                else
                                                {
                                                    _17814 = _18016.y < _17854;
                                                }
                                                if (_17814)
                                                {
                                                    _17814 = true;
                                                }
                                                else
                                                {
                                                    _17814 = _17878 > (1.0 - _17854);
                                                }
                                                if (_17814)
                                                {
                                                    _17814 = true;
                                                }
                                                else
                                                {
                                                    _17814 = _18016.y > (1.0 - _17854);
                                                }
                                                if (!(!_17814))
                                                {
                                                    _17302 = 0.0;
                                                }
                                            }
                                        }
                                        _17496 = true;
                                        _17497 = true;
                                        _17516_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17516_ladder_break)
                                    {
                                        break;
                                    }
                                    _17498++;
                                    continue;
                                }
                                if (_17496)
                                {
                                    break;
                                }
                                _17496 = true;
                                _17497 = false;
                                break;
                            } while(false);
                            if (!_17497)
                            {
                                _17299 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17312 < 0)
                            {
                                _17303 = true;
                            }
                            else
                            {
                                _17303 = _17312 >= 16;
                            }
                            if (_17303)
                            {
                                _17299 = 1.0;
                                break;
                            }
                            int _17331 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17331 == 1)
                                {
                                    _17454 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17331 == 2)
                                {
                                    _17455 = true;
                                }
                                else
                                {
                                    _17455 = _17331 == 6;
                                }
                                if (_17455)
                                {
                                    _17454 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17331 >= 3)
                                {
                                    _17455 = _17331 <= 5;
                                }
                                else
                                {
                                    _17455 = false;
                                }
                                if (_17455)
                                {
                                    _17454 = float(_17331 - 3) + 1.5;
                                    break;
                                }
                                _17454 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17484 = max(1.0, _17454);
                            }
                            else
                            {
                                _17484 = 1.0;
                            }
                            vec3 _17344 = vView.xyz + (_5355 * ((SceneLights_1.gObjectLights.data[_16886].shadow.z * _17484) * length(SceneLights_1.gObjectLights.data[_16886].position.xyz - vView.xyz)));
                            int _17345 = _17312 * 4;
                            vec4 _17367 = (((DeferredShadows_1.gShadowMatrix.data[_17345] * _17344.x) + (DeferredShadows_1.gShadowMatrix.data[_17345 + 1] * _17344.y)) + (DeferredShadows_1.gShadowMatrix.data[_17345 + 2] * _17344.z)) + DeferredShadows_1.gShadowMatrix.data[_17345 + 3];
                            float _17368 = _17367.w;
                            if (_17368 <= 0.0)
                            {
                                _17299 = 1.0;
                                break;
                            }
                            vec3 _17374 = _17367.xyz / vec3(_17368);
                            float _17379 = _17374.z;
                            if (_17379 >= 1.0)
                            {
                                _17303 = true;
                            }
                            else
                            {
                                _17303 = _17374.x < DeferredShadows_1.gShadowRect.data[_17312].x;
                            }
                            if (_17303)
                            {
                                _17303 = true;
                            }
                            else
                            {
                                _17303 = _17374.y < DeferredShadows_1.gShadowRect.data[_17312].y;
                            }
                            if (_17303)
                            {
                                _17303 = true;
                            }
                            else
                            {
                                _17303 = _17374.x > DeferredShadows_1.gShadowRect.data[_17312].z;
                            }
                            if (_17303)
                            {
                                _17303 = true;
                            }
                            else
                            {
                                _17303 = _17374.y > DeferredShadows_1.gShadowRect.data[_17312].w;
                            }
                            if (_17303)
                            {
                                _17299 = 1.0;
                                break;
                            }
                            float _17413 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17421 = vec4(DeferredShadows_1.gShadowRect.data[_17312].xy + vec2(_17413), DeferredShadows_1.gShadowRect.data[_17312].zw - vec2(_17413));
                            _20209 = _17421;
                            _20210 = -1.0;
                            _20211 = _17379;
                            vec2 _17424 = _17374.xy;
                            _19332 = _17424;
                            _19333 = DeferredShadows_1.gShadowParams.x;
                            _19334 = _17331;
                            _19335 = DeferredShadows_1.gShadowParams.z;
                            _19336 = -1.0;
                            _20230 = _17421;
                            _20231 = -1.0;
                            _20232 = _17379;
                            _19359 = _17424;
                            _19360 = DeferredShadows_1.gShadowParams.x;
                            _19361 = _17331;
                            _19362 = DeferredShadows_1.gShadowParams.z;
                            _19363 = -1.0;
                        }
                        do
                        {
                            if (_19336 >= 0.0)
                            {
                                _18018 = _19336;
                                break;
                            }
                            do
                            {
                                if (_19334 == 1)
                                {
                                    float _18045 = _19335 * _19333;
                                    float _18046 = _18045 * 0.5;
                                    float _18047 = _18045 * (-0.5);
                                    do
                                    {
                                        vec2 _18143 = clamp(_19332 + vec2(_18047), _20209.xy, _20209.zw);
                                        if (_20210 < 0.0)
                                        {
                                            _18136 = texture(tex8, vec3(_18143, _20211));
                                            break;
                                        }
                                        _18136 = texture(tex9, vec4(vec3(_18143, _20210), _20211));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18165 = clamp(_19332 + vec2(_18046, _18047), _20209.xy, _20209.zw);
                                        if (_20210 < 0.0)
                                        {
                                            _18158 = texture(tex8, vec3(_18165, _20211));
                                            break;
                                        }
                                        _18158 = texture(tex9, vec4(vec3(_18165, _20210), _20211));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18187 = clamp(_19332 + vec2(_18047, _18046), _20209.xy, _20209.zw);
                                        if (_20210 < 0.0)
                                        {
                                            _18180 = texture(tex8, vec3(_18187, _20211));
                                            break;
                                        }
                                        _18180 = texture(tex9, vec4(vec3(_18187, _20210), _20211));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18209 = clamp(_19332 + vec2(_18046), _20209.xy, _20209.zw);
                                        if (_20210 < 0.0)
                                        {
                                            _18202 = texture(tex8, vec3(_18209, _20211));
                                            break;
                                        }
                                        _18202 = texture(tex9, vec4(vec3(_18209, _20210), _20211));
                                        break;
                                    } while(false);
                                    _18035 = (((_18136 + _18158) + _18180) + _18202) * 0.25;
                                    break;
                                }
                                if (_19334 == 2)
                                {
                                    int _18037 = -1;
                                    float _18038 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18037 <= 1))
                                        {
                                            break;
                                        }
                                        int _18039 = -1;
                                        for (;;)
                                        {
                                            if (!(_18039 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18231 = clamp(_19332 + (vec2(float(_18039), float(_18037)) * (_19335 * _19333)), _20209.xy, _20209.zw);
                                                if (_20210 < 0.0)
                                                {
                                                    _18224 = texture(tex8, vec3(_18231, _20211));
                                                    break;
                                                }
                                                _18224 = texture(tex9, vec4(vec3(_18231, _20210), _20211));
                                                break;
                                            } while(false);
                                            _18039++;
                                            _18038 += _18224;
                                            continue;
                                        }
                                        _18037++;
                                        continue;
                                    }
                                    _18035 = _18038 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19334 >= 3)
                                {
                                    _18036 = _19334 <= 5;
                                }
                                else
                                {
                                    _18036 = false;
                                }
                                if (_18036)
                                {
                                    int _18118 = 3 + (2 * (_19334 - 3));
                                    vec2 _18257 = (_19332 / vec2(_19333)) + vec2(0.5);
                                    vec2 _18258 = floor(_18257);
                                    vec2 _18259 = _18257 - _18258;
                                    vec2 _18262 = (_18258 - vec2(0.5)) * _19333;
                                    float _18263 = _18259.x;
                                    if (_18118 == 3)
                                    {
                                        float _18378 = 2.0 * _18263;
                                        float _18379 = 3.0 - _18378;
                                        float _18380 = 1.0 + _18378;
                                        _18245 = vec4(_18379, _18380, 0.0, 0.0);
                                        _18246 = vec4(((2.0 - _18263) / _18379) - 1.0, (_18263 / _18380) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18118 == 5)
                                        {
                                            float _18363 = 3.0 * _18263;
                                            float _18364 = 4.0 - _18363;
                                            float _18365 = 1.0 + _18363;
                                            _18245 = vec4(_18364, 7.0, _18365, 0.0);
                                            _18246 = vec4(((3.0 - (2.0 * _18263)) / _18364) - 2.0, (3.0 + _18263) * 0.14285714924335479736328125, (_18263 / _18365) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18337 = 5.0 * _18263;
                                            float _18338 = _18337 - 6.0;
                                            float _18339 = 11.0 * _18263;
                                            float _18340 = _18339 - 28.0;
                                            float _18342 = (-17.0) - _18339;
                                            float _18344 = (-1.0) - _18337;
                                            _18245 = vec4(_18338, _18340, _18342, _18344);
                                            float _18346 = 4.0 * _18263;
                                            _18246 = vec4(((_18346 - 5.0) / _18338) - 3.0, ((_18346 - 16.0) / _18340) - 1.0, (((-5.0) - (7.0 * _18263)) / _18342) + 1.0, ((-_18263) / _18344) + 3.0);
                                        }
                                    }
                                    float _18265 = _18259.y;
                                    if (_18118 == 3)
                                    {
                                        float _18435 = 2.0 * _18265;
                                        float _18436 = 3.0 - _18435;
                                        float _18437 = 1.0 + _18435;
                                        _18247 = vec4(_18436, _18437, 0.0, 0.0);
                                        _18248 = vec4(((2.0 - _18265) / _18436) - 1.0, (_18265 / _18437) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18118 == 5)
                                        {
                                            float _18420 = 3.0 * _18265;
                                            float _18421 = 4.0 - _18420;
                                            float _18422 = 1.0 + _18420;
                                            _18247 = vec4(_18421, 7.0, _18422, 0.0);
                                            _18248 = vec4(((3.0 - (2.0 * _18265)) / _18421) - 2.0, (3.0 + _18265) * 0.14285714924335479736328125, (_18265 / _18422) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18394 = 5.0 * _18265;
                                            float _18395 = _18394 - 6.0;
                                            float _18396 = 11.0 * _18265;
                                            float _18397 = _18396 - 28.0;
                                            float _18399 = (-17.0) - _18396;
                                            float _18401 = (-1.0) - _18394;
                                            _18247 = vec4(_18395, _18397, _18399, _18401);
                                            float _18403 = 4.0 * _18265;
                                            _18248 = vec4(((_18403 - 5.0) / _18395) - 3.0, ((_18403 - 16.0) / _18397) - 1.0, (((-5.0) - (7.0 * _18265)) / _18399) + 1.0, ((-_18265) / _18401) + 3.0);
                                        }
                                    }
                                    int _18268 = (_18118 / 2) + 1;
                                    int _18249 = 0;
                                    float _18250 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18249 < 4))
                                        {
                                            break;
                                        }
                                        if (_18249 >= _18268)
                                        {
                                            break;
                                        }
                                        int _18251 = 0;
                                        for (;;)
                                        {
                                            if (!(_18251 < 4))
                                            {
                                                break;
                                            }
                                            if (_18251 >= _18268)
                                            {
                                                break;
                                            }
                                            int _18293 = _18251;
                                            do
                                            {
                                                vec2 _18454 = clamp(_18262 + (vec2(_18246[_18293], _18248[_18249]) * _19333), _20209.xy, _20209.zw);
                                                if (_20210 < 0.0)
                                                {
                                                    _18447 = texture(tex8, vec3(_18454, _20211));
                                                    break;
                                                }
                                                _18447 = texture(tex9, vec4(vec3(_18454, _20210), _20211));
                                                break;
                                            } while(false);
                                            _18251++;
                                            _18250 += ((_18245[_18293] * _18247[_18249]) * _18447);
                                            continue;
                                        }
                                        _18249++;
                                        continue;
                                    }
                                    _18035 = _18250 / (dot(_18245, vec4(1.0)) * dot(_18247, vec4(1.0)));
                                    break;
                                }
                                if (_19334 == 6)
                                {
                                    int _18128 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18129 = _19335 * _19333;
                                    float _18473 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18468 = 0;
                                    float _18469 = 0.0;
                                    float _18474 = float(_18128);
                                    for (;;)
                                    {
                                        if (!(_18468 < 32))
                                        {
                                            break;
                                        }
                                        if (_18468 >= _18128)
                                        {
                                            break;
                                        }
                                        float _18495 = (float(_18468) * 2.3999631404876708984375) + _18473;
                                        do
                                        {
                                            vec2 _18528 = clamp(_19332 + (vec2(cos(_18495), sin(_18495)) * (sqrt((float(_18468) + 0.5) / _18474) * _18129)), _20209.xy, _20209.zw);
                                            if (_20210 < 0.0)
                                            {
                                                _18521 = texture(tex8, vec3(_18528, _20211));
                                                break;
                                            }
                                            _18521 = texture(tex9, vec4(vec3(_18528, _20210), _20211));
                                            break;
                                        } while(false);
                                        _18468++;
                                        _18469 += _18521;
                                        continue;
                                    }
                                    _18035 = _18469 / _18474;
                                    break;
                                }
                                do
                                {
                                    vec2 _18550 = clamp(_19332, _20209.xy, _20209.zw);
                                    if (_20210 < 0.0)
                                    {
                                        _18543 = texture(tex8, vec3(_18550, _20211));
                                        break;
                                    }
                                    _18543 = texture(tex9, vec4(vec3(_18550, _20210), _20211));
                                    break;
                                } while(false);
                                _18035 = _18543;
                                break;
                            } while(false);
                            _18018 = _18035;
                            break;
                        } while(false);
                        if (_17302 > 0.0)
                        {
                            do
                            {
                                if (_19363 >= 0.0)
                                {
                                    _18565 = _19363;
                                    break;
                                }
                                do
                                {
                                    if (_19361 == 1)
                                    {
                                        float _18592 = _19362 * _19360;
                                        float _18593 = _18592 * 0.5;
                                        float _18594 = _18592 * (-0.5);
                                        do
                                        {
                                            vec2 _18690 = clamp(_19359 + vec2(_18594), _20230.xy, _20230.zw);
                                            if (_20231 < 0.0)
                                            {
                                                _18683 = texture(tex8, vec3(_18690, _20232));
                                                break;
                                            }
                                            _18683 = texture(tex9, vec4(vec3(_18690, _20231), _20232));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18712 = clamp(_19359 + vec2(_18593, _18594), _20230.xy, _20230.zw);
                                            if (_20231 < 0.0)
                                            {
                                                _18705 = texture(tex8, vec3(_18712, _20232));
                                                break;
                                            }
                                            _18705 = texture(tex9, vec4(vec3(_18712, _20231), _20232));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18734 = clamp(_19359 + vec2(_18594, _18593), _20230.xy, _20230.zw);
                                            if (_20231 < 0.0)
                                            {
                                                _18727 = texture(tex8, vec3(_18734, _20232));
                                                break;
                                            }
                                            _18727 = texture(tex9, vec4(vec3(_18734, _20231), _20232));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18756 = clamp(_19359 + vec2(_18593), _20230.xy, _20230.zw);
                                            if (_20231 < 0.0)
                                            {
                                                _18749 = texture(tex8, vec3(_18756, _20232));
                                                break;
                                            }
                                            _18749 = texture(tex9, vec4(vec3(_18756, _20231), _20232));
                                            break;
                                        } while(false);
                                        _18582 = (((_18683 + _18705) + _18727) + _18749) * 0.25;
                                        break;
                                    }
                                    if (_19361 == 2)
                                    {
                                        int _18584 = -1;
                                        float _18585 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18584 <= 1))
                                            {
                                                break;
                                            }
                                            int _18586 = -1;
                                            for (;;)
                                            {
                                                if (!(_18586 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18778 = clamp(_19359 + (vec2(float(_18586), float(_18584)) * (_19362 * _19360)), _20230.xy, _20230.zw);
                                                    if (_20231 < 0.0)
                                                    {
                                                        _18771 = texture(tex8, vec3(_18778, _20232));
                                                        break;
                                                    }
                                                    _18771 = texture(tex9, vec4(vec3(_18778, _20231), _20232));
                                                    break;
                                                } while(false);
                                                _18586++;
                                                _18585 += _18771;
                                                continue;
                                            }
                                            _18584++;
                                            continue;
                                        }
                                        _18582 = _18585 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19361 >= 3)
                                    {
                                        _18583 = _19361 <= 5;
                                    }
                                    else
                                    {
                                        _18583 = false;
                                    }
                                    if (_18583)
                                    {
                                        int _18665 = 3 + (2 * (_19361 - 3));
                                        vec2 _18804 = (_19359 / vec2(_19360)) + vec2(0.5);
                                        vec2 _18805 = floor(_18804);
                                        vec2 _18806 = _18804 - _18805;
                                        vec2 _18809 = (_18805 - vec2(0.5)) * _19360;
                                        float _18810 = _18806.x;
                                        if (_18665 == 3)
                                        {
                                            float _18925 = 2.0 * _18810;
                                            float _18926 = 3.0 - _18925;
                                            float _18927 = 1.0 + _18925;
                                            _18792 = vec4(_18926, _18927, 0.0, 0.0);
                                            _18793 = vec4(((2.0 - _18810) / _18926) - 1.0, (_18810 / _18927) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18665 == 5)
                                            {
                                                float _18910 = 3.0 * _18810;
                                                float _18911 = 4.0 - _18910;
                                                float _18912 = 1.0 + _18910;
                                                _18792 = vec4(_18911, 7.0, _18912, 0.0);
                                                _18793 = vec4(((3.0 - (2.0 * _18810)) / _18911) - 2.0, (3.0 + _18810) * 0.14285714924335479736328125, (_18810 / _18912) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18884 = 5.0 * _18810;
                                                float _18885 = _18884 - 6.0;
                                                float _18886 = 11.0 * _18810;
                                                float _18887 = _18886 - 28.0;
                                                float _18889 = (-17.0) - _18886;
                                                float _18891 = (-1.0) - _18884;
                                                _18792 = vec4(_18885, _18887, _18889, _18891);
                                                float _18893 = 4.0 * _18810;
                                                _18793 = vec4(((_18893 - 5.0) / _18885) - 3.0, ((_18893 - 16.0) / _18887) - 1.0, (((-5.0) - (7.0 * _18810)) / _18889) + 1.0, ((-_18810) / _18891) + 3.0);
                                            }
                                        }
                                        float _18812 = _18806.y;
                                        if (_18665 == 3)
                                        {
                                            float _18982 = 2.0 * _18812;
                                            float _18983 = 3.0 - _18982;
                                            float _18984 = 1.0 + _18982;
                                            _18794 = vec4(_18983, _18984, 0.0, 0.0);
                                            _18795 = vec4(((2.0 - _18812) / _18983) - 1.0, (_18812 / _18984) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18665 == 5)
                                            {
                                                float _18967 = 3.0 * _18812;
                                                float _18968 = 4.0 - _18967;
                                                float _18969 = 1.0 + _18967;
                                                _18794 = vec4(_18968, 7.0, _18969, 0.0);
                                                _18795 = vec4(((3.0 - (2.0 * _18812)) / _18968) - 2.0, (3.0 + _18812) * 0.14285714924335479736328125, (_18812 / _18969) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18941 = 5.0 * _18812;
                                                float _18942 = _18941 - 6.0;
                                                float _18943 = 11.0 * _18812;
                                                float _18944 = _18943 - 28.0;
                                                float _18946 = (-17.0) - _18943;
                                                float _18948 = (-1.0) - _18941;
                                                _18794 = vec4(_18942, _18944, _18946, _18948);
                                                float _18950 = 4.0 * _18812;
                                                _18795 = vec4(((_18950 - 5.0) / _18942) - 3.0, ((_18950 - 16.0) / _18944) - 1.0, (((-5.0) - (7.0 * _18812)) / _18946) + 1.0, ((-_18812) / _18948) + 3.0);
                                            }
                                        }
                                        int _18815 = (_18665 / 2) + 1;
                                        int _18796 = 0;
                                        float _18797 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18796 < 4))
                                            {
                                                break;
                                            }
                                            if (_18796 >= _18815)
                                            {
                                                break;
                                            }
                                            int _18798 = 0;
                                            for (;;)
                                            {
                                                if (!(_18798 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18798 >= _18815)
                                                {
                                                    break;
                                                }
                                                int _18840 = _18798;
                                                do
                                                {
                                                    vec2 _19001 = clamp(_18809 + (vec2(_18793[_18840], _18795[_18796]) * _19360), _20230.xy, _20230.zw);
                                                    if (_20231 < 0.0)
                                                    {
                                                        _18994 = texture(tex8, vec3(_19001, _20232));
                                                        break;
                                                    }
                                                    _18994 = texture(tex9, vec4(vec3(_19001, _20231), _20232));
                                                    break;
                                                } while(false);
                                                _18798++;
                                                _18797 += ((_18792[_18840] * _18794[_18796]) * _18994);
                                                continue;
                                            }
                                            _18796++;
                                            continue;
                                        }
                                        _18582 = _18797 / (dot(_18792, vec4(1.0)) * dot(_18794, vec4(1.0)));
                                        break;
                                    }
                                    if (_19361 == 6)
                                    {
                                        int _18675 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18676 = _19362 * _19360;
                                        float _19020 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19015 = 0;
                                        float _19016 = 0.0;
                                        float _19021 = float(_18675);
                                        for (;;)
                                        {
                                            if (!(_19015 < 32))
                                            {
                                                break;
                                            }
                                            if (_19015 >= _18675)
                                            {
                                                break;
                                            }
                                            float _19042 = (float(_19015) * 2.3999631404876708984375) + _19020;
                                            do
                                            {
                                                vec2 _19075 = clamp(_19359 + (vec2(cos(_19042), sin(_19042)) * (sqrt((float(_19015) + 0.5) / _19021) * _18676)), _20230.xy, _20230.zw);
                                                if (_20231 < 0.0)
                                                {
                                                    _19068 = texture(tex8, vec3(_19075, _20232));
                                                    break;
                                                }
                                                _19068 = texture(tex9, vec4(vec3(_19075, _20231), _20232));
                                                break;
                                            } while(false);
                                            _19015++;
                                            _19016 += _19068;
                                            continue;
                                        }
                                        _18582 = _19016 / _19021;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19097 = clamp(_19359, _20230.xy, _20230.zw);
                                        if (_20231 < 0.0)
                                        {
                                            _19090 = texture(tex8, vec3(_19097, _20232));
                                            break;
                                        }
                                        _19090 = texture(tex9, vec4(vec3(_19097, _20231), _20232));
                                        break;
                                    } while(false);
                                    _18582 = _19090;
                                    break;
                                } while(false);
                                _18565 = _18582;
                                break;
                            } while(false);
                            _17304 = mix(_18018, _18565, _17302);
                        }
                        else
                        {
                            _17304 = _18018;
                        }
                        _17299 = mix(1.0, _17304, SceneLights_1.gObjectLights.data[_16886].shadow.y);
                        break;
                    } while(false);
                    _16887 = _17299;
                }
                else
                {
                    _16887 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16886].shadow.x + 0.5) - 1) == 16)
                {
                    _16885 = _16887;
                }
                do
                {
                    int _19119 = int(SceneLights_1.gObjectLights.data[_16886].color.w);
                    if (_19119 == 3)
                    {
                        _19114 = -SceneLights_1.gObjectLights.data[_16886].direction.xyz;
                        _19112 = 0.0;
                        _19113 = 1.0;
                    }
                    else
                    {
                        vec3 _19124 = SceneLights_1.gObjectLights.data[_16886].position.xyz - vView.xyz;
                        float _19126 = max(length(_19124), 9.9999999747524270787835121154785e-07);
                        if (_19126 >= SceneLights_1.gObjectLights.data[_16886].position.w)
                        {
                            break;
                        }
                        vec3 _19132 = _19124 / vec3(_19126);
                        float _19133 = _19126 / SceneLights_1.gObjectLights.data[_16886].position.w;
                        float _19138 = clamp(1.0 - (((_19133 * _19133) * _19133) * _19133), 0.0, 1.0);
                        float _19150 = (_19138 * _19138) / max((SceneLights_1.gObjectLights.data[_16886].attenuation.x + (SceneLights_1.gObjectLights.data[_16886].attenuation.y * _19126)) + ((SceneLights_1.gObjectLights.data[_16886].attenuation.z * _19126) * _19126), 9.9999999747524270787835121154785e-07);
                        if (_19119 == 2)
                        {
                            float _19192 = dot(-_19132, SceneLights_1.gObjectLights.data[_16886].direction.xyz);
                            if (_19192 <= SceneLights_1.gObjectLights.data[_16886].spot.y)
                            {
                                break;
                            }
                            if (_19192 < SceneLights_1.gObjectLights.data[_16886].spot.x)
                            {
                                _19113 = _19150 * pow(max((_19192 - SceneLights_1.gObjectLights.data[_16886].spot.y) / max(SceneLights_1.gObjectLights.data[_16886].spot.x - SceneLights_1.gObjectLights.data[_16886].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16886].direction.w);
                            }
                            else
                            {
                                _19113 = _19150;
                            }
                            _19112 = 0.0;
                        }
                        else
                        {
                            if (_19119 == 4)
                            {
                                vec3 _19157 = -_19124;
                                float _19160 = dot(_19157, SceneLights_1.gObjectLights.data[_16886].direction.xyz);
                                if (_19160 <= SceneLights_1.gObjectLights.data[_16886].attenuation.w)
                                {
                                    break;
                                }
                                float _19172 = sqrt(SceneLights_1.gObjectLights.data[_16886].attenuation.w * 0.5);
                                if (_19172 > 0.0)
                                {
                                    _19112 = smoothstep(SceneLights_1.gObjectLights.data[_16886].attenuation.w, SceneLights_1.gObjectLights.data[_16886].attenuation.w + _19172, _19160);
                                }
                                else
                                {
                                    _19112 = 1.0;
                                }
                                float _19180 = dot(_19157, cross(SceneLights_1.gObjectLights.data[_16886].direction.xyz, SceneLights_1.gObjectLights.data[_16886].up.xyz) * SceneLights_1.gObjectLights.data[_16886].up.w) / _19160;
                                float _19182 = dot(_19157, SceneLights_1.gObjectLights.data[_16886].up.xyz) / _19160;
                                float _19263 = SceneLights_1.gObjectLights.data[_16886].beam.y + (SceneLights_1.gObjectLights.data[_16886].beam.w * clamp(_19180 / SceneLights_1.gObjectLights.data[_16886].shape.z, 0.0, 1.0));
                                float _19280 = SceneLights_1.gObjectLights.data[_16886].spot.y / max(abs(_19182 - SceneLights_1.gObjectLights.data[_16886].spot.x), SceneLights_1.gObjectLights.data[_16886].spot.y);
                                float _19184 = _19112;
                                _19112 = max(0.0, SceneLights_1.gObjectLights.data[_16886].direction.w);
                                _19113 = _19150 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16886].shape.x, SceneLights_1.gObjectLights.data[_16886].beam.x, abs(_19180))) * (1.0 - smoothstep(_19263 - SceneLights_1.gObjectLights.data[_16886].spot.w, _19263 + SceneLights_1.gObjectLights.data[_16886].spot.w, _19182))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16886].shape.y, SceneLights_1.gObjectLights.data[_16886].beam.z, -_19182))) * mix(SceneLights_1.gObjectLights.data[_16886].shape.w, 1.0, _19280 * _19280)) * _19184);
                            }
                            else
                            {
                                _19112 = 0.0;
                                _19113 = _19150;
                            }
                        }
                        _19114 = _19132;
                    }
                    float _19218 = _19113 * _16887;
                    float _19220 = dot(_5355, _19114);
                    float _19225 = (_19220 + _19112) / (1.0 + _19112);
                    if (_19225 <= 0.0)
                    {
                        break;
                    }
                    _16883 += ((SceneLights_1.gObjectLights.data[_16886].color.xyz * _19225) * _19218);
                    if (_19220 <= 0.0)
                    {
                        break;
                    }
                    _16884 += ((SceneLights_1.gObjectLights.data[_16886].color.xyz * pow(max(dot(_5355, normalize(_19114 + _16932)), 0.0), _16936)) * _19218);
                    break;
                } while(false);
                _16886++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16887 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16887 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16881 = max(_17284 - (_17239 * ((1.0 - _16885) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16882 = _20199 * (1.0 - ((1.0 - _16885) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16881 = _17284;
                _16882 = _20199;
            }
            _16881 = (_16881 + (max(_17194 - _17239, vec3(0.0)) * min(_16883, vec3(1.0)))) + min(_16884 * _16887, vec3(1.0));
        }
        else
        {
            _16882 = _20199;
            _16881 = _17194;
        }
        vec3 _19292 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19294 = _19292 * vec3(0.077399380505084991455078125);
        vec3 _19299 = pow((_19292 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19287;
        if (_19292.x <= 0.040449999272823333740234375)
        {
            _19287 = _19294.x;
        }
        else
        {
            _19287 = _19299.x;
        }
        float _19288;
        if (_19292.y <= 0.040449999272823333740234375)
        {
            _19288 = _19294.y;
        }
        else
        {
            _19288 = _19299.y;
        }
        float _19289;
        if (_19292.z <= 0.040449999272823333740234375)
        {
            _19289 = _19294.z;
        }
        else
        {
            _19289 = _19299.z;
        }
        _16880 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19287, _19288, _19289), _16881 + _16882, vec3(_17040)), _20196.w);
        break;
    } while(false);
    rhi_FragColor = _16880;
}

