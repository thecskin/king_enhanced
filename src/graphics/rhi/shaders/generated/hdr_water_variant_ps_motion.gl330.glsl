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
    bool _17546 = false;
    bool _14399 = false;
    bool _14192 = false;
    bool _13487 = false;
    bool _11670 = false;
    bool _11463 = false;
    bool _10758 = false;
    bool _8941 = false;
    bool _8734 = false;
    bool _8029 = false;
    vec3 _5436 = dFdx(vView.xyz);
    vec3 _5439 = dFdy(vView.xyz);
    vec3 _5411 = normalize(cross(_5436, _5439));
    vec3 _5405;
    if (dot(_5411, vView.xyz) > 0.0)
    {
        _5405 = -_5411;
    }
    else
    {
        _5405 = _5411;
    }
    float _5418 = length(vNormal.xyz);
    if (_5418 > 9.9999999747524270787835121154785e-07)
    {
        _5405 = vNormal.xyz / vec3(_5418);
    }
    else
    {
        _5405 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5405, _5405) < (-0.89999997615814208984375))
    {
        _5405 = -_5405;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5441;
    do
    {
        int _5442;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5442 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5442 = -1;
        }
        bool _5443;
        if (_5442 >= 0)
        {
            _5443 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5443 = false;
        }
        if (_5443)
        {
            float _5477 = (SceneMaterial_1.gMatParams.z * float(_5442)) * 0.0039215688593685626983642578125;
            float _5444;
            if (_5477 > 0.9900000095367431640625)
            {
                _5444 = 1.0;
            }
            else
            {
                _5444 = _5477;
            }
            _5441 = _5444;
            break;
        }
        _5441 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5441);
    bool _5506 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5713 = dFdx(vView.xyz);
    vec3 _5716 = dFdy(vView.xyz);
    vec3 _5511 = cross(_5713, _5716);
    bool _5512 = STAGES > 0;
    vec4 _5489;
    if (_5512)
    {
        if (S0_TEX != 0)
        {
            vec2 _5717;
            if (S0_UV == 1)
            {
                _5717 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5717 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5717 = vUv3;
                    }
                    else
                    {
                        _5717 = vUv0;
                    }
                }
            }
            _5489 = texture(tex0, _5717);
        }
        else
        {
            _5489 = vec4(1.0);
        }
    }
    else
    {
        _5489 = vec4(1.0);
    }
    bool _5524 = STAGES > 1;
    vec4 _5490;
    vec2 _5491;
    if (_5524)
    {
        if (S1_TEX != 0)
        {
            vec2 _5737;
            if (S1_UV == 1)
            {
                _5737 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5737 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5737 = vUv3;
                    }
                    else
                    {
                        _5737 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5757;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5776 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5779 = cos(_5776) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5781 = sin(_5776) * SceneMaterial_1.gStageBump.data[0].x;
                        _5757 = vec4(_5779, _5781, -_5781, _5779);
                    }
                    else
                    {
                        _5757 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5793 = ((_5489.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5795 = _5793.x;
                    float _5798 = _5793.y;
                    _5491 = _5737 + vec2((_5757.x * _5795) + (_5757.z * _5798), (_5757.y * _5795) + (_5757.w * _5798));
                }
                else
                {
                    _5491 = _5737;
                }
            }
            else
            {
                _5491 = _5737;
            }
            _5490 = texture(tex1, _5491);
        }
        else
        {
            _5490 = vec4(1.0);
        }
    }
    else
    {
        _5490 = vec4(1.0);
    }
    bool _5549 = STAGES > 2;
    vec4 _5492;
    if (_5549)
    {
        if (S2_TEX != 0)
        {
            vec2 _5807;
            if (S2_UV == 1)
            {
                _5807 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5807 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5807 = vUv3;
                    }
                    else
                    {
                        _5807 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5827;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5846 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5849 = cos(_5846) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5851 = sin(_5846) * SceneMaterial_1.gStageBump.data[1].x;
                        _5827 = vec4(_5849, _5851, -_5851, _5849);
                    }
                    else
                    {
                        _5827 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5863 = ((_5490.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5865 = _5863.x;
                    float _5868 = _5863.y;
                    _5491 = _5807 + vec2((_5827.x * _5865) + (_5827.z * _5868), (_5827.y * _5865) + (_5827.w * _5868));
                }
                else
                {
                    _5491 = _5807;
                }
            }
            else
            {
                _5491 = _5807;
            }
            _5492 = texture(tex2, _5491);
        }
        else
        {
            _5492 = vec4(1.0);
        }
    }
    else
    {
        _5492 = vec4(1.0);
    }
    bool _5574 = STAGES > 3;
    vec4 _5493;
    if (_5574)
    {
        if (S3_TEX != 0)
        {
            vec2 _5877;
            if (S3_UV == 1)
            {
                _5877 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5877 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5877 = vUv3;
                    }
                    else
                    {
                        _5877 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5897;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5916 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5919 = cos(_5916) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5921 = sin(_5916) * SceneMaterial_1.gStageBump.data[2].x;
                        _5897 = vec4(_5919, _5921, -_5921, _5919);
                    }
                    else
                    {
                        _5897 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5933 = ((_5492.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5935 = _5933.x;
                    float _5938 = _5933.y;
                    _5491 = _5877 + vec2((_5897.x * _5935) + (_5897.z * _5938), (_5897.y * _5935) + (_5897.w * _5938));
                }
                else
                {
                    _5491 = _5877;
                }
            }
            else
            {
                _5491 = _5877;
            }
            _5493 = texture(tex3, _5491);
        }
        else
        {
            _5493 = vec4(1.0);
        }
    }
    else
    {
        _5493 = vec4(1.0);
    }
    if (_5512)
    {
        if (S0_TEX == 2)
        {
            if (_5489.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5524)
    {
        if (S1_TEX == 2)
        {
            if (_5490.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5549)
    {
        if (S2_TEX == 2)
        {
            if (_5492.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5574)
    {
        if (S3_TEX == 2)
        {
            if (_5493.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5494;
    if (_5506)
    {
        _5494 = S0_COLOR_OP != 22;
    }
    else
    {
        _5494 = false;
    }
    vec4 _5947;
    if (_5494)
    {
        vec3 _5996 = clamp(_5489.xyz, vec3(0.0), vec3(1.0));
        vec3 _5964 = _5996 * 12.9200000762939453125;
        vec3 _5968 = (pow(_5996, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5958;
        if (_5996.x <= 0.003130800090730190277099609375)
        {
            _5958 = _5964.x;
        }
        else
        {
            _5958 = _5968.x;
        }
        float _5959;
        if (_5996.y <= 0.003130800090730190277099609375)
        {
            _5959 = _5964.y;
        }
        else
        {
            _5959 = _5968.y;
        }
        float _5960;
        if (_5996.z <= 0.003130800090730190277099609375)
        {
            _5960 = _5964.z;
        }
        else
        {
            _5960 = _5968.z;
        }
        _5947 = vec4(vec3(_5958, _5959, _5960), _5489.w);
    }
    else
    {
        _5947 = _5489;
    }
    bool _5997;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5997 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5997 = false;
    }
    vec4 _5998;
    if (_5997)
    {
        _5998 = vec4(0.0, 0.0, 0.0, _5947.w);
    }
    else
    {
        _5998 = _5947;
    }
    if (_5506)
    {
        _5494 = S1_COLOR_OP != 22;
    }
    else
    {
        _5494 = false;
    }
    vec4 _6025;
    if (_5494)
    {
        vec3 _6074 = clamp(_5490.xyz, vec3(0.0), vec3(1.0));
        vec3 _6042 = _6074 * 12.9200000762939453125;
        vec3 _6046 = (pow(_6074, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6036;
        if (_6074.x <= 0.003130800090730190277099609375)
        {
            _6036 = _6042.x;
        }
        else
        {
            _6036 = _6046.x;
        }
        float _6037;
        if (_6074.y <= 0.003130800090730190277099609375)
        {
            _6037 = _6042.y;
        }
        else
        {
            _6037 = _6046.y;
        }
        float _6038;
        if (_6074.z <= 0.003130800090730190277099609375)
        {
            _6038 = _6042.z;
        }
        else
        {
            _6038 = _6046.z;
        }
        _6025 = vec4(vec3(_6036, _6037, _6038), _5490.w);
    }
    else
    {
        _6025 = _5490;
    }
    bool _6075;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6075 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6075 = false;
    }
    vec4 _6076;
    if (_6075)
    {
        _6076 = vec4(0.0, 0.0, 0.0, _6025.w);
    }
    else
    {
        _6076 = _6025;
    }
    vec4 _5495 = _6076;
    if (_5506)
    {
        _5494 = S2_COLOR_OP != 22;
    }
    else
    {
        _5494 = false;
    }
    vec4 _6103;
    if (_5494)
    {
        vec3 _6152 = clamp(_5492.xyz, vec3(0.0), vec3(1.0));
        vec3 _6120 = _6152 * 12.9200000762939453125;
        vec3 _6124 = (pow(_6152, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6114;
        if (_6152.x <= 0.003130800090730190277099609375)
        {
            _6114 = _6120.x;
        }
        else
        {
            _6114 = _6124.x;
        }
        float _6115;
        if (_6152.y <= 0.003130800090730190277099609375)
        {
            _6115 = _6120.y;
        }
        else
        {
            _6115 = _6124.y;
        }
        float _6116;
        if (_6152.z <= 0.003130800090730190277099609375)
        {
            _6116 = _6120.z;
        }
        else
        {
            _6116 = _6124.z;
        }
        _6103 = vec4(vec3(_6114, _6115, _6116), _5492.w);
    }
    else
    {
        _6103 = _5492;
    }
    bool _6153;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6153 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6153 = false;
    }
    vec4 _6154;
    if (_6153)
    {
        _6154 = vec4(0.0, 0.0, 0.0, _6103.w);
    }
    else
    {
        _6154 = _6103;
    }
    vec4 _5496 = _6154;
    vec4 _6181;
    if (_5506)
    {
        vec3 _6230 = clamp(_5493.xyz, vec3(0.0), vec3(1.0));
        vec3 _6198 = _6230 * 12.9200000762939453125;
        vec3 _6202 = (pow(_6230, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6192;
        if (_6230.x <= 0.003130800090730190277099609375)
        {
            _6192 = _6198.x;
        }
        else
        {
            _6192 = _6202.x;
        }
        float _6193;
        if (_6230.y <= 0.003130800090730190277099609375)
        {
            _6193 = _6198.y;
        }
        else
        {
            _6193 = _6202.y;
        }
        float _6194;
        if (_6230.z <= 0.003130800090730190277099609375)
        {
            _6194 = _6198.z;
        }
        else
        {
            _6194 = _6202.z;
        }
        _6181 = vec4(vec3(_6192, _6193, _6194), _5493.w);
    }
    else
    {
        _6181 = _5493;
    }
    bool _6231;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6231 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6231 = false;
    }
    vec4 _6232;
    if (_6231)
    {
        _6232 = vec4(0.0, 0.0, 0.0, _6181.w);
    }
    else
    {
        _6232 = _6181;
    }
    vec4 _5497 = _6232;
    vec3 _5498 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6275 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6260;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6343;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6362 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6365 = cos(_6362) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6367 = sin(_6362) * SceneMaterial_1.gStageBump.data[0].x;
                    _6343 = vec4(_6365, _6367, -_6367, _6365);
                }
                else
                {
                    _6343 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6379 = ((_5489.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6381 = _6379.x;
                float _6384 = _6379.y;
                _6260 = vec2((_6343.x * _6381) + (_6343.z * _6384), (_6343.y * _6381) + (_6343.w * _6384));
            }
            else
            {
                _6260 = vec2(0.0);
            }
        }
        else
        {
            _6260 = vec2(0.0);
        }
        vec2 _6261;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6393;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6412 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6415 = cos(_6412) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6417 = sin(_6412) * SceneMaterial_1.gStageBump.data[1].x;
                    _6393 = vec4(_6415, _6417, -_6417, _6415);
                }
                else
                {
                    _6393 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6429 = ((_5490.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6431 = _6429.x;
                float _6434 = _6429.y;
                _6261 = vec2((_6393.x * _6431) + (_6393.z * _6434), (_6393.y * _6431) + (_6393.w * _6434));
            }
            else
            {
                _6261 = vec2(0.0);
            }
        }
        else
        {
            _6261 = vec2(0.0);
        }
        vec2 _6262;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6443;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6462 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6465 = cos(_6462) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6467 = sin(_6462) * SceneMaterial_1.gStageBump.data[2].x;
                    _6443 = vec4(_6465, _6467, -_6467, _6465);
                }
                else
                {
                    _6443 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6479 = ((_5492.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6481 = _6479.x;
                float _6484 = _6479.y;
                _6262 = vec2((_6443.x * _6481) + (_6443.z * _6484), (_6443.y * _6481) + (_6443.w * _6484));
            }
            else
            {
                _6262 = vec2(0.0);
            }
        }
        else
        {
            _6262 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6275 == 1)
                {
                    vec3 _6493;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6493 = vNormal.xyz;
                    }
                    else
                    {
                        _6493 = _5511;
                    }
                    if (dot(_6493, vView.xyz) > 0.0)
                    {
                        _6493 = -_6493;
                    }
                    vec3 _6697 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6734 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6738 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6742 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6743 = cross(_6738, _6742);
                    vec3 _6752 = vec3(dot(_6697, _6743), dot(_6697, cross(_6742, _6734)), dot(_6697, cross(_6734, _6738))) / vec3(dot(_6734, _6743));
                    vec3 _6518 = -vView.xyz;
                    vec3 _6843 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6847 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6851 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6852 = cross(_6847, _6851);
                    vec3 _6520 = normalize(vec3(dot(_6518, _6852), dot(_6518, cross(_6851, _6843)), dot(_6518, cross(_6843, _6847))) / vec3(dot(_6843, _6852)));
                    vec3 _6952 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6956 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6960 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6961 = cross(_6956, _6960);
                    vec3 _6523 = normalize(vec3(dot(_6493, _6961), dot(_6493, cross(_6960, _6952)), dot(_6493, cross(_6952, _6956))) / vec3(dot(_6952, _6961)));
                    vec3 _6528 = normalize(vec3(_6523.xy * 0.00999999977648258209228515625, _6523.z));
                    vec3 _6494;
                    if (abs(_6528.z) < 0.89999997615814208984375)
                    {
                        _6494 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6494 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6537 = normalize(cross(_6494, _6528));
                    vec2 _6541 = _6260 * SceneWater_1.gWaterParams.x;
                    vec3 _6549 = normalize((_6528 + (_6537 * _6541.x)) + (cross(_6528, _6537) * _6541.y));
                    vec3 _6551 = reflect(-_6520, _6549);
                    float _6552 = dot(_6551, _6528);
                    vec3 _6495;
                    if (_6552 < 0.0)
                    {
                        _6495 = normalize(_6551 - (_6528 * (2.0 * _6552)));
                    }
                    else
                    {
                        _6495 = _6551;
                    }
                    float _7060 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7082 = vec4(_6752, 1.0);
                    vec3 _7090 = vec3(dot(_7082, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7082, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7082, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7129 = _7090 + (vec3(dot(_6528, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6528, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6528, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7090.z))));
                    vec3 _6576 = normalize(vec3(dot(_6495, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6495, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6495, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7167 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20120;
                    float _20121;
                    float _20122;
                    float _20123;
                    float _20124;
                    do
                    {
                        vec2 _20156 = vec2(0.0);
                        float _20157 = 0.0;
                        float _20158 = 0.0;
                        float _20159 = 0.0;
                        float _20160 = 0.0;
                        bool _7189;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7189 = true;
                        }
                        else
                        {
                            _7189 = _7060 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7189)
                        {
                            _7189 = true;
                        }
                        else
                        {
                            _7189 = _7129.z <= 0.0500000007450580596923828125;
                        }
                        if (_7189)
                        {
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            _20123 = _20159;
                            _20124 = _20160;
                            break;
                        }
                        float _7244 = _6576.z;
                        float _7190;
                        if (_7244 < 0.0)
                        {
                            _7190 = min(SceneWater_1.gWaterSsr.params.z, (_7129.z - 0.0500000007450580596923828125) / (-_7244));
                        }
                        else
                        {
                            _7190 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7190 <= 0.0)
                        {
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            _20123 = _20159;
                            _20124 = _20160;
                            break;
                        }
                        vec3 _7261 = _7129 + (_6576 * _7190);
                        float _7550 = _7129.z;
                        vec3 _7571 = vec3((((vec2(((_7129.x * SceneWater_1.gWaterSsr.projection.x) / _7550) + SceneWater_1.gWaterSsr.projection.z, -(((_7129.y * SceneWater_1.gWaterSsr.projection.y) / _7550) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7550);
                        float _7578 = _7261.z;
                        vec3 _7599 = vec3((((vec2(((_7261.x * SceneWater_1.gWaterSsr.projection.x) / _7578) + SceneWater_1.gWaterSsr.projection.z, -(((_7261.y * SceneWater_1.gWaterSsr.projection.y) / _7578) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7578);
                        vec2 _7271 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7273 = _7571.xy;
                        vec2 _7274 = _7599.xy - _7273;
                        float _7275 = length(_7274);
                        float _7603 = _7274.x;
                        float _7600;
                        if (_7603 > 0.0)
                        {
                            _7600 = min(1.0, (_7271.x - _7571.x) / _7603);
                        }
                        else
                        {
                            if (_7603 < 0.0)
                            {
                                _7600 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7571.x) / _7603);
                            }
                            else
                            {
                                _7600 = 1.0;
                            }
                        }
                        float _7622 = _7274.y;
                        if (_7622 > 0.0)
                        {
                            _7600 = min(_7600, (_7271.y - _7571.y) / _7622);
                        }
                        else
                        {
                            if (_7622 < 0.0)
                            {
                                _7600 = min(_7600, (SceneWater_1.gWaterSsr.viewport.y - _7571.y) / _7622);
                            }
                        }
                        float _7643 = max(_7600, 0.0);
                        if ((_7275 * _7643) < 1.5)
                        {
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            _20123 = _20159;
                            _20124 = _20160;
                            break;
                        }
                        int _7284 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7193 = -1.0;
                        _7189 = true;
                        bool _7191 = false;
                        float _7194 = _7129.z;
                        float _7195 = 0.0;
                        bool _7192 = true;
                        float _7196 = 0.0;
                        int _7197 = 0;
                        int _7198 = 0;
                        float _7286 = _7571.z;
                        float _7291 = float(_7284);
                        float _7295 = _7599.z - _7286;
                        float _7199;
                        float _7200;
                        bool _7201;
                        bool _7202;
                        bool _7203;
                        bool _7204;
                        bool _7205;
                        bool _7206;
                        bool _7207;
                        bool _7211;
                        float _7212;
                        float _7213;
                        for (;;)
                        {
                            if (!(_7197 < 128))
                            {
                                _7199 = -1.0;
                                break;
                            }
                            if (_7198 >= _7284)
                            {
                                _7199 = -1.0;
                                break;
                            }
                            float _7314 = (((float(_7198) + 1.0) - _7167) / _7291) * _7643;
                            float _7316 = 1.0 / mix(_7286, _7599.z, _7314);
                            float _7319 = (_7193 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7189)
                            {
                                _7201 = !_7191;
                            }
                            else
                            {
                                _7201 = false;
                            }
                            if (_7201)
                            {
                                _7202 = _7193 > 0.0;
                            }
                            else
                            {
                                _7202 = false;
                            }
                            if (_7202)
                            {
                                _7203 = _7194 < _7319;
                            }
                            else
                            {
                                _7203 = false;
                            }
                            if (_7203)
                            {
                                _7204 = _7319 < _7316;
                            }
                            else
                            {
                                _7204 = false;
                            }
                            if (_7204)
                            {
                                float _7349 = ((1.0 / _7319) - _7286) / _7295;
                                if (_7349 > _7195)
                                {
                                    _7205 = _7349 < _7314;
                                }
                                else
                                {
                                    _7205 = false;
                                }
                                if (_7205)
                                {
                                    _7199 = _7349;
                                    _7200 = _7319;
                                }
                                else
                                {
                                    _7199 = _7314;
                                    _7200 = _7316;
                                }
                            }
                            else
                            {
                                _7205 = _7204;
                                _7199 = _7314;
                                _7200 = _7316;
                            }
                            if (!_7205)
                            {
                                _7198++;
                            }
                            if ((_7199 * _7275) >= 1.5)
                            {
                                float _7371 = _7199;
                                vec2 _7373 = mix(_7273, _7599.xy, vec2(_7371));
                                vec4 _7653 = texelFetch(tex11, ivec2(int(_7373.x), int(_7373.y)), 0);
                                float _7655 = _7653.w;
                                float _7376 = _7200 - _7655;
                                if (_7376 > 0.0)
                                {
                                    _7206 = _7189;
                                }
                                else
                                {
                                    _7206 = false;
                                }
                                if (_7206)
                                {
                                    _7207 = _7376 < (SceneWater_1.gWaterSsr.params.y + abs(_7200 - _7194));
                                }
                                else
                                {
                                    _7207 = false;
                                }
                                if (_7207)
                                {
                                    float _7208 = _7195;
                                    float _7209 = _7199;
                                    int _7210 = 0;
                                    for (;;)
                                    {
                                        if (!(_7210 < 5))
                                        {
                                            break;
                                        }
                                        float _7407 = (_7208 + _7209) * 0.5;
                                        vec2 _7411 = mix(_7273, _7599.xy, vec2(_7407));
                                        if ((1.0 / mix(_7286, _7599.z, _7407)) > texelFetch(tex11, ivec2(int(_7411.x), int(_7411.y)), 0).w)
                                        {
                                            _7212 = _7208;
                                            _7213 = _7407;
                                        }
                                        else
                                        {
                                            _7212 = _7407;
                                            _7213 = _7209;
                                        }
                                        _7208 = _7212;
                                        _7209 = _7213;
                                        _7210++;
                                        continue;
                                    }
                                    float _7429 = 1.0 / mix(_7286, _7599.z, _7208);
                                    float _7432 = 1.0 / mix(_7286, _7599.z, _7209);
                                    vec2 _7437 = mix(_7273, _7599.xy, vec2(_7209));
                                    if ((_7432 - texelFetch(tex11, ivec2(int(_7437.x), int(_7437.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7432 - _7429)))
                                    {
                                        vec2 _7683 = mix(_7273, _7599.xy, vec2(_7208)) - vec2(0.5);
                                        vec2 _7684 = floor(_7683);
                                        vec2 _7685 = _7683 - _7684;
                                        vec2 _7687 = _7684 + vec2(0.5);
                                        vec2 _7689 = _7684 + vec2(1.5, 0.5);
                                        float _7691 = _7685.x;
                                        vec2 _7693 = _7684 + vec2(0.5, 1.5);
                                        vec2 _7695 = _7684 + vec2(1.5);
                                        float _7447 = _7429 - mix(mix(texelFetch(tex11, ivec2(int(_7687.x), int(_7687.y)), 0).w, texelFetch(tex11, ivec2(int(_7689.x), int(_7689.y)), 0).w, _7691), mix(texelFetch(tex11, ivec2(int(_7693.x), int(_7693.y)), 0).w, texelFetch(tex11, ivec2(int(_7695.x), int(_7695.y)), 0).w, _7691), _7685.y);
                                        vec2 _7751 = mix(_7273, _7599.xy, vec2(_7209)) - vec2(0.5);
                                        vec2 _7752 = floor(_7751);
                                        vec2 _7753 = _7751 - _7752;
                                        vec2 _7755 = _7752 + vec2(0.5);
                                        vec2 _7757 = _7752 + vec2(1.5, 0.5);
                                        float _7759 = _7753.x;
                                        vec2 _7761 = _7752 + vec2(0.5, 1.5);
                                        vec2 _7763 = _7752 + vec2(1.5);
                                        float _7452 = _7432 - mix(mix(texelFetch(tex11, ivec2(int(_7755.x), int(_7755.y)), 0).w, texelFetch(tex11, ivec2(int(_7757.x), int(_7757.y)), 0).w, _7759), mix(texelFetch(tex11, ivec2(int(_7761.x), int(_7761.y)), 0).w, texelFetch(tex11, ivec2(int(_7763.x), int(_7763.y)), 0).w, _7759), _7753.y);
                                        if (_7452 > _7447)
                                        {
                                            _7193 = max(_7208 + ((_7209 - _7208) * clamp((-_7447) / (_7452 - _7447), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7193 = _7209;
                                        }
                                        _7199 = _7193;
                                        break;
                                    }
                                }
                                bool _7472 = _7376 <= 0.0;
                                if (_7192)
                                {
                                    _7211 = _7472;
                                }
                                else
                                {
                                    _7211 = false;
                                }
                                _7192 = _7211;
                                _7193 = _7655;
                                _7189 = _7472;
                            }
                            if (_7192)
                            {
                                _7196 = _7199;
                            }
                            _7191 = _7205;
                            _7194 = _7200;
                            _7195 = _7199;
                            _7197++;
                            continue;
                        }
                        if (_7199 < 0.0)
                        {
                            float _7822 = _7129.z;
                            float _7823 = _7261.z - _7822;
                            float _7816;
                            if (abs(_7823) > 9.9999997473787516355514526367188e-05)
                            {
                                _7816 = clamp(((1.0 / mix(_7286, _7599.z, _7196)) - _7822) / _7823, 0.0, 1.0);
                            }
                            else
                            {
                                _7816 = _7196;
                            }
                            float _7833 = _7816 * _7190;
                            _20160 = _7833;
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            _20123 = _20159;
                            _20124 = _7833;
                            break;
                        }
                        vec2 _20185 = mix(_7273, _7599.xy, vec2(_7199));
                        float _20186 = 1.0 / mix(_7286, _7599.z, _7199);
                        float _7840 = _7129.z;
                        float _7841 = _7261.z - _7840;
                        float _7834;
                        if (abs(_7841) > 9.9999997473787516355514526367188e-05)
                        {
                            _7834 = clamp(((1.0 / mix(_7286, _7599.z, _7199)) - _7840) / _7841, 0.0, 1.0);
                        }
                        else
                        {
                            _7834 = _7199;
                        }
                        float _7851 = _7834 * _7190;
                        float _20187 = _7851;
                        float _20189 = _7851;
                        vec2 _7518 = min(_20185 - SceneWater_1.gWaterSsr.viewport.xy, _7271 - _20185) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7200 = clamp(min(_7518.x, _7518.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7200 = 1.0;
                        }
                        _20120 = _20185;
                        _20121 = _20186;
                        _20122 = _20187;
                        _20123 = ((_7200 * clamp((_7244 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20187 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7060));
                        _20124 = _20189;
                        break;
                    } while(false);
                    vec3 _20086;
                    bool _20087;
                    do
                    {
                        vec3 _20099 = _6495;
                        bool _20100 = false;
                        if (_20122 > 0.0)
                        {
                            vec3 _7865 = (_6752 + (_6495 * _20122)) - SceneWater_1.gWaterProbe.xyz;
                            float _7866 = length(_7865);
                            if (_7866 > 0.5)
                            {
                                vec3 _7870 = _7865 / vec3(_7866);
                                _20099 = _7870;
                                _20086 = _7870;
                                _20087 = _20100;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7898;
                            do
                            {
                                vec3 _7899 = _6752;
                                int _7908 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7908 == 1)
                                {
                                    vec3 _7918 = _7899;
                                    vec2 _7924 = abs(_7918.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7929 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7924.x, _7924.y));
                                    if (_7929 <= 0.0)
                                    {
                                        _7898 = _6495;
                                        break;
                                    }
                                    vec3 _7934 = _7899;
                                    _7934.z = clamp(_7934.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7899 = _7934;
                                    float _7900;
                                    if (abs(_6495.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7900 = _6495.x;
                                    }
                                    else
                                    {
                                        _7900 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7901;
                                    if (abs(_6495.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7901 = _6495.y;
                                    }
                                    else
                                    {
                                        _7901 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7902;
                                    if (abs(_6495.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7902 = _6495.z;
                                    }
                                    else
                                    {
                                        _7902 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7959 = _7900;
                                    vec3 _7962 = vec3(_7959, _7901, _7902);
                                    vec3 _7969 = max((SceneWater_1.gWaterBoxMax.xyz - _7899) / _7962, (SceneWater_1.gWaterBoxMin.xyz - _7899) / _7962);
                                    float _7974 = min(_7969.x, min(_7969.y, _7969.z));
                                    if (_7974 <= 0.0)
                                    {
                                        _7898 = _6495;
                                        break;
                                    }
                                    vec3 _7982 = normalize((_7899 + (_6495 * _7974)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6495.z > 0.0)
                                    {
                                        _7900 = _7929 * clamp((_7982.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7900 = _7929;
                                    }
                                    _7898 = normalize(mix(_6495, _7982, vec3(_7900)));
                                    break;
                                }
                                if (_7908 == 2)
                                {
                                    vec3 _8006;
                                    do
                                    {
                                        vec3 _8010 = _7899 - SceneWater_1.gWaterProbe.xyz;
                                        float _8011 = dot(_8010, _6495);
                                        float _8014 = dot(_8010, _8010) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8014 >= 0.0)
                                        {
                                            _8006 = _6495;
                                            break;
                                        }
                                        _8006 = normalize(_8010 + (_6495 * ((-_8011) + sqrt(max((_8011 * _8011) - _8014, 0.0)))));
                                        break;
                                    } while(false);
                                    _7898 = _8006;
                                    break;
                                }
                                _7898 = _6495;
                                break;
                            } while(false);
                            _20099 = _7898;
                            _20086 = _7898;
                            _20087 = _20100;
                            break;
                        }
                        _8029 = false;
                        vec3 _7855;
                        bool _8030;
                        do
                        {
                            _7855 = _6495;
                            float _8180 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8044 = _6752 - SceneWater_1.gWaterProbe.xyz;
                            float _8046 = max(length(_8044), 0.5);
                            float _8031;
                            if (length(_8044) > 0.5)
                            {
                                _8031 = length(_8044) - textureLod(tex10, vec3(_8044.xzy), 0.0).w;
                            }
                            else
                            {
                                _8031 = -1.0;
                            }
                            float _8032;
                            if (_20124 > 0.0)
                            {
                                vec3 _8058 = _8044 + (_6495 * _20124);
                                vec3 _8211 = vec3(_8058.xzy);
                                vec3 _8213;
                                do
                                {
                                    vec3 _8217 = abs(_8211);
                                    float _8218 = _8217.x;
                                    float _8219 = _8217.y;
                                    float _8222 = max(_8218, max(_8219, _8217.z));
                                    vec3 _8224 = _8211 / vec3(_8222);
                                    vec3 _8239 = (((min(floor(((_8224 * 0.5) + vec3(0.5)) * _8180), vec3(_8180 - 1.0)) + vec3(0.5)) / vec3(_8180)) * 2.0) - vec3(1.0);
                                    if (_8218 >= _8222)
                                    {
                                        _8213 = vec3(_8224.x, _8239.yz);
                                        break;
                                    }
                                    if (_8219 >= _8222)
                                    {
                                        _8213 = vec3(_8239.x, _8224.y, _8239.z);
                                        break;
                                    }
                                    _8213 = vec3(_8239.xy, _8224.z);
                                    break;
                                } while(false);
                                _8031 = _20124;
                                _8032 = length(_8058) - textureLod(tex10, _8213, 0.0).w;
                            }
                            else
                            {
                                float _8055 = _8031;
                                _8031 = 0.0;
                                _8032 = _8055;
                            }
                            int _8033 = 1;
                            bool _8034;
                            float _8039;
                            vec3 _8277;
                            vec3 _8341;
                            for (;;)
                            {
                                bool _8063_ladder_break = false;
                                do
                                {
                                    if (!(_8033 <= 12))
                                    {
                                        _8063_ladder_break = true;
                                        break;
                                    }
                                    float _8072 = float(_8033) * 0.07916666567325592041015625;
                                    float _8075 = (_8046 * _8072) / (1.0 - _8072);
                                    if (_8075 <= _8031)
                                    {
                                        break;
                                    }
                                    vec3 _8081 = _8044 + (_6495 * _8075);
                                    vec3 _8275 = vec3(_8081.xzy);
                                    do
                                    {
                                        vec3 _8281 = abs(_8275);
                                        float _8282 = _8281.x;
                                        float _8283 = _8281.y;
                                        float _8286 = max(_8282, max(_8283, _8281.z));
                                        vec3 _8288 = _8275 / vec3(_8286);
                                        vec3 _8303 = (((min(floor(((_8288 * 0.5) + vec3(0.5)) * _8180), vec3(_8180 - 1.0)) + vec3(0.5)) / vec3(_8180)) * 2.0) - vec3(1.0);
                                        if (_8282 >= _8286)
                                        {
                                            _8277 = vec3(_8288.x, _8303.yz);
                                            break;
                                        }
                                        if (_8283 >= _8286)
                                        {
                                            _8277 = vec3(_8303.x, _8288.y, _8303.z);
                                            break;
                                        }
                                        _8277 = vec3(_8303.xy, _8288.z);
                                        break;
                                    } while(false);
                                    float _8269 = length(_8081) - textureLod(tex10, _8277, 0.0).w;
                                    if (_8269 >= 0.0)
                                    {
                                        _8034 = _8032 < 0.0;
                                    }
                                    else
                                    {
                                        _8034 = false;
                                    }
                                    if (_8034)
                                    {
                                        float _8035 = _8031;
                                        float _8036 = _8075;
                                        float _8037 = _8269;
                                        int _8038 = 0;
                                        for (;;)
                                        {
                                            if (!(_8038 < 5))
                                            {
                                                break;
                                            }
                                            float _8101 = _8036;
                                            float _8103 = (_8035 + _8101) * 0.5;
                                            vec3 _8105 = _8044 + (_6495 * _8103);
                                            vec3 _8339 = vec3(_8105.xzy);
                                            do
                                            {
                                                vec3 _8345 = abs(_8339);
                                                float _8346 = _8345.x;
                                                float _8347 = _8345.y;
                                                float _8350 = max(_8346, max(_8347, _8345.z));
                                                vec3 _8352 = _8339 / vec3(_8350);
                                                vec3 _8367 = (((min(floor(((_8352 * 0.5) + vec3(0.5)) * _8180), vec3(_8180 - 1.0)) + vec3(0.5)) / vec3(_8180)) * 2.0) - vec3(1.0);
                                                if (_8346 >= _8350)
                                                {
                                                    _8341 = vec3(_8352.x, _8367.yz);
                                                    break;
                                                }
                                                if (_8347 >= _8350)
                                                {
                                                    _8341 = vec3(_8367.x, _8352.y, _8367.z);
                                                    break;
                                                }
                                                _8341 = vec3(_8367.xy, _8352.z);
                                                break;
                                            } while(false);
                                            float _8333 = length(_8105) - textureLod(tex10, _8341, 0.0).w;
                                            if (_8333 >= 0.0)
                                            {
                                                _8036 = _8103;
                                                _8037 = _8333;
                                            }
                                            else
                                            {
                                                _8035 = _8103;
                                            }
                                            _8038++;
                                            continue;
                                        }
                                        vec3 _8119 = _8044 + (_6495 * _8036);
                                        if (_8037 <= ((0.5 + ((length(_8119) * 12.0) / _8180)) + (_8036 - _8035)))
                                        {
                                            vec3 _8134 = _8044 + (_6495 * _8035);
                                            float _8396 = length(_8134) - textureLod(tex10, vec3(_8134.xzy), 0.0).w;
                                            float _8411 = length(_8119) - textureLod(tex10, vec3(_8119.xzy), 0.0).w;
                                            if (_8411 > _8396)
                                            {
                                                _8039 = max(_8035 + ((_8036 - _8035) * clamp((-_8396) / (_8411 - _8396), -1.0, 2.0)), 0.5 * _8036);
                                            }
                                            else
                                            {
                                                _8039 = _8036;
                                            }
                                            _7855 = _8044 + (_6495 * _8039);
                                            _8029 = true;
                                            _8030 = true;
                                            _8063_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8031 = _8075;
                                    _8032 = _8269;
                                    break;
                                } while(false);
                                if (_8063_ladder_break)
                                {
                                    break;
                                }
                                _8033++;
                                continue;
                            }
                            if (_8029)
                            {
                                break;
                            }
                            _8029 = true;
                            _8030 = false;
                            break;
                        } while(false);
                        if (_8030)
                        {
                            vec3 _7885 = normalize(_7855);
                            _20099 = _7885;
                            _20086 = _7885;
                            _20087 = _20100;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20100 = true;
                            vec3 _8419;
                            do
                            {
                                vec3 _8423 = _6752 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8424 = dot(_8423, _6495);
                                float _8427 = dot(_8423, _8423) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8427 >= 0.0)
                                {
                                    _8419 = _6495;
                                    break;
                                }
                                _8419 = normalize(_8423 + (_6495 * ((-_8424) + sqrt(max((_8424 * _8424) - _8427, 0.0)))));
                                break;
                            } while(false);
                            _20099 = _8419;
                        }
                        _20086 = _20099;
                        _20087 = _20100;
                        break;
                    } while(false);
                    vec3 _8447 = vec3(_20086.xzy);
                    float _8462 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8464;
                    do
                    {
                        if (_20087)
                        {
                            _8464 = textureLod(tex14, _8447, _8462);
                            break;
                        }
                        _8464 = textureLod(tex10, _8447, _8462);
                        break;
                    } while(false);
                    vec3 _6496;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8484 = vec2(max(_7060, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20059 = _6495;
                        vec3 _20060 = _6528;
                        vec2 _20063 = _8484 * _8484;
                        vec3 _8491 = _6528 - (_6495 * dot(_6528, _6495));
                        float _8492 = length(_8491);
                        vec3 _8479;
                        if (_8492 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6495.z) < 0.89999997615814208984375)
                            {
                                _8479 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8479 = vec3(1.0, 0.0, 0.0);
                            }
                            _8479 = normalize(cross(cross(_6495, _8479), _6495));
                        }
                        else
                        {
                            _8479 = _8491 / vec3(_8492);
                        }
                        vec3 _8513 = cross(_6495, _8479);
                        int _6497 = 0;
                        _6496 = _8464.xyz;
                        vec3 _8523;
                        bool _8524;
                        vec3 _8525;
                        for (;;)
                        {
                            if (!(_6497 < 32))
                            {
                                break;
                            }
                            if (_6497 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8530 = SceneWater_1.gWaterLights.data[_6497].xyz - _6752;
                                float _8531 = length(_8530);
                                if (_8531 < 0.00999999977648258209228515625)
                                {
                                    _8523 = vec3(0.0);
                                    break;
                                }
                                vec3 _8536 = _8530 / vec3(_8531);
                                float _8538 = dot(_8536, _20059);
                                float _8542 = clamp(dot(_8536, _20060) * 20.0, 0.0, 1.0);
                                if (_8538 < 0.001000000047497451305389404296875)
                                {
                                    _8524 = true;
                                }
                                else
                                {
                                    _8524 = _8542 <= 0.0;
                                }
                                if (_8524)
                                {
                                    _8523 = vec3(0.0);
                                    break;
                                }
                                float _8554 = atan(SceneWater_1.gWaterLights.data[_6497].w / max(_8531, 5.0));
                                float _8555 = _8554 * _8554;
                                vec2 _8558 = _20063 + vec2(_8555);
                                vec2 _8565 = vec2(dot(_8536, _8513), dot(_8536, _8479)) / vec2(_8538);
                                float _8566 = _8565.x;
                                float _8568 = _8558.x;
                                float _8571 = _8565.y;
                                float _8573 = _8558.y;
                                float _8575 = (1.0 + ((_8566 * _8566) / _8568)) + ((_8571 * _8571) / _8573);
                                vec3 _8586 = SceneWater_1.gWaterLightColors.data[_6497].xyz * ((_8555 * _8542) / (((((sqrt(_8568 * _8573) * _8575) * _8575) * _8538) * _8538) * _8538));
                                if (max(_8586.x, max(_8586.y, _8586.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8523 = vec3(0.0);
                                    break;
                                }
                                vec3 _8595 = SceneWater_1.gWaterLights.data[_6497].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8596 = length(_8595);
                                if (_8596 > 0.00999999977648258209228515625)
                                {
                                    _8525 = _8586 * clamp(((textureLod(tex10, vec3((_8595 / vec3(_8596)).xzy), 0.0).w - _8596) / max(SceneWater_1.gWaterLightColors.data[_6497].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8525 = _8586;
                                }
                                _8523 = _8525;
                                break;
                            } while(false);
                            _6497++;
                            _6496 += _8523;
                            continue;
                        }
                    }
                    else
                    {
                        _6496 = _8464.xyz;
                    }
                    vec4 _8643;
                    do
                    {
                        if (_20123 <= 0.0)
                        {
                            _8643 = vec4(0.0);
                            break;
                        }
                        float _8660 = ((_7060 * SceneWater_1.gWaterSsr.fade.y) * _20122) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20121, 0.0500000007450580596923828125)));
                        vec3 _8644;
                        if (false)
                        {
                            float _8676 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8685 = clamp(log2(max(max(_8660, _8660 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8645 = 0;
                            _8644 = vec3(0.0);
                            vec3 _8942;
                            float _9097;
                            float _9114;
                            float _9131;
                            for (;;)
                            {
                                if (!(_8645 < 4))
                                {
                                    break;
                                }
                                vec2 _8706 = vec2(_20120.x, clamp(_20120.y + ((((float(_8645) + _7167) * 0.5) - 1.0) * _8660), SceneWater_1.gWaterSsr.viewport.y, _8676));
                                _8941 = false;
                                do
                                {
                                    float _8955 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20121, 0.0500000007450580596923828125)));
                                    vec2 _8958 = _8706 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8943 = 0;
                                    float _8944 = _8685;
                                    float _8945 = 1.0;
                                    vec3 _8946 = vec3(0.0);
                                    vec2 _8960 = _8706 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8943 < 8))
                                        {
                                            break;
                                        }
                                        if (_8944 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8974 = _8944;
                                        vec4 _8975 = textureLod(tex11, _8958, _8974);
                                        float _9102 = (0.25 + (0.0500000007450580596923828125 * _20121)) + (exp2(_8974) * _8955);
                                        float _9104 = abs(_8975.w - _20121);
                                        if (_9104 < (2.0 * _9102))
                                        {
                                            _9097 = clamp(2.0 - (_9104 / _9102), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9097 = 0.0;
                                        }
                                        float _8982 = _8945;
                                        float _8983 = _9097 * _8982;
                                        vec3 _8987 = _8946 + (_8975.xyz * _8983);
                                        float _8989 = _8982 - _8983;
                                        if (_8989 <= 0.001000000047497451305389404296875)
                                        {
                                            _8941 = true;
                                            _8942 = _8987;
                                            break;
                                        }
                                        _8943++;
                                        _8944 -= 1.0;
                                        _8945 = _8989;
                                        _8946 = _8987;
                                        continue;
                                    }
                                    if (_8941)
                                    {
                                        break;
                                    }
                                    vec4 _9004 = textureLod(tex11, _8958, 0.0);
                                    vec4 _8947 = _9004;
                                    float _9119 = (0.25 + (0.0500000007450580596923828125 * _20121)) + _8955;
                                    float _9121 = abs(_9004.w - _20121);
                                    if (_9121 < (2.0 * _9119))
                                    {
                                        _9114 = clamp(2.0 - (_9121 / _9119), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9114 = 0.0;
                                    }
                                    if (_9114 < 1.0)
                                    {
                                        vec2 _9010 = floor(_8960);
                                        vec2 _9011 = _8960 - _9010;
                                        int _8948 = 0;
                                        vec3 _8950 = vec3(0.0);
                                        float _8949 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8948 < 4))
                                            {
                                                break;
                                            }
                                            int _9020 = _8948;
                                            vec2 _9026 = vec2(float(_9020 & 1), float(_9020 >> 1));
                                            vec2 _9029 = (_9010 + _9026) + vec2(0.5);
                                            vec4 _9037 = texelFetch(tex11, ivec2(int(_9029.x), int(_9029.y)), 0);
                                            vec2 _9041 = mix(vec2(1.0) - _9011, _9011, _9026);
                                            float _9136 = (0.25 + (0.0500000007450580596923828125 * _20121)) + _8955;
                                            float _9138 = abs(_9037.w - _20121);
                                            if (_9138 < (2.0 * _9136))
                                            {
                                                _9131 = clamp(2.0 - (_9138 / _9136), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9131 = 0.0;
                                            }
                                            float _9047 = (_9041.x * _9041.y) * _9131;
                                            _8948++;
                                            _8950 += (_9037.xyz * _9047);
                                            _8949 += _9047;
                                            continue;
                                        }
                                        if (_8949 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9067 = _8947;
                                            vec3 _9070 = mix(_8950 / vec3(_8949), _9067.xyz, vec3(_9114));
                                            vec4 _20464 = _9067;
                                            _20464.x = _9070.x;
                                            _20464.y = _9070.y;
                                            _20464.z = _9070.z;
                                            _8947 = _20464;
                                        }
                                    }
                                    _8941 = true;
                                    _8942 = _8946 + (_8947.xyz * _8945);
                                    break;
                                } while(false);
                                _8645++;
                                _8644 += _8942;
                                continue;
                            }
                            _8644 *= vec3(0.25);
                        }
                        else
                        {
                            _8734 = false;
                            vec3 _8735;
                            do
                            {
                                float _8748 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20121, 0.0500000007450580596923828125)));
                                vec2 _8751 = _20120 / SceneWater_1.gWaterSsr.target.xy;
                                int _8736 = 0;
                                float _8737 = clamp(log2(max(_8660, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8738 = 1.0;
                                vec3 _8739 = vec3(0.0);
                                vec2 _8753 = _20120 - vec2(0.5);
                                float _8890;
                                for (;;)
                                {
                                    if (!(_8736 < 8))
                                    {
                                        break;
                                    }
                                    if (_8737 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8767 = _8737;
                                    vec4 _8768 = textureLod(tex11, _8751, _8767);
                                    float _8895 = (0.25 + (0.0500000007450580596923828125 * _20121)) + (exp2(_8767) * _8748);
                                    float _8897 = abs(_8768.w - _20121);
                                    if (_8897 < (2.0 * _8895))
                                    {
                                        _8890 = clamp(2.0 - (_8897 / _8895), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8890 = 0.0;
                                    }
                                    float _8775 = _8738;
                                    float _8776 = _8890 * _8775;
                                    vec3 _8780 = _8739 + (_8768.xyz * _8776);
                                    float _8782 = _8775 - _8776;
                                    if (_8782 <= 0.001000000047497451305389404296875)
                                    {
                                        _8734 = true;
                                        _8735 = _8780;
                                        break;
                                    }
                                    _8736++;
                                    _8737 -= 1.0;
                                    _8738 = _8782;
                                    _8739 = _8780;
                                    continue;
                                }
                                if (_8734)
                                {
                                    break;
                                }
                                vec4 _8797 = textureLod(tex11, _8751, 0.0);
                                vec4 _8740 = _8797;
                                float _8912 = (0.25 + (0.0500000007450580596923828125 * _20121)) + _8748;
                                float _8914 = abs(_8797.w - _20121);
                                float _8907;
                                if (_8914 < (2.0 * _8912))
                                {
                                    _8907 = clamp(2.0 - (_8914 / _8912), 0.0, 1.0);
                                }
                                else
                                {
                                    _8907 = 0.0;
                                }
                                if (_8907 < 1.0)
                                {
                                    vec2 _8803 = floor(_8753);
                                    vec2 _8804 = _8753 - _8803;
                                    int _8741 = 0;
                                    vec3 _8743 = vec3(0.0);
                                    float _8742 = 0.0;
                                    float _8924;
                                    for (;;)
                                    {
                                        if (!(_8741 < 4))
                                        {
                                            break;
                                        }
                                        int _8813 = _8741;
                                        vec2 _8819 = vec2(float(_8813 & 1), float(_8813 >> 1));
                                        vec2 _8822 = (_8803 + _8819) + vec2(0.5);
                                        vec4 _8830 = texelFetch(tex11, ivec2(int(_8822.x), int(_8822.y)), 0);
                                        vec2 _8834 = mix(vec2(1.0) - _8804, _8804, _8819);
                                        float _8929 = (0.25 + (0.0500000007450580596923828125 * _20121)) + _8748;
                                        float _8931 = abs(_8830.w - _20121);
                                        if (_8931 < (2.0 * _8929))
                                        {
                                            _8924 = clamp(2.0 - (_8931 / _8929), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8924 = 0.0;
                                        }
                                        float _8840 = (_8834.x * _8834.y) * _8924;
                                        _8741++;
                                        _8743 += (_8830.xyz * _8840);
                                        _8742 += _8840;
                                        continue;
                                    }
                                    if (_8742 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8860 = _8740;
                                        vec3 _8863 = mix(_8743 / vec3(_8742), _8860.xyz, vec3(_8907));
                                        vec4 _20458 = _8860;
                                        _20458.x = _8863.x;
                                        _20458.y = _8863.y;
                                        _20458.z = _8863.z;
                                        _8740 = _20458;
                                    }
                                }
                                _8734 = true;
                                _8735 = _8739 + (_8740.xyz * _8738);
                                break;
                            } while(false);
                            _8644 = _8735;
                        }
                        _8643 = vec4(_8644, _20123);
                        break;
                    } while(false);
                    vec3 _9167;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9167 = _8643.xyz * _8643.w;
                            break;
                        }
                        _9167 = mix(_6496, _8643.xyz, vec3(_8643.w));
                        break;
                    } while(false);
                    float _6659 = 1.0 - clamp(dot(_6549, _6520), 0.0, 1.0);
                    float _6660 = _6659 * _6659;
                    float _6498;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6498 = 1.0;
                    }
                    else
                    {
                        _6498 = _5495.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6660) * _6660) * _6659), SceneWater_1.gWaterParams.y);
                    }
                    _5498 = max(_9167 - vec3(1.0), vec3(0.0)) * _6498;
                    vec3 _9223 = clamp(_9167, vec3(0.0), vec3(1.0));
                    vec3 _9191 = _9223 * 12.9200000762939453125;
                    vec3 _9195 = (pow(_9223, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9185;
                    if (_9223.x <= 0.003130800090730190277099609375)
                    {
                        _9185 = _9191.x;
                    }
                    else
                    {
                        _9185 = _9195.x;
                    }
                    float _9186;
                    if (_9223.y <= 0.003130800090730190277099609375)
                    {
                        _9186 = _9191.y;
                    }
                    else
                    {
                        _9186 = _9195.y;
                    }
                    float _9187;
                    if (_9223.z <= 0.003130800090730190277099609375)
                    {
                        _9187 = _9191.z;
                    }
                    else
                    {
                        _9187 = _9195.z;
                    }
                    _5495 = vec4(vec3(_9185, _9186, _9187), _6498);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6275 == 2)
                {
                    vec3 _9224;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9224 = vNormal.xyz;
                    }
                    else
                    {
                        _9224 = _5511;
                    }
                    if (dot(_9224, vView.xyz) > 0.0)
                    {
                        _9224 = -_9224;
                    }
                    vec3 _9428 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9464 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9468 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9472 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9473 = cross(_9468, _9472);
                    vec3 _9482 = vec3(dot(_9428, _9473), dot(_9428, cross(_9472, _9464)), dot(_9428, cross(_9464, _9468))) / vec3(dot(_9464, _9473));
                    vec3 _9249 = -vView.xyz;
                    vec3 _9573 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9577 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9581 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9582 = cross(_9577, _9581);
                    vec3 _9251 = normalize(vec3(dot(_9249, _9582), dot(_9249, cross(_9581, _9573)), dot(_9249, cross(_9573, _9577))) / vec3(dot(_9573, _9582)));
                    vec3 _9682 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9686 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9690 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9691 = cross(_9686, _9690);
                    vec3 _9254 = normalize(vec3(dot(_9224, _9691), dot(_9224, cross(_9690, _9682)), dot(_9224, cross(_9682, _9686))) / vec3(dot(_9682, _9691)));
                    vec3 _9259 = normalize(vec3(_9254.xy * 0.00999999977648258209228515625, _9254.z));
                    vec3 _9225;
                    if (abs(_9259.z) < 0.89999997615814208984375)
                    {
                        _9225 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9225 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9268 = normalize(cross(_9225, _9259));
                    vec2 _9272 = _6261 * SceneWater_1.gWaterParams.x;
                    vec3 _9280 = normalize((_9259 + (_9268 * _9272.x)) + (cross(_9259, _9268) * _9272.y));
                    vec3 _9282 = reflect(-_9251, _9280);
                    float _9283 = dot(_9282, _9259);
                    vec3 _9226;
                    if (_9283 < 0.0)
                    {
                        _9226 = normalize(_9282 - (_9259 * (2.0 * _9283)));
                    }
                    else
                    {
                        _9226 = _9282;
                    }
                    float _9790 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9811 = vec4(_9482, 1.0);
                    vec3 _9819 = vec3(dot(_9811, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9811, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9811, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9858 = _9819 + (vec3(dot(_9259, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9259, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9259, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9819.z))));
                    vec3 _9307 = normalize(vec3(dot(_9226, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9226, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9226, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9896 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19862;
                    float _19863;
                    float _19864;
                    float _19865;
                    float _19866;
                    do
                    {
                        vec2 _19898 = vec2(0.0);
                        float _19899 = 0.0;
                        float _19900 = 0.0;
                        float _19901 = 0.0;
                        float _19902 = 0.0;
                        bool _9918;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9918 = true;
                        }
                        else
                        {
                            _9918 = _9790 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9918)
                        {
                            _9918 = true;
                        }
                        else
                        {
                            _9918 = _9858.z <= 0.0500000007450580596923828125;
                        }
                        if (_9918)
                        {
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            _19865 = _19901;
                            _19866 = _19902;
                            break;
                        }
                        float _9973 = _9307.z;
                        float _9919;
                        if (_9973 < 0.0)
                        {
                            _9919 = min(SceneWater_1.gWaterSsr.params.z, (_9858.z - 0.0500000007450580596923828125) / (-_9973));
                        }
                        else
                        {
                            _9919 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9919 <= 0.0)
                        {
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            _19865 = _19901;
                            _19866 = _19902;
                            break;
                        }
                        vec3 _9990 = _9858 + (_9307 * _9919);
                        float _10279 = _9858.z;
                        vec3 _10300 = vec3((((vec2(((_9858.x * SceneWater_1.gWaterSsr.projection.x) / _10279) + SceneWater_1.gWaterSsr.projection.z, -(((_9858.y * SceneWater_1.gWaterSsr.projection.y) / _10279) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10279);
                        float _10307 = _9990.z;
                        vec3 _10328 = vec3((((vec2(((_9990.x * SceneWater_1.gWaterSsr.projection.x) / _10307) + SceneWater_1.gWaterSsr.projection.z, -(((_9990.y * SceneWater_1.gWaterSsr.projection.y) / _10307) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10307);
                        vec2 _10000 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10002 = _10300.xy;
                        vec2 _10003 = _10328.xy - _10002;
                        float _10004 = length(_10003);
                        float _10332 = _10003.x;
                        float _10329;
                        if (_10332 > 0.0)
                        {
                            _10329 = min(1.0, (_10000.x - _10300.x) / _10332);
                        }
                        else
                        {
                            if (_10332 < 0.0)
                            {
                                _10329 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10300.x) / _10332);
                            }
                            else
                            {
                                _10329 = 1.0;
                            }
                        }
                        float _10351 = _10003.y;
                        if (_10351 > 0.0)
                        {
                            _10329 = min(_10329, (_10000.y - _10300.y) / _10351);
                        }
                        else
                        {
                            if (_10351 < 0.0)
                            {
                                _10329 = min(_10329, (SceneWater_1.gWaterSsr.viewport.y - _10300.y) / _10351);
                            }
                        }
                        float _10372 = max(_10329, 0.0);
                        if ((_10004 * _10372) < 1.5)
                        {
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            _19865 = _19901;
                            _19866 = _19902;
                            break;
                        }
                        int _10013 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9922 = -1.0;
                        _9918 = true;
                        bool _9920 = false;
                        float _9923 = _9858.z;
                        float _9924 = 0.0;
                        bool _9921 = true;
                        float _9925 = 0.0;
                        int _9926 = 0;
                        int _9927 = 0;
                        float _10015 = _10300.z;
                        float _10020 = float(_10013);
                        float _10024 = _10328.z - _10015;
                        float _9928;
                        float _9929;
                        bool _9930;
                        bool _9931;
                        bool _9932;
                        bool _9933;
                        bool _9934;
                        bool _9935;
                        bool _9936;
                        bool _9940;
                        float _9941;
                        float _9942;
                        for (;;)
                        {
                            if (!(_9926 < 128))
                            {
                                _9928 = -1.0;
                                break;
                            }
                            if (_9927 >= _10013)
                            {
                                _9928 = -1.0;
                                break;
                            }
                            float _10043 = (((float(_9927) + 1.0) - _9896) / _10020) * _10372;
                            float _10045 = 1.0 / mix(_10015, _10328.z, _10043);
                            float _10048 = (_9922 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9918)
                            {
                                _9930 = !_9920;
                            }
                            else
                            {
                                _9930 = false;
                            }
                            if (_9930)
                            {
                                _9931 = _9922 > 0.0;
                            }
                            else
                            {
                                _9931 = false;
                            }
                            if (_9931)
                            {
                                _9932 = _9923 < _10048;
                            }
                            else
                            {
                                _9932 = false;
                            }
                            if (_9932)
                            {
                                _9933 = _10048 < _10045;
                            }
                            else
                            {
                                _9933 = false;
                            }
                            if (_9933)
                            {
                                float _10078 = ((1.0 / _10048) - _10015) / _10024;
                                if (_10078 > _9924)
                                {
                                    _9934 = _10078 < _10043;
                                }
                                else
                                {
                                    _9934 = false;
                                }
                                if (_9934)
                                {
                                    _9928 = _10078;
                                    _9929 = _10048;
                                }
                                else
                                {
                                    _9928 = _10043;
                                    _9929 = _10045;
                                }
                            }
                            else
                            {
                                _9934 = _9933;
                                _9928 = _10043;
                                _9929 = _10045;
                            }
                            if (!_9934)
                            {
                                _9927++;
                            }
                            if ((_9928 * _10004) >= 1.5)
                            {
                                float _10100 = _9928;
                                vec2 _10102 = mix(_10002, _10328.xy, vec2(_10100));
                                vec4 _10382 = texelFetch(tex11, ivec2(int(_10102.x), int(_10102.y)), 0);
                                float _10384 = _10382.w;
                                float _10105 = _9929 - _10384;
                                if (_10105 > 0.0)
                                {
                                    _9935 = _9918;
                                }
                                else
                                {
                                    _9935 = false;
                                }
                                if (_9935)
                                {
                                    _9936 = _10105 < (SceneWater_1.gWaterSsr.params.y + abs(_9929 - _9923));
                                }
                                else
                                {
                                    _9936 = false;
                                }
                                if (_9936)
                                {
                                    float _9937 = _9924;
                                    float _9938 = _9928;
                                    int _9939 = 0;
                                    for (;;)
                                    {
                                        if (!(_9939 < 5))
                                        {
                                            break;
                                        }
                                        float _10136 = (_9937 + _9938) * 0.5;
                                        vec2 _10140 = mix(_10002, _10328.xy, vec2(_10136));
                                        if ((1.0 / mix(_10015, _10328.z, _10136)) > texelFetch(tex11, ivec2(int(_10140.x), int(_10140.y)), 0).w)
                                        {
                                            _9941 = _9937;
                                            _9942 = _10136;
                                        }
                                        else
                                        {
                                            _9941 = _10136;
                                            _9942 = _9938;
                                        }
                                        _9937 = _9941;
                                        _9938 = _9942;
                                        _9939++;
                                        continue;
                                    }
                                    float _10158 = 1.0 / mix(_10015, _10328.z, _9937);
                                    float _10161 = 1.0 / mix(_10015, _10328.z, _9938);
                                    vec2 _10166 = mix(_10002, _10328.xy, vec2(_9938));
                                    if ((_10161 - texelFetch(tex11, ivec2(int(_10166.x), int(_10166.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10161 - _10158)))
                                    {
                                        vec2 _10412 = mix(_10002, _10328.xy, vec2(_9937)) - vec2(0.5);
                                        vec2 _10413 = floor(_10412);
                                        vec2 _10414 = _10412 - _10413;
                                        vec2 _10416 = _10413 + vec2(0.5);
                                        vec2 _10418 = _10413 + vec2(1.5, 0.5);
                                        float _10420 = _10414.x;
                                        vec2 _10422 = _10413 + vec2(0.5, 1.5);
                                        vec2 _10424 = _10413 + vec2(1.5);
                                        float _10176 = _10158 - mix(mix(texelFetch(tex11, ivec2(int(_10416.x), int(_10416.y)), 0).w, texelFetch(tex11, ivec2(int(_10418.x), int(_10418.y)), 0).w, _10420), mix(texelFetch(tex11, ivec2(int(_10422.x), int(_10422.y)), 0).w, texelFetch(tex11, ivec2(int(_10424.x), int(_10424.y)), 0).w, _10420), _10414.y);
                                        vec2 _10480 = mix(_10002, _10328.xy, vec2(_9938)) - vec2(0.5);
                                        vec2 _10481 = floor(_10480);
                                        vec2 _10482 = _10480 - _10481;
                                        vec2 _10484 = _10481 + vec2(0.5);
                                        vec2 _10486 = _10481 + vec2(1.5, 0.5);
                                        float _10488 = _10482.x;
                                        vec2 _10490 = _10481 + vec2(0.5, 1.5);
                                        vec2 _10492 = _10481 + vec2(1.5);
                                        float _10181 = _10161 - mix(mix(texelFetch(tex11, ivec2(int(_10484.x), int(_10484.y)), 0).w, texelFetch(tex11, ivec2(int(_10486.x), int(_10486.y)), 0).w, _10488), mix(texelFetch(tex11, ivec2(int(_10490.x), int(_10490.y)), 0).w, texelFetch(tex11, ivec2(int(_10492.x), int(_10492.y)), 0).w, _10488), _10482.y);
                                        if (_10181 > _10176)
                                        {
                                            _9922 = max(_9937 + ((_9938 - _9937) * clamp((-_10176) / (_10181 - _10176), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9922 = _9938;
                                        }
                                        _9928 = _9922;
                                        break;
                                    }
                                }
                                bool _10201 = _10105 <= 0.0;
                                if (_9921)
                                {
                                    _9940 = _10201;
                                }
                                else
                                {
                                    _9940 = false;
                                }
                                _9921 = _9940;
                                _9922 = _10384;
                                _9918 = _10201;
                            }
                            if (_9921)
                            {
                                _9925 = _9928;
                            }
                            _9920 = _9934;
                            _9923 = _9929;
                            _9924 = _9928;
                            _9926++;
                            continue;
                        }
                        if (_9928 < 0.0)
                        {
                            float _10551 = _9858.z;
                            float _10552 = _9990.z - _10551;
                            float _10545;
                            if (abs(_10552) > 9.9999997473787516355514526367188e-05)
                            {
                                _10545 = clamp(((1.0 / mix(_10015, _10328.z, _9925)) - _10551) / _10552, 0.0, 1.0);
                            }
                            else
                            {
                                _10545 = _9925;
                            }
                            float _10562 = _10545 * _9919;
                            _19902 = _10562;
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            _19865 = _19901;
                            _19866 = _10562;
                            break;
                        }
                        vec2 _19927 = mix(_10002, _10328.xy, vec2(_9928));
                        float _19928 = 1.0 / mix(_10015, _10328.z, _9928);
                        float _10569 = _9858.z;
                        float _10570 = _9990.z - _10569;
                        float _10563;
                        if (abs(_10570) > 9.9999997473787516355514526367188e-05)
                        {
                            _10563 = clamp(((1.0 / mix(_10015, _10328.z, _9928)) - _10569) / _10570, 0.0, 1.0);
                        }
                        else
                        {
                            _10563 = _9928;
                        }
                        float _10580 = _10563 * _9919;
                        float _19929 = _10580;
                        float _19931 = _10580;
                        vec2 _10247 = min(_19927 - SceneWater_1.gWaterSsr.viewport.xy, _10000 - _19927) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9929 = clamp(min(_10247.x, _10247.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9929 = 1.0;
                        }
                        _19862 = _19927;
                        _19863 = _19928;
                        _19864 = _19929;
                        _19865 = ((_9929 * clamp((_9973 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19929 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9790));
                        _19866 = _19931;
                        break;
                    } while(false);
                    vec3 _19828;
                    bool _19829;
                    do
                    {
                        vec3 _19841 = _9226;
                        bool _19842 = false;
                        if (_19864 > 0.0)
                        {
                            vec3 _10594 = (_9482 + (_9226 * _19864)) - SceneWater_1.gWaterProbe.xyz;
                            float _10595 = length(_10594);
                            if (_10595 > 0.5)
                            {
                                vec3 _10599 = _10594 / vec3(_10595);
                                _19841 = _10599;
                                _19828 = _10599;
                                _19829 = _19842;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10627;
                            do
                            {
                                vec3 _10628 = _9482;
                                int _10637 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10637 == 1)
                                {
                                    vec3 _10647 = _10628;
                                    vec2 _10653 = abs(_10647.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10658 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10653.x, _10653.y));
                                    if (_10658 <= 0.0)
                                    {
                                        _10627 = _9226;
                                        break;
                                    }
                                    vec3 _10663 = _10628;
                                    _10663.z = clamp(_10663.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10628 = _10663;
                                    float _10629;
                                    if (abs(_9226.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10629 = _9226.x;
                                    }
                                    else
                                    {
                                        _10629 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10630;
                                    if (abs(_9226.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10630 = _9226.y;
                                    }
                                    else
                                    {
                                        _10630 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10631;
                                    if (abs(_9226.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10631 = _9226.z;
                                    }
                                    else
                                    {
                                        _10631 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10688 = _10629;
                                    vec3 _10691 = vec3(_10688, _10630, _10631);
                                    vec3 _10698 = max((SceneWater_1.gWaterBoxMax.xyz - _10628) / _10691, (SceneWater_1.gWaterBoxMin.xyz - _10628) / _10691);
                                    float _10703 = min(_10698.x, min(_10698.y, _10698.z));
                                    if (_10703 <= 0.0)
                                    {
                                        _10627 = _9226;
                                        break;
                                    }
                                    vec3 _10711 = normalize((_10628 + (_9226 * _10703)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9226.z > 0.0)
                                    {
                                        _10629 = _10658 * clamp((_10711.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10629 = _10658;
                                    }
                                    _10627 = normalize(mix(_9226, _10711, vec3(_10629)));
                                    break;
                                }
                                if (_10637 == 2)
                                {
                                    vec3 _10735;
                                    do
                                    {
                                        vec3 _10739 = _10628 - SceneWater_1.gWaterProbe.xyz;
                                        float _10740 = dot(_10739, _9226);
                                        float _10743 = dot(_10739, _10739) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10743 >= 0.0)
                                        {
                                            _10735 = _9226;
                                            break;
                                        }
                                        _10735 = normalize(_10739 + (_9226 * ((-_10740) + sqrt(max((_10740 * _10740) - _10743, 0.0)))));
                                        break;
                                    } while(false);
                                    _10627 = _10735;
                                    break;
                                }
                                _10627 = _9226;
                                break;
                            } while(false);
                            _19841 = _10627;
                            _19828 = _10627;
                            _19829 = _19842;
                            break;
                        }
                        _10758 = false;
                        vec3 _10584;
                        bool _10759;
                        do
                        {
                            _10584 = _9226;
                            float _10909 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10773 = _9482 - SceneWater_1.gWaterProbe.xyz;
                            float _10775 = max(length(_10773), 0.5);
                            float _10760;
                            if (length(_10773) > 0.5)
                            {
                                _10760 = length(_10773) - textureLod(tex10, vec3(_10773.xzy), 0.0).w;
                            }
                            else
                            {
                                _10760 = -1.0;
                            }
                            float _10761;
                            if (_19866 > 0.0)
                            {
                                vec3 _10787 = _10773 + (_9226 * _19866);
                                vec3 _10940 = vec3(_10787.xzy);
                                vec3 _10942;
                                do
                                {
                                    vec3 _10946 = abs(_10940);
                                    float _10947 = _10946.x;
                                    float _10948 = _10946.y;
                                    float _10951 = max(_10947, max(_10948, _10946.z));
                                    vec3 _10953 = _10940 / vec3(_10951);
                                    vec3 _10968 = (((min(floor(((_10953 * 0.5) + vec3(0.5)) * _10909), vec3(_10909 - 1.0)) + vec3(0.5)) / vec3(_10909)) * 2.0) - vec3(1.0);
                                    if (_10947 >= _10951)
                                    {
                                        _10942 = vec3(_10953.x, _10968.yz);
                                        break;
                                    }
                                    if (_10948 >= _10951)
                                    {
                                        _10942 = vec3(_10968.x, _10953.y, _10968.z);
                                        break;
                                    }
                                    _10942 = vec3(_10968.xy, _10953.z);
                                    break;
                                } while(false);
                                _10760 = _19866;
                                _10761 = length(_10787) - textureLod(tex10, _10942, 0.0).w;
                            }
                            else
                            {
                                float _10784 = _10760;
                                _10760 = 0.0;
                                _10761 = _10784;
                            }
                            int _10762 = 1;
                            bool _10763;
                            float _10768;
                            vec3 _11006;
                            vec3 _11070;
                            for (;;)
                            {
                                bool _10792_ladder_break = false;
                                do
                                {
                                    if (!(_10762 <= 12))
                                    {
                                        _10792_ladder_break = true;
                                        break;
                                    }
                                    float _10801 = float(_10762) * 0.07916666567325592041015625;
                                    float _10804 = (_10775 * _10801) / (1.0 - _10801);
                                    if (_10804 <= _10760)
                                    {
                                        break;
                                    }
                                    vec3 _10810 = _10773 + (_9226 * _10804);
                                    vec3 _11004 = vec3(_10810.xzy);
                                    do
                                    {
                                        vec3 _11010 = abs(_11004);
                                        float _11011 = _11010.x;
                                        float _11012 = _11010.y;
                                        float _11015 = max(_11011, max(_11012, _11010.z));
                                        vec3 _11017 = _11004 / vec3(_11015);
                                        vec3 _11032 = (((min(floor(((_11017 * 0.5) + vec3(0.5)) * _10909), vec3(_10909 - 1.0)) + vec3(0.5)) / vec3(_10909)) * 2.0) - vec3(1.0);
                                        if (_11011 >= _11015)
                                        {
                                            _11006 = vec3(_11017.x, _11032.yz);
                                            break;
                                        }
                                        if (_11012 >= _11015)
                                        {
                                            _11006 = vec3(_11032.x, _11017.y, _11032.z);
                                            break;
                                        }
                                        _11006 = vec3(_11032.xy, _11017.z);
                                        break;
                                    } while(false);
                                    float _10998 = length(_10810) - textureLod(tex10, _11006, 0.0).w;
                                    if (_10998 >= 0.0)
                                    {
                                        _10763 = _10761 < 0.0;
                                    }
                                    else
                                    {
                                        _10763 = false;
                                    }
                                    if (_10763)
                                    {
                                        float _10764 = _10760;
                                        float _10765 = _10804;
                                        float _10766 = _10998;
                                        int _10767 = 0;
                                        for (;;)
                                        {
                                            if (!(_10767 < 5))
                                            {
                                                break;
                                            }
                                            float _10830 = _10765;
                                            float _10832 = (_10764 + _10830) * 0.5;
                                            vec3 _10834 = _10773 + (_9226 * _10832);
                                            vec3 _11068 = vec3(_10834.xzy);
                                            do
                                            {
                                                vec3 _11074 = abs(_11068);
                                                float _11075 = _11074.x;
                                                float _11076 = _11074.y;
                                                float _11079 = max(_11075, max(_11076, _11074.z));
                                                vec3 _11081 = _11068 / vec3(_11079);
                                                vec3 _11096 = (((min(floor(((_11081 * 0.5) + vec3(0.5)) * _10909), vec3(_10909 - 1.0)) + vec3(0.5)) / vec3(_10909)) * 2.0) - vec3(1.0);
                                                if (_11075 >= _11079)
                                                {
                                                    _11070 = vec3(_11081.x, _11096.yz);
                                                    break;
                                                }
                                                if (_11076 >= _11079)
                                                {
                                                    _11070 = vec3(_11096.x, _11081.y, _11096.z);
                                                    break;
                                                }
                                                _11070 = vec3(_11096.xy, _11081.z);
                                                break;
                                            } while(false);
                                            float _11062 = length(_10834) - textureLod(tex10, _11070, 0.0).w;
                                            if (_11062 >= 0.0)
                                            {
                                                _10765 = _10832;
                                                _10766 = _11062;
                                            }
                                            else
                                            {
                                                _10764 = _10832;
                                            }
                                            _10767++;
                                            continue;
                                        }
                                        vec3 _10848 = _10773 + (_9226 * _10765);
                                        if (_10766 <= ((0.5 + ((length(_10848) * 12.0) / _10909)) + (_10765 - _10764)))
                                        {
                                            vec3 _10863 = _10773 + (_9226 * _10764);
                                            float _11125 = length(_10863) - textureLod(tex10, vec3(_10863.xzy), 0.0).w;
                                            float _11140 = length(_10848) - textureLod(tex10, vec3(_10848.xzy), 0.0).w;
                                            if (_11140 > _11125)
                                            {
                                                _10768 = max(_10764 + ((_10765 - _10764) * clamp((-_11125) / (_11140 - _11125), -1.0, 2.0)), 0.5 * _10765);
                                            }
                                            else
                                            {
                                                _10768 = _10765;
                                            }
                                            _10584 = _10773 + (_9226 * _10768);
                                            _10758 = true;
                                            _10759 = true;
                                            _10792_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10760 = _10804;
                                    _10761 = _10998;
                                    break;
                                } while(false);
                                if (_10792_ladder_break)
                                {
                                    break;
                                }
                                _10762++;
                                continue;
                            }
                            if (_10758)
                            {
                                break;
                            }
                            _10758 = true;
                            _10759 = false;
                            break;
                        } while(false);
                        if (_10759)
                        {
                            vec3 _10614 = normalize(_10584);
                            _19841 = _10614;
                            _19828 = _10614;
                            _19829 = _19842;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19842 = true;
                            vec3 _11148;
                            do
                            {
                                vec3 _11152 = _9482 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11153 = dot(_11152, _9226);
                                float _11156 = dot(_11152, _11152) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11156 >= 0.0)
                                {
                                    _11148 = _9226;
                                    break;
                                }
                                _11148 = normalize(_11152 + (_9226 * ((-_11153) + sqrt(max((_11153 * _11153) - _11156, 0.0)))));
                                break;
                            } while(false);
                            _19841 = _11148;
                        }
                        _19828 = _19841;
                        _19829 = _19842;
                        break;
                    } while(false);
                    vec3 _11176 = vec3(_19828.xzy);
                    float _11191 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11193;
                    do
                    {
                        if (_19829)
                        {
                            _11193 = textureLod(tex14, _11176, _11191);
                            break;
                        }
                        _11193 = textureLod(tex10, _11176, _11191);
                        break;
                    } while(false);
                    vec3 _9227;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11213 = vec2(max(_9790, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19801 = _9226;
                        vec3 _19802 = _9259;
                        vec2 _19805 = _11213 * _11213;
                        vec3 _11220 = _9259 - (_9226 * dot(_9259, _9226));
                        float _11221 = length(_11220);
                        vec3 _11208;
                        if (_11221 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9226.z) < 0.89999997615814208984375)
                            {
                                _11208 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11208 = vec3(1.0, 0.0, 0.0);
                            }
                            _11208 = normalize(cross(cross(_9226, _11208), _9226));
                        }
                        else
                        {
                            _11208 = _11220 / vec3(_11221);
                        }
                        vec3 _11242 = cross(_9226, _11208);
                        int _9228 = 0;
                        _9227 = _11193.xyz;
                        vec3 _11252;
                        bool _11253;
                        vec3 _11254;
                        for (;;)
                        {
                            if (!(_9228 < 32))
                            {
                                break;
                            }
                            if (_9228 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11259 = SceneWater_1.gWaterLights.data[_9228].xyz - _9482;
                                float _11260 = length(_11259);
                                if (_11260 < 0.00999999977648258209228515625)
                                {
                                    _11252 = vec3(0.0);
                                    break;
                                }
                                vec3 _11265 = _11259 / vec3(_11260);
                                float _11267 = dot(_11265, _19801);
                                float _11271 = clamp(dot(_11265, _19802) * 20.0, 0.0, 1.0);
                                if (_11267 < 0.001000000047497451305389404296875)
                                {
                                    _11253 = true;
                                }
                                else
                                {
                                    _11253 = _11271 <= 0.0;
                                }
                                if (_11253)
                                {
                                    _11252 = vec3(0.0);
                                    break;
                                }
                                float _11283 = atan(SceneWater_1.gWaterLights.data[_9228].w / max(_11260, 5.0));
                                float _11284 = _11283 * _11283;
                                vec2 _11287 = _19805 + vec2(_11284);
                                vec2 _11294 = vec2(dot(_11265, _11242), dot(_11265, _11208)) / vec2(_11267);
                                float _11295 = _11294.x;
                                float _11297 = _11287.x;
                                float _11300 = _11294.y;
                                float _11302 = _11287.y;
                                float _11304 = (1.0 + ((_11295 * _11295) / _11297)) + ((_11300 * _11300) / _11302);
                                vec3 _11315 = SceneWater_1.gWaterLightColors.data[_9228].xyz * ((_11284 * _11271) / (((((sqrt(_11297 * _11302) * _11304) * _11304) * _11267) * _11267) * _11267));
                                if (max(_11315.x, max(_11315.y, _11315.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11252 = vec3(0.0);
                                    break;
                                }
                                vec3 _11324 = SceneWater_1.gWaterLights.data[_9228].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11325 = length(_11324);
                                if (_11325 > 0.00999999977648258209228515625)
                                {
                                    _11254 = _11315 * clamp(((textureLod(tex10, vec3((_11324 / vec3(_11325)).xzy), 0.0).w - _11325) / max(SceneWater_1.gWaterLightColors.data[_9228].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11254 = _11315;
                                }
                                _11252 = _11254;
                                break;
                            } while(false);
                            _9228++;
                            _9227 += _11252;
                            continue;
                        }
                    }
                    else
                    {
                        _9227 = _11193.xyz;
                    }
                    vec4 _11372;
                    do
                    {
                        if (_19865 <= 0.0)
                        {
                            _11372 = vec4(0.0);
                            break;
                        }
                        float _11389 = ((_9790 * SceneWater_1.gWaterSsr.fade.y) * _19864) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19863, 0.0500000007450580596923828125)));
                        vec3 _11373;
                        if (false)
                        {
                            float _11405 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11414 = clamp(log2(max(max(_11389, _11389 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11374 = 0;
                            _11373 = vec3(0.0);
                            vec3 _11671;
                            float _11826;
                            float _11843;
                            float _11860;
                            for (;;)
                            {
                                if (!(_11374 < 4))
                                {
                                    break;
                                }
                                vec2 _11435 = vec2(_19862.x, clamp(_19862.y + ((((float(_11374) + _9896) * 0.5) - 1.0) * _11389), SceneWater_1.gWaterSsr.viewport.y, _11405));
                                _11670 = false;
                                do
                                {
                                    float _11684 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19863, 0.0500000007450580596923828125)));
                                    vec2 _11687 = _11435 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11672 = 0;
                                    float _11673 = _11414;
                                    float _11674 = 1.0;
                                    vec3 _11675 = vec3(0.0);
                                    vec2 _11689 = _11435 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11672 < 8))
                                        {
                                            break;
                                        }
                                        if (_11673 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11703 = _11673;
                                        vec4 _11704 = textureLod(tex11, _11687, _11703);
                                        float _11831 = (0.25 + (0.0500000007450580596923828125 * _19863)) + (exp2(_11703) * _11684);
                                        float _11833 = abs(_11704.w - _19863);
                                        if (_11833 < (2.0 * _11831))
                                        {
                                            _11826 = clamp(2.0 - (_11833 / _11831), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11826 = 0.0;
                                        }
                                        float _11711 = _11674;
                                        float _11712 = _11826 * _11711;
                                        vec3 _11716 = _11675 + (_11704.xyz * _11712);
                                        float _11718 = _11711 - _11712;
                                        if (_11718 <= 0.001000000047497451305389404296875)
                                        {
                                            _11670 = true;
                                            _11671 = _11716;
                                            break;
                                        }
                                        _11672++;
                                        _11673 -= 1.0;
                                        _11674 = _11718;
                                        _11675 = _11716;
                                        continue;
                                    }
                                    if (_11670)
                                    {
                                        break;
                                    }
                                    vec4 _11733 = textureLod(tex11, _11687, 0.0);
                                    vec4 _11676 = _11733;
                                    float _11848 = (0.25 + (0.0500000007450580596923828125 * _19863)) + _11684;
                                    float _11850 = abs(_11733.w - _19863);
                                    if (_11850 < (2.0 * _11848))
                                    {
                                        _11843 = clamp(2.0 - (_11850 / _11848), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11843 = 0.0;
                                    }
                                    if (_11843 < 1.0)
                                    {
                                        vec2 _11739 = floor(_11689);
                                        vec2 _11740 = _11689 - _11739;
                                        int _11677 = 0;
                                        vec3 _11679 = vec3(0.0);
                                        float _11678 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11677 < 4))
                                            {
                                                break;
                                            }
                                            int _11749 = _11677;
                                            vec2 _11755 = vec2(float(_11749 & 1), float(_11749 >> 1));
                                            vec2 _11758 = (_11739 + _11755) + vec2(0.5);
                                            vec4 _11766 = texelFetch(tex11, ivec2(int(_11758.x), int(_11758.y)), 0);
                                            vec2 _11770 = mix(vec2(1.0) - _11740, _11740, _11755);
                                            float _11865 = (0.25 + (0.0500000007450580596923828125 * _19863)) + _11684;
                                            float _11867 = abs(_11766.w - _19863);
                                            if (_11867 < (2.0 * _11865))
                                            {
                                                _11860 = clamp(2.0 - (_11867 / _11865), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11860 = 0.0;
                                            }
                                            float _11776 = (_11770.x * _11770.y) * _11860;
                                            _11677++;
                                            _11679 += (_11766.xyz * _11776);
                                            _11678 += _11776;
                                            continue;
                                        }
                                        if (_11678 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11796 = _11676;
                                            vec3 _11799 = mix(_11679 / vec3(_11678), _11796.xyz, vec3(_11843));
                                            vec4 _20478 = _11796;
                                            _20478.x = _11799.x;
                                            _20478.y = _11799.y;
                                            _20478.z = _11799.z;
                                            _11676 = _20478;
                                        }
                                    }
                                    _11670 = true;
                                    _11671 = _11675 + (_11676.xyz * _11674);
                                    break;
                                } while(false);
                                _11374++;
                                _11373 += _11671;
                                continue;
                            }
                            _11373 *= vec3(0.25);
                        }
                        else
                        {
                            _11463 = false;
                            vec3 _11464;
                            do
                            {
                                float _11477 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19863, 0.0500000007450580596923828125)));
                                vec2 _11480 = _19862 / SceneWater_1.gWaterSsr.target.xy;
                                int _11465 = 0;
                                float _11466 = clamp(log2(max(_11389, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11467 = 1.0;
                                vec3 _11468 = vec3(0.0);
                                vec2 _11482 = _19862 - vec2(0.5);
                                float _11619;
                                for (;;)
                                {
                                    if (!(_11465 < 8))
                                    {
                                        break;
                                    }
                                    if (_11466 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11496 = _11466;
                                    vec4 _11497 = textureLod(tex11, _11480, _11496);
                                    float _11624 = (0.25 + (0.0500000007450580596923828125 * _19863)) + (exp2(_11496) * _11477);
                                    float _11626 = abs(_11497.w - _19863);
                                    if (_11626 < (2.0 * _11624))
                                    {
                                        _11619 = clamp(2.0 - (_11626 / _11624), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11619 = 0.0;
                                    }
                                    float _11504 = _11467;
                                    float _11505 = _11619 * _11504;
                                    vec3 _11509 = _11468 + (_11497.xyz * _11505);
                                    float _11511 = _11504 - _11505;
                                    if (_11511 <= 0.001000000047497451305389404296875)
                                    {
                                        _11463 = true;
                                        _11464 = _11509;
                                        break;
                                    }
                                    _11465++;
                                    _11466 -= 1.0;
                                    _11467 = _11511;
                                    _11468 = _11509;
                                    continue;
                                }
                                if (_11463)
                                {
                                    break;
                                }
                                vec4 _11526 = textureLod(tex11, _11480, 0.0);
                                vec4 _11469 = _11526;
                                float _11641 = (0.25 + (0.0500000007450580596923828125 * _19863)) + _11477;
                                float _11643 = abs(_11526.w - _19863);
                                float _11636;
                                if (_11643 < (2.0 * _11641))
                                {
                                    _11636 = clamp(2.0 - (_11643 / _11641), 0.0, 1.0);
                                }
                                else
                                {
                                    _11636 = 0.0;
                                }
                                if (_11636 < 1.0)
                                {
                                    vec2 _11532 = floor(_11482);
                                    vec2 _11533 = _11482 - _11532;
                                    int _11470 = 0;
                                    vec3 _11472 = vec3(0.0);
                                    float _11471 = 0.0;
                                    float _11653;
                                    for (;;)
                                    {
                                        if (!(_11470 < 4))
                                        {
                                            break;
                                        }
                                        int _11542 = _11470;
                                        vec2 _11548 = vec2(float(_11542 & 1), float(_11542 >> 1));
                                        vec2 _11551 = (_11532 + _11548) + vec2(0.5);
                                        vec4 _11559 = texelFetch(tex11, ivec2(int(_11551.x), int(_11551.y)), 0);
                                        vec2 _11563 = mix(vec2(1.0) - _11533, _11533, _11548);
                                        float _11658 = (0.25 + (0.0500000007450580596923828125 * _19863)) + _11477;
                                        float _11660 = abs(_11559.w - _19863);
                                        if (_11660 < (2.0 * _11658))
                                        {
                                            _11653 = clamp(2.0 - (_11660 / _11658), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11653 = 0.0;
                                        }
                                        float _11569 = (_11563.x * _11563.y) * _11653;
                                        _11470++;
                                        _11472 += (_11559.xyz * _11569);
                                        _11471 += _11569;
                                        continue;
                                    }
                                    if (_11471 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11589 = _11469;
                                        vec3 _11592 = mix(_11472 / vec3(_11471), _11589.xyz, vec3(_11636));
                                        vec4 _20472 = _11589;
                                        _20472.x = _11592.x;
                                        _20472.y = _11592.y;
                                        _20472.z = _11592.z;
                                        _11469 = _20472;
                                    }
                                }
                                _11463 = true;
                                _11464 = _11468 + (_11469.xyz * _11467);
                                break;
                            } while(false);
                            _11373 = _11464;
                        }
                        _11372 = vec4(_11373, _19865);
                        break;
                    } while(false);
                    vec3 _11896;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11896 = _11372.xyz * _11372.w;
                            break;
                        }
                        _11896 = mix(_9227, _11372.xyz, vec3(_11372.w));
                        break;
                    } while(false);
                    float _9390 = 1.0 - clamp(dot(_9280, _9251), 0.0, 1.0);
                    float _9391 = _9390 * _9390;
                    float _9229;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9229 = 1.0;
                    }
                    else
                    {
                        _9229 = _5496.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9391) * _9391) * _9390), SceneWater_1.gWaterParams.y);
                    }
                    _5498 = max(_11896 - vec3(1.0), vec3(0.0)) * _9229;
                    vec3 _11952 = clamp(_11896, vec3(0.0), vec3(1.0));
                    vec3 _11920 = _11952 * 12.9200000762939453125;
                    vec3 _11924 = (pow(_11952, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11914;
                    if (_11952.x <= 0.003130800090730190277099609375)
                    {
                        _11914 = _11920.x;
                    }
                    else
                    {
                        _11914 = _11924.x;
                    }
                    float _11915;
                    if (_11952.y <= 0.003130800090730190277099609375)
                    {
                        _11915 = _11920.y;
                    }
                    else
                    {
                        _11915 = _11924.y;
                    }
                    float _11916;
                    if (_11952.z <= 0.003130800090730190277099609375)
                    {
                        _11916 = _11920.z;
                    }
                    else
                    {
                        _11916 = _11924.z;
                    }
                    _5496 = vec4(vec3(_11914, _11915, _11916), _9229);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6275 == 3)
                {
                    vec3 _11953;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11953 = vNormal.xyz;
                    }
                    else
                    {
                        _11953 = _5511;
                    }
                    if (dot(_11953, vView.xyz) > 0.0)
                    {
                        _11953 = -_11953;
                    }
                    vec3 _12157 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12193 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12197 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12201 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12202 = cross(_12197, _12201);
                    vec3 _12211 = vec3(dot(_12157, _12202), dot(_12157, cross(_12201, _12193)), dot(_12157, cross(_12193, _12197))) / vec3(dot(_12193, _12202));
                    vec3 _11978 = -vView.xyz;
                    vec3 _12302 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12306 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12310 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12311 = cross(_12306, _12310);
                    vec3 _11980 = normalize(vec3(dot(_11978, _12311), dot(_11978, cross(_12310, _12302)), dot(_11978, cross(_12302, _12306))) / vec3(dot(_12302, _12311)));
                    vec3 _12411 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12415 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12419 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12420 = cross(_12415, _12419);
                    vec3 _11983 = normalize(vec3(dot(_11953, _12420), dot(_11953, cross(_12419, _12411)), dot(_11953, cross(_12411, _12415))) / vec3(dot(_12411, _12420)));
                    vec3 _11988 = normalize(vec3(_11983.xy * 0.00999999977648258209228515625, _11983.z));
                    vec3 _11954;
                    if (abs(_11988.z) < 0.89999997615814208984375)
                    {
                        _11954 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11954 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11997 = normalize(cross(_11954, _11988));
                    vec2 _12001 = _6262 * SceneWater_1.gWaterParams.x;
                    vec3 _12009 = normalize((_11988 + (_11997 * _12001.x)) + (cross(_11988, _11997) * _12001.y));
                    vec3 _12011 = reflect(-_11980, _12009);
                    float _12012 = dot(_12011, _11988);
                    vec3 _11955;
                    if (_12012 < 0.0)
                    {
                        _11955 = normalize(_12011 - (_11988 * (2.0 * _12012)));
                    }
                    else
                    {
                        _11955 = _12011;
                    }
                    float _12519 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12540 = vec4(_12211, 1.0);
                    vec3 _12548 = vec3(dot(_12540, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12540, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12540, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12587 = _12548 + (vec3(dot(_11988, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11988, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11988, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12548.z))));
                    vec3 _12036 = normalize(vec3(dot(_11955, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11955, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11955, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12625 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19604;
                    float _19605;
                    float _19606;
                    float _19607;
                    float _19608;
                    do
                    {
                        vec2 _19640 = vec2(0.0);
                        float _19641 = 0.0;
                        float _19642 = 0.0;
                        float _19643 = 0.0;
                        float _19644 = 0.0;
                        bool _12647;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12647 = true;
                        }
                        else
                        {
                            _12647 = _12519 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12647)
                        {
                            _12647 = true;
                        }
                        else
                        {
                            _12647 = _12587.z <= 0.0500000007450580596923828125;
                        }
                        if (_12647)
                        {
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            _19607 = _19643;
                            _19608 = _19644;
                            break;
                        }
                        float _12702 = _12036.z;
                        float _12648;
                        if (_12702 < 0.0)
                        {
                            _12648 = min(SceneWater_1.gWaterSsr.params.z, (_12587.z - 0.0500000007450580596923828125) / (-_12702));
                        }
                        else
                        {
                            _12648 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12648 <= 0.0)
                        {
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            _19607 = _19643;
                            _19608 = _19644;
                            break;
                        }
                        vec3 _12719 = _12587 + (_12036 * _12648);
                        float _13008 = _12587.z;
                        vec3 _13029 = vec3((((vec2(((_12587.x * SceneWater_1.gWaterSsr.projection.x) / _13008) + SceneWater_1.gWaterSsr.projection.z, -(((_12587.y * SceneWater_1.gWaterSsr.projection.y) / _13008) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13008);
                        float _13036 = _12719.z;
                        vec3 _13057 = vec3((((vec2(((_12719.x * SceneWater_1.gWaterSsr.projection.x) / _13036) + SceneWater_1.gWaterSsr.projection.z, -(((_12719.y * SceneWater_1.gWaterSsr.projection.y) / _13036) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13036);
                        vec2 _12729 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12731 = _13029.xy;
                        vec2 _12732 = _13057.xy - _12731;
                        float _12733 = length(_12732);
                        float _13061 = _12732.x;
                        float _13058;
                        if (_13061 > 0.0)
                        {
                            _13058 = min(1.0, (_12729.x - _13029.x) / _13061);
                        }
                        else
                        {
                            if (_13061 < 0.0)
                            {
                                _13058 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13029.x) / _13061);
                            }
                            else
                            {
                                _13058 = 1.0;
                            }
                        }
                        float _13080 = _12732.y;
                        if (_13080 > 0.0)
                        {
                            _13058 = min(_13058, (_12729.y - _13029.y) / _13080);
                        }
                        else
                        {
                            if (_13080 < 0.0)
                            {
                                _13058 = min(_13058, (SceneWater_1.gWaterSsr.viewport.y - _13029.y) / _13080);
                            }
                        }
                        float _13101 = max(_13058, 0.0);
                        if ((_12733 * _13101) < 1.5)
                        {
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            _19607 = _19643;
                            _19608 = _19644;
                            break;
                        }
                        int _12742 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12651 = -1.0;
                        _12647 = true;
                        bool _12649 = false;
                        float _12652 = _12587.z;
                        float _12653 = 0.0;
                        bool _12650 = true;
                        float _12654 = 0.0;
                        int _12655 = 0;
                        int _12656 = 0;
                        float _12744 = _13029.z;
                        float _12749 = float(_12742);
                        float _12753 = _13057.z - _12744;
                        float _12657;
                        float _12658;
                        bool _12659;
                        bool _12660;
                        bool _12661;
                        bool _12662;
                        bool _12663;
                        bool _12664;
                        bool _12665;
                        bool _12669;
                        float _12670;
                        float _12671;
                        for (;;)
                        {
                            if (!(_12655 < 128))
                            {
                                _12657 = -1.0;
                                break;
                            }
                            if (_12656 >= _12742)
                            {
                                _12657 = -1.0;
                                break;
                            }
                            float _12772 = (((float(_12656) + 1.0) - _12625) / _12749) * _13101;
                            float _12774 = 1.0 / mix(_12744, _13057.z, _12772);
                            float _12777 = (_12651 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12647)
                            {
                                _12659 = !_12649;
                            }
                            else
                            {
                                _12659 = false;
                            }
                            if (_12659)
                            {
                                _12660 = _12651 > 0.0;
                            }
                            else
                            {
                                _12660 = false;
                            }
                            if (_12660)
                            {
                                _12661 = _12652 < _12777;
                            }
                            else
                            {
                                _12661 = false;
                            }
                            if (_12661)
                            {
                                _12662 = _12777 < _12774;
                            }
                            else
                            {
                                _12662 = false;
                            }
                            if (_12662)
                            {
                                float _12807 = ((1.0 / _12777) - _12744) / _12753;
                                if (_12807 > _12653)
                                {
                                    _12663 = _12807 < _12772;
                                }
                                else
                                {
                                    _12663 = false;
                                }
                                if (_12663)
                                {
                                    _12657 = _12807;
                                    _12658 = _12777;
                                }
                                else
                                {
                                    _12657 = _12772;
                                    _12658 = _12774;
                                }
                            }
                            else
                            {
                                _12663 = _12662;
                                _12657 = _12772;
                                _12658 = _12774;
                            }
                            if (!_12663)
                            {
                                _12656++;
                            }
                            if ((_12657 * _12733) >= 1.5)
                            {
                                float _12829 = _12657;
                                vec2 _12831 = mix(_12731, _13057.xy, vec2(_12829));
                                vec4 _13111 = texelFetch(tex11, ivec2(int(_12831.x), int(_12831.y)), 0);
                                float _13113 = _13111.w;
                                float _12834 = _12658 - _13113;
                                if (_12834 > 0.0)
                                {
                                    _12664 = _12647;
                                }
                                else
                                {
                                    _12664 = false;
                                }
                                if (_12664)
                                {
                                    _12665 = _12834 < (SceneWater_1.gWaterSsr.params.y + abs(_12658 - _12652));
                                }
                                else
                                {
                                    _12665 = false;
                                }
                                if (_12665)
                                {
                                    float _12666 = _12653;
                                    float _12667 = _12657;
                                    int _12668 = 0;
                                    for (;;)
                                    {
                                        if (!(_12668 < 5))
                                        {
                                            break;
                                        }
                                        float _12865 = (_12666 + _12667) * 0.5;
                                        vec2 _12869 = mix(_12731, _13057.xy, vec2(_12865));
                                        if ((1.0 / mix(_12744, _13057.z, _12865)) > texelFetch(tex11, ivec2(int(_12869.x), int(_12869.y)), 0).w)
                                        {
                                            _12670 = _12666;
                                            _12671 = _12865;
                                        }
                                        else
                                        {
                                            _12670 = _12865;
                                            _12671 = _12667;
                                        }
                                        _12666 = _12670;
                                        _12667 = _12671;
                                        _12668++;
                                        continue;
                                    }
                                    float _12887 = 1.0 / mix(_12744, _13057.z, _12666);
                                    float _12890 = 1.0 / mix(_12744, _13057.z, _12667);
                                    vec2 _12895 = mix(_12731, _13057.xy, vec2(_12667));
                                    if ((_12890 - texelFetch(tex11, ivec2(int(_12895.x), int(_12895.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12890 - _12887)))
                                    {
                                        vec2 _13141 = mix(_12731, _13057.xy, vec2(_12666)) - vec2(0.5);
                                        vec2 _13142 = floor(_13141);
                                        vec2 _13143 = _13141 - _13142;
                                        vec2 _13145 = _13142 + vec2(0.5);
                                        vec2 _13147 = _13142 + vec2(1.5, 0.5);
                                        float _13149 = _13143.x;
                                        vec2 _13151 = _13142 + vec2(0.5, 1.5);
                                        vec2 _13153 = _13142 + vec2(1.5);
                                        float _12905 = _12887 - mix(mix(texelFetch(tex11, ivec2(int(_13145.x), int(_13145.y)), 0).w, texelFetch(tex11, ivec2(int(_13147.x), int(_13147.y)), 0).w, _13149), mix(texelFetch(tex11, ivec2(int(_13151.x), int(_13151.y)), 0).w, texelFetch(tex11, ivec2(int(_13153.x), int(_13153.y)), 0).w, _13149), _13143.y);
                                        vec2 _13209 = mix(_12731, _13057.xy, vec2(_12667)) - vec2(0.5);
                                        vec2 _13210 = floor(_13209);
                                        vec2 _13211 = _13209 - _13210;
                                        vec2 _13213 = _13210 + vec2(0.5);
                                        vec2 _13215 = _13210 + vec2(1.5, 0.5);
                                        float _13217 = _13211.x;
                                        vec2 _13219 = _13210 + vec2(0.5, 1.5);
                                        vec2 _13221 = _13210 + vec2(1.5);
                                        float _12910 = _12890 - mix(mix(texelFetch(tex11, ivec2(int(_13213.x), int(_13213.y)), 0).w, texelFetch(tex11, ivec2(int(_13215.x), int(_13215.y)), 0).w, _13217), mix(texelFetch(tex11, ivec2(int(_13219.x), int(_13219.y)), 0).w, texelFetch(tex11, ivec2(int(_13221.x), int(_13221.y)), 0).w, _13217), _13211.y);
                                        if (_12910 > _12905)
                                        {
                                            _12651 = max(_12666 + ((_12667 - _12666) * clamp((-_12905) / (_12910 - _12905), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12651 = _12667;
                                        }
                                        _12657 = _12651;
                                        break;
                                    }
                                }
                                bool _12930 = _12834 <= 0.0;
                                if (_12650)
                                {
                                    _12669 = _12930;
                                }
                                else
                                {
                                    _12669 = false;
                                }
                                _12650 = _12669;
                                _12651 = _13113;
                                _12647 = _12930;
                            }
                            if (_12650)
                            {
                                _12654 = _12657;
                            }
                            _12649 = _12663;
                            _12652 = _12658;
                            _12653 = _12657;
                            _12655++;
                            continue;
                        }
                        if (_12657 < 0.0)
                        {
                            float _13280 = _12587.z;
                            float _13281 = _12719.z - _13280;
                            float _13274;
                            if (abs(_13281) > 9.9999997473787516355514526367188e-05)
                            {
                                _13274 = clamp(((1.0 / mix(_12744, _13057.z, _12654)) - _13280) / _13281, 0.0, 1.0);
                            }
                            else
                            {
                                _13274 = _12654;
                            }
                            float _13291 = _13274 * _12648;
                            _19644 = _13291;
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            _19607 = _19643;
                            _19608 = _13291;
                            break;
                        }
                        vec2 _19669 = mix(_12731, _13057.xy, vec2(_12657));
                        float _19670 = 1.0 / mix(_12744, _13057.z, _12657);
                        float _13298 = _12587.z;
                        float _13299 = _12719.z - _13298;
                        float _13292;
                        if (abs(_13299) > 9.9999997473787516355514526367188e-05)
                        {
                            _13292 = clamp(((1.0 / mix(_12744, _13057.z, _12657)) - _13298) / _13299, 0.0, 1.0);
                        }
                        else
                        {
                            _13292 = _12657;
                        }
                        float _13309 = _13292 * _12648;
                        float _19671 = _13309;
                        float _19673 = _13309;
                        vec2 _12976 = min(_19669 - SceneWater_1.gWaterSsr.viewport.xy, _12729 - _19669) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12658 = clamp(min(_12976.x, _12976.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12658 = 1.0;
                        }
                        _19604 = _19669;
                        _19605 = _19670;
                        _19606 = _19671;
                        _19607 = ((_12658 * clamp((_12702 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19671 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12519));
                        _19608 = _19673;
                        break;
                    } while(false);
                    vec3 _19570;
                    bool _19571;
                    do
                    {
                        vec3 _19583 = _11955;
                        bool _19584 = false;
                        if (_19606 > 0.0)
                        {
                            vec3 _13323 = (_12211 + (_11955 * _19606)) - SceneWater_1.gWaterProbe.xyz;
                            float _13324 = length(_13323);
                            if (_13324 > 0.5)
                            {
                                vec3 _13328 = _13323 / vec3(_13324);
                                _19583 = _13328;
                                _19570 = _13328;
                                _19571 = _19584;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13356;
                            do
                            {
                                vec3 _13357 = _12211;
                                int _13366 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13366 == 1)
                                {
                                    vec3 _13376 = _13357;
                                    vec2 _13382 = abs(_13376.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13387 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13382.x, _13382.y));
                                    if (_13387 <= 0.0)
                                    {
                                        _13356 = _11955;
                                        break;
                                    }
                                    vec3 _13392 = _13357;
                                    _13392.z = clamp(_13392.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13357 = _13392;
                                    float _13358;
                                    if (abs(_11955.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13358 = _11955.x;
                                    }
                                    else
                                    {
                                        _13358 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13359;
                                    if (abs(_11955.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13359 = _11955.y;
                                    }
                                    else
                                    {
                                        _13359 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13360;
                                    if (abs(_11955.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13360 = _11955.z;
                                    }
                                    else
                                    {
                                        _13360 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13417 = _13358;
                                    vec3 _13420 = vec3(_13417, _13359, _13360);
                                    vec3 _13427 = max((SceneWater_1.gWaterBoxMax.xyz - _13357) / _13420, (SceneWater_1.gWaterBoxMin.xyz - _13357) / _13420);
                                    float _13432 = min(_13427.x, min(_13427.y, _13427.z));
                                    if (_13432 <= 0.0)
                                    {
                                        _13356 = _11955;
                                        break;
                                    }
                                    vec3 _13440 = normalize((_13357 + (_11955 * _13432)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11955.z > 0.0)
                                    {
                                        _13358 = _13387 * clamp((_13440.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13358 = _13387;
                                    }
                                    _13356 = normalize(mix(_11955, _13440, vec3(_13358)));
                                    break;
                                }
                                if (_13366 == 2)
                                {
                                    vec3 _13464;
                                    do
                                    {
                                        vec3 _13468 = _13357 - SceneWater_1.gWaterProbe.xyz;
                                        float _13469 = dot(_13468, _11955);
                                        float _13472 = dot(_13468, _13468) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13472 >= 0.0)
                                        {
                                            _13464 = _11955;
                                            break;
                                        }
                                        _13464 = normalize(_13468 + (_11955 * ((-_13469) + sqrt(max((_13469 * _13469) - _13472, 0.0)))));
                                        break;
                                    } while(false);
                                    _13356 = _13464;
                                    break;
                                }
                                _13356 = _11955;
                                break;
                            } while(false);
                            _19583 = _13356;
                            _19570 = _13356;
                            _19571 = _19584;
                            break;
                        }
                        _13487 = false;
                        vec3 _13313;
                        bool _13488;
                        do
                        {
                            _13313 = _11955;
                            float _13638 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13502 = _12211 - SceneWater_1.gWaterProbe.xyz;
                            float _13504 = max(length(_13502), 0.5);
                            float _13489;
                            if (length(_13502) > 0.5)
                            {
                                _13489 = length(_13502) - textureLod(tex10, vec3(_13502.xzy), 0.0).w;
                            }
                            else
                            {
                                _13489 = -1.0;
                            }
                            float _13490;
                            if (_19608 > 0.0)
                            {
                                vec3 _13516 = _13502 + (_11955 * _19608);
                                vec3 _13669 = vec3(_13516.xzy);
                                vec3 _13671;
                                do
                                {
                                    vec3 _13675 = abs(_13669);
                                    float _13676 = _13675.x;
                                    float _13677 = _13675.y;
                                    float _13680 = max(_13676, max(_13677, _13675.z));
                                    vec3 _13682 = _13669 / vec3(_13680);
                                    vec3 _13697 = (((min(floor(((_13682 * 0.5) + vec3(0.5)) * _13638), vec3(_13638 - 1.0)) + vec3(0.5)) / vec3(_13638)) * 2.0) - vec3(1.0);
                                    if (_13676 >= _13680)
                                    {
                                        _13671 = vec3(_13682.x, _13697.yz);
                                        break;
                                    }
                                    if (_13677 >= _13680)
                                    {
                                        _13671 = vec3(_13697.x, _13682.y, _13697.z);
                                        break;
                                    }
                                    _13671 = vec3(_13697.xy, _13682.z);
                                    break;
                                } while(false);
                                _13489 = _19608;
                                _13490 = length(_13516) - textureLod(tex10, _13671, 0.0).w;
                            }
                            else
                            {
                                float _13513 = _13489;
                                _13489 = 0.0;
                                _13490 = _13513;
                            }
                            int _13491 = 1;
                            bool _13492;
                            float _13497;
                            vec3 _13735;
                            vec3 _13799;
                            for (;;)
                            {
                                bool _13521_ladder_break = false;
                                do
                                {
                                    if (!(_13491 <= 12))
                                    {
                                        _13521_ladder_break = true;
                                        break;
                                    }
                                    float _13530 = float(_13491) * 0.07916666567325592041015625;
                                    float _13533 = (_13504 * _13530) / (1.0 - _13530);
                                    if (_13533 <= _13489)
                                    {
                                        break;
                                    }
                                    vec3 _13539 = _13502 + (_11955 * _13533);
                                    vec3 _13733 = vec3(_13539.xzy);
                                    do
                                    {
                                        vec3 _13739 = abs(_13733);
                                        float _13740 = _13739.x;
                                        float _13741 = _13739.y;
                                        float _13744 = max(_13740, max(_13741, _13739.z));
                                        vec3 _13746 = _13733 / vec3(_13744);
                                        vec3 _13761 = (((min(floor(((_13746 * 0.5) + vec3(0.5)) * _13638), vec3(_13638 - 1.0)) + vec3(0.5)) / vec3(_13638)) * 2.0) - vec3(1.0);
                                        if (_13740 >= _13744)
                                        {
                                            _13735 = vec3(_13746.x, _13761.yz);
                                            break;
                                        }
                                        if (_13741 >= _13744)
                                        {
                                            _13735 = vec3(_13761.x, _13746.y, _13761.z);
                                            break;
                                        }
                                        _13735 = vec3(_13761.xy, _13746.z);
                                        break;
                                    } while(false);
                                    float _13727 = length(_13539) - textureLod(tex10, _13735, 0.0).w;
                                    if (_13727 >= 0.0)
                                    {
                                        _13492 = _13490 < 0.0;
                                    }
                                    else
                                    {
                                        _13492 = false;
                                    }
                                    if (_13492)
                                    {
                                        float _13493 = _13489;
                                        float _13494 = _13533;
                                        float _13495 = _13727;
                                        int _13496 = 0;
                                        for (;;)
                                        {
                                            if (!(_13496 < 5))
                                            {
                                                break;
                                            }
                                            float _13559 = _13494;
                                            float _13561 = (_13493 + _13559) * 0.5;
                                            vec3 _13563 = _13502 + (_11955 * _13561);
                                            vec3 _13797 = vec3(_13563.xzy);
                                            do
                                            {
                                                vec3 _13803 = abs(_13797);
                                                float _13804 = _13803.x;
                                                float _13805 = _13803.y;
                                                float _13808 = max(_13804, max(_13805, _13803.z));
                                                vec3 _13810 = _13797 / vec3(_13808);
                                                vec3 _13825 = (((min(floor(((_13810 * 0.5) + vec3(0.5)) * _13638), vec3(_13638 - 1.0)) + vec3(0.5)) / vec3(_13638)) * 2.0) - vec3(1.0);
                                                if (_13804 >= _13808)
                                                {
                                                    _13799 = vec3(_13810.x, _13825.yz);
                                                    break;
                                                }
                                                if (_13805 >= _13808)
                                                {
                                                    _13799 = vec3(_13825.x, _13810.y, _13825.z);
                                                    break;
                                                }
                                                _13799 = vec3(_13825.xy, _13810.z);
                                                break;
                                            } while(false);
                                            float _13791 = length(_13563) - textureLod(tex10, _13799, 0.0).w;
                                            if (_13791 >= 0.0)
                                            {
                                                _13494 = _13561;
                                                _13495 = _13791;
                                            }
                                            else
                                            {
                                                _13493 = _13561;
                                            }
                                            _13496++;
                                            continue;
                                        }
                                        vec3 _13577 = _13502 + (_11955 * _13494);
                                        if (_13495 <= ((0.5 + ((length(_13577) * 12.0) / _13638)) + (_13494 - _13493)))
                                        {
                                            vec3 _13592 = _13502 + (_11955 * _13493);
                                            float _13854 = length(_13592) - textureLod(tex10, vec3(_13592.xzy), 0.0).w;
                                            float _13869 = length(_13577) - textureLod(tex10, vec3(_13577.xzy), 0.0).w;
                                            if (_13869 > _13854)
                                            {
                                                _13497 = max(_13493 + ((_13494 - _13493) * clamp((-_13854) / (_13869 - _13854), -1.0, 2.0)), 0.5 * _13494);
                                            }
                                            else
                                            {
                                                _13497 = _13494;
                                            }
                                            _13313 = _13502 + (_11955 * _13497);
                                            _13487 = true;
                                            _13488 = true;
                                            _13521_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13489 = _13533;
                                    _13490 = _13727;
                                    break;
                                } while(false);
                                if (_13521_ladder_break)
                                {
                                    break;
                                }
                                _13491++;
                                continue;
                            }
                            if (_13487)
                            {
                                break;
                            }
                            _13487 = true;
                            _13488 = false;
                            break;
                        } while(false);
                        if (_13488)
                        {
                            vec3 _13343 = normalize(_13313);
                            _19583 = _13343;
                            _19570 = _13343;
                            _19571 = _19584;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19584 = true;
                            vec3 _13877;
                            do
                            {
                                vec3 _13881 = _12211 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13882 = dot(_13881, _11955);
                                float _13885 = dot(_13881, _13881) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13885 >= 0.0)
                                {
                                    _13877 = _11955;
                                    break;
                                }
                                _13877 = normalize(_13881 + (_11955 * ((-_13882) + sqrt(max((_13882 * _13882) - _13885, 0.0)))));
                                break;
                            } while(false);
                            _19583 = _13877;
                        }
                        _19570 = _19583;
                        _19571 = _19584;
                        break;
                    } while(false);
                    vec3 _13905 = vec3(_19570.xzy);
                    float _13920 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13922;
                    do
                    {
                        if (_19571)
                        {
                            _13922 = textureLod(tex14, _13905, _13920);
                            break;
                        }
                        _13922 = textureLod(tex10, _13905, _13920);
                        break;
                    } while(false);
                    vec3 _11956;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13942 = vec2(max(_12519, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19543 = _11955;
                        vec3 _19544 = _11988;
                        vec2 _19547 = _13942 * _13942;
                        vec3 _13949 = _11988 - (_11955 * dot(_11988, _11955));
                        float _13950 = length(_13949);
                        vec3 _13937;
                        if (_13950 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11955.z) < 0.89999997615814208984375)
                            {
                                _13937 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13937 = vec3(1.0, 0.0, 0.0);
                            }
                            _13937 = normalize(cross(cross(_11955, _13937), _11955));
                        }
                        else
                        {
                            _13937 = _13949 / vec3(_13950);
                        }
                        vec3 _13971 = cross(_11955, _13937);
                        int _11957 = 0;
                        _11956 = _13922.xyz;
                        vec3 _13981;
                        bool _13982;
                        vec3 _13983;
                        for (;;)
                        {
                            if (!(_11957 < 32))
                            {
                                break;
                            }
                            if (_11957 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13988 = SceneWater_1.gWaterLights.data[_11957].xyz - _12211;
                                float _13989 = length(_13988);
                                if (_13989 < 0.00999999977648258209228515625)
                                {
                                    _13981 = vec3(0.0);
                                    break;
                                }
                                vec3 _13994 = _13988 / vec3(_13989);
                                float _13996 = dot(_13994, _19543);
                                float _14000 = clamp(dot(_13994, _19544) * 20.0, 0.0, 1.0);
                                if (_13996 < 0.001000000047497451305389404296875)
                                {
                                    _13982 = true;
                                }
                                else
                                {
                                    _13982 = _14000 <= 0.0;
                                }
                                if (_13982)
                                {
                                    _13981 = vec3(0.0);
                                    break;
                                }
                                float _14012 = atan(SceneWater_1.gWaterLights.data[_11957].w / max(_13989, 5.0));
                                float _14013 = _14012 * _14012;
                                vec2 _14016 = _19547 + vec2(_14013);
                                vec2 _14023 = vec2(dot(_13994, _13971), dot(_13994, _13937)) / vec2(_13996);
                                float _14024 = _14023.x;
                                float _14026 = _14016.x;
                                float _14029 = _14023.y;
                                float _14031 = _14016.y;
                                float _14033 = (1.0 + ((_14024 * _14024) / _14026)) + ((_14029 * _14029) / _14031);
                                vec3 _14044 = SceneWater_1.gWaterLightColors.data[_11957].xyz * ((_14013 * _14000) / (((((sqrt(_14026 * _14031) * _14033) * _14033) * _13996) * _13996) * _13996));
                                if (max(_14044.x, max(_14044.y, _14044.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13981 = vec3(0.0);
                                    break;
                                }
                                vec3 _14053 = SceneWater_1.gWaterLights.data[_11957].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14054 = length(_14053);
                                if (_14054 > 0.00999999977648258209228515625)
                                {
                                    _13983 = _14044 * clamp(((textureLod(tex10, vec3((_14053 / vec3(_14054)).xzy), 0.0).w - _14054) / max(SceneWater_1.gWaterLightColors.data[_11957].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13983 = _14044;
                                }
                                _13981 = _13983;
                                break;
                            } while(false);
                            _11957++;
                            _11956 += _13981;
                            continue;
                        }
                    }
                    else
                    {
                        _11956 = _13922.xyz;
                    }
                    vec4 _14101;
                    do
                    {
                        if (_19607 <= 0.0)
                        {
                            _14101 = vec4(0.0);
                            break;
                        }
                        float _14118 = ((_12519 * SceneWater_1.gWaterSsr.fade.y) * _19606) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19605, 0.0500000007450580596923828125)));
                        vec3 _14102;
                        if (false)
                        {
                            float _14134 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14143 = clamp(log2(max(max(_14118, _14118 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14103 = 0;
                            _14102 = vec3(0.0);
                            vec3 _14400;
                            float _14555;
                            float _14572;
                            float _14589;
                            for (;;)
                            {
                                if (!(_14103 < 4))
                                {
                                    break;
                                }
                                vec2 _14164 = vec2(_19604.x, clamp(_19604.y + ((((float(_14103) + _12625) * 0.5) - 1.0) * _14118), SceneWater_1.gWaterSsr.viewport.y, _14134));
                                _14399 = false;
                                do
                                {
                                    float _14413 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19605, 0.0500000007450580596923828125)));
                                    vec2 _14416 = _14164 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14401 = 0;
                                    float _14402 = _14143;
                                    float _14403 = 1.0;
                                    vec3 _14404 = vec3(0.0);
                                    vec2 _14418 = _14164 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14401 < 8))
                                        {
                                            break;
                                        }
                                        if (_14402 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14432 = _14402;
                                        vec4 _14433 = textureLod(tex11, _14416, _14432);
                                        float _14560 = (0.25 + (0.0500000007450580596923828125 * _19605)) + (exp2(_14432) * _14413);
                                        float _14562 = abs(_14433.w - _19605);
                                        if (_14562 < (2.0 * _14560))
                                        {
                                            _14555 = clamp(2.0 - (_14562 / _14560), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14555 = 0.0;
                                        }
                                        float _14440 = _14403;
                                        float _14441 = _14555 * _14440;
                                        vec3 _14445 = _14404 + (_14433.xyz * _14441);
                                        float _14447 = _14440 - _14441;
                                        if (_14447 <= 0.001000000047497451305389404296875)
                                        {
                                            _14399 = true;
                                            _14400 = _14445;
                                            break;
                                        }
                                        _14401++;
                                        _14402 -= 1.0;
                                        _14403 = _14447;
                                        _14404 = _14445;
                                        continue;
                                    }
                                    if (_14399)
                                    {
                                        break;
                                    }
                                    vec4 _14462 = textureLod(tex11, _14416, 0.0);
                                    vec4 _14405 = _14462;
                                    float _14577 = (0.25 + (0.0500000007450580596923828125 * _19605)) + _14413;
                                    float _14579 = abs(_14462.w - _19605);
                                    if (_14579 < (2.0 * _14577))
                                    {
                                        _14572 = clamp(2.0 - (_14579 / _14577), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14572 = 0.0;
                                    }
                                    if (_14572 < 1.0)
                                    {
                                        vec2 _14468 = floor(_14418);
                                        vec2 _14469 = _14418 - _14468;
                                        int _14406 = 0;
                                        vec3 _14408 = vec3(0.0);
                                        float _14407 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14406 < 4))
                                            {
                                                break;
                                            }
                                            int _14478 = _14406;
                                            vec2 _14484 = vec2(float(_14478 & 1), float(_14478 >> 1));
                                            vec2 _14487 = (_14468 + _14484) + vec2(0.5);
                                            vec4 _14495 = texelFetch(tex11, ivec2(int(_14487.x), int(_14487.y)), 0);
                                            vec2 _14499 = mix(vec2(1.0) - _14469, _14469, _14484);
                                            float _14594 = (0.25 + (0.0500000007450580596923828125 * _19605)) + _14413;
                                            float _14596 = abs(_14495.w - _19605);
                                            if (_14596 < (2.0 * _14594))
                                            {
                                                _14589 = clamp(2.0 - (_14596 / _14594), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14589 = 0.0;
                                            }
                                            float _14505 = (_14499.x * _14499.y) * _14589;
                                            _14406++;
                                            _14408 += (_14495.xyz * _14505);
                                            _14407 += _14505;
                                            continue;
                                        }
                                        if (_14407 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14525 = _14405;
                                            vec3 _14528 = mix(_14408 / vec3(_14407), _14525.xyz, vec3(_14572));
                                            vec4 _20492 = _14525;
                                            _20492.x = _14528.x;
                                            _20492.y = _14528.y;
                                            _20492.z = _14528.z;
                                            _14405 = _20492;
                                        }
                                    }
                                    _14399 = true;
                                    _14400 = _14404 + (_14405.xyz * _14403);
                                    break;
                                } while(false);
                                _14103++;
                                _14102 += _14400;
                                continue;
                            }
                            _14102 *= vec3(0.25);
                        }
                        else
                        {
                            _14192 = false;
                            vec3 _14193;
                            do
                            {
                                float _14206 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19605, 0.0500000007450580596923828125)));
                                vec2 _14209 = _19604 / SceneWater_1.gWaterSsr.target.xy;
                                int _14194 = 0;
                                float _14195 = clamp(log2(max(_14118, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14196 = 1.0;
                                vec3 _14197 = vec3(0.0);
                                vec2 _14211 = _19604 - vec2(0.5);
                                float _14348;
                                for (;;)
                                {
                                    if (!(_14194 < 8))
                                    {
                                        break;
                                    }
                                    if (_14195 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14225 = _14195;
                                    vec4 _14226 = textureLod(tex11, _14209, _14225);
                                    float _14353 = (0.25 + (0.0500000007450580596923828125 * _19605)) + (exp2(_14225) * _14206);
                                    float _14355 = abs(_14226.w - _19605);
                                    if (_14355 < (2.0 * _14353))
                                    {
                                        _14348 = clamp(2.0 - (_14355 / _14353), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14348 = 0.0;
                                    }
                                    float _14233 = _14196;
                                    float _14234 = _14348 * _14233;
                                    vec3 _14238 = _14197 + (_14226.xyz * _14234);
                                    float _14240 = _14233 - _14234;
                                    if (_14240 <= 0.001000000047497451305389404296875)
                                    {
                                        _14192 = true;
                                        _14193 = _14238;
                                        break;
                                    }
                                    _14194++;
                                    _14195 -= 1.0;
                                    _14196 = _14240;
                                    _14197 = _14238;
                                    continue;
                                }
                                if (_14192)
                                {
                                    break;
                                }
                                vec4 _14255 = textureLod(tex11, _14209, 0.0);
                                vec4 _14198 = _14255;
                                float _14370 = (0.25 + (0.0500000007450580596923828125 * _19605)) + _14206;
                                float _14372 = abs(_14255.w - _19605);
                                float _14365;
                                if (_14372 < (2.0 * _14370))
                                {
                                    _14365 = clamp(2.0 - (_14372 / _14370), 0.0, 1.0);
                                }
                                else
                                {
                                    _14365 = 0.0;
                                }
                                if (_14365 < 1.0)
                                {
                                    vec2 _14261 = floor(_14211);
                                    vec2 _14262 = _14211 - _14261;
                                    int _14199 = 0;
                                    vec3 _14201 = vec3(0.0);
                                    float _14200 = 0.0;
                                    float _14382;
                                    for (;;)
                                    {
                                        if (!(_14199 < 4))
                                        {
                                            break;
                                        }
                                        int _14271 = _14199;
                                        vec2 _14277 = vec2(float(_14271 & 1), float(_14271 >> 1));
                                        vec2 _14280 = (_14261 + _14277) + vec2(0.5);
                                        vec4 _14288 = texelFetch(tex11, ivec2(int(_14280.x), int(_14280.y)), 0);
                                        vec2 _14292 = mix(vec2(1.0) - _14262, _14262, _14277);
                                        float _14387 = (0.25 + (0.0500000007450580596923828125 * _19605)) + _14206;
                                        float _14389 = abs(_14288.w - _19605);
                                        if (_14389 < (2.0 * _14387))
                                        {
                                            _14382 = clamp(2.0 - (_14389 / _14387), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14382 = 0.0;
                                        }
                                        float _14298 = (_14292.x * _14292.y) * _14382;
                                        _14199++;
                                        _14201 += (_14288.xyz * _14298);
                                        _14200 += _14298;
                                        continue;
                                    }
                                    if (_14200 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14318 = _14198;
                                        vec3 _14321 = mix(_14201 / vec3(_14200), _14318.xyz, vec3(_14365));
                                        vec4 _20486 = _14318;
                                        _20486.x = _14321.x;
                                        _20486.y = _14321.y;
                                        _20486.z = _14321.z;
                                        _14198 = _20486;
                                    }
                                }
                                _14192 = true;
                                _14193 = _14197 + (_14198.xyz * _14196);
                                break;
                            } while(false);
                            _14102 = _14193;
                        }
                        _14101 = vec4(_14102, _19607);
                        break;
                    } while(false);
                    vec3 _14625;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14625 = _14101.xyz * _14101.w;
                            break;
                        }
                        _14625 = mix(_11956, _14101.xyz, vec3(_14101.w));
                        break;
                    } while(false);
                    float _12119 = 1.0 - clamp(dot(_12009, _11980), 0.0, 1.0);
                    float _12120 = _12119 * _12119;
                    float _11958;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11958 = 1.0;
                    }
                    else
                    {
                        _11958 = _5497.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12120) * _12120) * _12119), SceneWater_1.gWaterParams.y);
                    }
                    _5498 = max(_14625 - vec3(1.0), vec3(0.0)) * _11958;
                    vec3 _14681 = clamp(_14625, vec3(0.0), vec3(1.0));
                    vec3 _14649 = _14681 * 12.9200000762939453125;
                    vec3 _14653 = (pow(_14681, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14643;
                    if (_14681.x <= 0.003130800090730190277099609375)
                    {
                        _14643 = _14649.x;
                    }
                    else
                    {
                        _14643 = _14653.x;
                    }
                    float _14644;
                    if (_14681.y <= 0.003130800090730190277099609375)
                    {
                        _14644 = _14649.y;
                    }
                    else
                    {
                        _14644 = _14653.y;
                    }
                    float _14645;
                    if (_14681.z <= 0.003130800090730190277099609375)
                    {
                        _14645 = _14649.z;
                    }
                    else
                    {
                        _14645 = _14653.z;
                    }
                    _5497 = vec4(vec3(_14643, _14644, _14645), _11958);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5489 = _207;
    }
    else
    {
        _5489 = vDiffuse;
    }
    vec4 _14682;
    if (STAGES > 0)
    {
        int _14722 = S0_COLOR_ARG1 & 15;
        vec4 _14719;
        if (_14722 == 0)
        {
            _14719 = _5489;
        }
        else
        {
            if (_14722 == 2)
            {
                _14719 = _5998;
            }
            else
            {
                if (_14722 == 3)
                {
                    _14719 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14719 = _5489;
                }
            }
        }
        int _14739 = S0_COLOR_ARG2 & 15;
        vec4 _14736;
        if (_14739 == 0)
        {
            _14736 = _5489;
        }
        else
        {
            if (_14739 == 2)
            {
                _14736 = _5998;
            }
            else
            {
                if (_14739 == 3)
                {
                    _14736 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14736 = _5489;
                }
            }
        }
        vec4 _14753;
        if (S0_COLOR_OP == 2)
        {
            _14753 = _14719;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14753 = _14736;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14753 = _14719 * _14736;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14753 = (_14719 * _14736) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14753 = _14719 + _14736;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14753 = mix(_14736, _14719, vec4(_5998.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14753 = mix(_14736, _14719, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14753 = mix(_14736, _14719, vec4(_5489.w));
                                    }
                                    else
                                    {
                                        _14753 = _5489;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14805 = S0_ALPHA_ARG1 & 15;
        vec4 _14802;
        if (_14805 == 0)
        {
            _14802 = _5489;
        }
        else
        {
            if (_14805 == 2)
            {
                _14802 = _5998;
            }
            else
            {
                if (_14805 == 3)
                {
                    _14802 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14802 = _5489;
                }
            }
        }
        int _14822 = S0_ALPHA_ARG2 & 15;
        vec4 _14819;
        if (_14822 == 0)
        {
            _14819 = _5489;
        }
        else
        {
            if (_14822 == 2)
            {
                _14819 = _5998;
            }
            else
            {
                if (_14822 == 3)
                {
                    _14819 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14819 = _5489;
                }
            }
        }
        vec4 _14836;
        if (S0_ALPHA_OP == 2)
        {
            _14836 = _14802;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14836 = _14819;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14836 = _14802 * _14819;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14836 = (_14802 * _14819) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14836 = _14802 + _14819;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14836 = mix(_14819, _14802, vec4(_5998.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14836 = mix(_14819, _14802, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14836 = mix(_14819, _14802, vec4(_5489.w));
                                    }
                                    else
                                    {
                                        _14836 = _5489;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14682 = vec4(_14753.xyz, _14836.w);
    }
    else
    {
        _14682 = _5489;
    }
    if (STAGES > 1)
    {
        int _14899 = S1_COLOR_ARG1 & 15;
        vec4 _14896;
        if (_14899 == 0)
        {
            _14896 = _5489;
        }
        else
        {
            if (_14899 == 2)
            {
                _14896 = _5495;
            }
            else
            {
                if (_14899 == 3)
                {
                    _14896 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14896 = _14682;
                }
            }
        }
        int _14916 = S1_COLOR_ARG2 & 15;
        vec4 _14913;
        if (_14916 == 0)
        {
            _14913 = _5489;
        }
        else
        {
            if (_14916 == 2)
            {
                _14913 = _5495;
            }
            else
            {
                if (_14916 == 3)
                {
                    _14913 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14913 = _14682;
                }
            }
        }
        vec4 _14930;
        if (S1_COLOR_OP == 2)
        {
            _14930 = _14896;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14930 = _14913;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14930 = _14896 * _14913;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14930 = (_14896 * _14913) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14930 = _14896 + _14913;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14930 = mix(_14913, _14896, vec4(_5495.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14930 = mix(_14913, _14896, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14930 = mix(_14913, _14896, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _14930 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14982 = S1_ALPHA_ARG1 & 15;
        vec4 _14979;
        if (_14982 == 0)
        {
            _14979 = _5489;
        }
        else
        {
            if (_14982 == 2)
            {
                _14979 = _5495;
            }
            else
            {
                if (_14982 == 3)
                {
                    _14979 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14979 = _14682;
                }
            }
        }
        int _14999 = S1_ALPHA_ARG2 & 15;
        vec4 _14996;
        if (_14999 == 0)
        {
            _14996 = _5489;
        }
        else
        {
            if (_14999 == 2)
            {
                _14996 = _5495;
            }
            else
            {
                if (_14999 == 3)
                {
                    _14996 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14996 = _14682;
                }
            }
        }
        vec4 _15013;
        if (S1_ALPHA_OP == 2)
        {
            _15013 = _14979;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15013 = _14996;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15013 = _14979 * _14996;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15013 = (_14979 * _14996) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15013 = _14979 + _14996;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15013 = mix(_14996, _14979, vec4(_5495.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15013 = mix(_14996, _14979, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15013 = mix(_14996, _14979, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _15013 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14682 = vec4(_14930.xyz, _15013.w);
    }
    if (STAGES > 2)
    {
        int _15076 = S2_COLOR_ARG1 & 15;
        vec4 _15073;
        if (_15076 == 0)
        {
            _15073 = _5489;
        }
        else
        {
            if (_15076 == 2)
            {
                _15073 = _5496;
            }
            else
            {
                if (_15076 == 3)
                {
                    _15073 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15073 = _14682;
                }
            }
        }
        int _15093 = S2_COLOR_ARG2 & 15;
        vec4 _15090;
        if (_15093 == 0)
        {
            _15090 = _5489;
        }
        else
        {
            if (_15093 == 2)
            {
                _15090 = _5496;
            }
            else
            {
                if (_15093 == 3)
                {
                    _15090 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15090 = _14682;
                }
            }
        }
        vec4 _15107;
        if (S2_COLOR_OP == 2)
        {
            _15107 = _15073;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15107 = _15090;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15107 = _15073 * _15090;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15107 = (_15073 * _15090) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15107 = _15073 + _15090;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15107 = mix(_15090, _15073, vec4(_5496.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15107 = mix(_15090, _15073, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15107 = mix(_15090, _15073, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _15107 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15159 = S2_ALPHA_ARG1 & 15;
        vec4 _15156;
        if (_15159 == 0)
        {
            _15156 = _5489;
        }
        else
        {
            if (_15159 == 2)
            {
                _15156 = _5496;
            }
            else
            {
                if (_15159 == 3)
                {
                    _15156 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15156 = _14682;
                }
            }
        }
        int _15176 = S2_ALPHA_ARG2 & 15;
        vec4 _15173;
        if (_15176 == 0)
        {
            _15173 = _5489;
        }
        else
        {
            if (_15176 == 2)
            {
                _15173 = _5496;
            }
            else
            {
                if (_15176 == 3)
                {
                    _15173 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15173 = _14682;
                }
            }
        }
        vec4 _15190;
        if (S2_ALPHA_OP == 2)
        {
            _15190 = _15156;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15190 = _15173;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15190 = _15156 * _15173;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15190 = (_15156 * _15173) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15190 = _15156 + _15173;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15190 = mix(_15173, _15156, vec4(_5496.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15190 = mix(_15173, _15156, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15190 = mix(_15173, _15156, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _15190 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14682 = vec4(_15107.xyz, _15190.w);
    }
    if (STAGES > 3)
    {
        int _15253 = S3_COLOR_ARG1 & 15;
        vec4 _15250;
        if (_15253 == 0)
        {
            _15250 = _5489;
        }
        else
        {
            if (_15253 == 2)
            {
                _15250 = _5497;
            }
            else
            {
                if (_15253 == 3)
                {
                    _15250 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15250 = _14682;
                }
            }
        }
        int _15270 = S3_COLOR_ARG2 & 15;
        vec4 _15267;
        if (_15270 == 0)
        {
            _15267 = _5489;
        }
        else
        {
            if (_15270 == 2)
            {
                _15267 = _5497;
            }
            else
            {
                if (_15270 == 3)
                {
                    _15267 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15267 = _14682;
                }
            }
        }
        vec4 _15284;
        if (S3_COLOR_OP == 2)
        {
            _15284 = _15250;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15284 = _15267;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15284 = _15250 * _15267;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15284 = (_15250 * _15267) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15284 = _15250 + _15267;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15284 = mix(_15267, _15250, vec4(_5497.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15284 = mix(_15267, _15250, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15284 = mix(_15267, _15250, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _15284 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15336 = S3_ALPHA_ARG1 & 15;
        vec4 _15333;
        if (_15336 == 0)
        {
            _15333 = _5489;
        }
        else
        {
            if (_15336 == 2)
            {
                _15333 = _5497;
            }
            else
            {
                if (_15336 == 3)
                {
                    _15333 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15333 = _14682;
                }
            }
        }
        int _15353 = S3_ALPHA_ARG2 & 15;
        vec4 _15350;
        if (_15353 == 0)
        {
            _15350 = _5489;
        }
        else
        {
            if (_15353 == 2)
            {
                _15350 = _5497;
            }
            else
            {
                if (_15353 == 3)
                {
                    _15350 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15350 = _14682;
                }
            }
        }
        vec4 _15367;
        if (S3_ALPHA_OP == 2)
        {
            _15367 = _15333;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15367 = _15350;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15367 = _15333 * _15350;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15367 = (_15333 * _15350) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15367 = _15333 + _15350;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15367 = mix(_15350, _15333, vec4(_5497.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15367 = mix(_15350, _15333, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15367 = mix(_15350, _15333, vec4(_14682.w));
                                    }
                                    else
                                    {
                                        _15367 = _14682;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14682 = vec4(_15284.xyz, _15367.w);
    }
    vec4 _20280 = _14682;
    vec4 _20281 = _14682;
    vec4 _20282 = _14682;
    vec3 _20283 = _5498;
    if (lit)
    {
        vec4 _5687 = vec4(0.0, 0.0, 0.0, _5441);
        vec4 _15416;
        if (STAGES > 0)
        {
            int _15456 = S0_COLOR_ARG1 & 15;
            vec4 _15453;
            if (_15456 == 0)
            {
                _15453 = _5687;
            }
            else
            {
                if (_15456 == 2)
                {
                    _15453 = _5998;
                }
                else
                {
                    if (_15456 == 3)
                    {
                        _15453 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15453 = _5687;
                    }
                }
            }
            int _15473 = S0_COLOR_ARG2 & 15;
            vec4 _15470;
            if (_15473 == 0)
            {
                _15470 = _5687;
            }
            else
            {
                if (_15473 == 2)
                {
                    _15470 = _5998;
                }
                else
                {
                    if (_15473 == 3)
                    {
                        _15470 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15470 = _5687;
                    }
                }
            }
            vec4 _15487;
            if (S0_COLOR_OP == 2)
            {
                _15487 = _15453;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15487 = _15470;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15487 = _15453 * _15470;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15487 = (_15453 * _15470) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15487 = _15453 + _15470;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15487 = mix(_15470, _15453, vec4(_5998.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15487 = mix(_15470, _15453, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15487 = mix(_15470, _15453, vec4(_5441));
                                        }
                                        else
                                        {
                                            _15487 = _5687;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15539 = S0_ALPHA_ARG1 & 15;
            vec4 _15536;
            if (_15539 == 0)
            {
                _15536 = _5687;
            }
            else
            {
                if (_15539 == 2)
                {
                    _15536 = _5998;
                }
                else
                {
                    if (_15539 == 3)
                    {
                        _15536 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15536 = _5687;
                    }
                }
            }
            int _15556 = S0_ALPHA_ARG2 & 15;
            vec4 _15553;
            if (_15556 == 0)
            {
                _15553 = _5687;
            }
            else
            {
                if (_15556 == 2)
                {
                    _15553 = _5998;
                }
                else
                {
                    if (_15556 == 3)
                    {
                        _15553 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15553 = _5687;
                    }
                }
            }
            vec4 _15570;
            if (S0_ALPHA_OP == 2)
            {
                _15570 = _15536;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15570 = _15553;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15570 = _15536 * _15553;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15570 = (_15536 * _15553) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15570 = _15536 + _15553;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15570 = mix(_15553, _15536, vec4(_5998.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15570 = mix(_15553, _15536, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15570 = mix(_15553, _15536, vec4(_5441));
                                        }
                                        else
                                        {
                                            _15570 = _5687;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15416 = vec4(_15487.xyz, _15570.w);
        }
        else
        {
            _15416 = _5687;
        }
        if (STAGES > 1)
        {
            int _15633 = S1_COLOR_ARG1 & 15;
            vec4 _15630;
            if (_15633 == 0)
            {
                _15630 = _5687;
            }
            else
            {
                if (_15633 == 2)
                {
                    _15630 = _5495;
                }
                else
                {
                    if (_15633 == 3)
                    {
                        _15630 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15630 = _15416;
                    }
                }
            }
            int _15650 = S1_COLOR_ARG2 & 15;
            vec4 _15647;
            if (_15650 == 0)
            {
                _15647 = _5687;
            }
            else
            {
                if (_15650 == 2)
                {
                    _15647 = _5495;
                }
                else
                {
                    if (_15650 == 3)
                    {
                        _15647 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15647 = _15416;
                    }
                }
            }
            vec4 _15664;
            if (S1_COLOR_OP == 2)
            {
                _15664 = _15630;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15664 = _15647;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15664 = _15630 * _15647;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15664 = (_15630 * _15647) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15664 = _15630 + _15647;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15664 = mix(_15647, _15630, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15664 = mix(_15647, _15630, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15664 = mix(_15647, _15630, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _15664 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15716 = S1_ALPHA_ARG1 & 15;
            vec4 _15713;
            if (_15716 == 0)
            {
                _15713 = _5687;
            }
            else
            {
                if (_15716 == 2)
                {
                    _15713 = _5495;
                }
                else
                {
                    if (_15716 == 3)
                    {
                        _15713 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15713 = _15416;
                    }
                }
            }
            int _15733 = S1_ALPHA_ARG2 & 15;
            vec4 _15730;
            if (_15733 == 0)
            {
                _15730 = _5687;
            }
            else
            {
                if (_15733 == 2)
                {
                    _15730 = _5495;
                }
                else
                {
                    if (_15733 == 3)
                    {
                        _15730 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15730 = _15416;
                    }
                }
            }
            vec4 _15747;
            if (S1_ALPHA_OP == 2)
            {
                _15747 = _15713;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15747 = _15730;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15747 = _15713 * _15730;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15747 = (_15713 * _15730) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15747 = _15713 + _15730;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15747 = mix(_15730, _15713, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15747 = mix(_15730, _15713, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15747 = mix(_15730, _15713, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _15747 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15416 = vec4(_15664.xyz, _15747.w);
        }
        if (STAGES > 2)
        {
            int _15810 = S2_COLOR_ARG1 & 15;
            vec4 _15807;
            if (_15810 == 0)
            {
                _15807 = _5687;
            }
            else
            {
                if (_15810 == 2)
                {
                    _15807 = _5496;
                }
                else
                {
                    if (_15810 == 3)
                    {
                        _15807 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15807 = _15416;
                    }
                }
            }
            int _15827 = S2_COLOR_ARG2 & 15;
            vec4 _15824;
            if (_15827 == 0)
            {
                _15824 = _5687;
            }
            else
            {
                if (_15827 == 2)
                {
                    _15824 = _5496;
                }
                else
                {
                    if (_15827 == 3)
                    {
                        _15824 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15824 = _15416;
                    }
                }
            }
            vec4 _15841;
            if (S2_COLOR_OP == 2)
            {
                _15841 = _15807;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15841 = _15824;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15841 = _15807 * _15824;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15841 = (_15807 * _15824) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15841 = _15807 + _15824;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15841 = mix(_15824, _15807, vec4(_5496.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15841 = mix(_15824, _15807, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15841 = mix(_15824, _15807, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _15841 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15893 = S2_ALPHA_ARG1 & 15;
            vec4 _15890;
            if (_15893 == 0)
            {
                _15890 = _5687;
            }
            else
            {
                if (_15893 == 2)
                {
                    _15890 = _5496;
                }
                else
                {
                    if (_15893 == 3)
                    {
                        _15890 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15890 = _15416;
                    }
                }
            }
            int _15910 = S2_ALPHA_ARG2 & 15;
            vec4 _15907;
            if (_15910 == 0)
            {
                _15907 = _5687;
            }
            else
            {
                if (_15910 == 2)
                {
                    _15907 = _5496;
                }
                else
                {
                    if (_15910 == 3)
                    {
                        _15907 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15907 = _15416;
                    }
                }
            }
            vec4 _15924;
            if (S2_ALPHA_OP == 2)
            {
                _15924 = _15890;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15924 = _15907;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15924 = _15890 * _15907;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15924 = (_15890 * _15907) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15924 = _15890 + _15907;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15924 = mix(_15907, _15890, vec4(_5496.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15924 = mix(_15907, _15890, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15924 = mix(_15907, _15890, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _15924 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15416 = vec4(_15841.xyz, _15924.w);
        }
        if (STAGES > 3)
        {
            int _15987 = S3_COLOR_ARG1 & 15;
            vec4 _15984;
            if (_15987 == 0)
            {
                _15984 = _5687;
            }
            else
            {
                if (_15987 == 2)
                {
                    _15984 = _5497;
                }
                else
                {
                    if (_15987 == 3)
                    {
                        _15984 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15984 = _15416;
                    }
                }
            }
            int _16004 = S3_COLOR_ARG2 & 15;
            vec4 _16001;
            if (_16004 == 0)
            {
                _16001 = _5687;
            }
            else
            {
                if (_16004 == 2)
                {
                    _16001 = _5497;
                }
                else
                {
                    if (_16004 == 3)
                    {
                        _16001 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16001 = _15416;
                    }
                }
            }
            vec4 _16018;
            if (S3_COLOR_OP == 2)
            {
                _16018 = _15984;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16018 = _16001;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16018 = _15984 * _16001;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16018 = (_15984 * _16001) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16018 = _15984 + _16001;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16018 = mix(_16001, _15984, vec4(_5497.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16018 = mix(_16001, _15984, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16018 = mix(_16001, _15984, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _16018 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16070 = S3_ALPHA_ARG1 & 15;
            vec4 _16067;
            if (_16070 == 0)
            {
                _16067 = _5687;
            }
            else
            {
                if (_16070 == 2)
                {
                    _16067 = _5497;
                }
                else
                {
                    if (_16070 == 3)
                    {
                        _16067 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16067 = _15416;
                    }
                }
            }
            int _16087 = S3_ALPHA_ARG2 & 15;
            vec4 _16084;
            if (_16087 == 0)
            {
                _16084 = _5687;
            }
            else
            {
                if (_16087 == 2)
                {
                    _16084 = _5497;
                }
                else
                {
                    if (_16087 == 3)
                    {
                        _16084 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16084 = _15416;
                    }
                }
            }
            vec4 _16101;
            if (S3_ALPHA_OP == 2)
            {
                _16101 = _16067;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16101 = _16084;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16101 = _16067 * _16084;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16101 = (_16067 * _16084) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16101 = _16067 + _16084;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16101 = mix(_16084, _16067, vec4(_5497.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16101 = mix(_16084, _16067, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16101 = mix(_16084, _16067, vec4(_15416.w));
                                        }
                                        else
                                        {
                                            _16101 = _15416;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15416 = vec4(_16018.xyz, _16101.w);
        }
        _20281 = _15416;
        vec4 _16151;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16151 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5441);
                break;
            }
            _16151 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5441);
            break;
        } while(false);
        vec4 _16195;
        if (STAGES > 0)
        {
            int _16235 = S0_COLOR_ARG1 & 15;
            vec4 _16232;
            if (_16235 == 0)
            {
                _16232 = _16151;
            }
            else
            {
                if (_16235 == 2)
                {
                    _16232 = _5998;
                }
                else
                {
                    if (_16235 == 3)
                    {
                        _16232 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16232 = _16151;
                    }
                }
            }
            int _16252 = S0_COLOR_ARG2 & 15;
            vec4 _16249;
            if (_16252 == 0)
            {
                _16249 = _16151;
            }
            else
            {
                if (_16252 == 2)
                {
                    _16249 = _5998;
                }
                else
                {
                    if (_16252 == 3)
                    {
                        _16249 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16249 = _16151;
                    }
                }
            }
            vec4 _16266;
            if (S0_COLOR_OP == 2)
            {
                _16266 = _16232;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16266 = _16249;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16266 = _16232 * _16249;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16266 = (_16232 * _16249) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16266 = _16232 + _16249;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16266 = mix(_16249, _16232, vec4(_5998.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16266 = mix(_16249, _16232, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16266 = mix(_16249, _16232, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16266 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16318 = S0_ALPHA_ARG1 & 15;
            vec4 _16315;
            if (_16318 == 0)
            {
                _16315 = _16151;
            }
            else
            {
                if (_16318 == 2)
                {
                    _16315 = _5998;
                }
                else
                {
                    if (_16318 == 3)
                    {
                        _16315 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16315 = _16151;
                    }
                }
            }
            int _16335 = S0_ALPHA_ARG2 & 15;
            vec4 _16332;
            if (_16335 == 0)
            {
                _16332 = _16151;
            }
            else
            {
                if (_16335 == 2)
                {
                    _16332 = _5998;
                }
                else
                {
                    if (_16335 == 3)
                    {
                        _16332 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16332 = _16151;
                    }
                }
            }
            vec4 _16349;
            if (S0_ALPHA_OP == 2)
            {
                _16349 = _16315;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16349 = _16332;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16349 = _16315 * _16332;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16349 = (_16315 * _16332) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16349 = _16315 + _16332;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16349 = mix(_16332, _16315, vec4(_5998.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16349 = mix(_16332, _16315, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16349 = mix(_16332, _16315, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16349 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16195 = vec4(_16266.xyz, _16349.w);
        }
        else
        {
            _16195 = _16151;
        }
        if (STAGES > 1)
        {
            int _16412 = S1_COLOR_ARG1 & 15;
            vec4 _16409;
            if (_16412 == 0)
            {
                _16409 = _16151;
            }
            else
            {
                if (_16412 == 2)
                {
                    _16409 = _5495;
                }
                else
                {
                    if (_16412 == 3)
                    {
                        _16409 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16409 = _16195;
                    }
                }
            }
            int _16429 = S1_COLOR_ARG2 & 15;
            vec4 _16426;
            if (_16429 == 0)
            {
                _16426 = _16151;
            }
            else
            {
                if (_16429 == 2)
                {
                    _16426 = _5495;
                }
                else
                {
                    if (_16429 == 3)
                    {
                        _16426 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16426 = _16195;
                    }
                }
            }
            vec4 _16443;
            if (S1_COLOR_OP == 2)
            {
                _16443 = _16409;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16443 = _16426;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16443 = _16409 * _16426;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16443 = (_16409 * _16426) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16443 = _16409 + _16426;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16443 = mix(_16426, _16409, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16443 = mix(_16426, _16409, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16443 = mix(_16426, _16409, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16443 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16495 = S1_ALPHA_ARG1 & 15;
            vec4 _16492;
            if (_16495 == 0)
            {
                _16492 = _16151;
            }
            else
            {
                if (_16495 == 2)
                {
                    _16492 = _5495;
                }
                else
                {
                    if (_16495 == 3)
                    {
                        _16492 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16492 = _16195;
                    }
                }
            }
            int _16512 = S1_ALPHA_ARG2 & 15;
            vec4 _16509;
            if (_16512 == 0)
            {
                _16509 = _16151;
            }
            else
            {
                if (_16512 == 2)
                {
                    _16509 = _5495;
                }
                else
                {
                    if (_16512 == 3)
                    {
                        _16509 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16509 = _16195;
                    }
                }
            }
            vec4 _16526;
            if (S1_ALPHA_OP == 2)
            {
                _16526 = _16492;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16526 = _16509;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16526 = _16492 * _16509;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16526 = (_16492 * _16509) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16526 = _16492 + _16509;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16526 = mix(_16509, _16492, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16526 = mix(_16509, _16492, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16526 = mix(_16509, _16492, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16526 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16195 = vec4(_16443.xyz, _16526.w);
        }
        if (STAGES > 2)
        {
            int _16589 = S2_COLOR_ARG1 & 15;
            vec4 _16586;
            if (_16589 == 0)
            {
                _16586 = _16151;
            }
            else
            {
                if (_16589 == 2)
                {
                    _16586 = _5496;
                }
                else
                {
                    if (_16589 == 3)
                    {
                        _16586 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16586 = _16195;
                    }
                }
            }
            int _16606 = S2_COLOR_ARG2 & 15;
            vec4 _16603;
            if (_16606 == 0)
            {
                _16603 = _16151;
            }
            else
            {
                if (_16606 == 2)
                {
                    _16603 = _5496;
                }
                else
                {
                    if (_16606 == 3)
                    {
                        _16603 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16603 = _16195;
                    }
                }
            }
            vec4 _16620;
            if (S2_COLOR_OP == 2)
            {
                _16620 = _16586;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16620 = _16603;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16620 = _16586 * _16603;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16620 = (_16586 * _16603) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16620 = _16586 + _16603;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16620 = mix(_16603, _16586, vec4(_5496.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16620 = mix(_16603, _16586, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16620 = mix(_16603, _16586, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16620 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16672 = S2_ALPHA_ARG1 & 15;
            vec4 _16669;
            if (_16672 == 0)
            {
                _16669 = _16151;
            }
            else
            {
                if (_16672 == 2)
                {
                    _16669 = _5496;
                }
                else
                {
                    if (_16672 == 3)
                    {
                        _16669 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16669 = _16195;
                    }
                }
            }
            int _16689 = S2_ALPHA_ARG2 & 15;
            vec4 _16686;
            if (_16689 == 0)
            {
                _16686 = _16151;
            }
            else
            {
                if (_16689 == 2)
                {
                    _16686 = _5496;
                }
                else
                {
                    if (_16689 == 3)
                    {
                        _16686 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16686 = _16195;
                    }
                }
            }
            vec4 _16703;
            if (S2_ALPHA_OP == 2)
            {
                _16703 = _16669;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16703 = _16686;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16703 = _16669 * _16686;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16703 = (_16669 * _16686) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16703 = _16669 + _16686;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16703 = mix(_16686, _16669, vec4(_5496.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16703 = mix(_16686, _16669, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16703 = mix(_16686, _16669, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16703 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16195 = vec4(_16620.xyz, _16703.w);
        }
        if (STAGES > 3)
        {
            int _16766 = S3_COLOR_ARG1 & 15;
            vec4 _16763;
            if (_16766 == 0)
            {
                _16763 = _16151;
            }
            else
            {
                if (_16766 == 2)
                {
                    _16763 = _5497;
                }
                else
                {
                    if (_16766 == 3)
                    {
                        _16763 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16763 = _16195;
                    }
                }
            }
            int _16783 = S3_COLOR_ARG2 & 15;
            vec4 _16780;
            if (_16783 == 0)
            {
                _16780 = _16151;
            }
            else
            {
                if (_16783 == 2)
                {
                    _16780 = _5497;
                }
                else
                {
                    if (_16783 == 3)
                    {
                        _16780 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16780 = _16195;
                    }
                }
            }
            vec4 _16797;
            if (S3_COLOR_OP == 2)
            {
                _16797 = _16763;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16797 = _16780;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16797 = _16763 * _16780;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16797 = (_16763 * _16780) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16797 = _16763 + _16780;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16797 = mix(_16780, _16763, vec4(_5497.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16797 = mix(_16780, _16763, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16797 = mix(_16780, _16763, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16797 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16849 = S3_ALPHA_ARG1 & 15;
            vec4 _16846;
            if (_16849 == 0)
            {
                _16846 = _16151;
            }
            else
            {
                if (_16849 == 2)
                {
                    _16846 = _5497;
                }
                else
                {
                    if (_16849 == 3)
                    {
                        _16846 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16846 = _16195;
                    }
                }
            }
            int _16866 = S3_ALPHA_ARG2 & 15;
            vec4 _16863;
            if (_16866 == 0)
            {
                _16863 = _16151;
            }
            else
            {
                if (_16866 == 2)
                {
                    _16863 = _5497;
                }
                else
                {
                    if (_16866 == 3)
                    {
                        _16863 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16863 = _16195;
                    }
                }
            }
            vec4 _16880;
            if (S3_ALPHA_OP == 2)
            {
                _16880 = _16846;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16880 = _16863;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16880 = _16846 * _16863;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16880 = (_16846 * _16863) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16880 = _16846 + _16863;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16880 = mix(_16863, _16846, vec4(_5497.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16880 = mix(_16863, _16846, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16880 = mix(_16863, _16846, vec4(_16195.w));
                                        }
                                        else
                                        {
                                            _16880 = _16195;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16195 = vec4(_16797.xyz, _16880.w);
        }
        _20282 = _16195;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20280.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20289 = _20280;
    vec4 _20290 = _20281;
    vec4 _20291 = _20282;
    vec3 _20292 = _20283;
    vec4 _16930;
    do
    {
        float _17090;
        if (vView.w != 0.0)
        {
            _17090 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17090 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17115 = clamp(_20289.xyz, vec3(0.0), vec3(1.0));
            vec3 _16953 = _17115 * clamp(_20289.w, 0.0, 1.0);
            vec3 _17121 = abs(_16953);
            vec3 _17123 = _17121 * vec3(0.077399380505084991455078125);
            vec3 _17128 = pow((_17121 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17116;
            if (_17121.x <= 0.040449999272823333740234375)
            {
                _17116 = _17123.x;
            }
            else
            {
                _17116 = _17128.x;
            }
            float _17117;
            if (_17121.y <= 0.040449999272823333740234375)
            {
                _17117 = _17123.y;
            }
            else
            {
                _17117 = _17128.y;
            }
            float _17118;
            if (_17121.z <= 0.040449999272823333740234375)
            {
                _17118 = _17123.z;
            }
            else
            {
                _17118 = _17128.z;
            }
            vec3 _17163 = abs(_17115);
            vec3 _17165 = _17163 * vec3(0.077399380505084991455078125);
            vec3 _17170 = pow((_17163 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17158;
            if (_17163.x <= 0.040449999272823333740234375)
            {
                _17158 = _17165.x;
            }
            else
            {
                _17158 = _17170.x;
            }
            float _17159;
            if (_17163.y <= 0.040449999272823333740234375)
            {
                _17159 = _17165.y;
            }
            else
            {
                _17159 = _17170.y;
            }
            float _17160;
            if (_17163.z <= 0.040449999272823333740234375)
            {
                _17160 = _17165.z;
            }
            else
            {
                _17160 = _17170.z;
            }
            _16930 = vec4(min((vec3(ivec3(sign(_16953))) * vec3(_17116, _17117, _17118)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17115))) * vec3(_17158, _17159, _17160)) * _17090, 1.0);
            break;
        }
        vec3 _17202 = clamp(_20289.xyz, vec3(0.0), vec3(1.0));
        vec3 _17208 = abs(_17202);
        vec3 _17210 = _17208 * vec3(0.077399380505084991455078125);
        vec3 _17215 = pow((_17208 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17203;
        if (_17208.x <= 0.040449999272823333740234375)
        {
            _17203 = _17210.x;
        }
        else
        {
            _17203 = _17215.x;
        }
        float _17204;
        if (_17208.y <= 0.040449999272823333740234375)
        {
            _17204 = _17210.y;
        }
        else
        {
            _17204 = _17215.y;
        }
        float _17205;
        if (_17208.z <= 0.040449999272823333740234375)
        {
            _17205 = _17210.z;
        }
        else
        {
            _17205 = _17215.z;
        }
        vec3 _17244 = vec3(ivec3(sign(_17202))) * vec3(_17203, _17204, _17205);
        vec3 _16931;
        vec3 _16932;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17247 = clamp(_20290.xyz, vec3(0.0), vec3(1.0));
            vec3 _17253 = abs(_17247);
            vec3 _17255 = _17253 * vec3(0.077399380505084991455078125);
            vec3 _17260 = pow((_17253 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17248;
            if (_17253.x <= 0.040449999272823333740234375)
            {
                _17248 = _17255.x;
            }
            else
            {
                _17248 = _17260.x;
            }
            float _17249;
            if (_17253.y <= 0.040449999272823333740234375)
            {
                _17249 = _17255.y;
            }
            else
            {
                _17249 = _17260.y;
            }
            float _17250;
            if (_17253.z <= 0.040449999272823333740234375)
            {
                _17250 = _17255.z;
            }
            else
            {
                _17250 = _17260.z;
            }
            vec3 _17289 = vec3(ivec3(sign(_17247))) * vec3(_17248, _17249, _17250);
            vec3 _16982 = normalize(-vView.xyz);
            float _16986 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16933 = vec3(0.0);
            vec3 _16934 = vec3(0.0);
            float _16935 = 1.0;
            int _16936 = 0;
            vec3 _17292 = clamp(_20291.xyz, vec3(0.0), vec3(1.0));
            vec3 _17298 = abs(_17292);
            vec3 _17300 = _17298 * vec3(0.077399380505084991455078125);
            vec3 _17305 = pow((_17298 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17293;
            if (_17298.x <= 0.040449999272823333740234375)
            {
                _17293 = _17300.x;
            }
            else
            {
                _17293 = _17305.x;
            }
            float _17294;
            if (_17298.y <= 0.040449999272823333740234375)
            {
                _17294 = _17300.y;
            }
            else
            {
                _17294 = _17305.y;
            }
            float _17295;
            if (_17298.z <= 0.040449999272823333740234375)
            {
                _17295 = _17300.z;
            }
            else
            {
                _17295 = _17305.z;
            }
            vec3 _17334 = vec3(ivec3(sign(_17292))) * vec3(_17293, _17294, _17295);
            float _16937;
            float _17349;
            bool _17353;
            float _17354;
            float _17504;
            bool _17505;
            float _17534;
            bool _17547;
            bool _17549;
            float _17550;
            float _17642;
            bool _17661;
            int _17662;
            float _17663;
            float _17748;
            bool _17749;
            float _17793;
            bool _17794;
            float _17823;
            bool _17864;
            int _17865;
            float _17866;
            float _17951;
            bool _17952;
            float _17996;
            bool _17997;
            float _18026;
            float _18068;
            float _18085;
            bool _18086;
            float _18186;
            float _18208;
            float _18230;
            float _18252;
            float _18274;
            vec4 _18295;
            vec4 _18296;
            vec4 _18297;
            vec4 _18298;
            float _18497;
            float _18571;
            float _18593;
            float _18615;
            float _18632;
            bool _18633;
            float _18733;
            float _18755;
            float _18777;
            float _18799;
            float _18821;
            vec4 _18842;
            vec4 _18843;
            vec4 _18844;
            vec4 _18845;
            float _19044;
            float _19118;
            float _19140;
            float _19162;
            float _19163;
            vec3 _19164;
            vec2 _19425;
            float _19426;
            int _19427;
            float _19428;
            float _19429;
            vec2 _19452;
            float _19453;
            int _19454;
            float _19455;
            float _19456;
            vec4 _20302;
            float _20303;
            float _20304;
            vec4 _20323;
            float _20324;
            float _20325;
            for (;;)
            {
                if (!(_16936 < 10))
                {
                    break;
                }
                if (_16936 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16936].shadow.x > 0.5)
                {
                    do
                    {
                        int _17362 = int(SceneLights_1.gObjectLights.data[_16936].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16936].shadow.y <= 0.0)
                        {
                            _17349 = 1.0;
                            break;
                        }
                        float _17352 = 0.0;
                        if (_17362 == 16)
                        {
                            _17546 = false;
                            do
                            {
                                int _17558 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17352 = 0.0;
                                int _17548 = 0;
                                for (;;)
                                {
                                    bool _17566_ladder_break = false;
                                    do
                                    {
                                        if (!(_17548 < 4))
                                        {
                                            _17566_ladder_break = true;
                                            break;
                                        }
                                        if (_17548 >= _17558)
                                        {
                                            _17566_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17642 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17548].xyz);
                                        }
                                        else
                                        {
                                            _17642 = vView.z;
                                        }
                                        if (_17642 > DeferredShadows_1.gCascadeSplit[_17548])
                                        {
                                            _17549 = true;
                                        }
                                        else
                                        {
                                            int _17670 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17749 = true;
                                                }
                                                else
                                                {
                                                    _17749 = DeferredShadows_1.gCascadeTexel[_17548] <= 0.0;
                                                }
                                                if (_17749)
                                                {
                                                    _17748 = 1.0;
                                                    break;
                                                }
                                                _17748 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17548]);
                                                break;
                                            } while(false);
                                            if (_17670 >= 3)
                                            {
                                                _17661 = _17670 <= 5;
                                            }
                                            else
                                            {
                                                _17661 = false;
                                            }
                                            if (_17661)
                                            {
                                                _17662 = clamp(int(floor((((float(3 + (2 * (_17670 - 3))) * _17748) - 1.0) * 0.5) + 0.5)), 1, _17670 + (-2)) + 2;
                                                _17663 = 1.0;
                                            }
                                            else
                                            {
                                                _17662 = _17670;
                                                _17663 = _17748;
                                            }
                                            do
                                            {
                                                if (_17662 == 1)
                                                {
                                                    _17793 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17662 == 2)
                                                {
                                                    _17794 = true;
                                                }
                                                else
                                                {
                                                    _17794 = _17662 == 6;
                                                }
                                                if (_17794)
                                                {
                                                    _17793 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17662 >= 3)
                                                {
                                                    _17794 = _17662 <= 5;
                                                }
                                                else
                                                {
                                                    _17794 = false;
                                                }
                                                if (_17794)
                                                {
                                                    _17793 = float(_17662 - 3) + 1.5;
                                                    break;
                                                }
                                                _17793 = 0.0;
                                                break;
                                            } while(false);
                                            float _17686 = _17663;
                                            float _17687 = _17793 * _17686;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17823 = max(1.0, _17687);
                                            }
                                            else
                                            {
                                                _17823 = 1.0;
                                            }
                                            vec3 _17695 = vView.xyz + (_5405 * ((SceneLights_1.gObjectLights.data[_16936].shadow.z * _17823) * DeferredShadows_1.gCascadeTexel[_17548]));
                                            int _17837 = _17548 * 4;
                                            vec3 _17863 = (((DeferredShadows_1.gCascadeMatrix.data[_17837].xyz * _17695.x) + (DeferredShadows_1.gCascadeMatrix.data[_17837 + 1].xyz * _17695.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17837 + 2].xyz * _17695.z)) + DeferredShadows_1.gCascadeMatrix.data[_17837 + 3].xyz;
                                            float _17701 = (_17687 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17702 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17704 = 1.0 - _17702;
                                            float _17707 = _17863.z;
                                            _20302 = vec4(_17702, _17702, _17704, _17704);
                                            _20303 = float(_17548);
                                            _20304 = _17707;
                                            _19425 = _17863.xy;
                                            _19426 = DeferredShadows_1.gCascadeParams.z * _17663;
                                            _19427 = _17662;
                                            _19428 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17707 >= 1.0)
                                            {
                                                _17663 = 1.0;
                                            }
                                            else
                                            {
                                                _17663 = -1.0;
                                            }
                                            _19429 = _17663;
                                            float _17725 = _17863.x;
                                            if (_17725 < _17701)
                                            {
                                                _17661 = true;
                                            }
                                            else
                                            {
                                                _17661 = _17863.y < _17701;
                                            }
                                            if (_17661)
                                            {
                                                _17661 = true;
                                            }
                                            else
                                            {
                                                _17661 = _17725 > (1.0 - _17701);
                                            }
                                            if (_17661)
                                            {
                                                _17661 = true;
                                            }
                                            else
                                            {
                                                _17661 = _17863.y > (1.0 - _17701);
                                            }
                                            _17549 = !(!_17661);
                                        }
                                        if (_17549)
                                        {
                                            break;
                                        }
                                        _20323 = _20302;
                                        _20324 = _20303;
                                        _20325 = _20304;
                                        _19452 = _19425;
                                        _19453 = _19426;
                                        _19454 = _19427;
                                        _19455 = _19428;
                                        _19456 = _19429;
                                        if (_17548 > 0)
                                        {
                                            _17550 = DeferredShadows_1.gCascadeSplit[_17548 - 1];
                                        }
                                        else
                                        {
                                            _17550 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17607 = (DeferredShadows_1.gCascadeSplit[_17548] - _17550) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17607 > 0.0)
                                        {
                                            _17550 = clamp((_17642 - (DeferredShadows_1.gCascadeSplit[_17548] - _17607)) / _17607, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17550 = 0.0;
                                        }
                                        _17352 = _17550;
                                        if (_17550 > 0.0)
                                        {
                                            if ((_17548 + 1) >= _17558)
                                            {
                                                _19456 = 1.0;
                                            }
                                            else
                                            {
                                                int _17624 = _17548 + 1;
                                                int _17873 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17952 = true;
                                                    }
                                                    else
                                                    {
                                                        _17952 = DeferredShadows_1.gCascadeTexel[_17624] <= 0.0;
                                                    }
                                                    if (_17952)
                                                    {
                                                        _17951 = 1.0;
                                                        break;
                                                    }
                                                    _17951 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17624]);
                                                    break;
                                                } while(false);
                                                if (_17873 >= 3)
                                                {
                                                    _17864 = _17873 <= 5;
                                                }
                                                else
                                                {
                                                    _17864 = false;
                                                }
                                                if (_17864)
                                                {
                                                    _17865 = clamp(int(floor((((float(3 + (2 * (_17873 - 3))) * _17951) - 1.0) * 0.5) + 0.5)), 1, _17873 + (-2)) + 2;
                                                    _17866 = 1.0;
                                                }
                                                else
                                                {
                                                    _17865 = _17873;
                                                    _17866 = _17951;
                                                }
                                                do
                                                {
                                                    if (_17865 == 1)
                                                    {
                                                        _17996 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17865 == 2)
                                                    {
                                                        _17997 = true;
                                                    }
                                                    else
                                                    {
                                                        _17997 = _17865 == 6;
                                                    }
                                                    if (_17997)
                                                    {
                                                        _17996 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17865 >= 3)
                                                    {
                                                        _17997 = _17865 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17997 = false;
                                                    }
                                                    if (_17997)
                                                    {
                                                        _17996 = float(_17865 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17996 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17889 = _17866;
                                                float _17890 = _17996 * _17889;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18026 = max(1.0, _17890);
                                                }
                                                else
                                                {
                                                    _18026 = 1.0;
                                                }
                                                vec3 _17898 = vView.xyz + (_5405 * ((SceneLights_1.gObjectLights.data[_16936].shadow.z * _18026) * DeferredShadows_1.gCascadeTexel[_17624]));
                                                int _18040 = _17624 * 4;
                                                vec3 _18066 = (((DeferredShadows_1.gCascadeMatrix.data[_18040].xyz * _17898.x) + (DeferredShadows_1.gCascadeMatrix.data[_18040 + 1].xyz * _17898.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18040 + 2].xyz * _17898.z)) + DeferredShadows_1.gCascadeMatrix.data[_18040 + 3].xyz;
                                                float _17904 = (_17890 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17905 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17907 = 1.0 - _17905;
                                                float _17910 = _18066.z;
                                                _20323 = vec4(_17905, _17905, _17907, _17907);
                                                _20324 = float(_17624);
                                                _20325 = _17910;
                                                _19452 = _18066.xy;
                                                _19453 = DeferredShadows_1.gCascadeParams.z * _17866;
                                                _19454 = _17865;
                                                _19455 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17910 >= 1.0)
                                                {
                                                    _17866 = 1.0;
                                                }
                                                else
                                                {
                                                    _17866 = -1.0;
                                                }
                                                _19456 = _17866;
                                                float _17928 = _18066.x;
                                                if (_17928 < _17904)
                                                {
                                                    _17864 = true;
                                                }
                                                else
                                                {
                                                    _17864 = _18066.y < _17904;
                                                }
                                                if (_17864)
                                                {
                                                    _17864 = true;
                                                }
                                                else
                                                {
                                                    _17864 = _17928 > (1.0 - _17904);
                                                }
                                                if (_17864)
                                                {
                                                    _17864 = true;
                                                }
                                                else
                                                {
                                                    _17864 = _18066.y > (1.0 - _17904);
                                                }
                                                if (!(!_17864))
                                                {
                                                    _17352 = 0.0;
                                                }
                                            }
                                        }
                                        _17546 = true;
                                        _17547 = true;
                                        _17566_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17566_ladder_break)
                                    {
                                        break;
                                    }
                                    _17548++;
                                    continue;
                                }
                                if (_17546)
                                {
                                    break;
                                }
                                _17546 = true;
                                _17547 = false;
                                break;
                            } while(false);
                            if (!_17547)
                            {
                                _17349 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17362 < 0)
                            {
                                _17353 = true;
                            }
                            else
                            {
                                _17353 = _17362 >= 16;
                            }
                            if (_17353)
                            {
                                _17349 = 1.0;
                                break;
                            }
                            int _17381 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17381 == 1)
                                {
                                    _17504 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17381 == 2)
                                {
                                    _17505 = true;
                                }
                                else
                                {
                                    _17505 = _17381 == 6;
                                }
                                if (_17505)
                                {
                                    _17504 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17381 >= 3)
                                {
                                    _17505 = _17381 <= 5;
                                }
                                else
                                {
                                    _17505 = false;
                                }
                                if (_17505)
                                {
                                    _17504 = float(_17381 - 3) + 1.5;
                                    break;
                                }
                                _17504 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17534 = max(1.0, _17504);
                            }
                            else
                            {
                                _17534 = 1.0;
                            }
                            vec3 _17394 = vView.xyz + (_5405 * ((SceneLights_1.gObjectLights.data[_16936].shadow.z * _17534) * length(SceneLights_1.gObjectLights.data[_16936].position.xyz - vView.xyz)));
                            int _17395 = _17362 * 4;
                            vec4 _17417 = (((DeferredShadows_1.gShadowMatrix.data[_17395] * _17394.x) + (DeferredShadows_1.gShadowMatrix.data[_17395 + 1] * _17394.y)) + (DeferredShadows_1.gShadowMatrix.data[_17395 + 2] * _17394.z)) + DeferredShadows_1.gShadowMatrix.data[_17395 + 3];
                            float _17418 = _17417.w;
                            if (_17418 <= 0.0)
                            {
                                _17349 = 1.0;
                                break;
                            }
                            vec3 _17424 = _17417.xyz / vec3(_17418);
                            float _17429 = _17424.z;
                            if (_17429 >= 1.0)
                            {
                                _17353 = true;
                            }
                            else
                            {
                                _17353 = _17424.x < DeferredShadows_1.gShadowRect.data[_17362].x;
                            }
                            if (_17353)
                            {
                                _17353 = true;
                            }
                            else
                            {
                                _17353 = _17424.y < DeferredShadows_1.gShadowRect.data[_17362].y;
                            }
                            if (_17353)
                            {
                                _17353 = true;
                            }
                            else
                            {
                                _17353 = _17424.x > DeferredShadows_1.gShadowRect.data[_17362].z;
                            }
                            if (_17353)
                            {
                                _17353 = true;
                            }
                            else
                            {
                                _17353 = _17424.y > DeferredShadows_1.gShadowRect.data[_17362].w;
                            }
                            if (_17353)
                            {
                                _17349 = 1.0;
                                break;
                            }
                            float _17463 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17471 = vec4(DeferredShadows_1.gShadowRect.data[_17362].xy + vec2(_17463), DeferredShadows_1.gShadowRect.data[_17362].zw - vec2(_17463));
                            _20302 = _17471;
                            _20303 = -1.0;
                            _20304 = _17429;
                            vec2 _17474 = _17424.xy;
                            _19425 = _17474;
                            _19426 = DeferredShadows_1.gShadowParams.x;
                            _19427 = _17381;
                            _19428 = DeferredShadows_1.gShadowParams.z;
                            _19429 = -1.0;
                            _20323 = _17471;
                            _20324 = -1.0;
                            _20325 = _17429;
                            _19452 = _17474;
                            _19453 = DeferredShadows_1.gShadowParams.x;
                            _19454 = _17381;
                            _19455 = DeferredShadows_1.gShadowParams.z;
                            _19456 = -1.0;
                        }
                        do
                        {
                            if (_19429 >= 0.0)
                            {
                                _18068 = _19429;
                                break;
                            }
                            do
                            {
                                if (_19427 == 1)
                                {
                                    float _18095 = _19428 * _19426;
                                    float _18096 = _18095 * 0.5;
                                    float _18097 = _18095 * (-0.5);
                                    do
                                    {
                                        vec2 _18193 = clamp(_19425 + vec2(_18097), _20302.xy, _20302.zw);
                                        if (_20303 < 0.0)
                                        {
                                            _18186 = texture(tex8, vec3(_18193, _20304));
                                            break;
                                        }
                                        _18186 = texture(tex9, vec4(vec3(_18193, _20303), _20304));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18215 = clamp(_19425 + vec2(_18096, _18097), _20302.xy, _20302.zw);
                                        if (_20303 < 0.0)
                                        {
                                            _18208 = texture(tex8, vec3(_18215, _20304));
                                            break;
                                        }
                                        _18208 = texture(tex9, vec4(vec3(_18215, _20303), _20304));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18237 = clamp(_19425 + vec2(_18097, _18096), _20302.xy, _20302.zw);
                                        if (_20303 < 0.0)
                                        {
                                            _18230 = texture(tex8, vec3(_18237, _20304));
                                            break;
                                        }
                                        _18230 = texture(tex9, vec4(vec3(_18237, _20303), _20304));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18259 = clamp(_19425 + vec2(_18096), _20302.xy, _20302.zw);
                                        if (_20303 < 0.0)
                                        {
                                            _18252 = texture(tex8, vec3(_18259, _20304));
                                            break;
                                        }
                                        _18252 = texture(tex9, vec4(vec3(_18259, _20303), _20304));
                                        break;
                                    } while(false);
                                    _18085 = (((_18186 + _18208) + _18230) + _18252) * 0.25;
                                    break;
                                }
                                if (_19427 == 2)
                                {
                                    int _18087 = -1;
                                    float _18088 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18087 <= 1))
                                        {
                                            break;
                                        }
                                        int _18089 = -1;
                                        for (;;)
                                        {
                                            if (!(_18089 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18281 = clamp(_19425 + (vec2(float(_18089), float(_18087)) * (_19428 * _19426)), _20302.xy, _20302.zw);
                                                if (_20303 < 0.0)
                                                {
                                                    _18274 = texture(tex8, vec3(_18281, _20304));
                                                    break;
                                                }
                                                _18274 = texture(tex9, vec4(vec3(_18281, _20303), _20304));
                                                break;
                                            } while(false);
                                            _18089++;
                                            _18088 += _18274;
                                            continue;
                                        }
                                        _18087++;
                                        continue;
                                    }
                                    _18085 = _18088 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19427 >= 3)
                                {
                                    _18086 = _19427 <= 5;
                                }
                                else
                                {
                                    _18086 = false;
                                }
                                if (_18086)
                                {
                                    int _18168 = 3 + (2 * (_19427 - 3));
                                    vec2 _18307 = (_19425 / vec2(_19426)) + vec2(0.5);
                                    vec2 _18308 = floor(_18307);
                                    vec2 _18309 = _18307 - _18308;
                                    vec2 _18312 = (_18308 - vec2(0.5)) * _19426;
                                    float _18313 = _18309.x;
                                    if (_18168 == 3)
                                    {
                                        float _18428 = 2.0 * _18313;
                                        float _18429 = 3.0 - _18428;
                                        float _18430 = 1.0 + _18428;
                                        _18295 = vec4(_18429, _18430, 0.0, 0.0);
                                        _18296 = vec4(((2.0 - _18313) / _18429) - 1.0, (_18313 / _18430) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18168 == 5)
                                        {
                                            float _18413 = 3.0 * _18313;
                                            float _18414 = 4.0 - _18413;
                                            float _18415 = 1.0 + _18413;
                                            _18295 = vec4(_18414, 7.0, _18415, 0.0);
                                            _18296 = vec4(((3.0 - (2.0 * _18313)) / _18414) - 2.0, (3.0 + _18313) * 0.14285714924335479736328125, (_18313 / _18415) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18387 = 5.0 * _18313;
                                            float _18388 = _18387 - 6.0;
                                            float _18389 = 11.0 * _18313;
                                            float _18390 = _18389 - 28.0;
                                            float _18392 = (-17.0) - _18389;
                                            float _18394 = (-1.0) - _18387;
                                            _18295 = vec4(_18388, _18390, _18392, _18394);
                                            float _18396 = 4.0 * _18313;
                                            _18296 = vec4(((_18396 - 5.0) / _18388) - 3.0, ((_18396 - 16.0) / _18390) - 1.0, (((-5.0) - (7.0 * _18313)) / _18392) + 1.0, ((-_18313) / _18394) + 3.0);
                                        }
                                    }
                                    float _18315 = _18309.y;
                                    if (_18168 == 3)
                                    {
                                        float _18485 = 2.0 * _18315;
                                        float _18486 = 3.0 - _18485;
                                        float _18487 = 1.0 + _18485;
                                        _18297 = vec4(_18486, _18487, 0.0, 0.0);
                                        _18298 = vec4(((2.0 - _18315) / _18486) - 1.0, (_18315 / _18487) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18168 == 5)
                                        {
                                            float _18470 = 3.0 * _18315;
                                            float _18471 = 4.0 - _18470;
                                            float _18472 = 1.0 + _18470;
                                            _18297 = vec4(_18471, 7.0, _18472, 0.0);
                                            _18298 = vec4(((3.0 - (2.0 * _18315)) / _18471) - 2.0, (3.0 + _18315) * 0.14285714924335479736328125, (_18315 / _18472) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18444 = 5.0 * _18315;
                                            float _18445 = _18444 - 6.0;
                                            float _18446 = 11.0 * _18315;
                                            float _18447 = _18446 - 28.0;
                                            float _18449 = (-17.0) - _18446;
                                            float _18451 = (-1.0) - _18444;
                                            _18297 = vec4(_18445, _18447, _18449, _18451);
                                            float _18453 = 4.0 * _18315;
                                            _18298 = vec4(((_18453 - 5.0) / _18445) - 3.0, ((_18453 - 16.0) / _18447) - 1.0, (((-5.0) - (7.0 * _18315)) / _18449) + 1.0, ((-_18315) / _18451) + 3.0);
                                        }
                                    }
                                    int _18318 = (_18168 / 2) + 1;
                                    int _18299 = 0;
                                    float _18300 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18299 < 4))
                                        {
                                            break;
                                        }
                                        if (_18299 >= _18318)
                                        {
                                            break;
                                        }
                                        int _18301 = 0;
                                        for (;;)
                                        {
                                            if (!(_18301 < 4))
                                            {
                                                break;
                                            }
                                            if (_18301 >= _18318)
                                            {
                                                break;
                                            }
                                            int _18343 = _18301;
                                            do
                                            {
                                                vec2 _18504 = clamp(_18312 + (vec2(_18296[_18343], _18298[_18299]) * _19426), _20302.xy, _20302.zw);
                                                if (_20303 < 0.0)
                                                {
                                                    _18497 = texture(tex8, vec3(_18504, _20304));
                                                    break;
                                                }
                                                _18497 = texture(tex9, vec4(vec3(_18504, _20303), _20304));
                                                break;
                                            } while(false);
                                            _18301++;
                                            _18300 += ((_18295[_18343] * _18297[_18299]) * _18497);
                                            continue;
                                        }
                                        _18299++;
                                        continue;
                                    }
                                    _18085 = _18300 / (dot(_18295, vec4(1.0)) * dot(_18297, vec4(1.0)));
                                    break;
                                }
                                if (_19427 == 6)
                                {
                                    int _18178 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18179 = _19428 * _19426;
                                    float _18523 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18518 = 0;
                                    float _18519 = 0.0;
                                    float _18524 = float(_18178);
                                    for (;;)
                                    {
                                        if (!(_18518 < 32))
                                        {
                                            break;
                                        }
                                        if (_18518 >= _18178)
                                        {
                                            break;
                                        }
                                        float _18545 = (float(_18518) * 2.3999631404876708984375) + _18523;
                                        do
                                        {
                                            vec2 _18578 = clamp(_19425 + (vec2(cos(_18545), sin(_18545)) * (sqrt((float(_18518) + 0.5) / _18524) * _18179)), _20302.xy, _20302.zw);
                                            if (_20303 < 0.0)
                                            {
                                                _18571 = texture(tex8, vec3(_18578, _20304));
                                                break;
                                            }
                                            _18571 = texture(tex9, vec4(vec3(_18578, _20303), _20304));
                                            break;
                                        } while(false);
                                        _18518++;
                                        _18519 += _18571;
                                        continue;
                                    }
                                    _18085 = _18519 / _18524;
                                    break;
                                }
                                do
                                {
                                    vec2 _18600 = clamp(_19425, _20302.xy, _20302.zw);
                                    if (_20303 < 0.0)
                                    {
                                        _18593 = texture(tex8, vec3(_18600, _20304));
                                        break;
                                    }
                                    _18593 = texture(tex9, vec4(vec3(_18600, _20303), _20304));
                                    break;
                                } while(false);
                                _18085 = _18593;
                                break;
                            } while(false);
                            _18068 = _18085;
                            break;
                        } while(false);
                        if (_17352 > 0.0)
                        {
                            do
                            {
                                if (_19456 >= 0.0)
                                {
                                    _18615 = _19456;
                                    break;
                                }
                                do
                                {
                                    if (_19454 == 1)
                                    {
                                        float _18642 = _19455 * _19453;
                                        float _18643 = _18642 * 0.5;
                                        float _18644 = _18642 * (-0.5);
                                        do
                                        {
                                            vec2 _18740 = clamp(_19452 + vec2(_18644), _20323.xy, _20323.zw);
                                            if (_20324 < 0.0)
                                            {
                                                _18733 = texture(tex8, vec3(_18740, _20325));
                                                break;
                                            }
                                            _18733 = texture(tex9, vec4(vec3(_18740, _20324), _20325));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18762 = clamp(_19452 + vec2(_18643, _18644), _20323.xy, _20323.zw);
                                            if (_20324 < 0.0)
                                            {
                                                _18755 = texture(tex8, vec3(_18762, _20325));
                                                break;
                                            }
                                            _18755 = texture(tex9, vec4(vec3(_18762, _20324), _20325));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18784 = clamp(_19452 + vec2(_18644, _18643), _20323.xy, _20323.zw);
                                            if (_20324 < 0.0)
                                            {
                                                _18777 = texture(tex8, vec3(_18784, _20325));
                                                break;
                                            }
                                            _18777 = texture(tex9, vec4(vec3(_18784, _20324), _20325));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18806 = clamp(_19452 + vec2(_18643), _20323.xy, _20323.zw);
                                            if (_20324 < 0.0)
                                            {
                                                _18799 = texture(tex8, vec3(_18806, _20325));
                                                break;
                                            }
                                            _18799 = texture(tex9, vec4(vec3(_18806, _20324), _20325));
                                            break;
                                        } while(false);
                                        _18632 = (((_18733 + _18755) + _18777) + _18799) * 0.25;
                                        break;
                                    }
                                    if (_19454 == 2)
                                    {
                                        int _18634 = -1;
                                        float _18635 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18634 <= 1))
                                            {
                                                break;
                                            }
                                            int _18636 = -1;
                                            for (;;)
                                            {
                                                if (!(_18636 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18828 = clamp(_19452 + (vec2(float(_18636), float(_18634)) * (_19455 * _19453)), _20323.xy, _20323.zw);
                                                    if (_20324 < 0.0)
                                                    {
                                                        _18821 = texture(tex8, vec3(_18828, _20325));
                                                        break;
                                                    }
                                                    _18821 = texture(tex9, vec4(vec3(_18828, _20324), _20325));
                                                    break;
                                                } while(false);
                                                _18636++;
                                                _18635 += _18821;
                                                continue;
                                            }
                                            _18634++;
                                            continue;
                                        }
                                        _18632 = _18635 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19454 >= 3)
                                    {
                                        _18633 = _19454 <= 5;
                                    }
                                    else
                                    {
                                        _18633 = false;
                                    }
                                    if (_18633)
                                    {
                                        int _18715 = 3 + (2 * (_19454 - 3));
                                        vec2 _18854 = (_19452 / vec2(_19453)) + vec2(0.5);
                                        vec2 _18855 = floor(_18854);
                                        vec2 _18856 = _18854 - _18855;
                                        vec2 _18859 = (_18855 - vec2(0.5)) * _19453;
                                        float _18860 = _18856.x;
                                        if (_18715 == 3)
                                        {
                                            float _18975 = 2.0 * _18860;
                                            float _18976 = 3.0 - _18975;
                                            float _18977 = 1.0 + _18975;
                                            _18842 = vec4(_18976, _18977, 0.0, 0.0);
                                            _18843 = vec4(((2.0 - _18860) / _18976) - 1.0, (_18860 / _18977) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18715 == 5)
                                            {
                                                float _18960 = 3.0 * _18860;
                                                float _18961 = 4.0 - _18960;
                                                float _18962 = 1.0 + _18960;
                                                _18842 = vec4(_18961, 7.0, _18962, 0.0);
                                                _18843 = vec4(((3.0 - (2.0 * _18860)) / _18961) - 2.0, (3.0 + _18860) * 0.14285714924335479736328125, (_18860 / _18962) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18934 = 5.0 * _18860;
                                                float _18935 = _18934 - 6.0;
                                                float _18936 = 11.0 * _18860;
                                                float _18937 = _18936 - 28.0;
                                                float _18939 = (-17.0) - _18936;
                                                float _18941 = (-1.0) - _18934;
                                                _18842 = vec4(_18935, _18937, _18939, _18941);
                                                float _18943 = 4.0 * _18860;
                                                _18843 = vec4(((_18943 - 5.0) / _18935) - 3.0, ((_18943 - 16.0) / _18937) - 1.0, (((-5.0) - (7.0 * _18860)) / _18939) + 1.0, ((-_18860) / _18941) + 3.0);
                                            }
                                        }
                                        float _18862 = _18856.y;
                                        if (_18715 == 3)
                                        {
                                            float _19032 = 2.0 * _18862;
                                            float _19033 = 3.0 - _19032;
                                            float _19034 = 1.0 + _19032;
                                            _18844 = vec4(_19033, _19034, 0.0, 0.0);
                                            _18845 = vec4(((2.0 - _18862) / _19033) - 1.0, (_18862 / _19034) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18715 == 5)
                                            {
                                                float _19017 = 3.0 * _18862;
                                                float _19018 = 4.0 - _19017;
                                                float _19019 = 1.0 + _19017;
                                                _18844 = vec4(_19018, 7.0, _19019, 0.0);
                                                _18845 = vec4(((3.0 - (2.0 * _18862)) / _19018) - 2.0, (3.0 + _18862) * 0.14285714924335479736328125, (_18862 / _19019) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18991 = 5.0 * _18862;
                                                float _18992 = _18991 - 6.0;
                                                float _18993 = 11.0 * _18862;
                                                float _18994 = _18993 - 28.0;
                                                float _18996 = (-17.0) - _18993;
                                                float _18998 = (-1.0) - _18991;
                                                _18844 = vec4(_18992, _18994, _18996, _18998);
                                                float _19000 = 4.0 * _18862;
                                                _18845 = vec4(((_19000 - 5.0) / _18992) - 3.0, ((_19000 - 16.0) / _18994) - 1.0, (((-5.0) - (7.0 * _18862)) / _18996) + 1.0, ((-_18862) / _18998) + 3.0);
                                            }
                                        }
                                        int _18865 = (_18715 / 2) + 1;
                                        int _18846 = 0;
                                        float _18847 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18846 < 4))
                                            {
                                                break;
                                            }
                                            if (_18846 >= _18865)
                                            {
                                                break;
                                            }
                                            int _18848 = 0;
                                            for (;;)
                                            {
                                                if (!(_18848 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18848 >= _18865)
                                                {
                                                    break;
                                                }
                                                int _18890 = _18848;
                                                do
                                                {
                                                    vec2 _19051 = clamp(_18859 + (vec2(_18843[_18890], _18845[_18846]) * _19453), _20323.xy, _20323.zw);
                                                    if (_20324 < 0.0)
                                                    {
                                                        _19044 = texture(tex8, vec3(_19051, _20325));
                                                        break;
                                                    }
                                                    _19044 = texture(tex9, vec4(vec3(_19051, _20324), _20325));
                                                    break;
                                                } while(false);
                                                _18848++;
                                                _18847 += ((_18842[_18890] * _18844[_18846]) * _19044);
                                                continue;
                                            }
                                            _18846++;
                                            continue;
                                        }
                                        _18632 = _18847 / (dot(_18842, vec4(1.0)) * dot(_18844, vec4(1.0)));
                                        break;
                                    }
                                    if (_19454 == 6)
                                    {
                                        int _18725 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18726 = _19455 * _19453;
                                        float _19070 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19065 = 0;
                                        float _19066 = 0.0;
                                        float _19071 = float(_18725);
                                        for (;;)
                                        {
                                            if (!(_19065 < 32))
                                            {
                                                break;
                                            }
                                            if (_19065 >= _18725)
                                            {
                                                break;
                                            }
                                            float _19092 = (float(_19065) * 2.3999631404876708984375) + _19070;
                                            do
                                            {
                                                vec2 _19125 = clamp(_19452 + (vec2(cos(_19092), sin(_19092)) * (sqrt((float(_19065) + 0.5) / _19071) * _18726)), _20323.xy, _20323.zw);
                                                if (_20324 < 0.0)
                                                {
                                                    _19118 = texture(tex8, vec3(_19125, _20325));
                                                    break;
                                                }
                                                _19118 = texture(tex9, vec4(vec3(_19125, _20324), _20325));
                                                break;
                                            } while(false);
                                            _19065++;
                                            _19066 += _19118;
                                            continue;
                                        }
                                        _18632 = _19066 / _19071;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19147 = clamp(_19452, _20323.xy, _20323.zw);
                                        if (_20324 < 0.0)
                                        {
                                            _19140 = texture(tex8, vec3(_19147, _20325));
                                            break;
                                        }
                                        _19140 = texture(tex9, vec4(vec3(_19147, _20324), _20325));
                                        break;
                                    } while(false);
                                    _18632 = _19140;
                                    break;
                                } while(false);
                                _18615 = _18632;
                                break;
                            } while(false);
                            _17354 = mix(_18068, _18615, _17352);
                        }
                        else
                        {
                            _17354 = _18068;
                        }
                        _17349 = mix(1.0, _17354, SceneLights_1.gObjectLights.data[_16936].shadow.y);
                        break;
                    } while(false);
                    _16937 = _17349;
                }
                else
                {
                    _16937 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16936].shadow.x + 0.5) - 1) == 16)
                {
                    _16935 = _16937;
                }
                do
                {
                    int _19169 = int(SceneLights_1.gObjectLights.data[_16936].color.w);
                    if (_19169 == 3)
                    {
                        _19164 = -SceneLights_1.gObjectLights.data[_16936].direction.xyz;
                        _19162 = 0.0;
                        _19163 = 1.0;
                    }
                    else
                    {
                        vec3 _19174 = SceneLights_1.gObjectLights.data[_16936].position.xyz - vView.xyz;
                        float _19176 = max(length(_19174), 9.9999999747524270787835121154785e-07);
                        if (_19176 >= SceneLights_1.gObjectLights.data[_16936].position.w)
                        {
                            break;
                        }
                        vec3 _19182 = _19174 / vec3(_19176);
                        float _19183 = _19176 / SceneLights_1.gObjectLights.data[_16936].position.w;
                        float _19188 = clamp(1.0 - (((_19183 * _19183) * _19183) * _19183), 0.0, 1.0);
                        float _19200 = (_19188 * _19188) / max((SceneLights_1.gObjectLights.data[_16936].attenuation.x + (SceneLights_1.gObjectLights.data[_16936].attenuation.y * _19176)) + ((SceneLights_1.gObjectLights.data[_16936].attenuation.z * _19176) * _19176), 9.9999999747524270787835121154785e-07);
                        if (_19169 == 2)
                        {
                            float _19242 = dot(-_19182, SceneLights_1.gObjectLights.data[_16936].direction.xyz);
                            if (_19242 <= SceneLights_1.gObjectLights.data[_16936].spot.y)
                            {
                                break;
                            }
                            if (_19242 < SceneLights_1.gObjectLights.data[_16936].spot.x)
                            {
                                _19163 = _19200 * pow(max((_19242 - SceneLights_1.gObjectLights.data[_16936].spot.y) / max(SceneLights_1.gObjectLights.data[_16936].spot.x - SceneLights_1.gObjectLights.data[_16936].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16936].direction.w);
                            }
                            else
                            {
                                _19163 = _19200;
                            }
                            _19162 = 0.0;
                        }
                        else
                        {
                            if (_19169 == 4)
                            {
                                vec3 _19207 = -_19174;
                                float _19210 = dot(_19207, SceneLights_1.gObjectLights.data[_16936].direction.xyz);
                                if (_19210 <= SceneLights_1.gObjectLights.data[_16936].attenuation.w)
                                {
                                    break;
                                }
                                float _19222 = sqrt(SceneLights_1.gObjectLights.data[_16936].attenuation.w * 0.5);
                                if (_19222 > 0.0)
                                {
                                    _19162 = smoothstep(SceneLights_1.gObjectLights.data[_16936].attenuation.w, SceneLights_1.gObjectLights.data[_16936].attenuation.w + _19222, _19210);
                                }
                                else
                                {
                                    _19162 = 1.0;
                                }
                                float _19230 = dot(_19207, cross(SceneLights_1.gObjectLights.data[_16936].direction.xyz, SceneLights_1.gObjectLights.data[_16936].up.xyz) * SceneLights_1.gObjectLights.data[_16936].up.w) / _19210;
                                float _19232 = dot(_19207, SceneLights_1.gObjectLights.data[_16936].up.xyz) / _19210;
                                float _19313 = SceneLights_1.gObjectLights.data[_16936].beam.y + (SceneLights_1.gObjectLights.data[_16936].beam.w * clamp(_19230 / SceneLights_1.gObjectLights.data[_16936].shape.z, 0.0, 1.0));
                                float _19330 = SceneLights_1.gObjectLights.data[_16936].spot.y / max(abs(_19232 - SceneLights_1.gObjectLights.data[_16936].spot.x), SceneLights_1.gObjectLights.data[_16936].spot.y);
                                float _19234 = _19162;
                                _19162 = max(0.0, SceneLights_1.gObjectLights.data[_16936].direction.w);
                                _19163 = _19200 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16936].shape.x, SceneLights_1.gObjectLights.data[_16936].beam.x, abs(_19230))) * (1.0 - smoothstep(_19313 - SceneLights_1.gObjectLights.data[_16936].spot.w, _19313 + SceneLights_1.gObjectLights.data[_16936].spot.w, _19232))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16936].shape.y, SceneLights_1.gObjectLights.data[_16936].beam.z, -_19232))) * mix(SceneLights_1.gObjectLights.data[_16936].shape.w, 1.0, _19330 * _19330)) * _19234);
                            }
                            else
                            {
                                _19162 = 0.0;
                                _19163 = _19200;
                            }
                        }
                        _19164 = _19182;
                    }
                    float _19268 = _19163 * _16937;
                    float _19270 = dot(_5405, _19164);
                    float _19275 = (_19270 + _19162) / (1.0 + _19162);
                    if (_19275 <= 0.0)
                    {
                        break;
                    }
                    _16933 += ((SceneLights_1.gObjectLights.data[_16936].color.xyz * _19275) * _19268);
                    if (_19270 <= 0.0)
                    {
                        break;
                    }
                    _16934 += ((SceneLights_1.gObjectLights.data[_16936].color.xyz * pow(max(dot(_5405, normalize(_19164 + _16982)), 0.0), _16986)) * _19268);
                    break;
                } while(false);
                _16936++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16937 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16937 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16931 = max(_17334 - (_17289 * ((1.0 - _16935) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16932 = _20292 * (1.0 - ((1.0 - _16935) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16931 = _17334;
                _16932 = _20292;
            }
            _16931 = (_16931 + (max(_17244 - _17289, vec3(0.0)) * min(_16933, vec3(1.0)))) + min(_16934 * _16937, vec3(1.0));
        }
        else
        {
            _16932 = _20292;
            _16931 = _17244;
        }
        vec3 _19342 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19344 = _19342 * vec3(0.077399380505084991455078125);
        vec3 _19349 = pow((_19342 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19337;
        if (_19342.x <= 0.040449999272823333740234375)
        {
            _19337 = _19344.x;
        }
        else
        {
            _19337 = _19349.x;
        }
        float _19338;
        if (_19342.y <= 0.040449999272823333740234375)
        {
            _19338 = _19344.y;
        }
        else
        {
            _19338 = _19349.y;
        }
        float _19339;
        if (_19342.z <= 0.040449999272823333740234375)
        {
            _19339 = _19344.z;
        }
        else
        {
            _19339 = _19349.z;
        }
        _16930 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19337, _19338, _19339), _16931 + _16932, vec3(_17090)), _20289.w);
        break;
    } while(false);
    rhi_FragColor = _16930;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _16930.w);
}

