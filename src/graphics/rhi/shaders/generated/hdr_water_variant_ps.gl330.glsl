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
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _17510 = false;
    bool _14362 = false;
    bool _14155 = false;
    bool _13450 = false;
    bool _11633 = false;
    bool _11426 = false;
    bool _10721 = false;
    bool _8904 = false;
    bool _8697 = false;
    bool _7992 = false;
    vec3 _5399 = dFdx(vView.xyz);
    vec3 _5402 = dFdy(vView.xyz);
    vec3 _5374 = normalize(cross(_5399, _5402));
    vec3 _5368;
    if (dot(_5374, vView.xyz) > 0.0)
    {
        _5368 = -_5374;
    }
    else
    {
        _5368 = _5374;
    }
    float _5381 = length(vNormal.xyz);
    if (_5381 > 9.9999999747524270787835121154785e-07)
    {
        _5368 = vNormal.xyz / vec3(_5381);
    }
    else
    {
        _5368 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5368, _5368) < (-0.89999997615814208984375))
    {
        _5368 = -_5368;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5404;
    do
    {
        int _5405;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5405 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5405 = -1;
        }
        bool _5406;
        if (_5405 >= 0)
        {
            _5406 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5406 = false;
        }
        if (_5406)
        {
            float _5440 = (SceneMaterial_1.gMatParams.z * float(_5405)) * 0.0039215688593685626983642578125;
            float _5407;
            if (_5440 > 0.9900000095367431640625)
            {
                _5407 = 1.0;
            }
            else
            {
                _5407 = _5440;
            }
            _5404 = _5407;
            break;
        }
        _5404 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5404);
    bool _5469 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5676 = dFdx(vView.xyz);
    vec3 _5679 = dFdy(vView.xyz);
    vec3 _5474 = cross(_5676, _5679);
    bool _5475 = STAGES > 0;
    vec4 _5452;
    if (_5475)
    {
        if (S0_TEX != 0)
        {
            vec2 _5680;
            if (S0_UV == 1)
            {
                _5680 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5680 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5680 = vUv3;
                    }
                    else
                    {
                        _5680 = vUv0;
                    }
                }
            }
            _5452 = texture(tex0, _5680);
        }
        else
        {
            _5452 = vec4(1.0);
        }
    }
    else
    {
        _5452 = vec4(1.0);
    }
    bool _5487 = STAGES > 1;
    vec4 _5453;
    vec2 _5454;
    if (_5487)
    {
        if (S1_TEX != 0)
        {
            vec2 _5700;
            if (S1_UV == 1)
            {
                _5700 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5700 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5700 = vUv3;
                    }
                    else
                    {
                        _5700 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5720;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5739 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5742 = cos(_5739) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5744 = sin(_5739) * SceneMaterial_1.gStageBump.data[0].x;
                        _5720 = vec4(_5742, _5744, -_5744, _5742);
                    }
                    else
                    {
                        _5720 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5756 = ((_5452.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5758 = _5756.x;
                    float _5761 = _5756.y;
                    _5454 = _5700 + vec2((_5720.x * _5758) + (_5720.z * _5761), (_5720.y * _5758) + (_5720.w * _5761));
                }
                else
                {
                    _5454 = _5700;
                }
            }
            else
            {
                _5454 = _5700;
            }
            _5453 = texture(tex1, _5454);
        }
        else
        {
            _5453 = vec4(1.0);
        }
    }
    else
    {
        _5453 = vec4(1.0);
    }
    bool _5512 = STAGES > 2;
    vec4 _5455;
    if (_5512)
    {
        if (S2_TEX != 0)
        {
            vec2 _5770;
            if (S2_UV == 1)
            {
                _5770 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5770 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5770 = vUv3;
                    }
                    else
                    {
                        _5770 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5790;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5809 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5812 = cos(_5809) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5814 = sin(_5809) * SceneMaterial_1.gStageBump.data[1].x;
                        _5790 = vec4(_5812, _5814, -_5814, _5812);
                    }
                    else
                    {
                        _5790 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5826 = ((_5453.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5828 = _5826.x;
                    float _5831 = _5826.y;
                    _5454 = _5770 + vec2((_5790.x * _5828) + (_5790.z * _5831), (_5790.y * _5828) + (_5790.w * _5831));
                }
                else
                {
                    _5454 = _5770;
                }
            }
            else
            {
                _5454 = _5770;
            }
            _5455 = texture(tex2, _5454);
        }
        else
        {
            _5455 = vec4(1.0);
        }
    }
    else
    {
        _5455 = vec4(1.0);
    }
    bool _5537 = STAGES > 3;
    vec4 _5456;
    if (_5537)
    {
        if (S3_TEX != 0)
        {
            vec2 _5840;
            if (S3_UV == 1)
            {
                _5840 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5840 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5840 = vUv3;
                    }
                    else
                    {
                        _5840 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5860;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5879 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5882 = cos(_5879) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5884 = sin(_5879) * SceneMaterial_1.gStageBump.data[2].x;
                        _5860 = vec4(_5882, _5884, -_5884, _5882);
                    }
                    else
                    {
                        _5860 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5896 = ((_5455.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5898 = _5896.x;
                    float _5901 = _5896.y;
                    _5454 = _5840 + vec2((_5860.x * _5898) + (_5860.z * _5901), (_5860.y * _5898) + (_5860.w * _5901));
                }
                else
                {
                    _5454 = _5840;
                }
            }
            else
            {
                _5454 = _5840;
            }
            _5456 = texture(tex3, _5454);
        }
        else
        {
            _5456 = vec4(1.0);
        }
    }
    else
    {
        _5456 = vec4(1.0);
    }
    if (_5475)
    {
        if (S0_TEX == 2)
        {
            if (_5452.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5487)
    {
        if (S1_TEX == 2)
        {
            if (_5453.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5512)
    {
        if (S2_TEX == 2)
        {
            if (_5455.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5537)
    {
        if (S3_TEX == 2)
        {
            if (_5456.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5457;
    if (_5469)
    {
        _5457 = S0_COLOR_OP != 22;
    }
    else
    {
        _5457 = false;
    }
    vec4 _5910;
    if (_5457)
    {
        vec3 _5959 = clamp(_5452.xyz, vec3(0.0), vec3(1.0));
        vec3 _5927 = _5959 * 12.9200000762939453125;
        vec3 _5931 = (pow(_5959, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5921;
        if (_5959.x <= 0.003130800090730190277099609375)
        {
            _5921 = _5927.x;
        }
        else
        {
            _5921 = _5931.x;
        }
        float _5922;
        if (_5959.y <= 0.003130800090730190277099609375)
        {
            _5922 = _5927.y;
        }
        else
        {
            _5922 = _5931.y;
        }
        float _5923;
        if (_5959.z <= 0.003130800090730190277099609375)
        {
            _5923 = _5927.z;
        }
        else
        {
            _5923 = _5931.z;
        }
        _5910 = vec4(vec3(_5921, _5922, _5923), _5452.w);
    }
    else
    {
        _5910 = _5452;
    }
    bool _5960;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5960 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5960 = false;
    }
    vec4 _5961;
    if (_5960)
    {
        _5961 = vec4(0.0, 0.0, 0.0, _5910.w);
    }
    else
    {
        _5961 = _5910;
    }
    if (_5469)
    {
        _5457 = S1_COLOR_OP != 22;
    }
    else
    {
        _5457 = false;
    }
    vec4 _5988;
    if (_5457)
    {
        vec3 _6037 = clamp(_5453.xyz, vec3(0.0), vec3(1.0));
        vec3 _6005 = _6037 * 12.9200000762939453125;
        vec3 _6009 = (pow(_6037, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5999;
        if (_6037.x <= 0.003130800090730190277099609375)
        {
            _5999 = _6005.x;
        }
        else
        {
            _5999 = _6009.x;
        }
        float _6000;
        if (_6037.y <= 0.003130800090730190277099609375)
        {
            _6000 = _6005.y;
        }
        else
        {
            _6000 = _6009.y;
        }
        float _6001;
        if (_6037.z <= 0.003130800090730190277099609375)
        {
            _6001 = _6005.z;
        }
        else
        {
            _6001 = _6009.z;
        }
        _5988 = vec4(vec3(_5999, _6000, _6001), _5453.w);
    }
    else
    {
        _5988 = _5453;
    }
    bool _6038;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6038 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6038 = false;
    }
    vec4 _6039;
    if (_6038)
    {
        _6039 = vec4(0.0, 0.0, 0.0, _5988.w);
    }
    else
    {
        _6039 = _5988;
    }
    vec4 _5458 = _6039;
    if (_5469)
    {
        _5457 = S2_COLOR_OP != 22;
    }
    else
    {
        _5457 = false;
    }
    vec4 _6066;
    if (_5457)
    {
        vec3 _6115 = clamp(_5455.xyz, vec3(0.0), vec3(1.0));
        vec3 _6083 = _6115 * 12.9200000762939453125;
        vec3 _6087 = (pow(_6115, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6077;
        if (_6115.x <= 0.003130800090730190277099609375)
        {
            _6077 = _6083.x;
        }
        else
        {
            _6077 = _6087.x;
        }
        float _6078;
        if (_6115.y <= 0.003130800090730190277099609375)
        {
            _6078 = _6083.y;
        }
        else
        {
            _6078 = _6087.y;
        }
        float _6079;
        if (_6115.z <= 0.003130800090730190277099609375)
        {
            _6079 = _6083.z;
        }
        else
        {
            _6079 = _6087.z;
        }
        _6066 = vec4(vec3(_6077, _6078, _6079), _5455.w);
    }
    else
    {
        _6066 = _5455;
    }
    bool _6116;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6116 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6116 = false;
    }
    vec4 _6117;
    if (_6116)
    {
        _6117 = vec4(0.0, 0.0, 0.0, _6066.w);
    }
    else
    {
        _6117 = _6066;
    }
    vec4 _5459 = _6117;
    vec4 _6144;
    if (_5469)
    {
        vec3 _6193 = clamp(_5456.xyz, vec3(0.0), vec3(1.0));
        vec3 _6161 = _6193 * 12.9200000762939453125;
        vec3 _6165 = (pow(_6193, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6155;
        if (_6193.x <= 0.003130800090730190277099609375)
        {
            _6155 = _6161.x;
        }
        else
        {
            _6155 = _6165.x;
        }
        float _6156;
        if (_6193.y <= 0.003130800090730190277099609375)
        {
            _6156 = _6161.y;
        }
        else
        {
            _6156 = _6165.y;
        }
        float _6157;
        if (_6193.z <= 0.003130800090730190277099609375)
        {
            _6157 = _6161.z;
        }
        else
        {
            _6157 = _6165.z;
        }
        _6144 = vec4(vec3(_6155, _6156, _6157), _5456.w);
    }
    else
    {
        _6144 = _5456;
    }
    bool _6194;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6194 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6194 = false;
    }
    vec4 _6195;
    if (_6194)
    {
        _6195 = vec4(0.0, 0.0, 0.0, _6144.w);
    }
    else
    {
        _6195 = _6144;
    }
    vec4 _5460 = _6195;
    vec3 _5461 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6238 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6223;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6306;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6325 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6328 = cos(_6325) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6330 = sin(_6325) * SceneMaterial_1.gStageBump.data[0].x;
                    _6306 = vec4(_6328, _6330, -_6330, _6328);
                }
                else
                {
                    _6306 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6342 = ((_5452.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6344 = _6342.x;
                float _6347 = _6342.y;
                _6223 = vec2((_6306.x * _6344) + (_6306.z * _6347), (_6306.y * _6344) + (_6306.w * _6347));
            }
            else
            {
                _6223 = vec2(0.0);
            }
        }
        else
        {
            _6223 = vec2(0.0);
        }
        vec2 _6224;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6356;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6375 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6378 = cos(_6375) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6380 = sin(_6375) * SceneMaterial_1.gStageBump.data[1].x;
                    _6356 = vec4(_6378, _6380, -_6380, _6378);
                }
                else
                {
                    _6356 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6392 = ((_5453.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6394 = _6392.x;
                float _6397 = _6392.y;
                _6224 = vec2((_6356.x * _6394) + (_6356.z * _6397), (_6356.y * _6394) + (_6356.w * _6397));
            }
            else
            {
                _6224 = vec2(0.0);
            }
        }
        else
        {
            _6224 = vec2(0.0);
        }
        vec2 _6225;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6406;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6425 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6428 = cos(_6425) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6430 = sin(_6425) * SceneMaterial_1.gStageBump.data[2].x;
                    _6406 = vec4(_6428, _6430, -_6430, _6428);
                }
                else
                {
                    _6406 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6442 = ((_5455.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6444 = _6442.x;
                float _6447 = _6442.y;
                _6225 = vec2((_6406.x * _6444) + (_6406.z * _6447), (_6406.y * _6444) + (_6406.w * _6447));
            }
            else
            {
                _6225 = vec2(0.0);
            }
        }
        else
        {
            _6225 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6238 == 1)
                {
                    vec3 _6456;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6456 = vNormal.xyz;
                    }
                    else
                    {
                        _6456 = _5474;
                    }
                    if (dot(_6456, vView.xyz) > 0.0)
                    {
                        _6456 = -_6456;
                    }
                    vec3 _6660 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6697 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6701 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6705 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6706 = cross(_6701, _6705);
                    vec3 _6715 = vec3(dot(_6660, _6706), dot(_6660, cross(_6705, _6697)), dot(_6660, cross(_6697, _6701))) / vec3(dot(_6697, _6706));
                    vec3 _6481 = -vView.xyz;
                    vec3 _6806 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6810 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6814 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6815 = cross(_6810, _6814);
                    vec3 _6483 = normalize(vec3(dot(_6481, _6815), dot(_6481, cross(_6814, _6806)), dot(_6481, cross(_6806, _6810))) / vec3(dot(_6806, _6815)));
                    vec3 _6915 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6919 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6923 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6924 = cross(_6919, _6923);
                    vec3 _6486 = normalize(vec3(dot(_6456, _6924), dot(_6456, cross(_6923, _6915)), dot(_6456, cross(_6915, _6919))) / vec3(dot(_6915, _6924)));
                    vec3 _6491 = normalize(vec3(_6486.xy * 0.00999999977648258209228515625, _6486.z));
                    vec3 _6457;
                    if (abs(_6491.z) < 0.89999997615814208984375)
                    {
                        _6457 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6457 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6500 = normalize(cross(_6457, _6491));
                    vec2 _6504 = _6223 * SceneWater_1.gWaterParams.x;
                    vec3 _6512 = normalize((_6491 + (_6500 * _6504.x)) + (cross(_6491, _6500) * _6504.y));
                    vec3 _6514 = reflect(-_6483, _6512);
                    float _6515 = dot(_6514, _6491);
                    vec3 _6458;
                    if (_6515 < 0.0)
                    {
                        _6458 = normalize(_6514 - (_6491 * (2.0 * _6515)));
                    }
                    else
                    {
                        _6458 = _6514;
                    }
                    float _7023 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7045 = vec4(_6715, 1.0);
                    vec3 _7053 = vec3(dot(_7045, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7045, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7045, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7092 = _7053 + (vec3(dot(_6491, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6491, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6491, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7053.z))));
                    vec3 _6539 = normalize(vec3(dot(_6458, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6458, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6458, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7130 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20056;
                    float _20057;
                    float _20058;
                    float _20059;
                    float _20060;
                    do
                    {
                        vec2 _20092 = vec2(0.0);
                        float _20093 = 0.0;
                        float _20094 = 0.0;
                        float _20095 = 0.0;
                        float _20096 = 0.0;
                        bool _7152;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7152 = true;
                        }
                        else
                        {
                            _7152 = _7023 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7152)
                        {
                            _7152 = true;
                        }
                        else
                        {
                            _7152 = _7092.z <= 0.0500000007450580596923828125;
                        }
                        if (_7152)
                        {
                            _20056 = _20092;
                            _20057 = _20093;
                            _20058 = _20094;
                            _20059 = _20095;
                            _20060 = _20096;
                            break;
                        }
                        float _7207 = _6539.z;
                        float _7153;
                        if (_7207 < 0.0)
                        {
                            _7153 = min(SceneWater_1.gWaterSsr.params.z, (_7092.z - 0.0500000007450580596923828125) / (-_7207));
                        }
                        else
                        {
                            _7153 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7153 <= 0.0)
                        {
                            _20056 = _20092;
                            _20057 = _20093;
                            _20058 = _20094;
                            _20059 = _20095;
                            _20060 = _20096;
                            break;
                        }
                        vec3 _7224 = _7092 + (_6539 * _7153);
                        float _7513 = _7092.z;
                        vec3 _7534 = vec3((((vec2(((_7092.x * SceneWater_1.gWaterSsr.projection.x) / _7513) + SceneWater_1.gWaterSsr.projection.z, -(((_7092.y * SceneWater_1.gWaterSsr.projection.y) / _7513) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7513);
                        float _7541 = _7224.z;
                        vec3 _7562 = vec3((((vec2(((_7224.x * SceneWater_1.gWaterSsr.projection.x) / _7541) + SceneWater_1.gWaterSsr.projection.z, -(((_7224.y * SceneWater_1.gWaterSsr.projection.y) / _7541) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7541);
                        vec2 _7234 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7236 = _7534.xy;
                        vec2 _7237 = _7562.xy - _7236;
                        float _7238 = length(_7237);
                        float _7566 = _7237.x;
                        float _7563;
                        if (_7566 > 0.0)
                        {
                            _7563 = min(1.0, (_7234.x - _7534.x) / _7566);
                        }
                        else
                        {
                            if (_7566 < 0.0)
                            {
                                _7563 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7534.x) / _7566);
                            }
                            else
                            {
                                _7563 = 1.0;
                            }
                        }
                        float _7585 = _7237.y;
                        if (_7585 > 0.0)
                        {
                            _7563 = min(_7563, (_7234.y - _7534.y) / _7585);
                        }
                        else
                        {
                            if (_7585 < 0.0)
                            {
                                _7563 = min(_7563, (SceneWater_1.gWaterSsr.viewport.y - _7534.y) / _7585);
                            }
                        }
                        float _7606 = max(_7563, 0.0);
                        if ((_7238 * _7606) < 1.5)
                        {
                            _20056 = _20092;
                            _20057 = _20093;
                            _20058 = _20094;
                            _20059 = _20095;
                            _20060 = _20096;
                            break;
                        }
                        int _7247 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7156 = -1.0;
                        _7152 = true;
                        bool _7154 = false;
                        float _7157 = _7092.z;
                        float _7158 = 0.0;
                        bool _7155 = true;
                        float _7159 = 0.0;
                        int _7160 = 0;
                        int _7161 = 0;
                        float _7249 = _7534.z;
                        float _7254 = float(_7247);
                        float _7258 = _7562.z - _7249;
                        float _7162;
                        float _7163;
                        bool _7164;
                        bool _7165;
                        bool _7166;
                        bool _7167;
                        bool _7168;
                        bool _7169;
                        bool _7170;
                        bool _7174;
                        float _7175;
                        float _7176;
                        for (;;)
                        {
                            if (!(_7160 < 128))
                            {
                                _7162 = -1.0;
                                break;
                            }
                            if (_7161 >= _7247)
                            {
                                _7162 = -1.0;
                                break;
                            }
                            float _7277 = (((float(_7161) + 1.0) - _7130) / _7254) * _7606;
                            float _7279 = 1.0 / mix(_7249, _7562.z, _7277);
                            float _7282 = (_7156 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7152)
                            {
                                _7164 = !_7154;
                            }
                            else
                            {
                                _7164 = false;
                            }
                            if (_7164)
                            {
                                _7165 = _7156 > 0.0;
                            }
                            else
                            {
                                _7165 = false;
                            }
                            if (_7165)
                            {
                                _7166 = _7157 < _7282;
                            }
                            else
                            {
                                _7166 = false;
                            }
                            if (_7166)
                            {
                                _7167 = _7282 < _7279;
                            }
                            else
                            {
                                _7167 = false;
                            }
                            if (_7167)
                            {
                                float _7312 = ((1.0 / _7282) - _7249) / _7258;
                                if (_7312 > _7158)
                                {
                                    _7168 = _7312 < _7277;
                                }
                                else
                                {
                                    _7168 = false;
                                }
                                if (_7168)
                                {
                                    _7162 = _7312;
                                    _7163 = _7282;
                                }
                                else
                                {
                                    _7162 = _7277;
                                    _7163 = _7279;
                                }
                            }
                            else
                            {
                                _7168 = _7167;
                                _7162 = _7277;
                                _7163 = _7279;
                            }
                            if (!_7168)
                            {
                                _7161++;
                            }
                            if ((_7162 * _7238) >= 1.5)
                            {
                                float _7334 = _7162;
                                vec2 _7336 = mix(_7236, _7562.xy, vec2(_7334));
                                vec4 _7616 = texelFetch(tex11, ivec2(int(_7336.x), int(_7336.y)), 0);
                                float _7618 = _7616.w;
                                float _7339 = _7163 - _7618;
                                if (_7339 > 0.0)
                                {
                                    _7169 = _7152;
                                }
                                else
                                {
                                    _7169 = false;
                                }
                                if (_7169)
                                {
                                    _7170 = _7339 < (SceneWater_1.gWaterSsr.params.y + abs(_7163 - _7157));
                                }
                                else
                                {
                                    _7170 = false;
                                }
                                if (_7170)
                                {
                                    float _7171 = _7158;
                                    float _7172 = _7162;
                                    int _7173 = 0;
                                    for (;;)
                                    {
                                        if (!(_7173 < 5))
                                        {
                                            break;
                                        }
                                        float _7370 = (_7171 + _7172) * 0.5;
                                        vec2 _7374 = mix(_7236, _7562.xy, vec2(_7370));
                                        if ((1.0 / mix(_7249, _7562.z, _7370)) > texelFetch(tex11, ivec2(int(_7374.x), int(_7374.y)), 0).w)
                                        {
                                            _7175 = _7171;
                                            _7176 = _7370;
                                        }
                                        else
                                        {
                                            _7175 = _7370;
                                            _7176 = _7172;
                                        }
                                        _7171 = _7175;
                                        _7172 = _7176;
                                        _7173++;
                                        continue;
                                    }
                                    float _7392 = 1.0 / mix(_7249, _7562.z, _7171);
                                    float _7395 = 1.0 / mix(_7249, _7562.z, _7172);
                                    vec2 _7400 = mix(_7236, _7562.xy, vec2(_7172));
                                    if ((_7395 - texelFetch(tex11, ivec2(int(_7400.x), int(_7400.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7395 - _7392)))
                                    {
                                        vec2 _7646 = mix(_7236, _7562.xy, vec2(_7171)) - vec2(0.5);
                                        vec2 _7647 = floor(_7646);
                                        vec2 _7648 = _7646 - _7647;
                                        vec2 _7650 = _7647 + vec2(0.5);
                                        vec2 _7652 = _7647 + vec2(1.5, 0.5);
                                        float _7654 = _7648.x;
                                        vec2 _7656 = _7647 + vec2(0.5, 1.5);
                                        vec2 _7658 = _7647 + vec2(1.5);
                                        float _7410 = _7392 - mix(mix(texelFetch(tex11, ivec2(int(_7650.x), int(_7650.y)), 0).w, texelFetch(tex11, ivec2(int(_7652.x), int(_7652.y)), 0).w, _7654), mix(texelFetch(tex11, ivec2(int(_7656.x), int(_7656.y)), 0).w, texelFetch(tex11, ivec2(int(_7658.x), int(_7658.y)), 0).w, _7654), _7648.y);
                                        vec2 _7714 = mix(_7236, _7562.xy, vec2(_7172)) - vec2(0.5);
                                        vec2 _7715 = floor(_7714);
                                        vec2 _7716 = _7714 - _7715;
                                        vec2 _7718 = _7715 + vec2(0.5);
                                        vec2 _7720 = _7715 + vec2(1.5, 0.5);
                                        float _7722 = _7716.x;
                                        vec2 _7724 = _7715 + vec2(0.5, 1.5);
                                        vec2 _7726 = _7715 + vec2(1.5);
                                        float _7415 = _7395 - mix(mix(texelFetch(tex11, ivec2(int(_7718.x), int(_7718.y)), 0).w, texelFetch(tex11, ivec2(int(_7720.x), int(_7720.y)), 0).w, _7722), mix(texelFetch(tex11, ivec2(int(_7724.x), int(_7724.y)), 0).w, texelFetch(tex11, ivec2(int(_7726.x), int(_7726.y)), 0).w, _7722), _7716.y);
                                        if (_7415 > _7410)
                                        {
                                            _7156 = max(_7171 + ((_7172 - _7171) * clamp((-_7410) / (_7415 - _7410), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7156 = _7172;
                                        }
                                        _7162 = _7156;
                                        break;
                                    }
                                }
                                bool _7435 = _7339 <= 0.0;
                                if (_7155)
                                {
                                    _7174 = _7435;
                                }
                                else
                                {
                                    _7174 = false;
                                }
                                _7155 = _7174;
                                _7156 = _7618;
                                _7152 = _7435;
                            }
                            if (_7155)
                            {
                                _7159 = _7162;
                            }
                            _7154 = _7168;
                            _7157 = _7163;
                            _7158 = _7162;
                            _7160++;
                            continue;
                        }
                        if (_7162 < 0.0)
                        {
                            float _7785 = _7092.z;
                            float _7786 = _7224.z - _7785;
                            float _7779;
                            if (abs(_7786) > 9.9999997473787516355514526367188e-05)
                            {
                                _7779 = clamp(((1.0 / mix(_7249, _7562.z, _7159)) - _7785) / _7786, 0.0, 1.0);
                            }
                            else
                            {
                                _7779 = _7159;
                            }
                            float _7796 = _7779 * _7153;
                            _20096 = _7796;
                            _20056 = _20092;
                            _20057 = _20093;
                            _20058 = _20094;
                            _20059 = _20095;
                            _20060 = _7796;
                            break;
                        }
                        vec2 _20121 = mix(_7236, _7562.xy, vec2(_7162));
                        float _20122 = 1.0 / mix(_7249, _7562.z, _7162);
                        float _7803 = _7092.z;
                        float _7804 = _7224.z - _7803;
                        float _7797;
                        if (abs(_7804) > 9.9999997473787516355514526367188e-05)
                        {
                            _7797 = clamp(((1.0 / mix(_7249, _7562.z, _7162)) - _7803) / _7804, 0.0, 1.0);
                        }
                        else
                        {
                            _7797 = _7162;
                        }
                        float _7814 = _7797 * _7153;
                        float _20123 = _7814;
                        float _20125 = _7814;
                        vec2 _7481 = min(_20121 - SceneWater_1.gWaterSsr.viewport.xy, _7234 - _20121) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7163 = clamp(min(_7481.x, _7481.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7163 = 1.0;
                        }
                        _20056 = _20121;
                        _20057 = _20122;
                        _20058 = _20123;
                        _20059 = ((_7163 * clamp((_7207 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20123 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7023));
                        _20060 = _20125;
                        break;
                    } while(false);
                    vec3 _20022;
                    bool _20023;
                    do
                    {
                        vec3 _20035 = _6458;
                        bool _20036 = false;
                        if (_20058 > 0.0)
                        {
                            vec3 _7828 = (_6715 + (_6458 * _20058)) - SceneWater_1.gWaterProbe.xyz;
                            float _7829 = length(_7828);
                            if (_7829 > 0.5)
                            {
                                vec3 _7833 = _7828 / vec3(_7829);
                                _20035 = _7833;
                                _20022 = _7833;
                                _20023 = _20036;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7861;
                            do
                            {
                                vec3 _7862 = _6715;
                                int _7871 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7871 == 1)
                                {
                                    vec3 _7881 = _7862;
                                    vec2 _7887 = abs(_7881.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7892 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7887.x, _7887.y));
                                    if (_7892 <= 0.0)
                                    {
                                        _7861 = _6458;
                                        break;
                                    }
                                    vec3 _7897 = _7862;
                                    _7897.z = clamp(_7897.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7862 = _7897;
                                    float _7863;
                                    if (abs(_6458.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7863 = _6458.x;
                                    }
                                    else
                                    {
                                        _7863 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7864;
                                    if (abs(_6458.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7864 = _6458.y;
                                    }
                                    else
                                    {
                                        _7864 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7865;
                                    if (abs(_6458.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7865 = _6458.z;
                                    }
                                    else
                                    {
                                        _7865 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7922 = _7863;
                                    vec3 _7925 = vec3(_7922, _7864, _7865);
                                    vec3 _7932 = max((SceneWater_1.gWaterBoxMax.xyz - _7862) / _7925, (SceneWater_1.gWaterBoxMin.xyz - _7862) / _7925);
                                    float _7937 = min(_7932.x, min(_7932.y, _7932.z));
                                    if (_7937 <= 0.0)
                                    {
                                        _7861 = _6458;
                                        break;
                                    }
                                    vec3 _7945 = normalize((_7862 + (_6458 * _7937)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6458.z > 0.0)
                                    {
                                        _7863 = _7892 * clamp((_7945.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7863 = _7892;
                                    }
                                    _7861 = normalize(mix(_6458, _7945, vec3(_7863)));
                                    break;
                                }
                                if (_7871 == 2)
                                {
                                    vec3 _7969;
                                    do
                                    {
                                        vec3 _7973 = _7862 - SceneWater_1.gWaterProbe.xyz;
                                        float _7974 = dot(_7973, _6458);
                                        float _7977 = dot(_7973, _7973) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_7977 >= 0.0)
                                        {
                                            _7969 = _6458;
                                            break;
                                        }
                                        _7969 = normalize(_7973 + (_6458 * ((-_7974) + sqrt(max((_7974 * _7974) - _7977, 0.0)))));
                                        break;
                                    } while(false);
                                    _7861 = _7969;
                                    break;
                                }
                                _7861 = _6458;
                                break;
                            } while(false);
                            _20035 = _7861;
                            _20022 = _7861;
                            _20023 = _20036;
                            break;
                        }
                        _7992 = false;
                        vec3 _7818;
                        bool _7993;
                        do
                        {
                            _7818 = _6458;
                            float _8143 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8007 = _6715 - SceneWater_1.gWaterProbe.xyz;
                            float _8009 = max(length(_8007), 0.5);
                            float _7994;
                            if (length(_8007) > 0.5)
                            {
                                _7994 = length(_8007) - textureLod(tex10, vec3(_8007.xzy), 0.0).w;
                            }
                            else
                            {
                                _7994 = -1.0;
                            }
                            float _7995;
                            if (_20060 > 0.0)
                            {
                                vec3 _8021 = _8007 + (_6458 * _20060);
                                vec3 _8174 = vec3(_8021.xzy);
                                vec3 _8176;
                                do
                                {
                                    vec3 _8180 = abs(_8174);
                                    float _8181 = _8180.x;
                                    float _8182 = _8180.y;
                                    float _8185 = max(_8181, max(_8182, _8180.z));
                                    vec3 _8187 = _8174 / vec3(_8185);
                                    vec3 _8202 = (((min(floor(((_8187 * 0.5) + vec3(0.5)) * _8143), vec3(_8143 - 1.0)) + vec3(0.5)) / vec3(_8143)) * 2.0) - vec3(1.0);
                                    if (_8181 >= _8185)
                                    {
                                        _8176 = vec3(_8187.x, _8202.yz);
                                        break;
                                    }
                                    if (_8182 >= _8185)
                                    {
                                        _8176 = vec3(_8202.x, _8187.y, _8202.z);
                                        break;
                                    }
                                    _8176 = vec3(_8202.xy, _8187.z);
                                    break;
                                } while(false);
                                _7994 = _20060;
                                _7995 = length(_8021) - textureLod(tex10, _8176, 0.0).w;
                            }
                            else
                            {
                                float _8018 = _7994;
                                _7994 = 0.0;
                                _7995 = _8018;
                            }
                            int _7996 = 1;
                            bool _7997;
                            float _8002;
                            vec3 _8240;
                            vec3 _8304;
                            for (;;)
                            {
                                bool _8026_ladder_break = false;
                                do
                                {
                                    if (!(_7996 <= 12))
                                    {
                                        _8026_ladder_break = true;
                                        break;
                                    }
                                    float _8035 = float(_7996) * 0.07916666567325592041015625;
                                    float _8038 = (_8009 * _8035) / (1.0 - _8035);
                                    if (_8038 <= _7994)
                                    {
                                        break;
                                    }
                                    vec3 _8044 = _8007 + (_6458 * _8038);
                                    vec3 _8238 = vec3(_8044.xzy);
                                    do
                                    {
                                        vec3 _8244 = abs(_8238);
                                        float _8245 = _8244.x;
                                        float _8246 = _8244.y;
                                        float _8249 = max(_8245, max(_8246, _8244.z));
                                        vec3 _8251 = _8238 / vec3(_8249);
                                        vec3 _8266 = (((min(floor(((_8251 * 0.5) + vec3(0.5)) * _8143), vec3(_8143 - 1.0)) + vec3(0.5)) / vec3(_8143)) * 2.0) - vec3(1.0);
                                        if (_8245 >= _8249)
                                        {
                                            _8240 = vec3(_8251.x, _8266.yz);
                                            break;
                                        }
                                        if (_8246 >= _8249)
                                        {
                                            _8240 = vec3(_8266.x, _8251.y, _8266.z);
                                            break;
                                        }
                                        _8240 = vec3(_8266.xy, _8251.z);
                                        break;
                                    } while(false);
                                    float _8232 = length(_8044) - textureLod(tex10, _8240, 0.0).w;
                                    if (_8232 >= 0.0)
                                    {
                                        _7997 = _7995 < 0.0;
                                    }
                                    else
                                    {
                                        _7997 = false;
                                    }
                                    if (_7997)
                                    {
                                        float _7998 = _7994;
                                        float _7999 = _8038;
                                        float _8000 = _8232;
                                        int _8001 = 0;
                                        for (;;)
                                        {
                                            if (!(_8001 < 5))
                                            {
                                                break;
                                            }
                                            float _8064 = _7999;
                                            float _8066 = (_7998 + _8064) * 0.5;
                                            vec3 _8068 = _8007 + (_6458 * _8066);
                                            vec3 _8302 = vec3(_8068.xzy);
                                            do
                                            {
                                                vec3 _8308 = abs(_8302);
                                                float _8309 = _8308.x;
                                                float _8310 = _8308.y;
                                                float _8313 = max(_8309, max(_8310, _8308.z));
                                                vec3 _8315 = _8302 / vec3(_8313);
                                                vec3 _8330 = (((min(floor(((_8315 * 0.5) + vec3(0.5)) * _8143), vec3(_8143 - 1.0)) + vec3(0.5)) / vec3(_8143)) * 2.0) - vec3(1.0);
                                                if (_8309 >= _8313)
                                                {
                                                    _8304 = vec3(_8315.x, _8330.yz);
                                                    break;
                                                }
                                                if (_8310 >= _8313)
                                                {
                                                    _8304 = vec3(_8330.x, _8315.y, _8330.z);
                                                    break;
                                                }
                                                _8304 = vec3(_8330.xy, _8315.z);
                                                break;
                                            } while(false);
                                            float _8296 = length(_8068) - textureLod(tex10, _8304, 0.0).w;
                                            if (_8296 >= 0.0)
                                            {
                                                _7999 = _8066;
                                                _8000 = _8296;
                                            }
                                            else
                                            {
                                                _7998 = _8066;
                                            }
                                            _8001++;
                                            continue;
                                        }
                                        vec3 _8082 = _8007 + (_6458 * _7999);
                                        if (_8000 <= ((0.5 + ((length(_8082) * 12.0) / _8143)) + (_7999 - _7998)))
                                        {
                                            vec3 _8097 = _8007 + (_6458 * _7998);
                                            float _8359 = length(_8097) - textureLod(tex10, vec3(_8097.xzy), 0.0).w;
                                            float _8374 = length(_8082) - textureLod(tex10, vec3(_8082.xzy), 0.0).w;
                                            if (_8374 > _8359)
                                            {
                                                _8002 = max(_7998 + ((_7999 - _7998) * clamp((-_8359) / (_8374 - _8359), -1.0, 2.0)), 0.5 * _7999);
                                            }
                                            else
                                            {
                                                _8002 = _7999;
                                            }
                                            _7818 = _8007 + (_6458 * _8002);
                                            _7992 = true;
                                            _7993 = true;
                                            _8026_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _7994 = _8038;
                                    _7995 = _8232;
                                    break;
                                } while(false);
                                if (_8026_ladder_break)
                                {
                                    break;
                                }
                                _7996++;
                                continue;
                            }
                            if (_7992)
                            {
                                break;
                            }
                            _7992 = true;
                            _7993 = false;
                            break;
                        } while(false);
                        if (_7993)
                        {
                            vec3 _7848 = normalize(_7818);
                            _20035 = _7848;
                            _20022 = _7848;
                            _20023 = _20036;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20036 = true;
                            vec3 _8382;
                            do
                            {
                                vec3 _8386 = _6715 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8387 = dot(_8386, _6458);
                                float _8390 = dot(_8386, _8386) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8390 >= 0.0)
                                {
                                    _8382 = _6458;
                                    break;
                                }
                                _8382 = normalize(_8386 + (_6458 * ((-_8387) + sqrt(max((_8387 * _8387) - _8390, 0.0)))));
                                break;
                            } while(false);
                            _20035 = _8382;
                        }
                        _20022 = _20035;
                        _20023 = _20036;
                        break;
                    } while(false);
                    vec3 _8410 = vec3(_20022.xzy);
                    float _8425 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8427;
                    do
                    {
                        if (_20023)
                        {
                            _8427 = textureLod(tex14, _8410, _8425);
                            break;
                        }
                        _8427 = textureLod(tex10, _8410, _8425);
                        break;
                    } while(false);
                    vec3 _6459;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8447 = vec2(max(_7023, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19995 = _6458;
                        vec3 _19996 = _6491;
                        vec2 _19999 = _8447 * _8447;
                        vec3 _8454 = _6491 - (_6458 * dot(_6491, _6458));
                        float _8455 = length(_8454);
                        vec3 _8442;
                        if (_8455 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6458.z) < 0.89999997615814208984375)
                            {
                                _8442 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8442 = vec3(1.0, 0.0, 0.0);
                            }
                            _8442 = normalize(cross(cross(_6458, _8442), _6458));
                        }
                        else
                        {
                            _8442 = _8454 / vec3(_8455);
                        }
                        vec3 _8476 = cross(_6458, _8442);
                        int _6460 = 0;
                        _6459 = _8427.xyz;
                        vec3 _8486;
                        bool _8487;
                        vec3 _8488;
                        for (;;)
                        {
                            if (!(_6460 < 32))
                            {
                                break;
                            }
                            if (_6460 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8493 = SceneWater_1.gWaterLights.data[_6460].xyz - _6715;
                                float _8494 = length(_8493);
                                if (_8494 < 0.00999999977648258209228515625)
                                {
                                    _8486 = vec3(0.0);
                                    break;
                                }
                                vec3 _8499 = _8493 / vec3(_8494);
                                float _8501 = dot(_8499, _19995);
                                float _8505 = clamp(dot(_8499, _19996) * 20.0, 0.0, 1.0);
                                if (_8501 < 0.001000000047497451305389404296875)
                                {
                                    _8487 = true;
                                }
                                else
                                {
                                    _8487 = _8505 <= 0.0;
                                }
                                if (_8487)
                                {
                                    _8486 = vec3(0.0);
                                    break;
                                }
                                float _8517 = atan(SceneWater_1.gWaterLights.data[_6460].w / max(_8494, 5.0));
                                float _8518 = _8517 * _8517;
                                vec2 _8521 = _19999 + vec2(_8518);
                                vec2 _8528 = vec2(dot(_8499, _8476), dot(_8499, _8442)) / vec2(_8501);
                                float _8529 = _8528.x;
                                float _8531 = _8521.x;
                                float _8534 = _8528.y;
                                float _8536 = _8521.y;
                                float _8538 = (1.0 + ((_8529 * _8529) / _8531)) + ((_8534 * _8534) / _8536);
                                vec3 _8549 = SceneWater_1.gWaterLightColors.data[_6460].xyz * ((_8518 * _8505) / (((((sqrt(_8531 * _8536) * _8538) * _8538) * _8501) * _8501) * _8501));
                                if (max(_8549.x, max(_8549.y, _8549.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8486 = vec3(0.0);
                                    break;
                                }
                                vec3 _8558 = SceneWater_1.gWaterLights.data[_6460].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8559 = length(_8558);
                                if (_8559 > 0.00999999977648258209228515625)
                                {
                                    _8488 = _8549 * clamp(((textureLod(tex10, vec3((_8558 / vec3(_8559)).xzy), 0.0).w - _8559) / max(SceneWater_1.gWaterLightColors.data[_6460].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8488 = _8549;
                                }
                                _8486 = _8488;
                                break;
                            } while(false);
                            _6460++;
                            _6459 += _8486;
                            continue;
                        }
                    }
                    else
                    {
                        _6459 = _8427.xyz;
                    }
                    vec4 _8606;
                    do
                    {
                        if (_20059 <= 0.0)
                        {
                            _8606 = vec4(0.0);
                            break;
                        }
                        float _8623 = ((_7023 * SceneWater_1.gWaterSsr.fade.y) * _20058) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20057, 0.0500000007450580596923828125)));
                        vec3 _8607;
                        if (false)
                        {
                            float _8639 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8648 = clamp(log2(max(max(_8623, _8623 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8608 = 0;
                            _8607 = vec3(0.0);
                            vec3 _8905;
                            float _9060;
                            float _9077;
                            float _9094;
                            for (;;)
                            {
                                if (!(_8608 < 4))
                                {
                                    break;
                                }
                                vec2 _8669 = vec2(_20056.x, clamp(_20056.y + ((((float(_8608) + _7130) * 0.5) - 1.0) * _8623), SceneWater_1.gWaterSsr.viewport.y, _8639));
                                _8904 = false;
                                do
                                {
                                    float _8918 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20057, 0.0500000007450580596923828125)));
                                    vec2 _8921 = _8669 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8906 = 0;
                                    float _8907 = _8648;
                                    float _8908 = 1.0;
                                    vec3 _8909 = vec3(0.0);
                                    vec2 _8923 = _8669 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8906 < 8))
                                        {
                                            break;
                                        }
                                        if (_8907 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8937 = _8907;
                                        vec4 _8938 = textureLod(tex11, _8921, _8937);
                                        float _9065 = (0.25 + (0.0500000007450580596923828125 * _20057)) + (exp2(_8937) * _8918);
                                        float _9067 = abs(_8938.w - _20057);
                                        if (_9067 < (2.0 * _9065))
                                        {
                                            _9060 = clamp(2.0 - (_9067 / _9065), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9060 = 0.0;
                                        }
                                        float _8945 = _8908;
                                        float _8946 = _9060 * _8945;
                                        vec3 _8950 = _8909 + (_8938.xyz * _8946);
                                        float _8952 = _8945 - _8946;
                                        if (_8952 <= 0.001000000047497451305389404296875)
                                        {
                                            _8904 = true;
                                            _8905 = _8950;
                                            break;
                                        }
                                        _8906++;
                                        _8907 -= 1.0;
                                        _8908 = _8952;
                                        _8909 = _8950;
                                        continue;
                                    }
                                    if (_8904)
                                    {
                                        break;
                                    }
                                    vec4 _8967 = textureLod(tex11, _8921, 0.0);
                                    vec4 _8910 = _8967;
                                    float _9082 = (0.25 + (0.0500000007450580596923828125 * _20057)) + _8918;
                                    float _9084 = abs(_8967.w - _20057);
                                    if (_9084 < (2.0 * _9082))
                                    {
                                        _9077 = clamp(2.0 - (_9084 / _9082), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9077 = 0.0;
                                    }
                                    if (_9077 < 1.0)
                                    {
                                        vec2 _8973 = floor(_8923);
                                        vec2 _8974 = _8923 - _8973;
                                        int _8911 = 0;
                                        vec3 _8913 = vec3(0.0);
                                        float _8912 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8911 < 4))
                                            {
                                                break;
                                            }
                                            int _8983 = _8911;
                                            vec2 _8989 = vec2(float(_8983 & 1), float(_8983 >> 1));
                                            vec2 _8992 = (_8973 + _8989) + vec2(0.5);
                                            vec4 _9000 = texelFetch(tex11, ivec2(int(_8992.x), int(_8992.y)), 0);
                                            vec2 _9004 = mix(vec2(1.0) - _8974, _8974, _8989);
                                            float _9099 = (0.25 + (0.0500000007450580596923828125 * _20057)) + _8918;
                                            float _9101 = abs(_9000.w - _20057);
                                            if (_9101 < (2.0 * _9099))
                                            {
                                                _9094 = clamp(2.0 - (_9101 / _9099), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9094 = 0.0;
                                            }
                                            float _9010 = (_9004.x * _9004.y) * _9094;
                                            _8911++;
                                            _8913 += (_9000.xyz * _9010);
                                            _8912 += _9010;
                                            continue;
                                        }
                                        if (_8912 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9030 = _8910;
                                            vec3 _9033 = mix(_8913 / vec3(_8912), _9030.xyz, vec3(_9077));
                                            vec4 _20401 = _9030;
                                            _20401.x = _9033.x;
                                            _20401.y = _9033.y;
                                            _20401.z = _9033.z;
                                            _8910 = _20401;
                                        }
                                    }
                                    _8904 = true;
                                    _8905 = _8909 + (_8910.xyz * _8908);
                                    break;
                                } while(false);
                                _8608++;
                                _8607 += _8905;
                                continue;
                            }
                            _8607 *= vec3(0.25);
                        }
                        else
                        {
                            _8697 = false;
                            vec3 _8698;
                            do
                            {
                                float _8711 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20057, 0.0500000007450580596923828125)));
                                vec2 _8714 = _20056 / SceneWater_1.gWaterSsr.target.xy;
                                int _8699 = 0;
                                float _8700 = clamp(log2(max(_8623, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8701 = 1.0;
                                vec3 _8702 = vec3(0.0);
                                vec2 _8716 = _20056 - vec2(0.5);
                                float _8853;
                                for (;;)
                                {
                                    if (!(_8699 < 8))
                                    {
                                        break;
                                    }
                                    if (_8700 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8730 = _8700;
                                    vec4 _8731 = textureLod(tex11, _8714, _8730);
                                    float _8858 = (0.25 + (0.0500000007450580596923828125 * _20057)) + (exp2(_8730) * _8711);
                                    float _8860 = abs(_8731.w - _20057);
                                    if (_8860 < (2.0 * _8858))
                                    {
                                        _8853 = clamp(2.0 - (_8860 / _8858), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8853 = 0.0;
                                    }
                                    float _8738 = _8701;
                                    float _8739 = _8853 * _8738;
                                    vec3 _8743 = _8702 + (_8731.xyz * _8739);
                                    float _8745 = _8738 - _8739;
                                    if (_8745 <= 0.001000000047497451305389404296875)
                                    {
                                        _8697 = true;
                                        _8698 = _8743;
                                        break;
                                    }
                                    _8699++;
                                    _8700 -= 1.0;
                                    _8701 = _8745;
                                    _8702 = _8743;
                                    continue;
                                }
                                if (_8697)
                                {
                                    break;
                                }
                                vec4 _8760 = textureLod(tex11, _8714, 0.0);
                                vec4 _8703 = _8760;
                                float _8875 = (0.25 + (0.0500000007450580596923828125 * _20057)) + _8711;
                                float _8877 = abs(_8760.w - _20057);
                                float _8870;
                                if (_8877 < (2.0 * _8875))
                                {
                                    _8870 = clamp(2.0 - (_8877 / _8875), 0.0, 1.0);
                                }
                                else
                                {
                                    _8870 = 0.0;
                                }
                                if (_8870 < 1.0)
                                {
                                    vec2 _8766 = floor(_8716);
                                    vec2 _8767 = _8716 - _8766;
                                    int _8704 = 0;
                                    vec3 _8706 = vec3(0.0);
                                    float _8705 = 0.0;
                                    float _8887;
                                    for (;;)
                                    {
                                        if (!(_8704 < 4))
                                        {
                                            break;
                                        }
                                        int _8776 = _8704;
                                        vec2 _8782 = vec2(float(_8776 & 1), float(_8776 >> 1));
                                        vec2 _8785 = (_8766 + _8782) + vec2(0.5);
                                        vec4 _8793 = texelFetch(tex11, ivec2(int(_8785.x), int(_8785.y)), 0);
                                        vec2 _8797 = mix(vec2(1.0) - _8767, _8767, _8782);
                                        float _8892 = (0.25 + (0.0500000007450580596923828125 * _20057)) + _8711;
                                        float _8894 = abs(_8793.w - _20057);
                                        if (_8894 < (2.0 * _8892))
                                        {
                                            _8887 = clamp(2.0 - (_8894 / _8892), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8887 = 0.0;
                                        }
                                        float _8803 = (_8797.x * _8797.y) * _8887;
                                        _8704++;
                                        _8706 += (_8793.xyz * _8803);
                                        _8705 += _8803;
                                        continue;
                                    }
                                    if (_8705 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8823 = _8703;
                                        vec3 _8826 = mix(_8706 / vec3(_8705), _8823.xyz, vec3(_8870));
                                        vec4 _20395 = _8823;
                                        _20395.x = _8826.x;
                                        _20395.y = _8826.y;
                                        _20395.z = _8826.z;
                                        _8703 = _20395;
                                    }
                                }
                                _8697 = true;
                                _8698 = _8702 + (_8703.xyz * _8701);
                                break;
                            } while(false);
                            _8607 = _8698;
                        }
                        _8606 = vec4(_8607, _20059);
                        break;
                    } while(false);
                    vec3 _9130;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9130 = _8606.xyz * _8606.w;
                            break;
                        }
                        _9130 = mix(_6459, _8606.xyz, vec3(_8606.w));
                        break;
                    } while(false);
                    float _6622 = 1.0 - clamp(dot(_6512, _6483), 0.0, 1.0);
                    float _6623 = _6622 * _6622;
                    float _6461;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6461 = 1.0;
                    }
                    else
                    {
                        _6461 = _5458.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6623) * _6623) * _6622), SceneWater_1.gWaterParams.y);
                    }
                    _5461 = max(_9130 - vec3(1.0), vec3(0.0)) * _6461;
                    vec3 _9186 = clamp(_9130, vec3(0.0), vec3(1.0));
                    vec3 _9154 = _9186 * 12.9200000762939453125;
                    vec3 _9158 = (pow(_9186, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9148;
                    if (_9186.x <= 0.003130800090730190277099609375)
                    {
                        _9148 = _9154.x;
                    }
                    else
                    {
                        _9148 = _9158.x;
                    }
                    float _9149;
                    if (_9186.y <= 0.003130800090730190277099609375)
                    {
                        _9149 = _9154.y;
                    }
                    else
                    {
                        _9149 = _9158.y;
                    }
                    float _9150;
                    if (_9186.z <= 0.003130800090730190277099609375)
                    {
                        _9150 = _9154.z;
                    }
                    else
                    {
                        _9150 = _9158.z;
                    }
                    _5458 = vec4(vec3(_9148, _9149, _9150), _6461);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6238 == 2)
                {
                    vec3 _9187;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9187 = vNormal.xyz;
                    }
                    else
                    {
                        _9187 = _5474;
                    }
                    if (dot(_9187, vView.xyz) > 0.0)
                    {
                        _9187 = -_9187;
                    }
                    vec3 _9391 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9427 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9431 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9435 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9436 = cross(_9431, _9435);
                    vec3 _9445 = vec3(dot(_9391, _9436), dot(_9391, cross(_9435, _9427)), dot(_9391, cross(_9427, _9431))) / vec3(dot(_9427, _9436));
                    vec3 _9212 = -vView.xyz;
                    vec3 _9536 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9540 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9544 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9545 = cross(_9540, _9544);
                    vec3 _9214 = normalize(vec3(dot(_9212, _9545), dot(_9212, cross(_9544, _9536)), dot(_9212, cross(_9536, _9540))) / vec3(dot(_9536, _9545)));
                    vec3 _9645 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9649 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9653 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9654 = cross(_9649, _9653);
                    vec3 _9217 = normalize(vec3(dot(_9187, _9654), dot(_9187, cross(_9653, _9645)), dot(_9187, cross(_9645, _9649))) / vec3(dot(_9645, _9654)));
                    vec3 _9222 = normalize(vec3(_9217.xy * 0.00999999977648258209228515625, _9217.z));
                    vec3 _9188;
                    if (abs(_9222.z) < 0.89999997615814208984375)
                    {
                        _9188 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9188 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9231 = normalize(cross(_9188, _9222));
                    vec2 _9235 = _6224 * SceneWater_1.gWaterParams.x;
                    vec3 _9243 = normalize((_9222 + (_9231 * _9235.x)) + (cross(_9222, _9231) * _9235.y));
                    vec3 _9245 = reflect(-_9214, _9243);
                    float _9246 = dot(_9245, _9222);
                    vec3 _9189;
                    if (_9246 < 0.0)
                    {
                        _9189 = normalize(_9245 - (_9222 * (2.0 * _9246)));
                    }
                    else
                    {
                        _9189 = _9245;
                    }
                    float _9753 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9774 = vec4(_9445, 1.0);
                    vec3 _9782 = vec3(dot(_9774, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9774, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9774, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9821 = _9782 + (vec3(dot(_9222, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9222, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9222, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9782.z))));
                    vec3 _9270 = normalize(vec3(dot(_9189, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9189, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9189, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9859 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19798;
                    float _19799;
                    float _19800;
                    float _19801;
                    float _19802;
                    do
                    {
                        vec2 _19834 = vec2(0.0);
                        float _19835 = 0.0;
                        float _19836 = 0.0;
                        float _19837 = 0.0;
                        float _19838 = 0.0;
                        bool _9881;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9881 = true;
                        }
                        else
                        {
                            _9881 = _9753 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9881)
                        {
                            _9881 = true;
                        }
                        else
                        {
                            _9881 = _9821.z <= 0.0500000007450580596923828125;
                        }
                        if (_9881)
                        {
                            _19798 = _19834;
                            _19799 = _19835;
                            _19800 = _19836;
                            _19801 = _19837;
                            _19802 = _19838;
                            break;
                        }
                        float _9936 = _9270.z;
                        float _9882;
                        if (_9936 < 0.0)
                        {
                            _9882 = min(SceneWater_1.gWaterSsr.params.z, (_9821.z - 0.0500000007450580596923828125) / (-_9936));
                        }
                        else
                        {
                            _9882 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9882 <= 0.0)
                        {
                            _19798 = _19834;
                            _19799 = _19835;
                            _19800 = _19836;
                            _19801 = _19837;
                            _19802 = _19838;
                            break;
                        }
                        vec3 _9953 = _9821 + (_9270 * _9882);
                        float _10242 = _9821.z;
                        vec3 _10263 = vec3((((vec2(((_9821.x * SceneWater_1.gWaterSsr.projection.x) / _10242) + SceneWater_1.gWaterSsr.projection.z, -(((_9821.y * SceneWater_1.gWaterSsr.projection.y) / _10242) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10242);
                        float _10270 = _9953.z;
                        vec3 _10291 = vec3((((vec2(((_9953.x * SceneWater_1.gWaterSsr.projection.x) / _10270) + SceneWater_1.gWaterSsr.projection.z, -(((_9953.y * SceneWater_1.gWaterSsr.projection.y) / _10270) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10270);
                        vec2 _9963 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9965 = _10263.xy;
                        vec2 _9966 = _10291.xy - _9965;
                        float _9967 = length(_9966);
                        float _10295 = _9966.x;
                        float _10292;
                        if (_10295 > 0.0)
                        {
                            _10292 = min(1.0, (_9963.x - _10263.x) / _10295);
                        }
                        else
                        {
                            if (_10295 < 0.0)
                            {
                                _10292 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10263.x) / _10295);
                            }
                            else
                            {
                                _10292 = 1.0;
                            }
                        }
                        float _10314 = _9966.y;
                        if (_10314 > 0.0)
                        {
                            _10292 = min(_10292, (_9963.y - _10263.y) / _10314);
                        }
                        else
                        {
                            if (_10314 < 0.0)
                            {
                                _10292 = min(_10292, (SceneWater_1.gWaterSsr.viewport.y - _10263.y) / _10314);
                            }
                        }
                        float _10335 = max(_10292, 0.0);
                        if ((_9967 * _10335) < 1.5)
                        {
                            _19798 = _19834;
                            _19799 = _19835;
                            _19800 = _19836;
                            _19801 = _19837;
                            _19802 = _19838;
                            break;
                        }
                        int _9976 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9885 = -1.0;
                        _9881 = true;
                        bool _9883 = false;
                        float _9886 = _9821.z;
                        float _9887 = 0.0;
                        bool _9884 = true;
                        float _9888 = 0.0;
                        int _9889 = 0;
                        int _9890 = 0;
                        float _9978 = _10263.z;
                        float _9983 = float(_9976);
                        float _9987 = _10291.z - _9978;
                        float _9891;
                        float _9892;
                        bool _9893;
                        bool _9894;
                        bool _9895;
                        bool _9896;
                        bool _9897;
                        bool _9898;
                        bool _9899;
                        bool _9903;
                        float _9904;
                        float _9905;
                        for (;;)
                        {
                            if (!(_9889 < 128))
                            {
                                _9891 = -1.0;
                                break;
                            }
                            if (_9890 >= _9976)
                            {
                                _9891 = -1.0;
                                break;
                            }
                            float _10006 = (((float(_9890) + 1.0) - _9859) / _9983) * _10335;
                            float _10008 = 1.0 / mix(_9978, _10291.z, _10006);
                            float _10011 = (_9885 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9881)
                            {
                                _9893 = !_9883;
                            }
                            else
                            {
                                _9893 = false;
                            }
                            if (_9893)
                            {
                                _9894 = _9885 > 0.0;
                            }
                            else
                            {
                                _9894 = false;
                            }
                            if (_9894)
                            {
                                _9895 = _9886 < _10011;
                            }
                            else
                            {
                                _9895 = false;
                            }
                            if (_9895)
                            {
                                _9896 = _10011 < _10008;
                            }
                            else
                            {
                                _9896 = false;
                            }
                            if (_9896)
                            {
                                float _10041 = ((1.0 / _10011) - _9978) / _9987;
                                if (_10041 > _9887)
                                {
                                    _9897 = _10041 < _10006;
                                }
                                else
                                {
                                    _9897 = false;
                                }
                                if (_9897)
                                {
                                    _9891 = _10041;
                                    _9892 = _10011;
                                }
                                else
                                {
                                    _9891 = _10006;
                                    _9892 = _10008;
                                }
                            }
                            else
                            {
                                _9897 = _9896;
                                _9891 = _10006;
                                _9892 = _10008;
                            }
                            if (!_9897)
                            {
                                _9890++;
                            }
                            if ((_9891 * _9967) >= 1.5)
                            {
                                float _10063 = _9891;
                                vec2 _10065 = mix(_9965, _10291.xy, vec2(_10063));
                                vec4 _10345 = texelFetch(tex11, ivec2(int(_10065.x), int(_10065.y)), 0);
                                float _10347 = _10345.w;
                                float _10068 = _9892 - _10347;
                                if (_10068 > 0.0)
                                {
                                    _9898 = _9881;
                                }
                                else
                                {
                                    _9898 = false;
                                }
                                if (_9898)
                                {
                                    _9899 = _10068 < (SceneWater_1.gWaterSsr.params.y + abs(_9892 - _9886));
                                }
                                else
                                {
                                    _9899 = false;
                                }
                                if (_9899)
                                {
                                    float _9900 = _9887;
                                    float _9901 = _9891;
                                    int _9902 = 0;
                                    for (;;)
                                    {
                                        if (!(_9902 < 5))
                                        {
                                            break;
                                        }
                                        float _10099 = (_9900 + _9901) * 0.5;
                                        vec2 _10103 = mix(_9965, _10291.xy, vec2(_10099));
                                        if ((1.0 / mix(_9978, _10291.z, _10099)) > texelFetch(tex11, ivec2(int(_10103.x), int(_10103.y)), 0).w)
                                        {
                                            _9904 = _9900;
                                            _9905 = _10099;
                                        }
                                        else
                                        {
                                            _9904 = _10099;
                                            _9905 = _9901;
                                        }
                                        _9900 = _9904;
                                        _9901 = _9905;
                                        _9902++;
                                        continue;
                                    }
                                    float _10121 = 1.0 / mix(_9978, _10291.z, _9900);
                                    float _10124 = 1.0 / mix(_9978, _10291.z, _9901);
                                    vec2 _10129 = mix(_9965, _10291.xy, vec2(_9901));
                                    if ((_10124 - texelFetch(tex11, ivec2(int(_10129.x), int(_10129.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10124 - _10121)))
                                    {
                                        vec2 _10375 = mix(_9965, _10291.xy, vec2(_9900)) - vec2(0.5);
                                        vec2 _10376 = floor(_10375);
                                        vec2 _10377 = _10375 - _10376;
                                        vec2 _10379 = _10376 + vec2(0.5);
                                        vec2 _10381 = _10376 + vec2(1.5, 0.5);
                                        float _10383 = _10377.x;
                                        vec2 _10385 = _10376 + vec2(0.5, 1.5);
                                        vec2 _10387 = _10376 + vec2(1.5);
                                        float _10139 = _10121 - mix(mix(texelFetch(tex11, ivec2(int(_10379.x), int(_10379.y)), 0).w, texelFetch(tex11, ivec2(int(_10381.x), int(_10381.y)), 0).w, _10383), mix(texelFetch(tex11, ivec2(int(_10385.x), int(_10385.y)), 0).w, texelFetch(tex11, ivec2(int(_10387.x), int(_10387.y)), 0).w, _10383), _10377.y);
                                        vec2 _10443 = mix(_9965, _10291.xy, vec2(_9901)) - vec2(0.5);
                                        vec2 _10444 = floor(_10443);
                                        vec2 _10445 = _10443 - _10444;
                                        vec2 _10447 = _10444 + vec2(0.5);
                                        vec2 _10449 = _10444 + vec2(1.5, 0.5);
                                        float _10451 = _10445.x;
                                        vec2 _10453 = _10444 + vec2(0.5, 1.5);
                                        vec2 _10455 = _10444 + vec2(1.5);
                                        float _10144 = _10124 - mix(mix(texelFetch(tex11, ivec2(int(_10447.x), int(_10447.y)), 0).w, texelFetch(tex11, ivec2(int(_10449.x), int(_10449.y)), 0).w, _10451), mix(texelFetch(tex11, ivec2(int(_10453.x), int(_10453.y)), 0).w, texelFetch(tex11, ivec2(int(_10455.x), int(_10455.y)), 0).w, _10451), _10445.y);
                                        if (_10144 > _10139)
                                        {
                                            _9885 = max(_9900 + ((_9901 - _9900) * clamp((-_10139) / (_10144 - _10139), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9885 = _9901;
                                        }
                                        _9891 = _9885;
                                        break;
                                    }
                                }
                                bool _10164 = _10068 <= 0.0;
                                if (_9884)
                                {
                                    _9903 = _10164;
                                }
                                else
                                {
                                    _9903 = false;
                                }
                                _9884 = _9903;
                                _9885 = _10347;
                                _9881 = _10164;
                            }
                            if (_9884)
                            {
                                _9888 = _9891;
                            }
                            _9883 = _9897;
                            _9886 = _9892;
                            _9887 = _9891;
                            _9889++;
                            continue;
                        }
                        if (_9891 < 0.0)
                        {
                            float _10514 = _9821.z;
                            float _10515 = _9953.z - _10514;
                            float _10508;
                            if (abs(_10515) > 9.9999997473787516355514526367188e-05)
                            {
                                _10508 = clamp(((1.0 / mix(_9978, _10291.z, _9888)) - _10514) / _10515, 0.0, 1.0);
                            }
                            else
                            {
                                _10508 = _9888;
                            }
                            float _10525 = _10508 * _9882;
                            _19838 = _10525;
                            _19798 = _19834;
                            _19799 = _19835;
                            _19800 = _19836;
                            _19801 = _19837;
                            _19802 = _10525;
                            break;
                        }
                        vec2 _19863 = mix(_9965, _10291.xy, vec2(_9891));
                        float _19864 = 1.0 / mix(_9978, _10291.z, _9891);
                        float _10532 = _9821.z;
                        float _10533 = _9953.z - _10532;
                        float _10526;
                        if (abs(_10533) > 9.9999997473787516355514526367188e-05)
                        {
                            _10526 = clamp(((1.0 / mix(_9978, _10291.z, _9891)) - _10532) / _10533, 0.0, 1.0);
                        }
                        else
                        {
                            _10526 = _9891;
                        }
                        float _10543 = _10526 * _9882;
                        float _19865 = _10543;
                        float _19867 = _10543;
                        vec2 _10210 = min(_19863 - SceneWater_1.gWaterSsr.viewport.xy, _9963 - _19863) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9892 = clamp(min(_10210.x, _10210.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9892 = 1.0;
                        }
                        _19798 = _19863;
                        _19799 = _19864;
                        _19800 = _19865;
                        _19801 = ((_9892 * clamp((_9936 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19865 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9753));
                        _19802 = _19867;
                        break;
                    } while(false);
                    vec3 _19764;
                    bool _19765;
                    do
                    {
                        vec3 _19777 = _9189;
                        bool _19778 = false;
                        if (_19800 > 0.0)
                        {
                            vec3 _10557 = (_9445 + (_9189 * _19800)) - SceneWater_1.gWaterProbe.xyz;
                            float _10558 = length(_10557);
                            if (_10558 > 0.5)
                            {
                                vec3 _10562 = _10557 / vec3(_10558);
                                _19777 = _10562;
                                _19764 = _10562;
                                _19765 = _19778;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10590;
                            do
                            {
                                vec3 _10591 = _9445;
                                int _10600 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10600 == 1)
                                {
                                    vec3 _10610 = _10591;
                                    vec2 _10616 = abs(_10610.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10621 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10616.x, _10616.y));
                                    if (_10621 <= 0.0)
                                    {
                                        _10590 = _9189;
                                        break;
                                    }
                                    vec3 _10626 = _10591;
                                    _10626.z = clamp(_10626.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10591 = _10626;
                                    float _10592;
                                    if (abs(_9189.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10592 = _9189.x;
                                    }
                                    else
                                    {
                                        _10592 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10593;
                                    if (abs(_9189.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10593 = _9189.y;
                                    }
                                    else
                                    {
                                        _10593 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10594;
                                    if (abs(_9189.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10594 = _9189.z;
                                    }
                                    else
                                    {
                                        _10594 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10651 = _10592;
                                    vec3 _10654 = vec3(_10651, _10593, _10594);
                                    vec3 _10661 = max((SceneWater_1.gWaterBoxMax.xyz - _10591) / _10654, (SceneWater_1.gWaterBoxMin.xyz - _10591) / _10654);
                                    float _10666 = min(_10661.x, min(_10661.y, _10661.z));
                                    if (_10666 <= 0.0)
                                    {
                                        _10590 = _9189;
                                        break;
                                    }
                                    vec3 _10674 = normalize((_10591 + (_9189 * _10666)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9189.z > 0.0)
                                    {
                                        _10592 = _10621 * clamp((_10674.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10592 = _10621;
                                    }
                                    _10590 = normalize(mix(_9189, _10674, vec3(_10592)));
                                    break;
                                }
                                if (_10600 == 2)
                                {
                                    vec3 _10698;
                                    do
                                    {
                                        vec3 _10702 = _10591 - SceneWater_1.gWaterProbe.xyz;
                                        float _10703 = dot(_10702, _9189);
                                        float _10706 = dot(_10702, _10702) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10706 >= 0.0)
                                        {
                                            _10698 = _9189;
                                            break;
                                        }
                                        _10698 = normalize(_10702 + (_9189 * ((-_10703) + sqrt(max((_10703 * _10703) - _10706, 0.0)))));
                                        break;
                                    } while(false);
                                    _10590 = _10698;
                                    break;
                                }
                                _10590 = _9189;
                                break;
                            } while(false);
                            _19777 = _10590;
                            _19764 = _10590;
                            _19765 = _19778;
                            break;
                        }
                        _10721 = false;
                        vec3 _10547;
                        bool _10722;
                        do
                        {
                            _10547 = _9189;
                            float _10872 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10736 = _9445 - SceneWater_1.gWaterProbe.xyz;
                            float _10738 = max(length(_10736), 0.5);
                            float _10723;
                            if (length(_10736) > 0.5)
                            {
                                _10723 = length(_10736) - textureLod(tex10, vec3(_10736.xzy), 0.0).w;
                            }
                            else
                            {
                                _10723 = -1.0;
                            }
                            float _10724;
                            if (_19802 > 0.0)
                            {
                                vec3 _10750 = _10736 + (_9189 * _19802);
                                vec3 _10903 = vec3(_10750.xzy);
                                vec3 _10905;
                                do
                                {
                                    vec3 _10909 = abs(_10903);
                                    float _10910 = _10909.x;
                                    float _10911 = _10909.y;
                                    float _10914 = max(_10910, max(_10911, _10909.z));
                                    vec3 _10916 = _10903 / vec3(_10914);
                                    vec3 _10931 = (((min(floor(((_10916 * 0.5) + vec3(0.5)) * _10872), vec3(_10872 - 1.0)) + vec3(0.5)) / vec3(_10872)) * 2.0) - vec3(1.0);
                                    if (_10910 >= _10914)
                                    {
                                        _10905 = vec3(_10916.x, _10931.yz);
                                        break;
                                    }
                                    if (_10911 >= _10914)
                                    {
                                        _10905 = vec3(_10931.x, _10916.y, _10931.z);
                                        break;
                                    }
                                    _10905 = vec3(_10931.xy, _10916.z);
                                    break;
                                } while(false);
                                _10723 = _19802;
                                _10724 = length(_10750) - textureLod(tex10, _10905, 0.0).w;
                            }
                            else
                            {
                                float _10747 = _10723;
                                _10723 = 0.0;
                                _10724 = _10747;
                            }
                            int _10725 = 1;
                            bool _10726;
                            float _10731;
                            vec3 _10969;
                            vec3 _11033;
                            for (;;)
                            {
                                bool _10755_ladder_break = false;
                                do
                                {
                                    if (!(_10725 <= 12))
                                    {
                                        _10755_ladder_break = true;
                                        break;
                                    }
                                    float _10764 = float(_10725) * 0.07916666567325592041015625;
                                    float _10767 = (_10738 * _10764) / (1.0 - _10764);
                                    if (_10767 <= _10723)
                                    {
                                        break;
                                    }
                                    vec3 _10773 = _10736 + (_9189 * _10767);
                                    vec3 _10967 = vec3(_10773.xzy);
                                    do
                                    {
                                        vec3 _10973 = abs(_10967);
                                        float _10974 = _10973.x;
                                        float _10975 = _10973.y;
                                        float _10978 = max(_10974, max(_10975, _10973.z));
                                        vec3 _10980 = _10967 / vec3(_10978);
                                        vec3 _10995 = (((min(floor(((_10980 * 0.5) + vec3(0.5)) * _10872), vec3(_10872 - 1.0)) + vec3(0.5)) / vec3(_10872)) * 2.0) - vec3(1.0);
                                        if (_10974 >= _10978)
                                        {
                                            _10969 = vec3(_10980.x, _10995.yz);
                                            break;
                                        }
                                        if (_10975 >= _10978)
                                        {
                                            _10969 = vec3(_10995.x, _10980.y, _10995.z);
                                            break;
                                        }
                                        _10969 = vec3(_10995.xy, _10980.z);
                                        break;
                                    } while(false);
                                    float _10961 = length(_10773) - textureLod(tex10, _10969, 0.0).w;
                                    if (_10961 >= 0.0)
                                    {
                                        _10726 = _10724 < 0.0;
                                    }
                                    else
                                    {
                                        _10726 = false;
                                    }
                                    if (_10726)
                                    {
                                        float _10727 = _10723;
                                        float _10728 = _10767;
                                        float _10729 = _10961;
                                        int _10730 = 0;
                                        for (;;)
                                        {
                                            if (!(_10730 < 5))
                                            {
                                                break;
                                            }
                                            float _10793 = _10728;
                                            float _10795 = (_10727 + _10793) * 0.5;
                                            vec3 _10797 = _10736 + (_9189 * _10795);
                                            vec3 _11031 = vec3(_10797.xzy);
                                            do
                                            {
                                                vec3 _11037 = abs(_11031);
                                                float _11038 = _11037.x;
                                                float _11039 = _11037.y;
                                                float _11042 = max(_11038, max(_11039, _11037.z));
                                                vec3 _11044 = _11031 / vec3(_11042);
                                                vec3 _11059 = (((min(floor(((_11044 * 0.5) + vec3(0.5)) * _10872), vec3(_10872 - 1.0)) + vec3(0.5)) / vec3(_10872)) * 2.0) - vec3(1.0);
                                                if (_11038 >= _11042)
                                                {
                                                    _11033 = vec3(_11044.x, _11059.yz);
                                                    break;
                                                }
                                                if (_11039 >= _11042)
                                                {
                                                    _11033 = vec3(_11059.x, _11044.y, _11059.z);
                                                    break;
                                                }
                                                _11033 = vec3(_11059.xy, _11044.z);
                                                break;
                                            } while(false);
                                            float _11025 = length(_10797) - textureLod(tex10, _11033, 0.0).w;
                                            if (_11025 >= 0.0)
                                            {
                                                _10728 = _10795;
                                                _10729 = _11025;
                                            }
                                            else
                                            {
                                                _10727 = _10795;
                                            }
                                            _10730++;
                                            continue;
                                        }
                                        vec3 _10811 = _10736 + (_9189 * _10728);
                                        if (_10729 <= ((0.5 + ((length(_10811) * 12.0) / _10872)) + (_10728 - _10727)))
                                        {
                                            vec3 _10826 = _10736 + (_9189 * _10727);
                                            float _11088 = length(_10826) - textureLod(tex10, vec3(_10826.xzy), 0.0).w;
                                            float _11103 = length(_10811) - textureLod(tex10, vec3(_10811.xzy), 0.0).w;
                                            if (_11103 > _11088)
                                            {
                                                _10731 = max(_10727 + ((_10728 - _10727) * clamp((-_11088) / (_11103 - _11088), -1.0, 2.0)), 0.5 * _10728);
                                            }
                                            else
                                            {
                                                _10731 = _10728;
                                            }
                                            _10547 = _10736 + (_9189 * _10731);
                                            _10721 = true;
                                            _10722 = true;
                                            _10755_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10723 = _10767;
                                    _10724 = _10961;
                                    break;
                                } while(false);
                                if (_10755_ladder_break)
                                {
                                    break;
                                }
                                _10725++;
                                continue;
                            }
                            if (_10721)
                            {
                                break;
                            }
                            _10721 = true;
                            _10722 = false;
                            break;
                        } while(false);
                        if (_10722)
                        {
                            vec3 _10577 = normalize(_10547);
                            _19777 = _10577;
                            _19764 = _10577;
                            _19765 = _19778;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19778 = true;
                            vec3 _11111;
                            do
                            {
                                vec3 _11115 = _9445 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11116 = dot(_11115, _9189);
                                float _11119 = dot(_11115, _11115) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11119 >= 0.0)
                                {
                                    _11111 = _9189;
                                    break;
                                }
                                _11111 = normalize(_11115 + (_9189 * ((-_11116) + sqrt(max((_11116 * _11116) - _11119, 0.0)))));
                                break;
                            } while(false);
                            _19777 = _11111;
                        }
                        _19764 = _19777;
                        _19765 = _19778;
                        break;
                    } while(false);
                    vec3 _11139 = vec3(_19764.xzy);
                    float _11154 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11156;
                    do
                    {
                        if (_19765)
                        {
                            _11156 = textureLod(tex14, _11139, _11154);
                            break;
                        }
                        _11156 = textureLod(tex10, _11139, _11154);
                        break;
                    } while(false);
                    vec3 _9190;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11176 = vec2(max(_9753, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19737 = _9189;
                        vec3 _19738 = _9222;
                        vec2 _19741 = _11176 * _11176;
                        vec3 _11183 = _9222 - (_9189 * dot(_9222, _9189));
                        float _11184 = length(_11183);
                        vec3 _11171;
                        if (_11184 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9189.z) < 0.89999997615814208984375)
                            {
                                _11171 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11171 = vec3(1.0, 0.0, 0.0);
                            }
                            _11171 = normalize(cross(cross(_9189, _11171), _9189));
                        }
                        else
                        {
                            _11171 = _11183 / vec3(_11184);
                        }
                        vec3 _11205 = cross(_9189, _11171);
                        int _9191 = 0;
                        _9190 = _11156.xyz;
                        vec3 _11215;
                        bool _11216;
                        vec3 _11217;
                        for (;;)
                        {
                            if (!(_9191 < 32))
                            {
                                break;
                            }
                            if (_9191 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11222 = SceneWater_1.gWaterLights.data[_9191].xyz - _9445;
                                float _11223 = length(_11222);
                                if (_11223 < 0.00999999977648258209228515625)
                                {
                                    _11215 = vec3(0.0);
                                    break;
                                }
                                vec3 _11228 = _11222 / vec3(_11223);
                                float _11230 = dot(_11228, _19737);
                                float _11234 = clamp(dot(_11228, _19738) * 20.0, 0.0, 1.0);
                                if (_11230 < 0.001000000047497451305389404296875)
                                {
                                    _11216 = true;
                                }
                                else
                                {
                                    _11216 = _11234 <= 0.0;
                                }
                                if (_11216)
                                {
                                    _11215 = vec3(0.0);
                                    break;
                                }
                                float _11246 = atan(SceneWater_1.gWaterLights.data[_9191].w / max(_11223, 5.0));
                                float _11247 = _11246 * _11246;
                                vec2 _11250 = _19741 + vec2(_11247);
                                vec2 _11257 = vec2(dot(_11228, _11205), dot(_11228, _11171)) / vec2(_11230);
                                float _11258 = _11257.x;
                                float _11260 = _11250.x;
                                float _11263 = _11257.y;
                                float _11265 = _11250.y;
                                float _11267 = (1.0 + ((_11258 * _11258) / _11260)) + ((_11263 * _11263) / _11265);
                                vec3 _11278 = SceneWater_1.gWaterLightColors.data[_9191].xyz * ((_11247 * _11234) / (((((sqrt(_11260 * _11265) * _11267) * _11267) * _11230) * _11230) * _11230));
                                if (max(_11278.x, max(_11278.y, _11278.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11215 = vec3(0.0);
                                    break;
                                }
                                vec3 _11287 = SceneWater_1.gWaterLights.data[_9191].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11288 = length(_11287);
                                if (_11288 > 0.00999999977648258209228515625)
                                {
                                    _11217 = _11278 * clamp(((textureLod(tex10, vec3((_11287 / vec3(_11288)).xzy), 0.0).w - _11288) / max(SceneWater_1.gWaterLightColors.data[_9191].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11217 = _11278;
                                }
                                _11215 = _11217;
                                break;
                            } while(false);
                            _9191++;
                            _9190 += _11215;
                            continue;
                        }
                    }
                    else
                    {
                        _9190 = _11156.xyz;
                    }
                    vec4 _11335;
                    do
                    {
                        if (_19801 <= 0.0)
                        {
                            _11335 = vec4(0.0);
                            break;
                        }
                        float _11352 = ((_9753 * SceneWater_1.gWaterSsr.fade.y) * _19800) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19799, 0.0500000007450580596923828125)));
                        vec3 _11336;
                        if (false)
                        {
                            float _11368 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11377 = clamp(log2(max(max(_11352, _11352 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11337 = 0;
                            _11336 = vec3(0.0);
                            vec3 _11634;
                            float _11789;
                            float _11806;
                            float _11823;
                            for (;;)
                            {
                                if (!(_11337 < 4))
                                {
                                    break;
                                }
                                vec2 _11398 = vec2(_19798.x, clamp(_19798.y + ((((float(_11337) + _9859) * 0.5) - 1.0) * _11352), SceneWater_1.gWaterSsr.viewport.y, _11368));
                                _11633 = false;
                                do
                                {
                                    float _11647 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19799, 0.0500000007450580596923828125)));
                                    vec2 _11650 = _11398 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11635 = 0;
                                    float _11636 = _11377;
                                    float _11637 = 1.0;
                                    vec3 _11638 = vec3(0.0);
                                    vec2 _11652 = _11398 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11635 < 8))
                                        {
                                            break;
                                        }
                                        if (_11636 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11666 = _11636;
                                        vec4 _11667 = textureLod(tex11, _11650, _11666);
                                        float _11794 = (0.25 + (0.0500000007450580596923828125 * _19799)) + (exp2(_11666) * _11647);
                                        float _11796 = abs(_11667.w - _19799);
                                        if (_11796 < (2.0 * _11794))
                                        {
                                            _11789 = clamp(2.0 - (_11796 / _11794), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11789 = 0.0;
                                        }
                                        float _11674 = _11637;
                                        float _11675 = _11789 * _11674;
                                        vec3 _11679 = _11638 + (_11667.xyz * _11675);
                                        float _11681 = _11674 - _11675;
                                        if (_11681 <= 0.001000000047497451305389404296875)
                                        {
                                            _11633 = true;
                                            _11634 = _11679;
                                            break;
                                        }
                                        _11635++;
                                        _11636 -= 1.0;
                                        _11637 = _11681;
                                        _11638 = _11679;
                                        continue;
                                    }
                                    if (_11633)
                                    {
                                        break;
                                    }
                                    vec4 _11696 = textureLod(tex11, _11650, 0.0);
                                    vec4 _11639 = _11696;
                                    float _11811 = (0.25 + (0.0500000007450580596923828125 * _19799)) + _11647;
                                    float _11813 = abs(_11696.w - _19799);
                                    if (_11813 < (2.0 * _11811))
                                    {
                                        _11806 = clamp(2.0 - (_11813 / _11811), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11806 = 0.0;
                                    }
                                    if (_11806 < 1.0)
                                    {
                                        vec2 _11702 = floor(_11652);
                                        vec2 _11703 = _11652 - _11702;
                                        int _11640 = 0;
                                        vec3 _11642 = vec3(0.0);
                                        float _11641 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11640 < 4))
                                            {
                                                break;
                                            }
                                            int _11712 = _11640;
                                            vec2 _11718 = vec2(float(_11712 & 1), float(_11712 >> 1));
                                            vec2 _11721 = (_11702 + _11718) + vec2(0.5);
                                            vec4 _11729 = texelFetch(tex11, ivec2(int(_11721.x), int(_11721.y)), 0);
                                            vec2 _11733 = mix(vec2(1.0) - _11703, _11703, _11718);
                                            float _11828 = (0.25 + (0.0500000007450580596923828125 * _19799)) + _11647;
                                            float _11830 = abs(_11729.w - _19799);
                                            if (_11830 < (2.0 * _11828))
                                            {
                                                _11823 = clamp(2.0 - (_11830 / _11828), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11823 = 0.0;
                                            }
                                            float _11739 = (_11733.x * _11733.y) * _11823;
                                            _11640++;
                                            _11642 += (_11729.xyz * _11739);
                                            _11641 += _11739;
                                            continue;
                                        }
                                        if (_11641 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11759 = _11639;
                                            vec3 _11762 = mix(_11642 / vec3(_11641), _11759.xyz, vec3(_11806));
                                            vec4 _20415 = _11759;
                                            _20415.x = _11762.x;
                                            _20415.y = _11762.y;
                                            _20415.z = _11762.z;
                                            _11639 = _20415;
                                        }
                                    }
                                    _11633 = true;
                                    _11634 = _11638 + (_11639.xyz * _11637);
                                    break;
                                } while(false);
                                _11337++;
                                _11336 += _11634;
                                continue;
                            }
                            _11336 *= vec3(0.25);
                        }
                        else
                        {
                            _11426 = false;
                            vec3 _11427;
                            do
                            {
                                float _11440 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19799, 0.0500000007450580596923828125)));
                                vec2 _11443 = _19798 / SceneWater_1.gWaterSsr.target.xy;
                                int _11428 = 0;
                                float _11429 = clamp(log2(max(_11352, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11430 = 1.0;
                                vec3 _11431 = vec3(0.0);
                                vec2 _11445 = _19798 - vec2(0.5);
                                float _11582;
                                for (;;)
                                {
                                    if (!(_11428 < 8))
                                    {
                                        break;
                                    }
                                    if (_11429 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11459 = _11429;
                                    vec4 _11460 = textureLod(tex11, _11443, _11459);
                                    float _11587 = (0.25 + (0.0500000007450580596923828125 * _19799)) + (exp2(_11459) * _11440);
                                    float _11589 = abs(_11460.w - _19799);
                                    if (_11589 < (2.0 * _11587))
                                    {
                                        _11582 = clamp(2.0 - (_11589 / _11587), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11582 = 0.0;
                                    }
                                    float _11467 = _11430;
                                    float _11468 = _11582 * _11467;
                                    vec3 _11472 = _11431 + (_11460.xyz * _11468);
                                    float _11474 = _11467 - _11468;
                                    if (_11474 <= 0.001000000047497451305389404296875)
                                    {
                                        _11426 = true;
                                        _11427 = _11472;
                                        break;
                                    }
                                    _11428++;
                                    _11429 -= 1.0;
                                    _11430 = _11474;
                                    _11431 = _11472;
                                    continue;
                                }
                                if (_11426)
                                {
                                    break;
                                }
                                vec4 _11489 = textureLod(tex11, _11443, 0.0);
                                vec4 _11432 = _11489;
                                float _11604 = (0.25 + (0.0500000007450580596923828125 * _19799)) + _11440;
                                float _11606 = abs(_11489.w - _19799);
                                float _11599;
                                if (_11606 < (2.0 * _11604))
                                {
                                    _11599 = clamp(2.0 - (_11606 / _11604), 0.0, 1.0);
                                }
                                else
                                {
                                    _11599 = 0.0;
                                }
                                if (_11599 < 1.0)
                                {
                                    vec2 _11495 = floor(_11445);
                                    vec2 _11496 = _11445 - _11495;
                                    int _11433 = 0;
                                    vec3 _11435 = vec3(0.0);
                                    float _11434 = 0.0;
                                    float _11616;
                                    for (;;)
                                    {
                                        if (!(_11433 < 4))
                                        {
                                            break;
                                        }
                                        int _11505 = _11433;
                                        vec2 _11511 = vec2(float(_11505 & 1), float(_11505 >> 1));
                                        vec2 _11514 = (_11495 + _11511) + vec2(0.5);
                                        vec4 _11522 = texelFetch(tex11, ivec2(int(_11514.x), int(_11514.y)), 0);
                                        vec2 _11526 = mix(vec2(1.0) - _11496, _11496, _11511);
                                        float _11621 = (0.25 + (0.0500000007450580596923828125 * _19799)) + _11440;
                                        float _11623 = abs(_11522.w - _19799);
                                        if (_11623 < (2.0 * _11621))
                                        {
                                            _11616 = clamp(2.0 - (_11623 / _11621), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11616 = 0.0;
                                        }
                                        float _11532 = (_11526.x * _11526.y) * _11616;
                                        _11433++;
                                        _11435 += (_11522.xyz * _11532);
                                        _11434 += _11532;
                                        continue;
                                    }
                                    if (_11434 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11552 = _11432;
                                        vec3 _11555 = mix(_11435 / vec3(_11434), _11552.xyz, vec3(_11599));
                                        vec4 _20409 = _11552;
                                        _20409.x = _11555.x;
                                        _20409.y = _11555.y;
                                        _20409.z = _11555.z;
                                        _11432 = _20409;
                                    }
                                }
                                _11426 = true;
                                _11427 = _11431 + (_11432.xyz * _11430);
                                break;
                            } while(false);
                            _11336 = _11427;
                        }
                        _11335 = vec4(_11336, _19801);
                        break;
                    } while(false);
                    vec3 _11859;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11859 = _11335.xyz * _11335.w;
                            break;
                        }
                        _11859 = mix(_9190, _11335.xyz, vec3(_11335.w));
                        break;
                    } while(false);
                    float _9353 = 1.0 - clamp(dot(_9243, _9214), 0.0, 1.0);
                    float _9354 = _9353 * _9353;
                    float _9192;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9192 = 1.0;
                    }
                    else
                    {
                        _9192 = _5459.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9354) * _9354) * _9353), SceneWater_1.gWaterParams.y);
                    }
                    _5461 = max(_11859 - vec3(1.0), vec3(0.0)) * _9192;
                    vec3 _11915 = clamp(_11859, vec3(0.0), vec3(1.0));
                    vec3 _11883 = _11915 * 12.9200000762939453125;
                    vec3 _11887 = (pow(_11915, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11877;
                    if (_11915.x <= 0.003130800090730190277099609375)
                    {
                        _11877 = _11883.x;
                    }
                    else
                    {
                        _11877 = _11887.x;
                    }
                    float _11878;
                    if (_11915.y <= 0.003130800090730190277099609375)
                    {
                        _11878 = _11883.y;
                    }
                    else
                    {
                        _11878 = _11887.y;
                    }
                    float _11879;
                    if (_11915.z <= 0.003130800090730190277099609375)
                    {
                        _11879 = _11883.z;
                    }
                    else
                    {
                        _11879 = _11887.z;
                    }
                    _5459 = vec4(vec3(_11877, _11878, _11879), _9192);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6238 == 3)
                {
                    vec3 _11916;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11916 = vNormal.xyz;
                    }
                    else
                    {
                        _11916 = _5474;
                    }
                    if (dot(_11916, vView.xyz) > 0.0)
                    {
                        _11916 = -_11916;
                    }
                    vec3 _12120 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12156 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12160 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12164 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12165 = cross(_12160, _12164);
                    vec3 _12174 = vec3(dot(_12120, _12165), dot(_12120, cross(_12164, _12156)), dot(_12120, cross(_12156, _12160))) / vec3(dot(_12156, _12165));
                    vec3 _11941 = -vView.xyz;
                    vec3 _12265 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12269 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12273 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12274 = cross(_12269, _12273);
                    vec3 _11943 = normalize(vec3(dot(_11941, _12274), dot(_11941, cross(_12273, _12265)), dot(_11941, cross(_12265, _12269))) / vec3(dot(_12265, _12274)));
                    vec3 _12374 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12378 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12382 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12383 = cross(_12378, _12382);
                    vec3 _11946 = normalize(vec3(dot(_11916, _12383), dot(_11916, cross(_12382, _12374)), dot(_11916, cross(_12374, _12378))) / vec3(dot(_12374, _12383)));
                    vec3 _11951 = normalize(vec3(_11946.xy * 0.00999999977648258209228515625, _11946.z));
                    vec3 _11917;
                    if (abs(_11951.z) < 0.89999997615814208984375)
                    {
                        _11917 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11917 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11960 = normalize(cross(_11917, _11951));
                    vec2 _11964 = _6225 * SceneWater_1.gWaterParams.x;
                    vec3 _11972 = normalize((_11951 + (_11960 * _11964.x)) + (cross(_11951, _11960) * _11964.y));
                    vec3 _11974 = reflect(-_11943, _11972);
                    float _11975 = dot(_11974, _11951);
                    vec3 _11918;
                    if (_11975 < 0.0)
                    {
                        _11918 = normalize(_11974 - (_11951 * (2.0 * _11975)));
                    }
                    else
                    {
                        _11918 = _11974;
                    }
                    float _12482 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12503 = vec4(_12174, 1.0);
                    vec3 _12511 = vec3(dot(_12503, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12503, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12503, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12550 = _12511 + (vec3(dot(_11951, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11951, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11951, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12511.z))));
                    vec3 _11999 = normalize(vec3(dot(_11918, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11918, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11918, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12588 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19540;
                    float _19541;
                    float _19542;
                    float _19543;
                    float _19544;
                    do
                    {
                        vec2 _19576 = vec2(0.0);
                        float _19577 = 0.0;
                        float _19578 = 0.0;
                        float _19579 = 0.0;
                        float _19580 = 0.0;
                        bool _12610;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12610 = true;
                        }
                        else
                        {
                            _12610 = _12482 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12610)
                        {
                            _12610 = true;
                        }
                        else
                        {
                            _12610 = _12550.z <= 0.0500000007450580596923828125;
                        }
                        if (_12610)
                        {
                            _19540 = _19576;
                            _19541 = _19577;
                            _19542 = _19578;
                            _19543 = _19579;
                            _19544 = _19580;
                            break;
                        }
                        float _12665 = _11999.z;
                        float _12611;
                        if (_12665 < 0.0)
                        {
                            _12611 = min(SceneWater_1.gWaterSsr.params.z, (_12550.z - 0.0500000007450580596923828125) / (-_12665));
                        }
                        else
                        {
                            _12611 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12611 <= 0.0)
                        {
                            _19540 = _19576;
                            _19541 = _19577;
                            _19542 = _19578;
                            _19543 = _19579;
                            _19544 = _19580;
                            break;
                        }
                        vec3 _12682 = _12550 + (_11999 * _12611);
                        float _12971 = _12550.z;
                        vec3 _12992 = vec3((((vec2(((_12550.x * SceneWater_1.gWaterSsr.projection.x) / _12971) + SceneWater_1.gWaterSsr.projection.z, -(((_12550.y * SceneWater_1.gWaterSsr.projection.y) / _12971) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12971);
                        float _12999 = _12682.z;
                        vec3 _13020 = vec3((((vec2(((_12682.x * SceneWater_1.gWaterSsr.projection.x) / _12999) + SceneWater_1.gWaterSsr.projection.z, -(((_12682.y * SceneWater_1.gWaterSsr.projection.y) / _12999) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12999);
                        vec2 _12692 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12694 = _12992.xy;
                        vec2 _12695 = _13020.xy - _12694;
                        float _12696 = length(_12695);
                        float _13024 = _12695.x;
                        float _13021;
                        if (_13024 > 0.0)
                        {
                            _13021 = min(1.0, (_12692.x - _12992.x) / _13024);
                        }
                        else
                        {
                            if (_13024 < 0.0)
                            {
                                _13021 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _12992.x) / _13024);
                            }
                            else
                            {
                                _13021 = 1.0;
                            }
                        }
                        float _13043 = _12695.y;
                        if (_13043 > 0.0)
                        {
                            _13021 = min(_13021, (_12692.y - _12992.y) / _13043);
                        }
                        else
                        {
                            if (_13043 < 0.0)
                            {
                                _13021 = min(_13021, (SceneWater_1.gWaterSsr.viewport.y - _12992.y) / _13043);
                            }
                        }
                        float _13064 = max(_13021, 0.0);
                        if ((_12696 * _13064) < 1.5)
                        {
                            _19540 = _19576;
                            _19541 = _19577;
                            _19542 = _19578;
                            _19543 = _19579;
                            _19544 = _19580;
                            break;
                        }
                        int _12705 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12614 = -1.0;
                        _12610 = true;
                        bool _12612 = false;
                        float _12615 = _12550.z;
                        float _12616 = 0.0;
                        bool _12613 = true;
                        float _12617 = 0.0;
                        int _12618 = 0;
                        int _12619 = 0;
                        float _12707 = _12992.z;
                        float _12712 = float(_12705);
                        float _12716 = _13020.z - _12707;
                        float _12620;
                        float _12621;
                        bool _12622;
                        bool _12623;
                        bool _12624;
                        bool _12625;
                        bool _12626;
                        bool _12627;
                        bool _12628;
                        bool _12632;
                        float _12633;
                        float _12634;
                        for (;;)
                        {
                            if (!(_12618 < 128))
                            {
                                _12620 = -1.0;
                                break;
                            }
                            if (_12619 >= _12705)
                            {
                                _12620 = -1.0;
                                break;
                            }
                            float _12735 = (((float(_12619) + 1.0) - _12588) / _12712) * _13064;
                            float _12737 = 1.0 / mix(_12707, _13020.z, _12735);
                            float _12740 = (_12614 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12610)
                            {
                                _12622 = !_12612;
                            }
                            else
                            {
                                _12622 = false;
                            }
                            if (_12622)
                            {
                                _12623 = _12614 > 0.0;
                            }
                            else
                            {
                                _12623 = false;
                            }
                            if (_12623)
                            {
                                _12624 = _12615 < _12740;
                            }
                            else
                            {
                                _12624 = false;
                            }
                            if (_12624)
                            {
                                _12625 = _12740 < _12737;
                            }
                            else
                            {
                                _12625 = false;
                            }
                            if (_12625)
                            {
                                float _12770 = ((1.0 / _12740) - _12707) / _12716;
                                if (_12770 > _12616)
                                {
                                    _12626 = _12770 < _12735;
                                }
                                else
                                {
                                    _12626 = false;
                                }
                                if (_12626)
                                {
                                    _12620 = _12770;
                                    _12621 = _12740;
                                }
                                else
                                {
                                    _12620 = _12735;
                                    _12621 = _12737;
                                }
                            }
                            else
                            {
                                _12626 = _12625;
                                _12620 = _12735;
                                _12621 = _12737;
                            }
                            if (!_12626)
                            {
                                _12619++;
                            }
                            if ((_12620 * _12696) >= 1.5)
                            {
                                float _12792 = _12620;
                                vec2 _12794 = mix(_12694, _13020.xy, vec2(_12792));
                                vec4 _13074 = texelFetch(tex11, ivec2(int(_12794.x), int(_12794.y)), 0);
                                float _13076 = _13074.w;
                                float _12797 = _12621 - _13076;
                                if (_12797 > 0.0)
                                {
                                    _12627 = _12610;
                                }
                                else
                                {
                                    _12627 = false;
                                }
                                if (_12627)
                                {
                                    _12628 = _12797 < (SceneWater_1.gWaterSsr.params.y + abs(_12621 - _12615));
                                }
                                else
                                {
                                    _12628 = false;
                                }
                                if (_12628)
                                {
                                    float _12629 = _12616;
                                    float _12630 = _12620;
                                    int _12631 = 0;
                                    for (;;)
                                    {
                                        if (!(_12631 < 5))
                                        {
                                            break;
                                        }
                                        float _12828 = (_12629 + _12630) * 0.5;
                                        vec2 _12832 = mix(_12694, _13020.xy, vec2(_12828));
                                        if ((1.0 / mix(_12707, _13020.z, _12828)) > texelFetch(tex11, ivec2(int(_12832.x), int(_12832.y)), 0).w)
                                        {
                                            _12633 = _12629;
                                            _12634 = _12828;
                                        }
                                        else
                                        {
                                            _12633 = _12828;
                                            _12634 = _12630;
                                        }
                                        _12629 = _12633;
                                        _12630 = _12634;
                                        _12631++;
                                        continue;
                                    }
                                    float _12850 = 1.0 / mix(_12707, _13020.z, _12629);
                                    float _12853 = 1.0 / mix(_12707, _13020.z, _12630);
                                    vec2 _12858 = mix(_12694, _13020.xy, vec2(_12630));
                                    if ((_12853 - texelFetch(tex11, ivec2(int(_12858.x), int(_12858.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12853 - _12850)))
                                    {
                                        vec2 _13104 = mix(_12694, _13020.xy, vec2(_12629)) - vec2(0.5);
                                        vec2 _13105 = floor(_13104);
                                        vec2 _13106 = _13104 - _13105;
                                        vec2 _13108 = _13105 + vec2(0.5);
                                        vec2 _13110 = _13105 + vec2(1.5, 0.5);
                                        float _13112 = _13106.x;
                                        vec2 _13114 = _13105 + vec2(0.5, 1.5);
                                        vec2 _13116 = _13105 + vec2(1.5);
                                        float _12868 = _12850 - mix(mix(texelFetch(tex11, ivec2(int(_13108.x), int(_13108.y)), 0).w, texelFetch(tex11, ivec2(int(_13110.x), int(_13110.y)), 0).w, _13112), mix(texelFetch(tex11, ivec2(int(_13114.x), int(_13114.y)), 0).w, texelFetch(tex11, ivec2(int(_13116.x), int(_13116.y)), 0).w, _13112), _13106.y);
                                        vec2 _13172 = mix(_12694, _13020.xy, vec2(_12630)) - vec2(0.5);
                                        vec2 _13173 = floor(_13172);
                                        vec2 _13174 = _13172 - _13173;
                                        vec2 _13176 = _13173 + vec2(0.5);
                                        vec2 _13178 = _13173 + vec2(1.5, 0.5);
                                        float _13180 = _13174.x;
                                        vec2 _13182 = _13173 + vec2(0.5, 1.5);
                                        vec2 _13184 = _13173 + vec2(1.5);
                                        float _12873 = _12853 - mix(mix(texelFetch(tex11, ivec2(int(_13176.x), int(_13176.y)), 0).w, texelFetch(tex11, ivec2(int(_13178.x), int(_13178.y)), 0).w, _13180), mix(texelFetch(tex11, ivec2(int(_13182.x), int(_13182.y)), 0).w, texelFetch(tex11, ivec2(int(_13184.x), int(_13184.y)), 0).w, _13180), _13174.y);
                                        if (_12873 > _12868)
                                        {
                                            _12614 = max(_12629 + ((_12630 - _12629) * clamp((-_12868) / (_12873 - _12868), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12614 = _12630;
                                        }
                                        _12620 = _12614;
                                        break;
                                    }
                                }
                                bool _12893 = _12797 <= 0.0;
                                if (_12613)
                                {
                                    _12632 = _12893;
                                }
                                else
                                {
                                    _12632 = false;
                                }
                                _12613 = _12632;
                                _12614 = _13076;
                                _12610 = _12893;
                            }
                            if (_12613)
                            {
                                _12617 = _12620;
                            }
                            _12612 = _12626;
                            _12615 = _12621;
                            _12616 = _12620;
                            _12618++;
                            continue;
                        }
                        if (_12620 < 0.0)
                        {
                            float _13243 = _12550.z;
                            float _13244 = _12682.z - _13243;
                            float _13237;
                            if (abs(_13244) > 9.9999997473787516355514526367188e-05)
                            {
                                _13237 = clamp(((1.0 / mix(_12707, _13020.z, _12617)) - _13243) / _13244, 0.0, 1.0);
                            }
                            else
                            {
                                _13237 = _12617;
                            }
                            float _13254 = _13237 * _12611;
                            _19580 = _13254;
                            _19540 = _19576;
                            _19541 = _19577;
                            _19542 = _19578;
                            _19543 = _19579;
                            _19544 = _13254;
                            break;
                        }
                        vec2 _19605 = mix(_12694, _13020.xy, vec2(_12620));
                        float _19606 = 1.0 / mix(_12707, _13020.z, _12620);
                        float _13261 = _12550.z;
                        float _13262 = _12682.z - _13261;
                        float _13255;
                        if (abs(_13262) > 9.9999997473787516355514526367188e-05)
                        {
                            _13255 = clamp(((1.0 / mix(_12707, _13020.z, _12620)) - _13261) / _13262, 0.0, 1.0);
                        }
                        else
                        {
                            _13255 = _12620;
                        }
                        float _13272 = _13255 * _12611;
                        float _19607 = _13272;
                        float _19609 = _13272;
                        vec2 _12939 = min(_19605 - SceneWater_1.gWaterSsr.viewport.xy, _12692 - _19605) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12621 = clamp(min(_12939.x, _12939.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12621 = 1.0;
                        }
                        _19540 = _19605;
                        _19541 = _19606;
                        _19542 = _19607;
                        _19543 = ((_12621 * clamp((_12665 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19607 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12482));
                        _19544 = _19609;
                        break;
                    } while(false);
                    vec3 _19506;
                    bool _19507;
                    do
                    {
                        vec3 _19519 = _11918;
                        bool _19520 = false;
                        if (_19542 > 0.0)
                        {
                            vec3 _13286 = (_12174 + (_11918 * _19542)) - SceneWater_1.gWaterProbe.xyz;
                            float _13287 = length(_13286);
                            if (_13287 > 0.5)
                            {
                                vec3 _13291 = _13286 / vec3(_13287);
                                _19519 = _13291;
                                _19506 = _13291;
                                _19507 = _19520;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13319;
                            do
                            {
                                vec3 _13320 = _12174;
                                int _13329 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13329 == 1)
                                {
                                    vec3 _13339 = _13320;
                                    vec2 _13345 = abs(_13339.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13350 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13345.x, _13345.y));
                                    if (_13350 <= 0.0)
                                    {
                                        _13319 = _11918;
                                        break;
                                    }
                                    vec3 _13355 = _13320;
                                    _13355.z = clamp(_13355.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13320 = _13355;
                                    float _13321;
                                    if (abs(_11918.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13321 = _11918.x;
                                    }
                                    else
                                    {
                                        _13321 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13322;
                                    if (abs(_11918.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13322 = _11918.y;
                                    }
                                    else
                                    {
                                        _13322 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13323;
                                    if (abs(_11918.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13323 = _11918.z;
                                    }
                                    else
                                    {
                                        _13323 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13380 = _13321;
                                    vec3 _13383 = vec3(_13380, _13322, _13323);
                                    vec3 _13390 = max((SceneWater_1.gWaterBoxMax.xyz - _13320) / _13383, (SceneWater_1.gWaterBoxMin.xyz - _13320) / _13383);
                                    float _13395 = min(_13390.x, min(_13390.y, _13390.z));
                                    if (_13395 <= 0.0)
                                    {
                                        _13319 = _11918;
                                        break;
                                    }
                                    vec3 _13403 = normalize((_13320 + (_11918 * _13395)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11918.z > 0.0)
                                    {
                                        _13321 = _13350 * clamp((_13403.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13321 = _13350;
                                    }
                                    _13319 = normalize(mix(_11918, _13403, vec3(_13321)));
                                    break;
                                }
                                if (_13329 == 2)
                                {
                                    vec3 _13427;
                                    do
                                    {
                                        vec3 _13431 = _13320 - SceneWater_1.gWaterProbe.xyz;
                                        float _13432 = dot(_13431, _11918);
                                        float _13435 = dot(_13431, _13431) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13435 >= 0.0)
                                        {
                                            _13427 = _11918;
                                            break;
                                        }
                                        _13427 = normalize(_13431 + (_11918 * ((-_13432) + sqrt(max((_13432 * _13432) - _13435, 0.0)))));
                                        break;
                                    } while(false);
                                    _13319 = _13427;
                                    break;
                                }
                                _13319 = _11918;
                                break;
                            } while(false);
                            _19519 = _13319;
                            _19506 = _13319;
                            _19507 = _19520;
                            break;
                        }
                        _13450 = false;
                        vec3 _13276;
                        bool _13451;
                        do
                        {
                            _13276 = _11918;
                            float _13601 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13465 = _12174 - SceneWater_1.gWaterProbe.xyz;
                            float _13467 = max(length(_13465), 0.5);
                            float _13452;
                            if (length(_13465) > 0.5)
                            {
                                _13452 = length(_13465) - textureLod(tex10, vec3(_13465.xzy), 0.0).w;
                            }
                            else
                            {
                                _13452 = -1.0;
                            }
                            float _13453;
                            if (_19544 > 0.0)
                            {
                                vec3 _13479 = _13465 + (_11918 * _19544);
                                vec3 _13632 = vec3(_13479.xzy);
                                vec3 _13634;
                                do
                                {
                                    vec3 _13638 = abs(_13632);
                                    float _13639 = _13638.x;
                                    float _13640 = _13638.y;
                                    float _13643 = max(_13639, max(_13640, _13638.z));
                                    vec3 _13645 = _13632 / vec3(_13643);
                                    vec3 _13660 = (((min(floor(((_13645 * 0.5) + vec3(0.5)) * _13601), vec3(_13601 - 1.0)) + vec3(0.5)) / vec3(_13601)) * 2.0) - vec3(1.0);
                                    if (_13639 >= _13643)
                                    {
                                        _13634 = vec3(_13645.x, _13660.yz);
                                        break;
                                    }
                                    if (_13640 >= _13643)
                                    {
                                        _13634 = vec3(_13660.x, _13645.y, _13660.z);
                                        break;
                                    }
                                    _13634 = vec3(_13660.xy, _13645.z);
                                    break;
                                } while(false);
                                _13452 = _19544;
                                _13453 = length(_13479) - textureLod(tex10, _13634, 0.0).w;
                            }
                            else
                            {
                                float _13476 = _13452;
                                _13452 = 0.0;
                                _13453 = _13476;
                            }
                            int _13454 = 1;
                            bool _13455;
                            float _13460;
                            vec3 _13698;
                            vec3 _13762;
                            for (;;)
                            {
                                bool _13484_ladder_break = false;
                                do
                                {
                                    if (!(_13454 <= 12))
                                    {
                                        _13484_ladder_break = true;
                                        break;
                                    }
                                    float _13493 = float(_13454) * 0.07916666567325592041015625;
                                    float _13496 = (_13467 * _13493) / (1.0 - _13493);
                                    if (_13496 <= _13452)
                                    {
                                        break;
                                    }
                                    vec3 _13502 = _13465 + (_11918 * _13496);
                                    vec3 _13696 = vec3(_13502.xzy);
                                    do
                                    {
                                        vec3 _13702 = abs(_13696);
                                        float _13703 = _13702.x;
                                        float _13704 = _13702.y;
                                        float _13707 = max(_13703, max(_13704, _13702.z));
                                        vec3 _13709 = _13696 / vec3(_13707);
                                        vec3 _13724 = (((min(floor(((_13709 * 0.5) + vec3(0.5)) * _13601), vec3(_13601 - 1.0)) + vec3(0.5)) / vec3(_13601)) * 2.0) - vec3(1.0);
                                        if (_13703 >= _13707)
                                        {
                                            _13698 = vec3(_13709.x, _13724.yz);
                                            break;
                                        }
                                        if (_13704 >= _13707)
                                        {
                                            _13698 = vec3(_13724.x, _13709.y, _13724.z);
                                            break;
                                        }
                                        _13698 = vec3(_13724.xy, _13709.z);
                                        break;
                                    } while(false);
                                    float _13690 = length(_13502) - textureLod(tex10, _13698, 0.0).w;
                                    if (_13690 >= 0.0)
                                    {
                                        _13455 = _13453 < 0.0;
                                    }
                                    else
                                    {
                                        _13455 = false;
                                    }
                                    if (_13455)
                                    {
                                        float _13456 = _13452;
                                        float _13457 = _13496;
                                        float _13458 = _13690;
                                        int _13459 = 0;
                                        for (;;)
                                        {
                                            if (!(_13459 < 5))
                                            {
                                                break;
                                            }
                                            float _13522 = _13457;
                                            float _13524 = (_13456 + _13522) * 0.5;
                                            vec3 _13526 = _13465 + (_11918 * _13524);
                                            vec3 _13760 = vec3(_13526.xzy);
                                            do
                                            {
                                                vec3 _13766 = abs(_13760);
                                                float _13767 = _13766.x;
                                                float _13768 = _13766.y;
                                                float _13771 = max(_13767, max(_13768, _13766.z));
                                                vec3 _13773 = _13760 / vec3(_13771);
                                                vec3 _13788 = (((min(floor(((_13773 * 0.5) + vec3(0.5)) * _13601), vec3(_13601 - 1.0)) + vec3(0.5)) / vec3(_13601)) * 2.0) - vec3(1.0);
                                                if (_13767 >= _13771)
                                                {
                                                    _13762 = vec3(_13773.x, _13788.yz);
                                                    break;
                                                }
                                                if (_13768 >= _13771)
                                                {
                                                    _13762 = vec3(_13788.x, _13773.y, _13788.z);
                                                    break;
                                                }
                                                _13762 = vec3(_13788.xy, _13773.z);
                                                break;
                                            } while(false);
                                            float _13754 = length(_13526) - textureLod(tex10, _13762, 0.0).w;
                                            if (_13754 >= 0.0)
                                            {
                                                _13457 = _13524;
                                                _13458 = _13754;
                                            }
                                            else
                                            {
                                                _13456 = _13524;
                                            }
                                            _13459++;
                                            continue;
                                        }
                                        vec3 _13540 = _13465 + (_11918 * _13457);
                                        if (_13458 <= ((0.5 + ((length(_13540) * 12.0) / _13601)) + (_13457 - _13456)))
                                        {
                                            vec3 _13555 = _13465 + (_11918 * _13456);
                                            float _13817 = length(_13555) - textureLod(tex10, vec3(_13555.xzy), 0.0).w;
                                            float _13832 = length(_13540) - textureLod(tex10, vec3(_13540.xzy), 0.0).w;
                                            if (_13832 > _13817)
                                            {
                                                _13460 = max(_13456 + ((_13457 - _13456) * clamp((-_13817) / (_13832 - _13817), -1.0, 2.0)), 0.5 * _13457);
                                            }
                                            else
                                            {
                                                _13460 = _13457;
                                            }
                                            _13276 = _13465 + (_11918 * _13460);
                                            _13450 = true;
                                            _13451 = true;
                                            _13484_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13452 = _13496;
                                    _13453 = _13690;
                                    break;
                                } while(false);
                                if (_13484_ladder_break)
                                {
                                    break;
                                }
                                _13454++;
                                continue;
                            }
                            if (_13450)
                            {
                                break;
                            }
                            _13450 = true;
                            _13451 = false;
                            break;
                        } while(false);
                        if (_13451)
                        {
                            vec3 _13306 = normalize(_13276);
                            _19519 = _13306;
                            _19506 = _13306;
                            _19507 = _19520;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19520 = true;
                            vec3 _13840;
                            do
                            {
                                vec3 _13844 = _12174 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13845 = dot(_13844, _11918);
                                float _13848 = dot(_13844, _13844) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13848 >= 0.0)
                                {
                                    _13840 = _11918;
                                    break;
                                }
                                _13840 = normalize(_13844 + (_11918 * ((-_13845) + sqrt(max((_13845 * _13845) - _13848, 0.0)))));
                                break;
                            } while(false);
                            _19519 = _13840;
                        }
                        _19506 = _19519;
                        _19507 = _19520;
                        break;
                    } while(false);
                    vec3 _13868 = vec3(_19506.xzy);
                    float _13883 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13885;
                    do
                    {
                        if (_19507)
                        {
                            _13885 = textureLod(tex14, _13868, _13883);
                            break;
                        }
                        _13885 = textureLod(tex10, _13868, _13883);
                        break;
                    } while(false);
                    vec3 _11919;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13905 = vec2(max(_12482, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19479 = _11918;
                        vec3 _19480 = _11951;
                        vec2 _19483 = _13905 * _13905;
                        vec3 _13912 = _11951 - (_11918 * dot(_11951, _11918));
                        float _13913 = length(_13912);
                        vec3 _13900;
                        if (_13913 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11918.z) < 0.89999997615814208984375)
                            {
                                _13900 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13900 = vec3(1.0, 0.0, 0.0);
                            }
                            _13900 = normalize(cross(cross(_11918, _13900), _11918));
                        }
                        else
                        {
                            _13900 = _13912 / vec3(_13913);
                        }
                        vec3 _13934 = cross(_11918, _13900);
                        int _11920 = 0;
                        _11919 = _13885.xyz;
                        vec3 _13944;
                        bool _13945;
                        vec3 _13946;
                        for (;;)
                        {
                            if (!(_11920 < 32))
                            {
                                break;
                            }
                            if (_11920 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13951 = SceneWater_1.gWaterLights.data[_11920].xyz - _12174;
                                float _13952 = length(_13951);
                                if (_13952 < 0.00999999977648258209228515625)
                                {
                                    _13944 = vec3(0.0);
                                    break;
                                }
                                vec3 _13957 = _13951 / vec3(_13952);
                                float _13959 = dot(_13957, _19479);
                                float _13963 = clamp(dot(_13957, _19480) * 20.0, 0.0, 1.0);
                                if (_13959 < 0.001000000047497451305389404296875)
                                {
                                    _13945 = true;
                                }
                                else
                                {
                                    _13945 = _13963 <= 0.0;
                                }
                                if (_13945)
                                {
                                    _13944 = vec3(0.0);
                                    break;
                                }
                                float _13975 = atan(SceneWater_1.gWaterLights.data[_11920].w / max(_13952, 5.0));
                                float _13976 = _13975 * _13975;
                                vec2 _13979 = _19483 + vec2(_13976);
                                vec2 _13986 = vec2(dot(_13957, _13934), dot(_13957, _13900)) / vec2(_13959);
                                float _13987 = _13986.x;
                                float _13989 = _13979.x;
                                float _13992 = _13986.y;
                                float _13994 = _13979.y;
                                float _13996 = (1.0 + ((_13987 * _13987) / _13989)) + ((_13992 * _13992) / _13994);
                                vec3 _14007 = SceneWater_1.gWaterLightColors.data[_11920].xyz * ((_13976 * _13963) / (((((sqrt(_13989 * _13994) * _13996) * _13996) * _13959) * _13959) * _13959));
                                if (max(_14007.x, max(_14007.y, _14007.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13944 = vec3(0.0);
                                    break;
                                }
                                vec3 _14016 = SceneWater_1.gWaterLights.data[_11920].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14017 = length(_14016);
                                if (_14017 > 0.00999999977648258209228515625)
                                {
                                    _13946 = _14007 * clamp(((textureLod(tex10, vec3((_14016 / vec3(_14017)).xzy), 0.0).w - _14017) / max(SceneWater_1.gWaterLightColors.data[_11920].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13946 = _14007;
                                }
                                _13944 = _13946;
                                break;
                            } while(false);
                            _11920++;
                            _11919 += _13944;
                            continue;
                        }
                    }
                    else
                    {
                        _11919 = _13885.xyz;
                    }
                    vec4 _14064;
                    do
                    {
                        if (_19543 <= 0.0)
                        {
                            _14064 = vec4(0.0);
                            break;
                        }
                        float _14081 = ((_12482 * SceneWater_1.gWaterSsr.fade.y) * _19542) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19541, 0.0500000007450580596923828125)));
                        vec3 _14065;
                        if (false)
                        {
                            float _14097 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14106 = clamp(log2(max(max(_14081, _14081 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14066 = 0;
                            _14065 = vec3(0.0);
                            vec3 _14363;
                            float _14518;
                            float _14535;
                            float _14552;
                            for (;;)
                            {
                                if (!(_14066 < 4))
                                {
                                    break;
                                }
                                vec2 _14127 = vec2(_19540.x, clamp(_19540.y + ((((float(_14066) + _12588) * 0.5) - 1.0) * _14081), SceneWater_1.gWaterSsr.viewport.y, _14097));
                                _14362 = false;
                                do
                                {
                                    float _14376 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19541, 0.0500000007450580596923828125)));
                                    vec2 _14379 = _14127 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14364 = 0;
                                    float _14365 = _14106;
                                    float _14366 = 1.0;
                                    vec3 _14367 = vec3(0.0);
                                    vec2 _14381 = _14127 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14364 < 8))
                                        {
                                            break;
                                        }
                                        if (_14365 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14395 = _14365;
                                        vec4 _14396 = textureLod(tex11, _14379, _14395);
                                        float _14523 = (0.25 + (0.0500000007450580596923828125 * _19541)) + (exp2(_14395) * _14376);
                                        float _14525 = abs(_14396.w - _19541);
                                        if (_14525 < (2.0 * _14523))
                                        {
                                            _14518 = clamp(2.0 - (_14525 / _14523), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14518 = 0.0;
                                        }
                                        float _14403 = _14366;
                                        float _14404 = _14518 * _14403;
                                        vec3 _14408 = _14367 + (_14396.xyz * _14404);
                                        float _14410 = _14403 - _14404;
                                        if (_14410 <= 0.001000000047497451305389404296875)
                                        {
                                            _14362 = true;
                                            _14363 = _14408;
                                            break;
                                        }
                                        _14364++;
                                        _14365 -= 1.0;
                                        _14366 = _14410;
                                        _14367 = _14408;
                                        continue;
                                    }
                                    if (_14362)
                                    {
                                        break;
                                    }
                                    vec4 _14425 = textureLod(tex11, _14379, 0.0);
                                    vec4 _14368 = _14425;
                                    float _14540 = (0.25 + (0.0500000007450580596923828125 * _19541)) + _14376;
                                    float _14542 = abs(_14425.w - _19541);
                                    if (_14542 < (2.0 * _14540))
                                    {
                                        _14535 = clamp(2.0 - (_14542 / _14540), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14535 = 0.0;
                                    }
                                    if (_14535 < 1.0)
                                    {
                                        vec2 _14431 = floor(_14381);
                                        vec2 _14432 = _14381 - _14431;
                                        int _14369 = 0;
                                        vec3 _14371 = vec3(0.0);
                                        float _14370 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14369 < 4))
                                            {
                                                break;
                                            }
                                            int _14441 = _14369;
                                            vec2 _14447 = vec2(float(_14441 & 1), float(_14441 >> 1));
                                            vec2 _14450 = (_14431 + _14447) + vec2(0.5);
                                            vec4 _14458 = texelFetch(tex11, ivec2(int(_14450.x), int(_14450.y)), 0);
                                            vec2 _14462 = mix(vec2(1.0) - _14432, _14432, _14447);
                                            float _14557 = (0.25 + (0.0500000007450580596923828125 * _19541)) + _14376;
                                            float _14559 = abs(_14458.w - _19541);
                                            if (_14559 < (2.0 * _14557))
                                            {
                                                _14552 = clamp(2.0 - (_14559 / _14557), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14552 = 0.0;
                                            }
                                            float _14468 = (_14462.x * _14462.y) * _14552;
                                            _14369++;
                                            _14371 += (_14458.xyz * _14468);
                                            _14370 += _14468;
                                            continue;
                                        }
                                        if (_14370 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14488 = _14368;
                                            vec3 _14491 = mix(_14371 / vec3(_14370), _14488.xyz, vec3(_14535));
                                            vec4 _20429 = _14488;
                                            _20429.x = _14491.x;
                                            _20429.y = _14491.y;
                                            _20429.z = _14491.z;
                                            _14368 = _20429;
                                        }
                                    }
                                    _14362 = true;
                                    _14363 = _14367 + (_14368.xyz * _14366);
                                    break;
                                } while(false);
                                _14066++;
                                _14065 += _14363;
                                continue;
                            }
                            _14065 *= vec3(0.25);
                        }
                        else
                        {
                            _14155 = false;
                            vec3 _14156;
                            do
                            {
                                float _14169 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19541, 0.0500000007450580596923828125)));
                                vec2 _14172 = _19540 / SceneWater_1.gWaterSsr.target.xy;
                                int _14157 = 0;
                                float _14158 = clamp(log2(max(_14081, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14159 = 1.0;
                                vec3 _14160 = vec3(0.0);
                                vec2 _14174 = _19540 - vec2(0.5);
                                float _14311;
                                for (;;)
                                {
                                    if (!(_14157 < 8))
                                    {
                                        break;
                                    }
                                    if (_14158 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14188 = _14158;
                                    vec4 _14189 = textureLod(tex11, _14172, _14188);
                                    float _14316 = (0.25 + (0.0500000007450580596923828125 * _19541)) + (exp2(_14188) * _14169);
                                    float _14318 = abs(_14189.w - _19541);
                                    if (_14318 < (2.0 * _14316))
                                    {
                                        _14311 = clamp(2.0 - (_14318 / _14316), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14311 = 0.0;
                                    }
                                    float _14196 = _14159;
                                    float _14197 = _14311 * _14196;
                                    vec3 _14201 = _14160 + (_14189.xyz * _14197);
                                    float _14203 = _14196 - _14197;
                                    if (_14203 <= 0.001000000047497451305389404296875)
                                    {
                                        _14155 = true;
                                        _14156 = _14201;
                                        break;
                                    }
                                    _14157++;
                                    _14158 -= 1.0;
                                    _14159 = _14203;
                                    _14160 = _14201;
                                    continue;
                                }
                                if (_14155)
                                {
                                    break;
                                }
                                vec4 _14218 = textureLod(tex11, _14172, 0.0);
                                vec4 _14161 = _14218;
                                float _14333 = (0.25 + (0.0500000007450580596923828125 * _19541)) + _14169;
                                float _14335 = abs(_14218.w - _19541);
                                float _14328;
                                if (_14335 < (2.0 * _14333))
                                {
                                    _14328 = clamp(2.0 - (_14335 / _14333), 0.0, 1.0);
                                }
                                else
                                {
                                    _14328 = 0.0;
                                }
                                if (_14328 < 1.0)
                                {
                                    vec2 _14224 = floor(_14174);
                                    vec2 _14225 = _14174 - _14224;
                                    int _14162 = 0;
                                    vec3 _14164 = vec3(0.0);
                                    float _14163 = 0.0;
                                    float _14345;
                                    for (;;)
                                    {
                                        if (!(_14162 < 4))
                                        {
                                            break;
                                        }
                                        int _14234 = _14162;
                                        vec2 _14240 = vec2(float(_14234 & 1), float(_14234 >> 1));
                                        vec2 _14243 = (_14224 + _14240) + vec2(0.5);
                                        vec4 _14251 = texelFetch(tex11, ivec2(int(_14243.x), int(_14243.y)), 0);
                                        vec2 _14255 = mix(vec2(1.0) - _14225, _14225, _14240);
                                        float _14350 = (0.25 + (0.0500000007450580596923828125 * _19541)) + _14169;
                                        float _14352 = abs(_14251.w - _19541);
                                        if (_14352 < (2.0 * _14350))
                                        {
                                            _14345 = clamp(2.0 - (_14352 / _14350), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14345 = 0.0;
                                        }
                                        float _14261 = (_14255.x * _14255.y) * _14345;
                                        _14162++;
                                        _14164 += (_14251.xyz * _14261);
                                        _14163 += _14261;
                                        continue;
                                    }
                                    if (_14163 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14281 = _14161;
                                        vec3 _14284 = mix(_14164 / vec3(_14163), _14281.xyz, vec3(_14328));
                                        vec4 _20423 = _14281;
                                        _20423.x = _14284.x;
                                        _20423.y = _14284.y;
                                        _20423.z = _14284.z;
                                        _14161 = _20423;
                                    }
                                }
                                _14155 = true;
                                _14156 = _14160 + (_14161.xyz * _14159);
                                break;
                            } while(false);
                            _14065 = _14156;
                        }
                        _14064 = vec4(_14065, _19543);
                        break;
                    } while(false);
                    vec3 _14588;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14588 = _14064.xyz * _14064.w;
                            break;
                        }
                        _14588 = mix(_11919, _14064.xyz, vec3(_14064.w));
                        break;
                    } while(false);
                    float _12082 = 1.0 - clamp(dot(_11972, _11943), 0.0, 1.0);
                    float _12083 = _12082 * _12082;
                    float _11921;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11921 = 1.0;
                    }
                    else
                    {
                        _11921 = _5460.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12083) * _12083) * _12082), SceneWater_1.gWaterParams.y);
                    }
                    _5461 = max(_14588 - vec3(1.0), vec3(0.0)) * _11921;
                    vec3 _14644 = clamp(_14588, vec3(0.0), vec3(1.0));
                    vec3 _14612 = _14644 * 12.9200000762939453125;
                    vec3 _14616 = (pow(_14644, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14606;
                    if (_14644.x <= 0.003130800090730190277099609375)
                    {
                        _14606 = _14612.x;
                    }
                    else
                    {
                        _14606 = _14616.x;
                    }
                    float _14607;
                    if (_14644.y <= 0.003130800090730190277099609375)
                    {
                        _14607 = _14612.y;
                    }
                    else
                    {
                        _14607 = _14616.y;
                    }
                    float _14608;
                    if (_14644.z <= 0.003130800090730190277099609375)
                    {
                        _14608 = _14612.z;
                    }
                    else
                    {
                        _14608 = _14616.z;
                    }
                    _5460 = vec4(vec3(_14606, _14607, _14608), _11921);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5452 = _203;
    }
    else
    {
        _5452 = vDiffuse;
    }
    vec4 _14645;
    if (STAGES > 0)
    {
        int _14685 = S0_COLOR_ARG1 & 15;
        vec4 _14682;
        if (_14685 == 0)
        {
            _14682 = _5452;
        }
        else
        {
            if (_14685 == 2)
            {
                _14682 = _5961;
            }
            else
            {
                if (_14685 == 3)
                {
                    _14682 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14682 = _5452;
                }
            }
        }
        int _14702 = S0_COLOR_ARG2 & 15;
        vec4 _14699;
        if (_14702 == 0)
        {
            _14699 = _5452;
        }
        else
        {
            if (_14702 == 2)
            {
                _14699 = _5961;
            }
            else
            {
                if (_14702 == 3)
                {
                    _14699 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14699 = _5452;
                }
            }
        }
        vec4 _14716;
        if (S0_COLOR_OP == 2)
        {
            _14716 = _14682;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14716 = _14699;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14716 = _14682 * _14699;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14716 = (_14682 * _14699) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14716 = _14682 + _14699;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14716 = mix(_14699, _14682, vec4(_5961.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14716 = mix(_14699, _14682, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14716 = mix(_14699, _14682, vec4(_5452.w));
                                    }
                                    else
                                    {
                                        _14716 = _5452;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14768 = S0_ALPHA_ARG1 & 15;
        vec4 _14765;
        if (_14768 == 0)
        {
            _14765 = _5452;
        }
        else
        {
            if (_14768 == 2)
            {
                _14765 = _5961;
            }
            else
            {
                if (_14768 == 3)
                {
                    _14765 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14765 = _5452;
                }
            }
        }
        int _14785 = S0_ALPHA_ARG2 & 15;
        vec4 _14782;
        if (_14785 == 0)
        {
            _14782 = _5452;
        }
        else
        {
            if (_14785 == 2)
            {
                _14782 = _5961;
            }
            else
            {
                if (_14785 == 3)
                {
                    _14782 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14782 = _5452;
                }
            }
        }
        vec4 _14799;
        if (S0_ALPHA_OP == 2)
        {
            _14799 = _14765;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14799 = _14782;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14799 = _14765 * _14782;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14799 = (_14765 * _14782) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14799 = _14765 + _14782;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14799 = mix(_14782, _14765, vec4(_5961.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14799 = mix(_14782, _14765, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14799 = mix(_14782, _14765, vec4(_5452.w));
                                    }
                                    else
                                    {
                                        _14799 = _5452;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14645 = vec4(_14716.xyz, _14799.w);
    }
    else
    {
        _14645 = _5452;
    }
    if (STAGES > 1)
    {
        int _14862 = S1_COLOR_ARG1 & 15;
        vec4 _14859;
        if (_14862 == 0)
        {
            _14859 = _5452;
        }
        else
        {
            if (_14862 == 2)
            {
                _14859 = _5458;
            }
            else
            {
                if (_14862 == 3)
                {
                    _14859 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14859 = _14645;
                }
            }
        }
        int _14879 = S1_COLOR_ARG2 & 15;
        vec4 _14876;
        if (_14879 == 0)
        {
            _14876 = _5452;
        }
        else
        {
            if (_14879 == 2)
            {
                _14876 = _5458;
            }
            else
            {
                if (_14879 == 3)
                {
                    _14876 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14876 = _14645;
                }
            }
        }
        vec4 _14893;
        if (S1_COLOR_OP == 2)
        {
            _14893 = _14859;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14893 = _14876;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14893 = _14859 * _14876;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14893 = (_14859 * _14876) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14893 = _14859 + _14876;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14893 = mix(_14876, _14859, vec4(_5458.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14893 = mix(_14876, _14859, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14893 = mix(_14876, _14859, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _14893 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14945 = S1_ALPHA_ARG1 & 15;
        vec4 _14942;
        if (_14945 == 0)
        {
            _14942 = _5452;
        }
        else
        {
            if (_14945 == 2)
            {
                _14942 = _5458;
            }
            else
            {
                if (_14945 == 3)
                {
                    _14942 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14942 = _14645;
                }
            }
        }
        int _14962 = S1_ALPHA_ARG2 & 15;
        vec4 _14959;
        if (_14962 == 0)
        {
            _14959 = _5452;
        }
        else
        {
            if (_14962 == 2)
            {
                _14959 = _5458;
            }
            else
            {
                if (_14962 == 3)
                {
                    _14959 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14959 = _14645;
                }
            }
        }
        vec4 _14976;
        if (S1_ALPHA_OP == 2)
        {
            _14976 = _14942;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _14976 = _14959;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _14976 = _14942 * _14959;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _14976 = (_14942 * _14959) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _14976 = _14942 + _14959;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _14976 = mix(_14959, _14942, vec4(_5458.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _14976 = mix(_14959, _14942, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _14976 = mix(_14959, _14942, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _14976 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14645 = vec4(_14893.xyz, _14976.w);
    }
    if (STAGES > 2)
    {
        int _15039 = S2_COLOR_ARG1 & 15;
        vec4 _15036;
        if (_15039 == 0)
        {
            _15036 = _5452;
        }
        else
        {
            if (_15039 == 2)
            {
                _15036 = _5459;
            }
            else
            {
                if (_15039 == 3)
                {
                    _15036 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15036 = _14645;
                }
            }
        }
        int _15056 = S2_COLOR_ARG2 & 15;
        vec4 _15053;
        if (_15056 == 0)
        {
            _15053 = _5452;
        }
        else
        {
            if (_15056 == 2)
            {
                _15053 = _5459;
            }
            else
            {
                if (_15056 == 3)
                {
                    _15053 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15053 = _14645;
                }
            }
        }
        vec4 _15070;
        if (S2_COLOR_OP == 2)
        {
            _15070 = _15036;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15070 = _15053;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15070 = _15036 * _15053;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15070 = (_15036 * _15053) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15070 = _15036 + _15053;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15070 = mix(_15053, _15036, vec4(_5459.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15070 = mix(_15053, _15036, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15070 = mix(_15053, _15036, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _15070 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15122 = S2_ALPHA_ARG1 & 15;
        vec4 _15119;
        if (_15122 == 0)
        {
            _15119 = _5452;
        }
        else
        {
            if (_15122 == 2)
            {
                _15119 = _5459;
            }
            else
            {
                if (_15122 == 3)
                {
                    _15119 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15119 = _14645;
                }
            }
        }
        int _15139 = S2_ALPHA_ARG2 & 15;
        vec4 _15136;
        if (_15139 == 0)
        {
            _15136 = _5452;
        }
        else
        {
            if (_15139 == 2)
            {
                _15136 = _5459;
            }
            else
            {
                if (_15139 == 3)
                {
                    _15136 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15136 = _14645;
                }
            }
        }
        vec4 _15153;
        if (S2_ALPHA_OP == 2)
        {
            _15153 = _15119;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15153 = _15136;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15153 = _15119 * _15136;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15153 = (_15119 * _15136) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15153 = _15119 + _15136;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15153 = mix(_15136, _15119, vec4(_5459.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15153 = mix(_15136, _15119, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15153 = mix(_15136, _15119, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _15153 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14645 = vec4(_15070.xyz, _15153.w);
    }
    if (STAGES > 3)
    {
        int _15216 = S3_COLOR_ARG1 & 15;
        vec4 _15213;
        if (_15216 == 0)
        {
            _15213 = _5452;
        }
        else
        {
            if (_15216 == 2)
            {
                _15213 = _5460;
            }
            else
            {
                if (_15216 == 3)
                {
                    _15213 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15213 = _14645;
                }
            }
        }
        int _15233 = S3_COLOR_ARG2 & 15;
        vec4 _15230;
        if (_15233 == 0)
        {
            _15230 = _5452;
        }
        else
        {
            if (_15233 == 2)
            {
                _15230 = _5460;
            }
            else
            {
                if (_15233 == 3)
                {
                    _15230 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15230 = _14645;
                }
            }
        }
        vec4 _15247;
        if (S3_COLOR_OP == 2)
        {
            _15247 = _15213;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15247 = _15230;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15247 = _15213 * _15230;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15247 = (_15213 * _15230) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15247 = _15213 + _15230;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15247 = mix(_15230, _15213, vec4(_5460.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15247 = mix(_15230, _15213, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15247 = mix(_15230, _15213, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _15247 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15299 = S3_ALPHA_ARG1 & 15;
        vec4 _15296;
        if (_15299 == 0)
        {
            _15296 = _5452;
        }
        else
        {
            if (_15299 == 2)
            {
                _15296 = _5460;
            }
            else
            {
                if (_15299 == 3)
                {
                    _15296 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15296 = _14645;
                }
            }
        }
        int _15316 = S3_ALPHA_ARG2 & 15;
        vec4 _15313;
        if (_15316 == 0)
        {
            _15313 = _5452;
        }
        else
        {
            if (_15316 == 2)
            {
                _15313 = _5460;
            }
            else
            {
                if (_15316 == 3)
                {
                    _15313 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15313 = _14645;
                }
            }
        }
        vec4 _15330;
        if (S3_ALPHA_OP == 2)
        {
            _15330 = _15296;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15330 = _15313;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15330 = _15296 * _15313;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15330 = (_15296 * _15313) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15330 = _15296 + _15313;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15330 = mix(_15313, _15296, vec4(_5460.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15330 = mix(_15313, _15296, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15330 = mix(_15313, _15296, vec4(_14645.w));
                                    }
                                    else
                                    {
                                        _15330 = _14645;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14645 = vec4(_15247.xyz, _15330.w);
    }
    vec4 _20216 = _14645;
    vec4 _20217 = _14645;
    vec4 _20218 = _14645;
    vec3 _20219 = _5461;
    if (lit)
    {
        vec4 _5650 = vec4(0.0, 0.0, 0.0, _5404);
        vec4 _15379;
        if (STAGES > 0)
        {
            int _15419 = S0_COLOR_ARG1 & 15;
            vec4 _15416;
            if (_15419 == 0)
            {
                _15416 = _5650;
            }
            else
            {
                if (_15419 == 2)
                {
                    _15416 = _5961;
                }
                else
                {
                    if (_15419 == 3)
                    {
                        _15416 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15416 = _5650;
                    }
                }
            }
            int _15436 = S0_COLOR_ARG2 & 15;
            vec4 _15433;
            if (_15436 == 0)
            {
                _15433 = _5650;
            }
            else
            {
                if (_15436 == 2)
                {
                    _15433 = _5961;
                }
                else
                {
                    if (_15436 == 3)
                    {
                        _15433 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15433 = _5650;
                    }
                }
            }
            vec4 _15450;
            if (S0_COLOR_OP == 2)
            {
                _15450 = _15416;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15450 = _15433;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15450 = _15416 * _15433;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15450 = (_15416 * _15433) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15450 = _15416 + _15433;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15450 = mix(_15433, _15416, vec4(_5961.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15450 = mix(_15433, _15416, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15450 = mix(_15433, _15416, vec4(_5404));
                                        }
                                        else
                                        {
                                            _15450 = _5650;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15502 = S0_ALPHA_ARG1 & 15;
            vec4 _15499;
            if (_15502 == 0)
            {
                _15499 = _5650;
            }
            else
            {
                if (_15502 == 2)
                {
                    _15499 = _5961;
                }
                else
                {
                    if (_15502 == 3)
                    {
                        _15499 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15499 = _5650;
                    }
                }
            }
            int _15519 = S0_ALPHA_ARG2 & 15;
            vec4 _15516;
            if (_15519 == 0)
            {
                _15516 = _5650;
            }
            else
            {
                if (_15519 == 2)
                {
                    _15516 = _5961;
                }
                else
                {
                    if (_15519 == 3)
                    {
                        _15516 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15516 = _5650;
                    }
                }
            }
            vec4 _15533;
            if (S0_ALPHA_OP == 2)
            {
                _15533 = _15499;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15533 = _15516;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15533 = _15499 * _15516;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15533 = (_15499 * _15516) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15533 = _15499 + _15516;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15533 = mix(_15516, _15499, vec4(_5961.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15533 = mix(_15516, _15499, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15533 = mix(_15516, _15499, vec4(_5404));
                                        }
                                        else
                                        {
                                            _15533 = _5650;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15379 = vec4(_15450.xyz, _15533.w);
        }
        else
        {
            _15379 = _5650;
        }
        if (STAGES > 1)
        {
            int _15596 = S1_COLOR_ARG1 & 15;
            vec4 _15593;
            if (_15596 == 0)
            {
                _15593 = _5650;
            }
            else
            {
                if (_15596 == 2)
                {
                    _15593 = _5458;
                }
                else
                {
                    if (_15596 == 3)
                    {
                        _15593 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15593 = _15379;
                    }
                }
            }
            int _15613 = S1_COLOR_ARG2 & 15;
            vec4 _15610;
            if (_15613 == 0)
            {
                _15610 = _5650;
            }
            else
            {
                if (_15613 == 2)
                {
                    _15610 = _5458;
                }
                else
                {
                    if (_15613 == 3)
                    {
                        _15610 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15610 = _15379;
                    }
                }
            }
            vec4 _15627;
            if (S1_COLOR_OP == 2)
            {
                _15627 = _15593;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15627 = _15610;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15627 = _15593 * _15610;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15627 = (_15593 * _15610) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15627 = _15593 + _15610;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15627 = mix(_15610, _15593, vec4(_5458.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15627 = mix(_15610, _15593, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15627 = mix(_15610, _15593, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _15627 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15679 = S1_ALPHA_ARG1 & 15;
            vec4 _15676;
            if (_15679 == 0)
            {
                _15676 = _5650;
            }
            else
            {
                if (_15679 == 2)
                {
                    _15676 = _5458;
                }
                else
                {
                    if (_15679 == 3)
                    {
                        _15676 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15676 = _15379;
                    }
                }
            }
            int _15696 = S1_ALPHA_ARG2 & 15;
            vec4 _15693;
            if (_15696 == 0)
            {
                _15693 = _5650;
            }
            else
            {
                if (_15696 == 2)
                {
                    _15693 = _5458;
                }
                else
                {
                    if (_15696 == 3)
                    {
                        _15693 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15693 = _15379;
                    }
                }
            }
            vec4 _15710;
            if (S1_ALPHA_OP == 2)
            {
                _15710 = _15676;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15710 = _15693;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15710 = _15676 * _15693;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15710 = (_15676 * _15693) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15710 = _15676 + _15693;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15710 = mix(_15693, _15676, vec4(_5458.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15710 = mix(_15693, _15676, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15710 = mix(_15693, _15676, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _15710 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15379 = vec4(_15627.xyz, _15710.w);
        }
        if (STAGES > 2)
        {
            int _15773 = S2_COLOR_ARG1 & 15;
            vec4 _15770;
            if (_15773 == 0)
            {
                _15770 = _5650;
            }
            else
            {
                if (_15773 == 2)
                {
                    _15770 = _5459;
                }
                else
                {
                    if (_15773 == 3)
                    {
                        _15770 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15770 = _15379;
                    }
                }
            }
            int _15790 = S2_COLOR_ARG2 & 15;
            vec4 _15787;
            if (_15790 == 0)
            {
                _15787 = _5650;
            }
            else
            {
                if (_15790 == 2)
                {
                    _15787 = _5459;
                }
                else
                {
                    if (_15790 == 3)
                    {
                        _15787 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15787 = _15379;
                    }
                }
            }
            vec4 _15804;
            if (S2_COLOR_OP == 2)
            {
                _15804 = _15770;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15804 = _15787;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15804 = _15770 * _15787;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15804 = (_15770 * _15787) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15804 = _15770 + _15787;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15804 = mix(_15787, _15770, vec4(_5459.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15804 = mix(_15787, _15770, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15804 = mix(_15787, _15770, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _15804 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15856 = S2_ALPHA_ARG1 & 15;
            vec4 _15853;
            if (_15856 == 0)
            {
                _15853 = _5650;
            }
            else
            {
                if (_15856 == 2)
                {
                    _15853 = _5459;
                }
                else
                {
                    if (_15856 == 3)
                    {
                        _15853 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15853 = _15379;
                    }
                }
            }
            int _15873 = S2_ALPHA_ARG2 & 15;
            vec4 _15870;
            if (_15873 == 0)
            {
                _15870 = _5650;
            }
            else
            {
                if (_15873 == 2)
                {
                    _15870 = _5459;
                }
                else
                {
                    if (_15873 == 3)
                    {
                        _15870 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15870 = _15379;
                    }
                }
            }
            vec4 _15887;
            if (S2_ALPHA_OP == 2)
            {
                _15887 = _15853;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15887 = _15870;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15887 = _15853 * _15870;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15887 = (_15853 * _15870) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15887 = _15853 + _15870;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15887 = mix(_15870, _15853, vec4(_5459.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15887 = mix(_15870, _15853, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15887 = mix(_15870, _15853, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _15887 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15379 = vec4(_15804.xyz, _15887.w);
        }
        if (STAGES > 3)
        {
            int _15950 = S3_COLOR_ARG1 & 15;
            vec4 _15947;
            if (_15950 == 0)
            {
                _15947 = _5650;
            }
            else
            {
                if (_15950 == 2)
                {
                    _15947 = _5460;
                }
                else
                {
                    if (_15950 == 3)
                    {
                        _15947 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15947 = _15379;
                    }
                }
            }
            int _15967 = S3_COLOR_ARG2 & 15;
            vec4 _15964;
            if (_15967 == 0)
            {
                _15964 = _5650;
            }
            else
            {
                if (_15967 == 2)
                {
                    _15964 = _5460;
                }
                else
                {
                    if (_15967 == 3)
                    {
                        _15964 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15964 = _15379;
                    }
                }
            }
            vec4 _15981;
            if (S3_COLOR_OP == 2)
            {
                _15981 = _15947;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15981 = _15964;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15981 = _15947 * _15964;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15981 = (_15947 * _15964) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15981 = _15947 + _15964;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15981 = mix(_15964, _15947, vec4(_5460.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15981 = mix(_15964, _15947, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15981 = mix(_15964, _15947, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _15981 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16033 = S3_ALPHA_ARG1 & 15;
            vec4 _16030;
            if (_16033 == 0)
            {
                _16030 = _5650;
            }
            else
            {
                if (_16033 == 2)
                {
                    _16030 = _5460;
                }
                else
                {
                    if (_16033 == 3)
                    {
                        _16030 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16030 = _15379;
                    }
                }
            }
            int _16050 = S3_ALPHA_ARG2 & 15;
            vec4 _16047;
            if (_16050 == 0)
            {
                _16047 = _5650;
            }
            else
            {
                if (_16050 == 2)
                {
                    _16047 = _5460;
                }
                else
                {
                    if (_16050 == 3)
                    {
                        _16047 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16047 = _15379;
                    }
                }
            }
            vec4 _16064;
            if (S3_ALPHA_OP == 2)
            {
                _16064 = _16030;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16064 = _16047;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16064 = _16030 * _16047;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16064 = (_16030 * _16047) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16064 = _16030 + _16047;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16064 = mix(_16047, _16030, vec4(_5460.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16064 = mix(_16047, _16030, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16064 = mix(_16047, _16030, vec4(_15379.w));
                                        }
                                        else
                                        {
                                            _16064 = _15379;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15379 = vec4(_15981.xyz, _16064.w);
        }
        _20217 = _15379;
        vec4 _16114;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16114 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5404);
                break;
            }
            _16114 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5404);
            break;
        } while(false);
        vec4 _16158;
        if (STAGES > 0)
        {
            int _16198 = S0_COLOR_ARG1 & 15;
            vec4 _16195;
            if (_16198 == 0)
            {
                _16195 = _16114;
            }
            else
            {
                if (_16198 == 2)
                {
                    _16195 = _5961;
                }
                else
                {
                    if (_16198 == 3)
                    {
                        _16195 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16195 = _16114;
                    }
                }
            }
            int _16215 = S0_COLOR_ARG2 & 15;
            vec4 _16212;
            if (_16215 == 0)
            {
                _16212 = _16114;
            }
            else
            {
                if (_16215 == 2)
                {
                    _16212 = _5961;
                }
                else
                {
                    if (_16215 == 3)
                    {
                        _16212 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16212 = _16114;
                    }
                }
            }
            vec4 _16229;
            if (S0_COLOR_OP == 2)
            {
                _16229 = _16195;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16229 = _16212;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16229 = _16195 * _16212;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16229 = (_16195 * _16212) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16229 = _16195 + _16212;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16229 = mix(_16212, _16195, vec4(_5961.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16229 = mix(_16212, _16195, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16229 = mix(_16212, _16195, vec4(_16114.w));
                                        }
                                        else
                                        {
                                            _16229 = _16114;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16281 = S0_ALPHA_ARG1 & 15;
            vec4 _16278;
            if (_16281 == 0)
            {
                _16278 = _16114;
            }
            else
            {
                if (_16281 == 2)
                {
                    _16278 = _5961;
                }
                else
                {
                    if (_16281 == 3)
                    {
                        _16278 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16278 = _16114;
                    }
                }
            }
            int _16298 = S0_ALPHA_ARG2 & 15;
            vec4 _16295;
            if (_16298 == 0)
            {
                _16295 = _16114;
            }
            else
            {
                if (_16298 == 2)
                {
                    _16295 = _5961;
                }
                else
                {
                    if (_16298 == 3)
                    {
                        _16295 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16295 = _16114;
                    }
                }
            }
            vec4 _16312;
            if (S0_ALPHA_OP == 2)
            {
                _16312 = _16278;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16312 = _16295;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16312 = _16278 * _16295;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16312 = (_16278 * _16295) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16312 = _16278 + _16295;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16312 = mix(_16295, _16278, vec4(_5961.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16312 = mix(_16295, _16278, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16312 = mix(_16295, _16278, vec4(_16114.w));
                                        }
                                        else
                                        {
                                            _16312 = _16114;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16158 = vec4(_16229.xyz, _16312.w);
        }
        else
        {
            _16158 = _16114;
        }
        if (STAGES > 1)
        {
            int _16375 = S1_COLOR_ARG1 & 15;
            vec4 _16372;
            if (_16375 == 0)
            {
                _16372 = _16114;
            }
            else
            {
                if (_16375 == 2)
                {
                    _16372 = _5458;
                }
                else
                {
                    if (_16375 == 3)
                    {
                        _16372 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16372 = _16158;
                    }
                }
            }
            int _16392 = S1_COLOR_ARG2 & 15;
            vec4 _16389;
            if (_16392 == 0)
            {
                _16389 = _16114;
            }
            else
            {
                if (_16392 == 2)
                {
                    _16389 = _5458;
                }
                else
                {
                    if (_16392 == 3)
                    {
                        _16389 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16389 = _16158;
                    }
                }
            }
            vec4 _16406;
            if (S1_COLOR_OP == 2)
            {
                _16406 = _16372;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16406 = _16389;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16406 = _16372 * _16389;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16406 = (_16372 * _16389) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16406 = _16372 + _16389;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16406 = mix(_16389, _16372, vec4(_5458.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16406 = mix(_16389, _16372, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16406 = mix(_16389, _16372, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16406 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16458 = S1_ALPHA_ARG1 & 15;
            vec4 _16455;
            if (_16458 == 0)
            {
                _16455 = _16114;
            }
            else
            {
                if (_16458 == 2)
                {
                    _16455 = _5458;
                }
                else
                {
                    if (_16458 == 3)
                    {
                        _16455 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16455 = _16158;
                    }
                }
            }
            int _16475 = S1_ALPHA_ARG2 & 15;
            vec4 _16472;
            if (_16475 == 0)
            {
                _16472 = _16114;
            }
            else
            {
                if (_16475 == 2)
                {
                    _16472 = _5458;
                }
                else
                {
                    if (_16475 == 3)
                    {
                        _16472 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16472 = _16158;
                    }
                }
            }
            vec4 _16489;
            if (S1_ALPHA_OP == 2)
            {
                _16489 = _16455;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16489 = _16472;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16489 = _16455 * _16472;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16489 = (_16455 * _16472) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16489 = _16455 + _16472;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16489 = mix(_16472, _16455, vec4(_5458.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16489 = mix(_16472, _16455, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16489 = mix(_16472, _16455, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16489 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16158 = vec4(_16406.xyz, _16489.w);
        }
        if (STAGES > 2)
        {
            int _16552 = S2_COLOR_ARG1 & 15;
            vec4 _16549;
            if (_16552 == 0)
            {
                _16549 = _16114;
            }
            else
            {
                if (_16552 == 2)
                {
                    _16549 = _5459;
                }
                else
                {
                    if (_16552 == 3)
                    {
                        _16549 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16549 = _16158;
                    }
                }
            }
            int _16569 = S2_COLOR_ARG2 & 15;
            vec4 _16566;
            if (_16569 == 0)
            {
                _16566 = _16114;
            }
            else
            {
                if (_16569 == 2)
                {
                    _16566 = _5459;
                }
                else
                {
                    if (_16569 == 3)
                    {
                        _16566 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16566 = _16158;
                    }
                }
            }
            vec4 _16583;
            if (S2_COLOR_OP == 2)
            {
                _16583 = _16549;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16583 = _16566;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16583 = _16549 * _16566;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16583 = (_16549 * _16566) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16583 = _16549 + _16566;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16583 = mix(_16566, _16549, vec4(_5459.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16583 = mix(_16566, _16549, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16583 = mix(_16566, _16549, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16583 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16635 = S2_ALPHA_ARG1 & 15;
            vec4 _16632;
            if (_16635 == 0)
            {
                _16632 = _16114;
            }
            else
            {
                if (_16635 == 2)
                {
                    _16632 = _5459;
                }
                else
                {
                    if (_16635 == 3)
                    {
                        _16632 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16632 = _16158;
                    }
                }
            }
            int _16652 = S2_ALPHA_ARG2 & 15;
            vec4 _16649;
            if (_16652 == 0)
            {
                _16649 = _16114;
            }
            else
            {
                if (_16652 == 2)
                {
                    _16649 = _5459;
                }
                else
                {
                    if (_16652 == 3)
                    {
                        _16649 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16649 = _16158;
                    }
                }
            }
            vec4 _16666;
            if (S2_ALPHA_OP == 2)
            {
                _16666 = _16632;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16666 = _16649;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16666 = _16632 * _16649;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16666 = (_16632 * _16649) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16666 = _16632 + _16649;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16666 = mix(_16649, _16632, vec4(_5459.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16666 = mix(_16649, _16632, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16666 = mix(_16649, _16632, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16666 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16158 = vec4(_16583.xyz, _16666.w);
        }
        if (STAGES > 3)
        {
            int _16729 = S3_COLOR_ARG1 & 15;
            vec4 _16726;
            if (_16729 == 0)
            {
                _16726 = _16114;
            }
            else
            {
                if (_16729 == 2)
                {
                    _16726 = _5460;
                }
                else
                {
                    if (_16729 == 3)
                    {
                        _16726 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16726 = _16158;
                    }
                }
            }
            int _16746 = S3_COLOR_ARG2 & 15;
            vec4 _16743;
            if (_16746 == 0)
            {
                _16743 = _16114;
            }
            else
            {
                if (_16746 == 2)
                {
                    _16743 = _5460;
                }
                else
                {
                    if (_16746 == 3)
                    {
                        _16743 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16743 = _16158;
                    }
                }
            }
            vec4 _16760;
            if (S3_COLOR_OP == 2)
            {
                _16760 = _16726;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16760 = _16743;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16760 = _16726 * _16743;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16760 = (_16726 * _16743) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16760 = _16726 + _16743;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16760 = mix(_16743, _16726, vec4(_5460.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16760 = mix(_16743, _16726, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16760 = mix(_16743, _16726, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16760 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16812 = S3_ALPHA_ARG1 & 15;
            vec4 _16809;
            if (_16812 == 0)
            {
                _16809 = _16114;
            }
            else
            {
                if (_16812 == 2)
                {
                    _16809 = _5460;
                }
                else
                {
                    if (_16812 == 3)
                    {
                        _16809 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16809 = _16158;
                    }
                }
            }
            int _16829 = S3_ALPHA_ARG2 & 15;
            vec4 _16826;
            if (_16829 == 0)
            {
                _16826 = _16114;
            }
            else
            {
                if (_16829 == 2)
                {
                    _16826 = _5460;
                }
                else
                {
                    if (_16829 == 3)
                    {
                        _16826 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16826 = _16158;
                    }
                }
            }
            vec4 _16843;
            if (S3_ALPHA_OP == 2)
            {
                _16843 = _16809;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16843 = _16826;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16843 = _16809 * _16826;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16843 = (_16809 * _16826) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16843 = _16809 + _16826;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16843 = mix(_16826, _16809, vec4(_5460.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16843 = mix(_16826, _16809, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16843 = mix(_16826, _16809, vec4(_16158.w));
                                        }
                                        else
                                        {
                                            _16843 = _16158;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16158 = vec4(_16760.xyz, _16843.w);
        }
        _20218 = _16158;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20216.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20225 = _20216;
    vec4 _20226 = _20217;
    vec4 _20227 = _20218;
    vec3 _20228 = _20219;
    vec4 _16893;
    do
    {
        float _17053;
        if (vView.w != 0.0)
        {
            _17053 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17053 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17078 = clamp(_20225.xyz, vec3(0.0), vec3(1.0));
            vec3 _16916 = _17078 * clamp(_20225.w, 0.0, 1.0);
            vec3 _17084 = abs(_16916);
            vec3 _17086 = _17084 * vec3(0.077399380505084991455078125);
            vec3 _17091 = pow((_17084 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17079;
            if (_17084.x <= 0.040449999272823333740234375)
            {
                _17079 = _17086.x;
            }
            else
            {
                _17079 = _17091.x;
            }
            float _17080;
            if (_17084.y <= 0.040449999272823333740234375)
            {
                _17080 = _17086.y;
            }
            else
            {
                _17080 = _17091.y;
            }
            float _17081;
            if (_17084.z <= 0.040449999272823333740234375)
            {
                _17081 = _17086.z;
            }
            else
            {
                _17081 = _17091.z;
            }
            vec3 _17126 = abs(_17078);
            vec3 _17128 = _17126 * vec3(0.077399380505084991455078125);
            vec3 _17133 = pow((_17126 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17121;
            if (_17126.x <= 0.040449999272823333740234375)
            {
                _17121 = _17128.x;
            }
            else
            {
                _17121 = _17133.x;
            }
            float _17122;
            if (_17126.y <= 0.040449999272823333740234375)
            {
                _17122 = _17128.y;
            }
            else
            {
                _17122 = _17133.y;
            }
            float _17123;
            if (_17126.z <= 0.040449999272823333740234375)
            {
                _17123 = _17128.z;
            }
            else
            {
                _17123 = _17133.z;
            }
            _16893 = vec4(min((vec3(ivec3(sign(_16916))) * vec3(_17079, _17080, _17081)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17078))) * vec3(_17121, _17122, _17123)) * _17053, 1.0);
            break;
        }
        vec3 _17165 = clamp(_20225.xyz, vec3(0.0), vec3(1.0));
        vec3 _17171 = abs(_17165);
        vec3 _17173 = _17171 * vec3(0.077399380505084991455078125);
        vec3 _17178 = pow((_17171 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17166;
        if (_17171.x <= 0.040449999272823333740234375)
        {
            _17166 = _17173.x;
        }
        else
        {
            _17166 = _17178.x;
        }
        float _17167;
        if (_17171.y <= 0.040449999272823333740234375)
        {
            _17167 = _17173.y;
        }
        else
        {
            _17167 = _17178.y;
        }
        float _17168;
        if (_17171.z <= 0.040449999272823333740234375)
        {
            _17168 = _17173.z;
        }
        else
        {
            _17168 = _17178.z;
        }
        vec3 _17207 = vec3(ivec3(sign(_17165))) * vec3(_17166, _17167, _17168);
        vec3 _16894;
        vec3 _16895;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17210 = clamp(_20226.xyz, vec3(0.0), vec3(1.0));
            vec3 _17216 = abs(_17210);
            vec3 _17218 = _17216 * vec3(0.077399380505084991455078125);
            vec3 _17223 = pow((_17216 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17211;
            if (_17216.x <= 0.040449999272823333740234375)
            {
                _17211 = _17218.x;
            }
            else
            {
                _17211 = _17223.x;
            }
            float _17212;
            if (_17216.y <= 0.040449999272823333740234375)
            {
                _17212 = _17218.y;
            }
            else
            {
                _17212 = _17223.y;
            }
            float _17213;
            if (_17216.z <= 0.040449999272823333740234375)
            {
                _17213 = _17218.z;
            }
            else
            {
                _17213 = _17223.z;
            }
            vec3 _17252 = vec3(ivec3(sign(_17210))) * vec3(_17211, _17212, _17213);
            vec3 _16945 = normalize(-vView.xyz);
            float _16949 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16896 = vec3(0.0);
            vec3 _16897 = vec3(0.0);
            float _16898 = 1.0;
            int _16899 = 0;
            vec3 _17255 = clamp(_20227.xyz, vec3(0.0), vec3(1.0));
            vec3 _17261 = abs(_17255);
            vec3 _17263 = _17261 * vec3(0.077399380505084991455078125);
            vec3 _17268 = pow((_17261 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17256;
            if (_17261.x <= 0.040449999272823333740234375)
            {
                _17256 = _17263.x;
            }
            else
            {
                _17256 = _17268.x;
            }
            float _17257;
            if (_17261.y <= 0.040449999272823333740234375)
            {
                _17257 = _17263.y;
            }
            else
            {
                _17257 = _17268.y;
            }
            float _17258;
            if (_17261.z <= 0.040449999272823333740234375)
            {
                _17258 = _17263.z;
            }
            else
            {
                _17258 = _17268.z;
            }
            vec3 _17297 = vec3(ivec3(sign(_17255))) * vec3(_17256, _17257, _17258);
            float _16900;
            float _17313;
            bool _17317;
            float _17318;
            float _17468;
            bool _17469;
            float _17498;
            bool _17511;
            bool _17513;
            float _17514;
            float _17606;
            bool _17625;
            int _17626;
            float _17627;
            float _17712;
            bool _17713;
            float _17757;
            bool _17758;
            float _17787;
            bool _17828;
            int _17829;
            float _17830;
            float _17915;
            bool _17916;
            float _17960;
            bool _17961;
            float _17990;
            float _18032;
            float _18049;
            bool _18050;
            float _18150;
            float _18172;
            float _18194;
            float _18216;
            float _18238;
            vec4 _18259;
            vec4 _18260;
            vec4 _18261;
            vec4 _18262;
            float _18461;
            float _18535;
            float _18557;
            float _18579;
            float _18596;
            bool _18597;
            float _18697;
            float _18719;
            float _18741;
            float _18763;
            float _18785;
            vec4 _18806;
            vec4 _18807;
            vec4 _18808;
            vec4 _18809;
            float _19008;
            float _19082;
            float _19104;
            float _19126;
            float _19127;
            vec3 _19128;
            vec2 _19358;
            float _19359;
            int _19360;
            float _19361;
            float _19362;
            vec2 _19385;
            float _19386;
            int _19387;
            float _19388;
            float _19389;
            vec4 _20238;
            float _20239;
            float _20240;
            vec4 _20259;
            float _20260;
            float _20261;
            for (;;)
            {
                if (!(_16899 < 10))
                {
                    break;
                }
                if (_16899 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16899].shadow.x > 0.5)
                {
                    do
                    {
                        int _17326 = int(SceneLights_1.gObjectLights.data[_16899].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16899].shadow.y <= 0.0)
                        {
                            _17313 = 1.0;
                            break;
                        }
                        float _17316 = 0.0;
                        if (_17326 == 16)
                        {
                            _17510 = false;
                            do
                            {
                                int _17522 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17316 = 0.0;
                                int _17512 = 0;
                                for (;;)
                                {
                                    bool _17530_ladder_break = false;
                                    do
                                    {
                                        if (!(_17512 < 4))
                                        {
                                            _17530_ladder_break = true;
                                            break;
                                        }
                                        if (_17512 >= _17522)
                                        {
                                            _17530_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17606 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17512].xyz);
                                        }
                                        else
                                        {
                                            _17606 = vView.z;
                                        }
                                        if (_17606 > DeferredShadows_1.gCascadeSplit[_17512])
                                        {
                                            _17513 = true;
                                        }
                                        else
                                        {
                                            int _17634 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17713 = true;
                                                }
                                                else
                                                {
                                                    _17713 = DeferredShadows_1.gCascadeTexel[_17512] <= 0.0;
                                                }
                                                if (_17713)
                                                {
                                                    _17712 = 1.0;
                                                    break;
                                                }
                                                _17712 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17512]);
                                                break;
                                            } while(false);
                                            if (_17634 >= 3)
                                            {
                                                _17625 = _17634 <= 5;
                                            }
                                            else
                                            {
                                                _17625 = false;
                                            }
                                            if (_17625)
                                            {
                                                _17626 = clamp(int(floor((((float(3 + (2 * (_17634 - 3))) * _17712) - 1.0) * 0.5) + 0.5)), 1, _17634 + (-2)) + 2;
                                                _17627 = 1.0;
                                            }
                                            else
                                            {
                                                _17626 = _17634;
                                                _17627 = _17712;
                                            }
                                            do
                                            {
                                                if (_17626 == 1)
                                                {
                                                    _17757 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17626 == 2)
                                                {
                                                    _17758 = true;
                                                }
                                                else
                                                {
                                                    _17758 = _17626 == 6;
                                                }
                                                if (_17758)
                                                {
                                                    _17757 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17626 >= 3)
                                                {
                                                    _17758 = _17626 <= 5;
                                                }
                                                else
                                                {
                                                    _17758 = false;
                                                }
                                                if (_17758)
                                                {
                                                    _17757 = float(_17626 - 3) + 1.5;
                                                    break;
                                                }
                                                _17757 = 0.0;
                                                break;
                                            } while(false);
                                            float _17650 = _17627;
                                            float _17651 = _17757 * _17650;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17787 = max(1.0, _17651);
                                            }
                                            else
                                            {
                                                _17787 = 1.0;
                                            }
                                            vec3 _17659 = vView.xyz + (_5368 * ((SceneLights_1.gObjectLights.data[_16899].shadow.z * _17787) * DeferredShadows_1.gCascadeTexel[_17512]));
                                            int _17801 = _17512 * 4;
                                            vec3 _17827 = (((DeferredShadows_1.gCascadeMatrix.data[_17801].xyz * _17659.x) + (DeferredShadows_1.gCascadeMatrix.data[_17801 + 1].xyz * _17659.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17801 + 2].xyz * _17659.z)) + DeferredShadows_1.gCascadeMatrix.data[_17801 + 3].xyz;
                                            float _17665 = (_17651 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17666 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17668 = 1.0 - _17666;
                                            float _17671 = _17827.z;
                                            _20238 = vec4(_17666, _17666, _17668, _17668);
                                            _20239 = float(_17512);
                                            _20240 = _17671;
                                            _19358 = _17827.xy;
                                            _19359 = DeferredShadows_1.gCascadeParams.z * _17627;
                                            _19360 = _17626;
                                            _19361 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17671 >= 1.0)
                                            {
                                                _17627 = 1.0;
                                            }
                                            else
                                            {
                                                _17627 = -1.0;
                                            }
                                            _19362 = _17627;
                                            float _17689 = _17827.x;
                                            if (_17689 < _17665)
                                            {
                                                _17625 = true;
                                            }
                                            else
                                            {
                                                _17625 = _17827.y < _17665;
                                            }
                                            if (_17625)
                                            {
                                                _17625 = true;
                                            }
                                            else
                                            {
                                                _17625 = _17689 > (1.0 - _17665);
                                            }
                                            if (_17625)
                                            {
                                                _17625 = true;
                                            }
                                            else
                                            {
                                                _17625 = _17827.y > (1.0 - _17665);
                                            }
                                            _17513 = !(!_17625);
                                        }
                                        if (_17513)
                                        {
                                            break;
                                        }
                                        _20259 = _20238;
                                        _20260 = _20239;
                                        _20261 = _20240;
                                        _19385 = _19358;
                                        _19386 = _19359;
                                        _19387 = _19360;
                                        _19388 = _19361;
                                        _19389 = _19362;
                                        if (_17512 > 0)
                                        {
                                            _17514 = DeferredShadows_1.gCascadeSplit[_17512 - 1];
                                        }
                                        else
                                        {
                                            _17514 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17571 = (DeferredShadows_1.gCascadeSplit[_17512] - _17514) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17571 > 0.0)
                                        {
                                            _17514 = clamp((_17606 - (DeferredShadows_1.gCascadeSplit[_17512] - _17571)) / _17571, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17514 = 0.0;
                                        }
                                        _17316 = _17514;
                                        if (_17514 > 0.0)
                                        {
                                            if ((_17512 + 1) >= _17522)
                                            {
                                                _19389 = 1.0;
                                            }
                                            else
                                            {
                                                int _17588 = _17512 + 1;
                                                int _17837 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17916 = true;
                                                    }
                                                    else
                                                    {
                                                        _17916 = DeferredShadows_1.gCascadeTexel[_17588] <= 0.0;
                                                    }
                                                    if (_17916)
                                                    {
                                                        _17915 = 1.0;
                                                        break;
                                                    }
                                                    _17915 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17588]);
                                                    break;
                                                } while(false);
                                                if (_17837 >= 3)
                                                {
                                                    _17828 = _17837 <= 5;
                                                }
                                                else
                                                {
                                                    _17828 = false;
                                                }
                                                if (_17828)
                                                {
                                                    _17829 = clamp(int(floor((((float(3 + (2 * (_17837 - 3))) * _17915) - 1.0) * 0.5) + 0.5)), 1, _17837 + (-2)) + 2;
                                                    _17830 = 1.0;
                                                }
                                                else
                                                {
                                                    _17829 = _17837;
                                                    _17830 = _17915;
                                                }
                                                do
                                                {
                                                    if (_17829 == 1)
                                                    {
                                                        _17960 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17829 == 2)
                                                    {
                                                        _17961 = true;
                                                    }
                                                    else
                                                    {
                                                        _17961 = _17829 == 6;
                                                    }
                                                    if (_17961)
                                                    {
                                                        _17960 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17829 >= 3)
                                                    {
                                                        _17961 = _17829 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17961 = false;
                                                    }
                                                    if (_17961)
                                                    {
                                                        _17960 = float(_17829 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17960 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17853 = _17830;
                                                float _17854 = _17960 * _17853;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _17990 = max(1.0, _17854);
                                                }
                                                else
                                                {
                                                    _17990 = 1.0;
                                                }
                                                vec3 _17862 = vView.xyz + (_5368 * ((SceneLights_1.gObjectLights.data[_16899].shadow.z * _17990) * DeferredShadows_1.gCascadeTexel[_17588]));
                                                int _18004 = _17588 * 4;
                                                vec3 _18030 = (((DeferredShadows_1.gCascadeMatrix.data[_18004].xyz * _17862.x) + (DeferredShadows_1.gCascadeMatrix.data[_18004 + 1].xyz * _17862.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18004 + 2].xyz * _17862.z)) + DeferredShadows_1.gCascadeMatrix.data[_18004 + 3].xyz;
                                                float _17868 = (_17854 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17869 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17871 = 1.0 - _17869;
                                                float _17874 = _18030.z;
                                                _20259 = vec4(_17869, _17869, _17871, _17871);
                                                _20260 = float(_17588);
                                                _20261 = _17874;
                                                _19385 = _18030.xy;
                                                _19386 = DeferredShadows_1.gCascadeParams.z * _17830;
                                                _19387 = _17829;
                                                _19388 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17874 >= 1.0)
                                                {
                                                    _17830 = 1.0;
                                                }
                                                else
                                                {
                                                    _17830 = -1.0;
                                                }
                                                _19389 = _17830;
                                                float _17892 = _18030.x;
                                                if (_17892 < _17868)
                                                {
                                                    _17828 = true;
                                                }
                                                else
                                                {
                                                    _17828 = _18030.y < _17868;
                                                }
                                                if (_17828)
                                                {
                                                    _17828 = true;
                                                }
                                                else
                                                {
                                                    _17828 = _17892 > (1.0 - _17868);
                                                }
                                                if (_17828)
                                                {
                                                    _17828 = true;
                                                }
                                                else
                                                {
                                                    _17828 = _18030.y > (1.0 - _17868);
                                                }
                                                if (!(!_17828))
                                                {
                                                    _17316 = 0.0;
                                                }
                                            }
                                        }
                                        _17510 = true;
                                        _17511 = true;
                                        _17530_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17530_ladder_break)
                                    {
                                        break;
                                    }
                                    _17512++;
                                    continue;
                                }
                                if (_17510)
                                {
                                    break;
                                }
                                _17510 = true;
                                _17511 = false;
                                break;
                            } while(false);
                            if (!_17511)
                            {
                                _17313 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17326 < 0)
                            {
                                _17317 = true;
                            }
                            else
                            {
                                _17317 = _17326 >= 16;
                            }
                            if (_17317)
                            {
                                _17313 = 1.0;
                                break;
                            }
                            int _17345 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17345 == 1)
                                {
                                    _17468 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17345 == 2)
                                {
                                    _17469 = true;
                                }
                                else
                                {
                                    _17469 = _17345 == 6;
                                }
                                if (_17469)
                                {
                                    _17468 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17345 >= 3)
                                {
                                    _17469 = _17345 <= 5;
                                }
                                else
                                {
                                    _17469 = false;
                                }
                                if (_17469)
                                {
                                    _17468 = float(_17345 - 3) + 1.5;
                                    break;
                                }
                                _17468 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17498 = max(1.0, _17468);
                            }
                            else
                            {
                                _17498 = 1.0;
                            }
                            vec3 _17358 = vView.xyz + (_5368 * ((SceneLights_1.gObjectLights.data[_16899].shadow.z * _17498) * length(SceneLights_1.gObjectLights.data[_16899].position.xyz - vView.xyz)));
                            int _17359 = _17326 * 4;
                            vec4 _17381 = (((DeferredShadows_1.gShadowMatrix.data[_17359] * _17358.x) + (DeferredShadows_1.gShadowMatrix.data[_17359 + 1] * _17358.y)) + (DeferredShadows_1.gShadowMatrix.data[_17359 + 2] * _17358.z)) + DeferredShadows_1.gShadowMatrix.data[_17359 + 3];
                            float _17382 = _17381.w;
                            if (_17382 <= 0.0)
                            {
                                _17313 = 1.0;
                                break;
                            }
                            vec3 _17388 = _17381.xyz / vec3(_17382);
                            float _17393 = _17388.z;
                            if (_17393 >= 1.0)
                            {
                                _17317 = true;
                            }
                            else
                            {
                                _17317 = _17388.x < DeferredShadows_1.gShadowRect.data[_17326].x;
                            }
                            if (_17317)
                            {
                                _17317 = true;
                            }
                            else
                            {
                                _17317 = _17388.y < DeferredShadows_1.gShadowRect.data[_17326].y;
                            }
                            if (_17317)
                            {
                                _17317 = true;
                            }
                            else
                            {
                                _17317 = _17388.x > DeferredShadows_1.gShadowRect.data[_17326].z;
                            }
                            if (_17317)
                            {
                                _17317 = true;
                            }
                            else
                            {
                                _17317 = _17388.y > DeferredShadows_1.gShadowRect.data[_17326].w;
                            }
                            if (_17317)
                            {
                                _17313 = 1.0;
                                break;
                            }
                            float _17427 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17435 = vec4(DeferredShadows_1.gShadowRect.data[_17326].xy + vec2(_17427), DeferredShadows_1.gShadowRect.data[_17326].zw - vec2(_17427));
                            _20238 = _17435;
                            _20239 = -1.0;
                            _20240 = _17393;
                            vec2 _17438 = _17388.xy;
                            _19358 = _17438;
                            _19359 = DeferredShadows_1.gShadowParams.x;
                            _19360 = _17345;
                            _19361 = DeferredShadows_1.gShadowParams.z;
                            _19362 = -1.0;
                            _20259 = _17435;
                            _20260 = -1.0;
                            _20261 = _17393;
                            _19385 = _17438;
                            _19386 = DeferredShadows_1.gShadowParams.x;
                            _19387 = _17345;
                            _19388 = DeferredShadows_1.gShadowParams.z;
                            _19389 = -1.0;
                        }
                        do
                        {
                            if (_19362 >= 0.0)
                            {
                                _18032 = _19362;
                                break;
                            }
                            do
                            {
                                if (_19360 == 1)
                                {
                                    float _18059 = _19361 * _19359;
                                    float _18060 = _18059 * 0.5;
                                    float _18061 = _18059 * (-0.5);
                                    do
                                    {
                                        vec2 _18157 = clamp(_19358 + vec2(_18061), _20238.xy, _20238.zw);
                                        if (_20239 < 0.0)
                                        {
                                            _18150 = texture(tex8, vec3(_18157, _20240));
                                            break;
                                        }
                                        _18150 = texture(tex9, vec4(vec3(_18157, _20239), _20240));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18179 = clamp(_19358 + vec2(_18060, _18061), _20238.xy, _20238.zw);
                                        if (_20239 < 0.0)
                                        {
                                            _18172 = texture(tex8, vec3(_18179, _20240));
                                            break;
                                        }
                                        _18172 = texture(tex9, vec4(vec3(_18179, _20239), _20240));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18201 = clamp(_19358 + vec2(_18061, _18060), _20238.xy, _20238.zw);
                                        if (_20239 < 0.0)
                                        {
                                            _18194 = texture(tex8, vec3(_18201, _20240));
                                            break;
                                        }
                                        _18194 = texture(tex9, vec4(vec3(_18201, _20239), _20240));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18223 = clamp(_19358 + vec2(_18060), _20238.xy, _20238.zw);
                                        if (_20239 < 0.0)
                                        {
                                            _18216 = texture(tex8, vec3(_18223, _20240));
                                            break;
                                        }
                                        _18216 = texture(tex9, vec4(vec3(_18223, _20239), _20240));
                                        break;
                                    } while(false);
                                    _18049 = (((_18150 + _18172) + _18194) + _18216) * 0.25;
                                    break;
                                }
                                if (_19360 == 2)
                                {
                                    int _18051 = -1;
                                    float _18052 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18051 <= 1))
                                        {
                                            break;
                                        }
                                        int _18053 = -1;
                                        for (;;)
                                        {
                                            if (!(_18053 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18245 = clamp(_19358 + (vec2(float(_18053), float(_18051)) * (_19361 * _19359)), _20238.xy, _20238.zw);
                                                if (_20239 < 0.0)
                                                {
                                                    _18238 = texture(tex8, vec3(_18245, _20240));
                                                    break;
                                                }
                                                _18238 = texture(tex9, vec4(vec3(_18245, _20239), _20240));
                                                break;
                                            } while(false);
                                            _18053++;
                                            _18052 += _18238;
                                            continue;
                                        }
                                        _18051++;
                                        continue;
                                    }
                                    _18049 = _18052 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19360 >= 3)
                                {
                                    _18050 = _19360 <= 5;
                                }
                                else
                                {
                                    _18050 = false;
                                }
                                if (_18050)
                                {
                                    int _18132 = 3 + (2 * (_19360 - 3));
                                    vec2 _18271 = (_19358 / vec2(_19359)) + vec2(0.5);
                                    vec2 _18272 = floor(_18271);
                                    vec2 _18273 = _18271 - _18272;
                                    vec2 _18276 = (_18272 - vec2(0.5)) * _19359;
                                    float _18277 = _18273.x;
                                    if (_18132 == 3)
                                    {
                                        float _18392 = 2.0 * _18277;
                                        float _18393 = 3.0 - _18392;
                                        float _18394 = 1.0 + _18392;
                                        _18259 = vec4(_18393, _18394, 0.0, 0.0);
                                        _18260 = vec4(((2.0 - _18277) / _18393) - 1.0, (_18277 / _18394) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18132 == 5)
                                        {
                                            float _18377 = 3.0 * _18277;
                                            float _18378 = 4.0 - _18377;
                                            float _18379 = 1.0 + _18377;
                                            _18259 = vec4(_18378, 7.0, _18379, 0.0);
                                            _18260 = vec4(((3.0 - (2.0 * _18277)) / _18378) - 2.0, (3.0 + _18277) * 0.14285714924335479736328125, (_18277 / _18379) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18351 = 5.0 * _18277;
                                            float _18352 = _18351 - 6.0;
                                            float _18353 = 11.0 * _18277;
                                            float _18354 = _18353 - 28.0;
                                            float _18356 = (-17.0) - _18353;
                                            float _18358 = (-1.0) - _18351;
                                            _18259 = vec4(_18352, _18354, _18356, _18358);
                                            float _18360 = 4.0 * _18277;
                                            _18260 = vec4(((_18360 - 5.0) / _18352) - 3.0, ((_18360 - 16.0) / _18354) - 1.0, (((-5.0) - (7.0 * _18277)) / _18356) + 1.0, ((-_18277) / _18358) + 3.0);
                                        }
                                    }
                                    float _18279 = _18273.y;
                                    if (_18132 == 3)
                                    {
                                        float _18449 = 2.0 * _18279;
                                        float _18450 = 3.0 - _18449;
                                        float _18451 = 1.0 + _18449;
                                        _18261 = vec4(_18450, _18451, 0.0, 0.0);
                                        _18262 = vec4(((2.0 - _18279) / _18450) - 1.0, (_18279 / _18451) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18132 == 5)
                                        {
                                            float _18434 = 3.0 * _18279;
                                            float _18435 = 4.0 - _18434;
                                            float _18436 = 1.0 + _18434;
                                            _18261 = vec4(_18435, 7.0, _18436, 0.0);
                                            _18262 = vec4(((3.0 - (2.0 * _18279)) / _18435) - 2.0, (3.0 + _18279) * 0.14285714924335479736328125, (_18279 / _18436) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18408 = 5.0 * _18279;
                                            float _18409 = _18408 - 6.0;
                                            float _18410 = 11.0 * _18279;
                                            float _18411 = _18410 - 28.0;
                                            float _18413 = (-17.0) - _18410;
                                            float _18415 = (-1.0) - _18408;
                                            _18261 = vec4(_18409, _18411, _18413, _18415);
                                            float _18417 = 4.0 * _18279;
                                            _18262 = vec4(((_18417 - 5.0) / _18409) - 3.0, ((_18417 - 16.0) / _18411) - 1.0, (((-5.0) - (7.0 * _18279)) / _18413) + 1.0, ((-_18279) / _18415) + 3.0);
                                        }
                                    }
                                    int _18282 = (_18132 / 2) + 1;
                                    int _18263 = 0;
                                    float _18264 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18263 < 4))
                                        {
                                            break;
                                        }
                                        if (_18263 >= _18282)
                                        {
                                            break;
                                        }
                                        int _18265 = 0;
                                        for (;;)
                                        {
                                            if (!(_18265 < 4))
                                            {
                                                break;
                                            }
                                            if (_18265 >= _18282)
                                            {
                                                break;
                                            }
                                            int _18307 = _18265;
                                            do
                                            {
                                                vec2 _18468 = clamp(_18276 + (vec2(_18260[_18307], _18262[_18263]) * _19359), _20238.xy, _20238.zw);
                                                if (_20239 < 0.0)
                                                {
                                                    _18461 = texture(tex8, vec3(_18468, _20240));
                                                    break;
                                                }
                                                _18461 = texture(tex9, vec4(vec3(_18468, _20239), _20240));
                                                break;
                                            } while(false);
                                            _18265++;
                                            _18264 += ((_18259[_18307] * _18261[_18263]) * _18461);
                                            continue;
                                        }
                                        _18263++;
                                        continue;
                                    }
                                    _18049 = _18264 / (dot(_18259, vec4(1.0)) * dot(_18261, vec4(1.0)));
                                    break;
                                }
                                if (_19360 == 6)
                                {
                                    int _18142 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18143 = _19361 * _19359;
                                    float _18487 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18482 = 0;
                                    float _18483 = 0.0;
                                    float _18488 = float(_18142);
                                    for (;;)
                                    {
                                        if (!(_18482 < 32))
                                        {
                                            break;
                                        }
                                        if (_18482 >= _18142)
                                        {
                                            break;
                                        }
                                        float _18509 = (float(_18482) * 2.3999631404876708984375) + _18487;
                                        do
                                        {
                                            vec2 _18542 = clamp(_19358 + (vec2(cos(_18509), sin(_18509)) * (sqrt((float(_18482) + 0.5) / _18488) * _18143)), _20238.xy, _20238.zw);
                                            if (_20239 < 0.0)
                                            {
                                                _18535 = texture(tex8, vec3(_18542, _20240));
                                                break;
                                            }
                                            _18535 = texture(tex9, vec4(vec3(_18542, _20239), _20240));
                                            break;
                                        } while(false);
                                        _18482++;
                                        _18483 += _18535;
                                        continue;
                                    }
                                    _18049 = _18483 / _18488;
                                    break;
                                }
                                do
                                {
                                    vec2 _18564 = clamp(_19358, _20238.xy, _20238.zw);
                                    if (_20239 < 0.0)
                                    {
                                        _18557 = texture(tex8, vec3(_18564, _20240));
                                        break;
                                    }
                                    _18557 = texture(tex9, vec4(vec3(_18564, _20239), _20240));
                                    break;
                                } while(false);
                                _18049 = _18557;
                                break;
                            } while(false);
                            _18032 = _18049;
                            break;
                        } while(false);
                        if (_17316 > 0.0)
                        {
                            do
                            {
                                if (_19389 >= 0.0)
                                {
                                    _18579 = _19389;
                                    break;
                                }
                                do
                                {
                                    if (_19387 == 1)
                                    {
                                        float _18606 = _19388 * _19386;
                                        float _18607 = _18606 * 0.5;
                                        float _18608 = _18606 * (-0.5);
                                        do
                                        {
                                            vec2 _18704 = clamp(_19385 + vec2(_18608), _20259.xy, _20259.zw);
                                            if (_20260 < 0.0)
                                            {
                                                _18697 = texture(tex8, vec3(_18704, _20261));
                                                break;
                                            }
                                            _18697 = texture(tex9, vec4(vec3(_18704, _20260), _20261));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18726 = clamp(_19385 + vec2(_18607, _18608), _20259.xy, _20259.zw);
                                            if (_20260 < 0.0)
                                            {
                                                _18719 = texture(tex8, vec3(_18726, _20261));
                                                break;
                                            }
                                            _18719 = texture(tex9, vec4(vec3(_18726, _20260), _20261));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18748 = clamp(_19385 + vec2(_18608, _18607), _20259.xy, _20259.zw);
                                            if (_20260 < 0.0)
                                            {
                                                _18741 = texture(tex8, vec3(_18748, _20261));
                                                break;
                                            }
                                            _18741 = texture(tex9, vec4(vec3(_18748, _20260), _20261));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18770 = clamp(_19385 + vec2(_18607), _20259.xy, _20259.zw);
                                            if (_20260 < 0.0)
                                            {
                                                _18763 = texture(tex8, vec3(_18770, _20261));
                                                break;
                                            }
                                            _18763 = texture(tex9, vec4(vec3(_18770, _20260), _20261));
                                            break;
                                        } while(false);
                                        _18596 = (((_18697 + _18719) + _18741) + _18763) * 0.25;
                                        break;
                                    }
                                    if (_19387 == 2)
                                    {
                                        int _18598 = -1;
                                        float _18599 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18598 <= 1))
                                            {
                                                break;
                                            }
                                            int _18600 = -1;
                                            for (;;)
                                            {
                                                if (!(_18600 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18792 = clamp(_19385 + (vec2(float(_18600), float(_18598)) * (_19388 * _19386)), _20259.xy, _20259.zw);
                                                    if (_20260 < 0.0)
                                                    {
                                                        _18785 = texture(tex8, vec3(_18792, _20261));
                                                        break;
                                                    }
                                                    _18785 = texture(tex9, vec4(vec3(_18792, _20260), _20261));
                                                    break;
                                                } while(false);
                                                _18600++;
                                                _18599 += _18785;
                                                continue;
                                            }
                                            _18598++;
                                            continue;
                                        }
                                        _18596 = _18599 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19387 >= 3)
                                    {
                                        _18597 = _19387 <= 5;
                                    }
                                    else
                                    {
                                        _18597 = false;
                                    }
                                    if (_18597)
                                    {
                                        int _18679 = 3 + (2 * (_19387 - 3));
                                        vec2 _18818 = (_19385 / vec2(_19386)) + vec2(0.5);
                                        vec2 _18819 = floor(_18818);
                                        vec2 _18820 = _18818 - _18819;
                                        vec2 _18823 = (_18819 - vec2(0.5)) * _19386;
                                        float _18824 = _18820.x;
                                        if (_18679 == 3)
                                        {
                                            float _18939 = 2.0 * _18824;
                                            float _18940 = 3.0 - _18939;
                                            float _18941 = 1.0 + _18939;
                                            _18806 = vec4(_18940, _18941, 0.0, 0.0);
                                            _18807 = vec4(((2.0 - _18824) / _18940) - 1.0, (_18824 / _18941) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18679 == 5)
                                            {
                                                float _18924 = 3.0 * _18824;
                                                float _18925 = 4.0 - _18924;
                                                float _18926 = 1.0 + _18924;
                                                _18806 = vec4(_18925, 7.0, _18926, 0.0);
                                                _18807 = vec4(((3.0 - (2.0 * _18824)) / _18925) - 2.0, (3.0 + _18824) * 0.14285714924335479736328125, (_18824 / _18926) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18898 = 5.0 * _18824;
                                                float _18899 = _18898 - 6.0;
                                                float _18900 = 11.0 * _18824;
                                                float _18901 = _18900 - 28.0;
                                                float _18903 = (-17.0) - _18900;
                                                float _18905 = (-1.0) - _18898;
                                                _18806 = vec4(_18899, _18901, _18903, _18905);
                                                float _18907 = 4.0 * _18824;
                                                _18807 = vec4(((_18907 - 5.0) / _18899) - 3.0, ((_18907 - 16.0) / _18901) - 1.0, (((-5.0) - (7.0 * _18824)) / _18903) + 1.0, ((-_18824) / _18905) + 3.0);
                                            }
                                        }
                                        float _18826 = _18820.y;
                                        if (_18679 == 3)
                                        {
                                            float _18996 = 2.0 * _18826;
                                            float _18997 = 3.0 - _18996;
                                            float _18998 = 1.0 + _18996;
                                            _18808 = vec4(_18997, _18998, 0.0, 0.0);
                                            _18809 = vec4(((2.0 - _18826) / _18997) - 1.0, (_18826 / _18998) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18679 == 5)
                                            {
                                                float _18981 = 3.0 * _18826;
                                                float _18982 = 4.0 - _18981;
                                                float _18983 = 1.0 + _18981;
                                                _18808 = vec4(_18982, 7.0, _18983, 0.0);
                                                _18809 = vec4(((3.0 - (2.0 * _18826)) / _18982) - 2.0, (3.0 + _18826) * 0.14285714924335479736328125, (_18826 / _18983) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18955 = 5.0 * _18826;
                                                float _18956 = _18955 - 6.0;
                                                float _18957 = 11.0 * _18826;
                                                float _18958 = _18957 - 28.0;
                                                float _18960 = (-17.0) - _18957;
                                                float _18962 = (-1.0) - _18955;
                                                _18808 = vec4(_18956, _18958, _18960, _18962);
                                                float _18964 = 4.0 * _18826;
                                                _18809 = vec4(((_18964 - 5.0) / _18956) - 3.0, ((_18964 - 16.0) / _18958) - 1.0, (((-5.0) - (7.0 * _18826)) / _18960) + 1.0, ((-_18826) / _18962) + 3.0);
                                            }
                                        }
                                        int _18829 = (_18679 / 2) + 1;
                                        int _18810 = 0;
                                        float _18811 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18810 < 4))
                                            {
                                                break;
                                            }
                                            if (_18810 >= _18829)
                                            {
                                                break;
                                            }
                                            int _18812 = 0;
                                            for (;;)
                                            {
                                                if (!(_18812 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18812 >= _18829)
                                                {
                                                    break;
                                                }
                                                int _18854 = _18812;
                                                do
                                                {
                                                    vec2 _19015 = clamp(_18823 + (vec2(_18807[_18854], _18809[_18810]) * _19386), _20259.xy, _20259.zw);
                                                    if (_20260 < 0.0)
                                                    {
                                                        _19008 = texture(tex8, vec3(_19015, _20261));
                                                        break;
                                                    }
                                                    _19008 = texture(tex9, vec4(vec3(_19015, _20260), _20261));
                                                    break;
                                                } while(false);
                                                _18812++;
                                                _18811 += ((_18806[_18854] * _18808[_18810]) * _19008);
                                                continue;
                                            }
                                            _18810++;
                                            continue;
                                        }
                                        _18596 = _18811 / (dot(_18806, vec4(1.0)) * dot(_18808, vec4(1.0)));
                                        break;
                                    }
                                    if (_19387 == 6)
                                    {
                                        int _18689 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18690 = _19388 * _19386;
                                        float _19034 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19029 = 0;
                                        float _19030 = 0.0;
                                        float _19035 = float(_18689);
                                        for (;;)
                                        {
                                            if (!(_19029 < 32))
                                            {
                                                break;
                                            }
                                            if (_19029 >= _18689)
                                            {
                                                break;
                                            }
                                            float _19056 = (float(_19029) * 2.3999631404876708984375) + _19034;
                                            do
                                            {
                                                vec2 _19089 = clamp(_19385 + (vec2(cos(_19056), sin(_19056)) * (sqrt((float(_19029) + 0.5) / _19035) * _18690)), _20259.xy, _20259.zw);
                                                if (_20260 < 0.0)
                                                {
                                                    _19082 = texture(tex8, vec3(_19089, _20261));
                                                    break;
                                                }
                                                _19082 = texture(tex9, vec4(vec3(_19089, _20260), _20261));
                                                break;
                                            } while(false);
                                            _19029++;
                                            _19030 += _19082;
                                            continue;
                                        }
                                        _18596 = _19030 / _19035;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19111 = clamp(_19385, _20259.xy, _20259.zw);
                                        if (_20260 < 0.0)
                                        {
                                            _19104 = texture(tex8, vec3(_19111, _20261));
                                            break;
                                        }
                                        _19104 = texture(tex9, vec4(vec3(_19111, _20260), _20261));
                                        break;
                                    } while(false);
                                    _18596 = _19104;
                                    break;
                                } while(false);
                                _18579 = _18596;
                                break;
                            } while(false);
                            _17318 = mix(_18032, _18579, _17316);
                        }
                        else
                        {
                            _17318 = _18032;
                        }
                        _17313 = mix(1.0, _17318, SceneLights_1.gObjectLights.data[_16899].shadow.y);
                        break;
                    } while(false);
                    _16900 = _17313;
                }
                else
                {
                    _16900 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16899].shadow.x + 0.5) - 1) == 16)
                {
                    _16898 = _16900;
                }
                do
                {
                    int _19133 = int(SceneLights_1.gObjectLights.data[_16899].color.w);
                    if (_19133 == 3)
                    {
                        _19128 = -SceneLights_1.gObjectLights.data[_16899].direction.xyz;
                        _19126 = 0.0;
                        _19127 = 1.0;
                    }
                    else
                    {
                        vec3 _19138 = SceneLights_1.gObjectLights.data[_16899].position.xyz - vView.xyz;
                        float _19140 = max(length(_19138), 9.9999999747524270787835121154785e-07);
                        if (_19140 >= SceneLights_1.gObjectLights.data[_16899].position.w)
                        {
                            break;
                        }
                        vec3 _19146 = _19138 / vec3(_19140);
                        float _19147 = _19140 / SceneLights_1.gObjectLights.data[_16899].position.w;
                        float _19152 = clamp(1.0 - (((_19147 * _19147) * _19147) * _19147), 0.0, 1.0);
                        float _19164 = (_19152 * _19152) / max((SceneLights_1.gObjectLights.data[_16899].attenuation.x + (SceneLights_1.gObjectLights.data[_16899].attenuation.y * _19140)) + ((SceneLights_1.gObjectLights.data[_16899].attenuation.z * _19140) * _19140), 9.9999999747524270787835121154785e-07);
                        if (_19133 == 2)
                        {
                            float _19206 = dot(-_19146, SceneLights_1.gObjectLights.data[_16899].direction.xyz);
                            if (_19206 <= SceneLights_1.gObjectLights.data[_16899].spot.y)
                            {
                                break;
                            }
                            if (_19206 < SceneLights_1.gObjectLights.data[_16899].spot.x)
                            {
                                _19127 = _19164 * pow(max((_19206 - SceneLights_1.gObjectLights.data[_16899].spot.y) / max(SceneLights_1.gObjectLights.data[_16899].spot.x - SceneLights_1.gObjectLights.data[_16899].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16899].direction.w);
                            }
                            else
                            {
                                _19127 = _19164;
                            }
                            _19126 = 0.0;
                        }
                        else
                        {
                            if (_19133 == 4)
                            {
                                vec3 _19171 = -_19138;
                                float _19174 = dot(_19171, SceneLights_1.gObjectLights.data[_16899].direction.xyz);
                                if (_19174 <= SceneLights_1.gObjectLights.data[_16899].attenuation.w)
                                {
                                    break;
                                }
                                float _19186 = sqrt(SceneLights_1.gObjectLights.data[_16899].attenuation.w * 0.5);
                                if (_19186 > 0.0)
                                {
                                    _19126 = smoothstep(SceneLights_1.gObjectLights.data[_16899].attenuation.w, SceneLights_1.gObjectLights.data[_16899].attenuation.w + _19186, _19174);
                                }
                                else
                                {
                                    _19126 = 1.0;
                                }
                                float _19194 = dot(_19171, cross(SceneLights_1.gObjectLights.data[_16899].direction.xyz, SceneLights_1.gObjectLights.data[_16899].up.xyz) * SceneLights_1.gObjectLights.data[_16899].up.w) / _19174;
                                float _19196 = dot(_19171, SceneLights_1.gObjectLights.data[_16899].up.xyz) / _19174;
                                float _19277 = SceneLights_1.gObjectLights.data[_16899].beam.y + (SceneLights_1.gObjectLights.data[_16899].beam.w * clamp(_19194 / SceneLights_1.gObjectLights.data[_16899].shape.z, 0.0, 1.0));
                                float _19283 = 1.0 - smoothstep(_19277 - SceneLights_1.gObjectLights.data[_16899].spot.w, _19277 + SceneLights_1.gObjectLights.data[_16899].spot.w, _19196);
                                float _19286 = -_19196;
                                float _19294 = SceneLights_1.gObjectLights.data[_16899].spot.y / max(abs(_19196 - SceneLights_1.gObjectLights.data[_16899].spot.x), SceneLights_1.gObjectLights.data[_16899].spot.y);
                                float _19198 = _19126;
                                _19126 = max(0.0, SceneLights_1.gObjectLights.data[_16899].direction.w);
                                _19127 = _19164 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16899].shape.x, SceneLights_1.gObjectLights.data[_16899].beam.x, abs(_19194))) * _19283) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16899].shape.y, SceneLights_1.gObjectLights.data[_16899].beam.z, _19286))) * mix(SceneLights_1.gObjectLights.data[_16899].shape.w, 1.0, _19294 * _19294), SceneLights_1.gObjectLights.data[_16899].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16899].halo.y, abs(_19194))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16899].halo.y, _19286))) * _19283)) * _19198);
                            }
                            else
                            {
                                _19126 = 0.0;
                                _19127 = _19164;
                            }
                        }
                        _19128 = _19146;
                    }
                    float _19232 = _19127 * _16900;
                    float _19234 = dot(_5368, _19128);
                    float _19239 = (_19234 + _19126) / (1.0 + _19126);
                    if (_19239 <= 0.0)
                    {
                        break;
                    }
                    _16896 += ((SceneLights_1.gObjectLights.data[_16899].color.xyz * _19239) * _19232);
                    if (_19234 <= 0.0)
                    {
                        break;
                    }
                    _16897 += ((SceneLights_1.gObjectLights.data[_16899].color.xyz * pow(max(dot(_5368, normalize(_19128 + _16945)), 0.0), _16949)) * _19232);
                    break;
                } while(false);
                _16899++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16900 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16900 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16894 = max(_17297 - (_17252 * ((1.0 - _16898) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16895 = _20228 * (1.0 - ((1.0 - _16898) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16894 = _17297;
                _16895 = _20228;
            }
            _16894 = (_16894 + (max(_17207 - _17252, vec3(0.0)) * min(_16896, vec3(1.0)))) + min(_16897 * _16900, vec3(1.0));
        }
        else
        {
            _16895 = _20228;
            _16894 = _17207;
        }
        vec3 _19318 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19320 = _19318 * vec3(0.077399380505084991455078125);
        vec3 _19325 = pow((_19318 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19313;
        if (_19318.x <= 0.040449999272823333740234375)
        {
            _19313 = _19320.x;
        }
        else
        {
            _19313 = _19325.x;
        }
        float _19314;
        if (_19318.y <= 0.040449999272823333740234375)
        {
            _19314 = _19320.y;
        }
        else
        {
            _19314 = _19325.y;
        }
        float _19315;
        if (_19318.z <= 0.040449999272823333740234375)
        {
            _19315 = _19320.z;
        }
        else
        {
            _19315 = _19325.z;
        }
        _16893 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19313, _19314, _19315), _16894 + _16895, vec3(_17053)), _20225.w);
        break;
    } while(false);
    rhi_FragColor = _16893;
}

