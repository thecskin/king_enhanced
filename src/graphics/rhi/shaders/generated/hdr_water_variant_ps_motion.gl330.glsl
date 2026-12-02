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
in vec4 vMotionCur;
in vec4 vMotionPrev;
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;

void main()
{
    bool _17544 = false;
    bool _14397 = false;
    bool _14190 = false;
    bool _13485 = false;
    bool _11668 = false;
    bool _11461 = false;
    bool _10756 = false;
    bool _8939 = false;
    bool _8732 = false;
    bool _8027 = false;
    vec3 _5434 = dFdx(vView.xyz);
    vec3 _5437 = dFdy(vView.xyz);
    vec3 _5409 = normalize(cross(_5434, _5437));
    vec3 _5403;
    if (dot(_5409, vView.xyz) > 0.0)
    {
        _5403 = -_5409;
    }
    else
    {
        _5403 = _5409;
    }
    float _5416 = length(vNormal.xyz);
    if (_5416 > 9.9999999747524270787835121154785e-07)
    {
        _5403 = vNormal.xyz / vec3(_5416);
    }
    else
    {
        _5403 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5403, _5403) < (-0.89999997615814208984375))
    {
        _5403 = -_5403;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5439;
    do
    {
        int _5440;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5440 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5440 = -1;
        }
        bool _5441;
        if (_5440 >= 0)
        {
            _5441 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5441 = false;
        }
        if (_5441)
        {
            float _5475 = (SceneMaterial_1.gMatParams.z * float(_5440)) * 0.0039215688593685626983642578125;
            float _5442;
            if (_5475 > 0.9900000095367431640625)
            {
                _5442 = 1.0;
            }
            else
            {
                _5442 = _5475;
            }
            _5439 = _5442;
            break;
        }
        _5439 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5439);
    bool _5504 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5711 = dFdx(vView.xyz);
    vec3 _5714 = dFdy(vView.xyz);
    vec3 _5509 = cross(_5711, _5714);
    bool _5510 = STAGES > 0;
    vec4 _5487;
    if (_5510)
    {
        if (S0_TEX != 0)
        {
            vec2 _5715;
            if (S0_UV == 1)
            {
                _5715 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5715 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5715 = vUv3;
                    }
                    else
                    {
                        _5715 = vUv0;
                    }
                }
            }
            _5487 = texture(tex0, _5715);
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
    bool _5522 = STAGES > 1;
    vec4 _5488;
    vec2 _5489;
    if (_5522)
    {
        if (S1_TEX != 0)
        {
            vec2 _5735;
            if (S1_UV == 1)
            {
                _5735 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5735 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5735 = vUv3;
                    }
                    else
                    {
                        _5735 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5755;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5774 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5777 = cos(_5774) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5779 = sin(_5774) * SceneMaterial_1.gStageBump.data[0].x;
                        _5755 = vec4(_5777, _5779, -_5779, _5777);
                    }
                    else
                    {
                        _5755 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5791 = ((_5487.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5793 = _5791.x;
                    float _5796 = _5791.y;
                    _5489 = _5735 + vec2((_5755.x * _5793) + (_5755.z * _5796), (_5755.y * _5793) + (_5755.w * _5796));
                }
                else
                {
                    _5489 = _5735;
                }
            }
            else
            {
                _5489 = _5735;
            }
            _5488 = texture(tex1, _5489);
        }
        else
        {
            _5488 = vec4(1.0);
        }
    }
    else
    {
        _5488 = vec4(1.0);
    }
    bool _5547 = STAGES > 2;
    vec4 _5490;
    if (_5547)
    {
        if (S2_TEX != 0)
        {
            vec2 _5805;
            if (S2_UV == 1)
            {
                _5805 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5805 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5805 = vUv3;
                    }
                    else
                    {
                        _5805 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5825;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5844 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5847 = cos(_5844) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5849 = sin(_5844) * SceneMaterial_1.gStageBump.data[1].x;
                        _5825 = vec4(_5847, _5849, -_5849, _5847);
                    }
                    else
                    {
                        _5825 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5861 = ((_5488.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5863 = _5861.x;
                    float _5866 = _5861.y;
                    _5489 = _5805 + vec2((_5825.x * _5863) + (_5825.z * _5866), (_5825.y * _5863) + (_5825.w * _5866));
                }
                else
                {
                    _5489 = _5805;
                }
            }
            else
            {
                _5489 = _5805;
            }
            _5490 = texture(tex2, _5489);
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
    bool _5572 = STAGES > 3;
    vec4 _5491;
    if (_5572)
    {
        if (S3_TEX != 0)
        {
            vec2 _5875;
            if (S3_UV == 1)
            {
                _5875 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5875 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5875 = vUv3;
                    }
                    else
                    {
                        _5875 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5895;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5914 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5917 = cos(_5914) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5919 = sin(_5914) * SceneMaterial_1.gStageBump.data[2].x;
                        _5895 = vec4(_5917, _5919, -_5919, _5917);
                    }
                    else
                    {
                        _5895 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5931 = ((_5490.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5933 = _5931.x;
                    float _5936 = _5931.y;
                    _5489 = _5875 + vec2((_5895.x * _5933) + (_5895.z * _5936), (_5895.y * _5933) + (_5895.w * _5936));
                }
                else
                {
                    _5489 = _5875;
                }
            }
            else
            {
                _5489 = _5875;
            }
            _5491 = texture(tex3, _5489);
        }
        else
        {
            _5491 = vec4(1.0);
        }
    }
    else
    {
        _5491 = vec4(1.0);
    }
    if (_5510)
    {
        if (S0_TEX == 2)
        {
            if (_5487.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5522)
    {
        if (S1_TEX == 2)
        {
            if (_5488.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5547)
    {
        if (S2_TEX == 2)
        {
            if (_5490.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5572)
    {
        if (S3_TEX == 2)
        {
            if (_5491.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5492;
    if (_5504)
    {
        _5492 = S0_COLOR_OP != 22;
    }
    else
    {
        _5492 = false;
    }
    vec4 _5945;
    if (_5492)
    {
        vec3 _5994 = clamp(_5487.xyz, vec3(0.0), vec3(1.0));
        vec3 _5962 = _5994 * 12.9200000762939453125;
        vec3 _5966 = (pow(_5994, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5956;
        if (_5994.x <= 0.003130800090730190277099609375)
        {
            _5956 = _5962.x;
        }
        else
        {
            _5956 = _5966.x;
        }
        float _5957;
        if (_5994.y <= 0.003130800090730190277099609375)
        {
            _5957 = _5962.y;
        }
        else
        {
            _5957 = _5966.y;
        }
        float _5958;
        if (_5994.z <= 0.003130800090730190277099609375)
        {
            _5958 = _5962.z;
        }
        else
        {
            _5958 = _5966.z;
        }
        _5945 = vec4(vec3(_5956, _5957, _5958), _5487.w);
    }
    else
    {
        _5945 = _5487;
    }
    bool _5995;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5995 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5995 = false;
    }
    vec4 _5996;
    if (_5995)
    {
        _5996 = vec4(0.0, 0.0, 0.0, _5945.w);
    }
    else
    {
        _5996 = _5945;
    }
    if (_5504)
    {
        _5492 = S1_COLOR_OP != 22;
    }
    else
    {
        _5492 = false;
    }
    vec4 _6023;
    if (_5492)
    {
        vec3 _6072 = clamp(_5488.xyz, vec3(0.0), vec3(1.0));
        vec3 _6040 = _6072 * 12.9200000762939453125;
        vec3 _6044 = (pow(_6072, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6034;
        if (_6072.x <= 0.003130800090730190277099609375)
        {
            _6034 = _6040.x;
        }
        else
        {
            _6034 = _6044.x;
        }
        float _6035;
        if (_6072.y <= 0.003130800090730190277099609375)
        {
            _6035 = _6040.y;
        }
        else
        {
            _6035 = _6044.y;
        }
        float _6036;
        if (_6072.z <= 0.003130800090730190277099609375)
        {
            _6036 = _6040.z;
        }
        else
        {
            _6036 = _6044.z;
        }
        _6023 = vec4(vec3(_6034, _6035, _6036), _5488.w);
    }
    else
    {
        _6023 = _5488;
    }
    bool _6073;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6073 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6073 = false;
    }
    vec4 _6074;
    if (_6073)
    {
        _6074 = vec4(0.0, 0.0, 0.0, _6023.w);
    }
    else
    {
        _6074 = _6023;
    }
    vec4 _5493 = _6074;
    if (_5504)
    {
        _5492 = S2_COLOR_OP != 22;
    }
    else
    {
        _5492 = false;
    }
    vec4 _6101;
    if (_5492)
    {
        vec3 _6150 = clamp(_5490.xyz, vec3(0.0), vec3(1.0));
        vec3 _6118 = _6150 * 12.9200000762939453125;
        vec3 _6122 = (pow(_6150, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6112;
        if (_6150.x <= 0.003130800090730190277099609375)
        {
            _6112 = _6118.x;
        }
        else
        {
            _6112 = _6122.x;
        }
        float _6113;
        if (_6150.y <= 0.003130800090730190277099609375)
        {
            _6113 = _6118.y;
        }
        else
        {
            _6113 = _6122.y;
        }
        float _6114;
        if (_6150.z <= 0.003130800090730190277099609375)
        {
            _6114 = _6118.z;
        }
        else
        {
            _6114 = _6122.z;
        }
        _6101 = vec4(vec3(_6112, _6113, _6114), _5490.w);
    }
    else
    {
        _6101 = _5490;
    }
    bool _6151;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6151 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6151 = false;
    }
    vec4 _6152;
    if (_6151)
    {
        _6152 = vec4(0.0, 0.0, 0.0, _6101.w);
    }
    else
    {
        _6152 = _6101;
    }
    vec4 _5494 = _6152;
    vec4 _6179;
    if (_5504)
    {
        vec3 _6228 = clamp(_5491.xyz, vec3(0.0), vec3(1.0));
        vec3 _6196 = _6228 * 12.9200000762939453125;
        vec3 _6200 = (pow(_6228, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6190;
        if (_6228.x <= 0.003130800090730190277099609375)
        {
            _6190 = _6196.x;
        }
        else
        {
            _6190 = _6200.x;
        }
        float _6191;
        if (_6228.y <= 0.003130800090730190277099609375)
        {
            _6191 = _6196.y;
        }
        else
        {
            _6191 = _6200.y;
        }
        float _6192;
        if (_6228.z <= 0.003130800090730190277099609375)
        {
            _6192 = _6196.z;
        }
        else
        {
            _6192 = _6200.z;
        }
        _6179 = vec4(vec3(_6190, _6191, _6192), _5491.w);
    }
    else
    {
        _6179 = _5491;
    }
    bool _6229;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6229 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6229 = false;
    }
    vec4 _6230;
    if (_6229)
    {
        _6230 = vec4(0.0, 0.0, 0.0, _6179.w);
    }
    else
    {
        _6230 = _6179;
    }
    vec4 _5495 = _6230;
    vec3 _5496 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6273 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6258;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6341;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6360 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6363 = cos(_6360) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6365 = sin(_6360) * SceneMaterial_1.gStageBump.data[0].x;
                    _6341 = vec4(_6363, _6365, -_6365, _6363);
                }
                else
                {
                    _6341 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6377 = ((_5487.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6379 = _6377.x;
                float _6382 = _6377.y;
                _6258 = vec2((_6341.x * _6379) + (_6341.z * _6382), (_6341.y * _6379) + (_6341.w * _6382));
            }
            else
            {
                _6258 = vec2(0.0);
            }
        }
        else
        {
            _6258 = vec2(0.0);
        }
        vec2 _6259;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6391;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6410 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6413 = cos(_6410) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6415 = sin(_6410) * SceneMaterial_1.gStageBump.data[1].x;
                    _6391 = vec4(_6413, _6415, -_6415, _6413);
                }
                else
                {
                    _6391 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6427 = ((_5488.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6429 = _6427.x;
                float _6432 = _6427.y;
                _6259 = vec2((_6391.x * _6429) + (_6391.z * _6432), (_6391.y * _6429) + (_6391.w * _6432));
            }
            else
            {
                _6259 = vec2(0.0);
            }
        }
        else
        {
            _6259 = vec2(0.0);
        }
        vec2 _6260;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6441;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6460 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6463 = cos(_6460) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6465 = sin(_6460) * SceneMaterial_1.gStageBump.data[2].x;
                    _6441 = vec4(_6463, _6465, -_6465, _6463);
                }
                else
                {
                    _6441 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6477 = ((_5490.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6479 = _6477.x;
                float _6482 = _6477.y;
                _6260 = vec2((_6441.x * _6479) + (_6441.z * _6482), (_6441.y * _6479) + (_6441.w * _6482));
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
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6273 == 1)
                {
                    vec3 _6491;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6491 = vNormal.xyz;
                    }
                    else
                    {
                        _6491 = _5509;
                    }
                    if (dot(_6491, vView.xyz) > 0.0)
                    {
                        _6491 = -_6491;
                    }
                    vec3 _6695 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6732 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6736 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6740 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6741 = cross(_6736, _6740);
                    vec3 _6750 = vec3(dot(_6695, _6741), dot(_6695, cross(_6740, _6732)), dot(_6695, cross(_6732, _6736))) / vec3(dot(_6732, _6741));
                    vec3 _6516 = -vView.xyz;
                    vec3 _6841 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6845 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6849 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6850 = cross(_6845, _6849);
                    vec3 _6518 = normalize(vec3(dot(_6516, _6850), dot(_6516, cross(_6849, _6841)), dot(_6516, cross(_6841, _6845))) / vec3(dot(_6841, _6850)));
                    vec3 _6950 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6954 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6958 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6959 = cross(_6954, _6958);
                    vec3 _6521 = normalize(vec3(dot(_6491, _6959), dot(_6491, cross(_6958, _6950)), dot(_6491, cross(_6950, _6954))) / vec3(dot(_6950, _6959)));
                    vec3 _6526 = normalize(vec3(_6521.xy * 0.00999999977648258209228515625, _6521.z));
                    vec3 _6492;
                    if (abs(_6526.z) < 0.89999997615814208984375)
                    {
                        _6492 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6492 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6535 = normalize(cross(_6492, _6526));
                    vec2 _6539 = _6258 * SceneWater_1.gWaterParams.x;
                    vec3 _6547 = normalize((_6526 + (_6535 * _6539.x)) + (cross(_6526, _6535) * _6539.y));
                    vec3 _6549 = reflect(-_6518, _6547);
                    float _6550 = dot(_6549, _6526);
                    vec3 _6493;
                    if (_6550 < 0.0)
                    {
                        _6493 = normalize(_6549 - (_6526 * (2.0 * _6550)));
                    }
                    else
                    {
                        _6493 = _6549;
                    }
                    float _7058 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7080 = vec4(_6750, 1.0);
                    vec3 _7088 = vec3(dot(_7080, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7080, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7080, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7127 = _7088 + (vec3(dot(_6526, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6526, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6526, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7088.z))));
                    vec3 _6574 = normalize(vec3(dot(_6493, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6493, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6493, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7165 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20118;
                    float _20119;
                    float _20120;
                    float _20121;
                    float _20122;
                    do
                    {
                        vec2 _20154 = vec2(0.0);
                        float _20155 = 0.0;
                        float _20156 = 0.0;
                        float _20157 = 0.0;
                        float _20158 = 0.0;
                        bool _7187;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7187 = true;
                        }
                        else
                        {
                            _7187 = _7058 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7187)
                        {
                            _7187 = true;
                        }
                        else
                        {
                            _7187 = _7127.z <= 0.0500000007450580596923828125;
                        }
                        if (_7187)
                        {
                            _20118 = _20154;
                            _20119 = _20155;
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            break;
                        }
                        float _7242 = _6574.z;
                        float _7188;
                        if (_7242 < 0.0)
                        {
                            _7188 = min(SceneWater_1.gWaterSsr.params.z, (_7127.z - 0.0500000007450580596923828125) / (-_7242));
                        }
                        else
                        {
                            _7188 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7188 <= 0.0)
                        {
                            _20118 = _20154;
                            _20119 = _20155;
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            break;
                        }
                        vec3 _7259 = _7127 + (_6574 * _7188);
                        float _7548 = _7127.z;
                        vec3 _7569 = vec3((((vec2(((_7127.x * SceneWater_1.gWaterSsr.projection.x) / _7548) + SceneWater_1.gWaterSsr.projection.z, -(((_7127.y * SceneWater_1.gWaterSsr.projection.y) / _7548) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7548);
                        float _7576 = _7259.z;
                        vec3 _7597 = vec3((((vec2(((_7259.x * SceneWater_1.gWaterSsr.projection.x) / _7576) + SceneWater_1.gWaterSsr.projection.z, -(((_7259.y * SceneWater_1.gWaterSsr.projection.y) / _7576) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7576);
                        vec2 _7269 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7271 = _7569.xy;
                        vec2 _7272 = _7597.xy - _7271;
                        float _7273 = length(_7272);
                        float _7601 = _7272.x;
                        float _7598;
                        if (_7601 > 0.0)
                        {
                            _7598 = min(1.0, (_7269.x - _7569.x) / _7601);
                        }
                        else
                        {
                            if (_7601 < 0.0)
                            {
                                _7598 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7569.x) / _7601);
                            }
                            else
                            {
                                _7598 = 1.0;
                            }
                        }
                        float _7620 = _7272.y;
                        if (_7620 > 0.0)
                        {
                            _7598 = min(_7598, (_7269.y - _7569.y) / _7620);
                        }
                        else
                        {
                            if (_7620 < 0.0)
                            {
                                _7598 = min(_7598, (SceneWater_1.gWaterSsr.viewport.y - _7569.y) / _7620);
                            }
                        }
                        float _7641 = max(_7598, 0.0);
                        if ((_7273 * _7641) < 1.5)
                        {
                            _20118 = _20154;
                            _20119 = _20155;
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _20158;
                            break;
                        }
                        int _7282 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7191 = -1.0;
                        _7187 = true;
                        bool _7189 = false;
                        float _7192 = _7127.z;
                        float _7193 = 0.0;
                        bool _7190 = true;
                        float _7194 = 0.0;
                        int _7195 = 0;
                        int _7196 = 0;
                        float _7284 = _7569.z;
                        float _7289 = float(_7282);
                        float _7293 = _7597.z - _7284;
                        float _7197;
                        float _7198;
                        bool _7199;
                        bool _7200;
                        bool _7201;
                        bool _7202;
                        bool _7203;
                        bool _7204;
                        bool _7205;
                        bool _7209;
                        float _7210;
                        float _7211;
                        for (;;)
                        {
                            if (!(_7195 < 128))
                            {
                                _7197 = -1.0;
                                break;
                            }
                            if (_7196 >= _7282)
                            {
                                _7197 = -1.0;
                                break;
                            }
                            float _7312 = (((float(_7196) + 1.0) - _7165) / _7289) * _7641;
                            float _7314 = 1.0 / mix(_7284, _7597.z, _7312);
                            float _7317 = (_7191 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7187)
                            {
                                _7199 = !_7189;
                            }
                            else
                            {
                                _7199 = false;
                            }
                            if (_7199)
                            {
                                _7200 = _7191 > 0.0;
                            }
                            else
                            {
                                _7200 = false;
                            }
                            if (_7200)
                            {
                                _7201 = _7192 < _7317;
                            }
                            else
                            {
                                _7201 = false;
                            }
                            if (_7201)
                            {
                                _7202 = _7317 < _7314;
                            }
                            else
                            {
                                _7202 = false;
                            }
                            if (_7202)
                            {
                                float _7347 = ((1.0 / _7317) - _7284) / _7293;
                                if (_7347 > _7193)
                                {
                                    _7203 = _7347 < _7312;
                                }
                                else
                                {
                                    _7203 = false;
                                }
                                if (_7203)
                                {
                                    _7197 = _7347;
                                    _7198 = _7317;
                                }
                                else
                                {
                                    _7197 = _7312;
                                    _7198 = _7314;
                                }
                            }
                            else
                            {
                                _7203 = _7202;
                                _7197 = _7312;
                                _7198 = _7314;
                            }
                            if (!_7203)
                            {
                                _7196++;
                            }
                            if ((_7197 * _7273) >= 1.5)
                            {
                                float _7369 = _7197;
                                vec2 _7371 = mix(_7271, _7597.xy, vec2(_7369));
                                vec4 _7651 = texelFetch(tex11, ivec2(int(_7371.x), int(_7371.y)), 0);
                                float _7653 = _7651.w;
                                float _7374 = _7198 - _7653;
                                if (_7374 > 0.0)
                                {
                                    _7204 = _7187;
                                }
                                else
                                {
                                    _7204 = false;
                                }
                                if (_7204)
                                {
                                    _7205 = _7374 < (SceneWater_1.gWaterSsr.params.y + abs(_7198 - _7192));
                                }
                                else
                                {
                                    _7205 = false;
                                }
                                if (_7205)
                                {
                                    float _7206 = _7193;
                                    float _7207 = _7197;
                                    int _7208 = 0;
                                    for (;;)
                                    {
                                        if (!(_7208 < 5))
                                        {
                                            break;
                                        }
                                        float _7405 = (_7206 + _7207) * 0.5;
                                        vec2 _7409 = mix(_7271, _7597.xy, vec2(_7405));
                                        if ((1.0 / mix(_7284, _7597.z, _7405)) > texelFetch(tex11, ivec2(int(_7409.x), int(_7409.y)), 0).w)
                                        {
                                            _7210 = _7206;
                                            _7211 = _7405;
                                        }
                                        else
                                        {
                                            _7210 = _7405;
                                            _7211 = _7207;
                                        }
                                        _7206 = _7210;
                                        _7207 = _7211;
                                        _7208++;
                                        continue;
                                    }
                                    float _7427 = 1.0 / mix(_7284, _7597.z, _7206);
                                    float _7430 = 1.0 / mix(_7284, _7597.z, _7207);
                                    vec2 _7435 = mix(_7271, _7597.xy, vec2(_7207));
                                    if ((_7430 - texelFetch(tex11, ivec2(int(_7435.x), int(_7435.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7430 - _7427)))
                                    {
                                        vec2 _7681 = mix(_7271, _7597.xy, vec2(_7206)) - vec2(0.5);
                                        vec2 _7682 = floor(_7681);
                                        vec2 _7683 = _7681 - _7682;
                                        vec2 _7685 = _7682 + vec2(0.5);
                                        vec2 _7687 = _7682 + vec2(1.5, 0.5);
                                        float _7689 = _7683.x;
                                        vec2 _7691 = _7682 + vec2(0.5, 1.5);
                                        vec2 _7693 = _7682 + vec2(1.5);
                                        float _7445 = _7427 - mix(mix(texelFetch(tex11, ivec2(int(_7685.x), int(_7685.y)), 0).w, texelFetch(tex11, ivec2(int(_7687.x), int(_7687.y)), 0).w, _7689), mix(texelFetch(tex11, ivec2(int(_7691.x), int(_7691.y)), 0).w, texelFetch(tex11, ivec2(int(_7693.x), int(_7693.y)), 0).w, _7689), _7683.y);
                                        vec2 _7749 = mix(_7271, _7597.xy, vec2(_7207)) - vec2(0.5);
                                        vec2 _7750 = floor(_7749);
                                        vec2 _7751 = _7749 - _7750;
                                        vec2 _7753 = _7750 + vec2(0.5);
                                        vec2 _7755 = _7750 + vec2(1.5, 0.5);
                                        float _7757 = _7751.x;
                                        vec2 _7759 = _7750 + vec2(0.5, 1.5);
                                        vec2 _7761 = _7750 + vec2(1.5);
                                        float _7450 = _7430 - mix(mix(texelFetch(tex11, ivec2(int(_7753.x), int(_7753.y)), 0).w, texelFetch(tex11, ivec2(int(_7755.x), int(_7755.y)), 0).w, _7757), mix(texelFetch(tex11, ivec2(int(_7759.x), int(_7759.y)), 0).w, texelFetch(tex11, ivec2(int(_7761.x), int(_7761.y)), 0).w, _7757), _7751.y);
                                        if (_7450 > _7445)
                                        {
                                            _7191 = max(_7206 + ((_7207 - _7206) * clamp((-_7445) / (_7450 - _7445), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7191 = _7207;
                                        }
                                        _7197 = _7191;
                                        break;
                                    }
                                }
                                bool _7470 = _7374 <= 0.0;
                                if (_7190)
                                {
                                    _7209 = _7470;
                                }
                                else
                                {
                                    _7209 = false;
                                }
                                _7190 = _7209;
                                _7191 = _7653;
                                _7187 = _7470;
                            }
                            if (_7190)
                            {
                                _7194 = _7197;
                            }
                            _7189 = _7203;
                            _7192 = _7198;
                            _7193 = _7197;
                            _7195++;
                            continue;
                        }
                        if (_7197 < 0.0)
                        {
                            float _7820 = _7127.z;
                            float _7821 = _7259.z - _7820;
                            float _7814;
                            if (abs(_7821) > 9.9999997473787516355514526367188e-05)
                            {
                                _7814 = clamp(((1.0 / mix(_7284, _7597.z, _7194)) - _7820) / _7821, 0.0, 1.0);
                            }
                            else
                            {
                                _7814 = _7194;
                            }
                            float _7831 = _7814 * _7188;
                            _20158 = _7831;
                            _20118 = _20154;
                            _20119 = _20155;
                            _20120 = _20156;
                            _20121 = _20157;
                            _20122 = _7831;
                            break;
                        }
                        vec2 _20183 = mix(_7271, _7597.xy, vec2(_7197));
                        float _20184 = 1.0 / mix(_7284, _7597.z, _7197);
                        float _7838 = _7127.z;
                        float _7839 = _7259.z - _7838;
                        float _7832;
                        if (abs(_7839) > 9.9999997473787516355514526367188e-05)
                        {
                            _7832 = clamp(((1.0 / mix(_7284, _7597.z, _7197)) - _7838) / _7839, 0.0, 1.0);
                        }
                        else
                        {
                            _7832 = _7197;
                        }
                        float _7849 = _7832 * _7188;
                        float _20185 = _7849;
                        float _20187 = _7849;
                        vec2 _7516 = min(_20183 - SceneWater_1.gWaterSsr.viewport.xy, _7269 - _20183) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7198 = clamp(min(_7516.x, _7516.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7198 = 1.0;
                        }
                        _20118 = _20183;
                        _20119 = _20184;
                        _20120 = _20185;
                        _20121 = ((_7198 * clamp((_7242 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20185 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7058));
                        _20122 = _20187;
                        break;
                    } while(false);
                    vec3 _20084;
                    bool _20085;
                    do
                    {
                        vec3 _20097 = _6493;
                        bool _20098 = false;
                        if (_20120 > 0.0)
                        {
                            vec3 _7863 = (_6750 + (_6493 * _20120)) - SceneWater_1.gWaterProbe.xyz;
                            float _7864 = length(_7863);
                            if (_7864 > 0.5)
                            {
                                vec3 _7868 = _7863 / vec3(_7864);
                                _20097 = _7868;
                                _20084 = _7868;
                                _20085 = _20098;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7896;
                            do
                            {
                                vec3 _7897 = _6750;
                                int _7906 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7906 == 1)
                                {
                                    vec3 _7916 = _7897;
                                    vec2 _7922 = abs(_7916.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7927 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7922.x, _7922.y));
                                    if (_7927 <= 0.0)
                                    {
                                        _7896 = _6493;
                                        break;
                                    }
                                    vec3 _7932 = _7897;
                                    _7932.z = clamp(_7932.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7897 = _7932;
                                    float _7898;
                                    if (abs(_6493.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7898 = _6493.x;
                                    }
                                    else
                                    {
                                        _7898 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7899;
                                    if (abs(_6493.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7899 = _6493.y;
                                    }
                                    else
                                    {
                                        _7899 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7900;
                                    if (abs(_6493.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7900 = _6493.z;
                                    }
                                    else
                                    {
                                        _7900 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7957 = _7898;
                                    vec3 _7960 = vec3(_7957, _7899, _7900);
                                    vec3 _7967 = max((SceneWater_1.gWaterBoxMax.xyz - _7897) / _7960, (SceneWater_1.gWaterBoxMin.xyz - _7897) / _7960);
                                    float _7972 = min(_7967.x, min(_7967.y, _7967.z));
                                    if (_7972 <= 0.0)
                                    {
                                        _7896 = _6493;
                                        break;
                                    }
                                    vec3 _7980 = normalize((_7897 + (_6493 * _7972)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6493.z > 0.0)
                                    {
                                        _7898 = _7927 * clamp((_7980.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7898 = _7927;
                                    }
                                    _7896 = normalize(mix(_6493, _7980, vec3(_7898)));
                                    break;
                                }
                                if (_7906 == 2)
                                {
                                    vec3 _8004;
                                    do
                                    {
                                        vec3 _8008 = _7897 - SceneWater_1.gWaterProbe.xyz;
                                        float _8009 = dot(_8008, _6493);
                                        float _8012 = dot(_8008, _8008) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8012 >= 0.0)
                                        {
                                            _8004 = _6493;
                                            break;
                                        }
                                        _8004 = normalize(_8008 + (_6493 * ((-_8009) + sqrt(max((_8009 * _8009) - _8012, 0.0)))));
                                        break;
                                    } while(false);
                                    _7896 = _8004;
                                    break;
                                }
                                _7896 = _6493;
                                break;
                            } while(false);
                            _20097 = _7896;
                            _20084 = _7896;
                            _20085 = _20098;
                            break;
                        }
                        _8027 = false;
                        vec3 _7853;
                        bool _8028;
                        do
                        {
                            _7853 = _6493;
                            float _8178 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8042 = _6750 - SceneWater_1.gWaterProbe.xyz;
                            float _8044 = max(length(_8042), 0.5);
                            float _8029;
                            if (length(_8042) > 0.5)
                            {
                                _8029 = length(_8042) - textureLod(tex10, vec3(_8042.xzy), 0.0).w;
                            }
                            else
                            {
                                _8029 = -1.0;
                            }
                            float _8030;
                            if (_20122 > 0.0)
                            {
                                vec3 _8056 = _8042 + (_6493 * _20122);
                                vec3 _8209 = vec3(_8056.xzy);
                                vec3 _8211;
                                do
                                {
                                    vec3 _8215 = abs(_8209);
                                    float _8216 = _8215.x;
                                    float _8217 = _8215.y;
                                    float _8220 = max(_8216, max(_8217, _8215.z));
                                    vec3 _8222 = _8209 / vec3(_8220);
                                    vec3 _8237 = (((min(floor(((_8222 * 0.5) + vec3(0.5)) * _8178), vec3(_8178 - 1.0)) + vec3(0.5)) / vec3(_8178)) * 2.0) - vec3(1.0);
                                    if (_8216 >= _8220)
                                    {
                                        _8211 = vec3(_8222.x, _8237.yz);
                                        break;
                                    }
                                    if (_8217 >= _8220)
                                    {
                                        _8211 = vec3(_8237.x, _8222.y, _8237.z);
                                        break;
                                    }
                                    _8211 = vec3(_8237.xy, _8222.z);
                                    break;
                                } while(false);
                                _8029 = _20122;
                                _8030 = length(_8056) - textureLod(tex10, _8211, 0.0).w;
                            }
                            else
                            {
                                float _8053 = _8029;
                                _8029 = 0.0;
                                _8030 = _8053;
                            }
                            int _8031 = 1;
                            bool _8032;
                            float _8037;
                            vec3 _8275;
                            vec3 _8339;
                            for (;;)
                            {
                                bool _8061_ladder_break = false;
                                do
                                {
                                    if (!(_8031 <= 12))
                                    {
                                        _8061_ladder_break = true;
                                        break;
                                    }
                                    float _8070 = float(_8031) * 0.07916666567325592041015625;
                                    float _8073 = (_8044 * _8070) / (1.0 - _8070);
                                    if (_8073 <= _8029)
                                    {
                                        break;
                                    }
                                    vec3 _8079 = _8042 + (_6493 * _8073);
                                    vec3 _8273 = vec3(_8079.xzy);
                                    do
                                    {
                                        vec3 _8279 = abs(_8273);
                                        float _8280 = _8279.x;
                                        float _8281 = _8279.y;
                                        float _8284 = max(_8280, max(_8281, _8279.z));
                                        vec3 _8286 = _8273 / vec3(_8284);
                                        vec3 _8301 = (((min(floor(((_8286 * 0.5) + vec3(0.5)) * _8178), vec3(_8178 - 1.0)) + vec3(0.5)) / vec3(_8178)) * 2.0) - vec3(1.0);
                                        if (_8280 >= _8284)
                                        {
                                            _8275 = vec3(_8286.x, _8301.yz);
                                            break;
                                        }
                                        if (_8281 >= _8284)
                                        {
                                            _8275 = vec3(_8301.x, _8286.y, _8301.z);
                                            break;
                                        }
                                        _8275 = vec3(_8301.xy, _8286.z);
                                        break;
                                    } while(false);
                                    float _8267 = length(_8079) - textureLod(tex10, _8275, 0.0).w;
                                    if (_8267 >= 0.0)
                                    {
                                        _8032 = _8030 < 0.0;
                                    }
                                    else
                                    {
                                        _8032 = false;
                                    }
                                    if (_8032)
                                    {
                                        float _8033 = _8029;
                                        float _8034 = _8073;
                                        float _8035 = _8267;
                                        int _8036 = 0;
                                        for (;;)
                                        {
                                            if (!(_8036 < 5))
                                            {
                                                break;
                                            }
                                            float _8099 = _8034;
                                            float _8101 = (_8033 + _8099) * 0.5;
                                            vec3 _8103 = _8042 + (_6493 * _8101);
                                            vec3 _8337 = vec3(_8103.xzy);
                                            do
                                            {
                                                vec3 _8343 = abs(_8337);
                                                float _8344 = _8343.x;
                                                float _8345 = _8343.y;
                                                float _8348 = max(_8344, max(_8345, _8343.z));
                                                vec3 _8350 = _8337 / vec3(_8348);
                                                vec3 _8365 = (((min(floor(((_8350 * 0.5) + vec3(0.5)) * _8178), vec3(_8178 - 1.0)) + vec3(0.5)) / vec3(_8178)) * 2.0) - vec3(1.0);
                                                if (_8344 >= _8348)
                                                {
                                                    _8339 = vec3(_8350.x, _8365.yz);
                                                    break;
                                                }
                                                if (_8345 >= _8348)
                                                {
                                                    _8339 = vec3(_8365.x, _8350.y, _8365.z);
                                                    break;
                                                }
                                                _8339 = vec3(_8365.xy, _8350.z);
                                                break;
                                            } while(false);
                                            float _8331 = length(_8103) - textureLod(tex10, _8339, 0.0).w;
                                            if (_8331 >= 0.0)
                                            {
                                                _8034 = _8101;
                                                _8035 = _8331;
                                            }
                                            else
                                            {
                                                _8033 = _8101;
                                            }
                                            _8036++;
                                            continue;
                                        }
                                        vec3 _8117 = _8042 + (_6493 * _8034);
                                        if (_8035 <= ((0.5 + ((length(_8117) * 12.0) / _8178)) + (_8034 - _8033)))
                                        {
                                            vec3 _8132 = _8042 + (_6493 * _8033);
                                            float _8394 = length(_8132) - textureLod(tex10, vec3(_8132.xzy), 0.0).w;
                                            float _8409 = length(_8117) - textureLod(tex10, vec3(_8117.xzy), 0.0).w;
                                            if (_8409 > _8394)
                                            {
                                                _8037 = max(_8033 + ((_8034 - _8033) * clamp((-_8394) / (_8409 - _8394), -1.0, 2.0)), 0.5 * _8034);
                                            }
                                            else
                                            {
                                                _8037 = _8034;
                                            }
                                            _7853 = _8042 + (_6493 * _8037);
                                            _8027 = true;
                                            _8028 = true;
                                            _8061_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8029 = _8073;
                                    _8030 = _8267;
                                    break;
                                } while(false);
                                if (_8061_ladder_break)
                                {
                                    break;
                                }
                                _8031++;
                                continue;
                            }
                            if (_8027)
                            {
                                break;
                            }
                            _8027 = true;
                            _8028 = false;
                            break;
                        } while(false);
                        if (_8028)
                        {
                            vec3 _7883 = normalize(_7853);
                            _20097 = _7883;
                            _20084 = _7883;
                            _20085 = _20098;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20098 = true;
                            vec3 _8417;
                            do
                            {
                                vec3 _8421 = _6750 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8422 = dot(_8421, _6493);
                                float _8425 = dot(_8421, _8421) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8425 >= 0.0)
                                {
                                    _8417 = _6493;
                                    break;
                                }
                                _8417 = normalize(_8421 + (_6493 * ((-_8422) + sqrt(max((_8422 * _8422) - _8425, 0.0)))));
                                break;
                            } while(false);
                            _20097 = _8417;
                        }
                        _20084 = _20097;
                        _20085 = _20098;
                        break;
                    } while(false);
                    vec3 _8445 = vec3(_20084.xzy);
                    float _8460 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8462;
                    do
                    {
                        if (_20085)
                        {
                            _8462 = textureLod(tex14, _8445, _8460);
                            break;
                        }
                        _8462 = textureLod(tex10, _8445, _8460);
                        break;
                    } while(false);
                    vec3 _6494;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8482 = vec2(max(_7058, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20057 = _6493;
                        vec3 _20058 = _6526;
                        vec2 _20061 = _8482 * _8482;
                        vec3 _8489 = _6526 - (_6493 * dot(_6526, _6493));
                        float _8490 = length(_8489);
                        vec3 _8477;
                        if (_8490 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6493.z) < 0.89999997615814208984375)
                            {
                                _8477 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8477 = vec3(1.0, 0.0, 0.0);
                            }
                            _8477 = normalize(cross(cross(_6493, _8477), _6493));
                        }
                        else
                        {
                            _8477 = _8489 / vec3(_8490);
                        }
                        vec3 _8511 = cross(_6493, _8477);
                        int _6495 = 0;
                        _6494 = _8462.xyz;
                        vec3 _8521;
                        bool _8522;
                        vec3 _8523;
                        for (;;)
                        {
                            if (!(_6495 < 32))
                            {
                                break;
                            }
                            if (_6495 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8528 = SceneWater_1.gWaterLights.data[_6495].xyz - _6750;
                                float _8529 = length(_8528);
                                if (_8529 < 0.00999999977648258209228515625)
                                {
                                    _8521 = vec3(0.0);
                                    break;
                                }
                                vec3 _8534 = _8528 / vec3(_8529);
                                float _8536 = dot(_8534, _20057);
                                float _8540 = clamp(dot(_8534, _20058) * 20.0, 0.0, 1.0);
                                if (_8536 < 0.001000000047497451305389404296875)
                                {
                                    _8522 = true;
                                }
                                else
                                {
                                    _8522 = _8540 <= 0.0;
                                }
                                if (_8522)
                                {
                                    _8521 = vec3(0.0);
                                    break;
                                }
                                float _8552 = atan(SceneWater_1.gWaterLights.data[_6495].w / max(_8529, 5.0));
                                float _8553 = _8552 * _8552;
                                vec2 _8556 = _20061 + vec2(_8553);
                                vec2 _8563 = vec2(dot(_8534, _8511), dot(_8534, _8477)) / vec2(_8536);
                                float _8564 = _8563.x;
                                float _8566 = _8556.x;
                                float _8569 = _8563.y;
                                float _8571 = _8556.y;
                                float _8573 = (1.0 + ((_8564 * _8564) / _8566)) + ((_8569 * _8569) / _8571);
                                vec3 _8584 = SceneWater_1.gWaterLightColors.data[_6495].xyz * ((_8553 * _8540) / (((((sqrt(_8566 * _8571) * _8573) * _8573) * _8536) * _8536) * _8536));
                                if (max(_8584.x, max(_8584.y, _8584.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8521 = vec3(0.0);
                                    break;
                                }
                                vec3 _8593 = SceneWater_1.gWaterLights.data[_6495].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8594 = length(_8593);
                                if (_8594 > 0.00999999977648258209228515625)
                                {
                                    _8523 = _8584 * clamp(((textureLod(tex10, vec3((_8593 / vec3(_8594)).xzy), 0.0).w - _8594) / max(SceneWater_1.gWaterLightColors.data[_6495].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8523 = _8584;
                                }
                                _8521 = _8523;
                                break;
                            } while(false);
                            _6495++;
                            _6494 += _8521;
                            continue;
                        }
                    }
                    else
                    {
                        _6494 = _8462.xyz;
                    }
                    vec4 _8641;
                    do
                    {
                        if (_20121 <= 0.0)
                        {
                            _8641 = vec4(0.0);
                            break;
                        }
                        float _8658 = ((_7058 * SceneWater_1.gWaterSsr.fade.y) * _20120) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20119, 0.0500000007450580596923828125)));
                        vec3 _8642;
                        if (false)
                        {
                            float _8674 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8683 = clamp(log2(max(max(_8658, _8658 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8643 = 0;
                            _8642 = vec3(0.0);
                            vec3 _8940;
                            float _9095;
                            float _9112;
                            float _9129;
                            for (;;)
                            {
                                if (!(_8643 < 4))
                                {
                                    break;
                                }
                                vec2 _8704 = vec2(_20118.x, clamp(_20118.y + ((((float(_8643) + _7165) * 0.5) - 1.0) * _8658), SceneWater_1.gWaterSsr.viewport.y, _8674));
                                _8939 = false;
                                do
                                {
                                    float _8953 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20119, 0.0500000007450580596923828125)));
                                    vec2 _8956 = _8704 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8941 = 0;
                                    float _8942 = _8683;
                                    float _8943 = 1.0;
                                    vec3 _8944 = vec3(0.0);
                                    vec2 _8958 = _8704 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8941 < 8))
                                        {
                                            break;
                                        }
                                        if (_8942 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8972 = _8942;
                                        vec4 _8973 = textureLod(tex11, _8956, _8972);
                                        float _9100 = (0.25 + (0.0500000007450580596923828125 * _20119)) + (exp2(_8972) * _8953);
                                        float _9102 = abs(_8973.w - _20119);
                                        if (_9102 < (2.0 * _9100))
                                        {
                                            _9095 = clamp(2.0 - (_9102 / _9100), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9095 = 0.0;
                                        }
                                        float _8980 = _8943;
                                        float _8981 = _9095 * _8980;
                                        vec3 _8985 = _8944 + (_8973.xyz * _8981);
                                        float _8987 = _8980 - _8981;
                                        if (_8987 <= 0.001000000047497451305389404296875)
                                        {
                                            _8939 = true;
                                            _8940 = _8985;
                                            break;
                                        }
                                        _8941++;
                                        _8942 -= 1.0;
                                        _8943 = _8987;
                                        _8944 = _8985;
                                        continue;
                                    }
                                    if (_8939)
                                    {
                                        break;
                                    }
                                    vec4 _9002 = textureLod(tex11, _8956, 0.0);
                                    vec4 _8945 = _9002;
                                    float _9117 = (0.25 + (0.0500000007450580596923828125 * _20119)) + _8953;
                                    float _9119 = abs(_9002.w - _20119);
                                    if (_9119 < (2.0 * _9117))
                                    {
                                        _9112 = clamp(2.0 - (_9119 / _9117), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9112 = 0.0;
                                    }
                                    if (_9112 < 1.0)
                                    {
                                        vec2 _9008 = floor(_8958);
                                        vec2 _9009 = _8958 - _9008;
                                        int _8946 = 0;
                                        vec3 _8948 = vec3(0.0);
                                        float _8947 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8946 < 4))
                                            {
                                                break;
                                            }
                                            int _9018 = _8946;
                                            vec2 _9024 = vec2(float(_9018 & 1), float(_9018 >> 1));
                                            vec2 _9027 = (_9008 + _9024) + vec2(0.5);
                                            vec4 _9035 = texelFetch(tex11, ivec2(int(_9027.x), int(_9027.y)), 0);
                                            vec2 _9039 = mix(vec2(1.0) - _9009, _9009, _9024);
                                            float _9134 = (0.25 + (0.0500000007450580596923828125 * _20119)) + _8953;
                                            float _9136 = abs(_9035.w - _20119);
                                            if (_9136 < (2.0 * _9134))
                                            {
                                                _9129 = clamp(2.0 - (_9136 / _9134), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9129 = 0.0;
                                            }
                                            float _9045 = (_9039.x * _9039.y) * _9129;
                                            _8946++;
                                            _8948 += (_9035.xyz * _9045);
                                            _8947 += _9045;
                                            continue;
                                        }
                                        if (_8947 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9065 = _8945;
                                            vec3 _9068 = mix(_8948 / vec3(_8947), _9065.xyz, vec3(_9112));
                                            vec4 _20462 = _9065;
                                            _20462.x = _9068.x;
                                            _20462.y = _9068.y;
                                            _20462.z = _9068.z;
                                            _8945 = _20462;
                                        }
                                    }
                                    _8939 = true;
                                    _8940 = _8944 + (_8945.xyz * _8943);
                                    break;
                                } while(false);
                                _8643++;
                                _8642 += _8940;
                                continue;
                            }
                            _8642 *= vec3(0.25);
                        }
                        else
                        {
                            _8732 = false;
                            vec3 _8733;
                            do
                            {
                                float _8746 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20119, 0.0500000007450580596923828125)));
                                vec2 _8749 = _20118 / SceneWater_1.gWaterSsr.target.xy;
                                int _8734 = 0;
                                float _8735 = clamp(log2(max(_8658, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8736 = 1.0;
                                vec3 _8737 = vec3(0.0);
                                vec2 _8751 = _20118 - vec2(0.5);
                                float _8888;
                                for (;;)
                                {
                                    if (!(_8734 < 8))
                                    {
                                        break;
                                    }
                                    if (_8735 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8765 = _8735;
                                    vec4 _8766 = textureLod(tex11, _8749, _8765);
                                    float _8893 = (0.25 + (0.0500000007450580596923828125 * _20119)) + (exp2(_8765) * _8746);
                                    float _8895 = abs(_8766.w - _20119);
                                    if (_8895 < (2.0 * _8893))
                                    {
                                        _8888 = clamp(2.0 - (_8895 / _8893), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8888 = 0.0;
                                    }
                                    float _8773 = _8736;
                                    float _8774 = _8888 * _8773;
                                    vec3 _8778 = _8737 + (_8766.xyz * _8774);
                                    float _8780 = _8773 - _8774;
                                    if (_8780 <= 0.001000000047497451305389404296875)
                                    {
                                        _8732 = true;
                                        _8733 = _8778;
                                        break;
                                    }
                                    _8734++;
                                    _8735 -= 1.0;
                                    _8736 = _8780;
                                    _8737 = _8778;
                                    continue;
                                }
                                if (_8732)
                                {
                                    break;
                                }
                                vec4 _8795 = textureLod(tex11, _8749, 0.0);
                                vec4 _8738 = _8795;
                                float _8910 = (0.25 + (0.0500000007450580596923828125 * _20119)) + _8746;
                                float _8912 = abs(_8795.w - _20119);
                                float _8905;
                                if (_8912 < (2.0 * _8910))
                                {
                                    _8905 = clamp(2.0 - (_8912 / _8910), 0.0, 1.0);
                                }
                                else
                                {
                                    _8905 = 0.0;
                                }
                                if (_8905 < 1.0)
                                {
                                    vec2 _8801 = floor(_8751);
                                    vec2 _8802 = _8751 - _8801;
                                    int _8739 = 0;
                                    vec3 _8741 = vec3(0.0);
                                    float _8740 = 0.0;
                                    float _8922;
                                    for (;;)
                                    {
                                        if (!(_8739 < 4))
                                        {
                                            break;
                                        }
                                        int _8811 = _8739;
                                        vec2 _8817 = vec2(float(_8811 & 1), float(_8811 >> 1));
                                        vec2 _8820 = (_8801 + _8817) + vec2(0.5);
                                        vec4 _8828 = texelFetch(tex11, ivec2(int(_8820.x), int(_8820.y)), 0);
                                        vec2 _8832 = mix(vec2(1.0) - _8802, _8802, _8817);
                                        float _8927 = (0.25 + (0.0500000007450580596923828125 * _20119)) + _8746;
                                        float _8929 = abs(_8828.w - _20119);
                                        if (_8929 < (2.0 * _8927))
                                        {
                                            _8922 = clamp(2.0 - (_8929 / _8927), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8922 = 0.0;
                                        }
                                        float _8838 = (_8832.x * _8832.y) * _8922;
                                        _8739++;
                                        _8741 += (_8828.xyz * _8838);
                                        _8740 += _8838;
                                        continue;
                                    }
                                    if (_8740 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8858 = _8738;
                                        vec3 _8861 = mix(_8741 / vec3(_8740), _8858.xyz, vec3(_8905));
                                        vec4 _20456 = _8858;
                                        _20456.x = _8861.x;
                                        _20456.y = _8861.y;
                                        _20456.z = _8861.z;
                                        _8738 = _20456;
                                    }
                                }
                                _8732 = true;
                                _8733 = _8737 + (_8738.xyz * _8736);
                                break;
                            } while(false);
                            _8642 = _8733;
                        }
                        _8641 = vec4(_8642, _20121);
                        break;
                    } while(false);
                    vec3 _9165;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9165 = _8641.xyz * _8641.w;
                            break;
                        }
                        _9165 = mix(_6494, _8641.xyz, vec3(_8641.w));
                        break;
                    } while(false);
                    float _6657 = 1.0 - clamp(dot(_6547, _6518), 0.0, 1.0);
                    float _6658 = _6657 * _6657;
                    float _6496;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6496 = 1.0;
                    }
                    else
                    {
                        _6496 = _5493.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6658) * _6658) * _6657), SceneWater_1.gWaterParams.y);
                    }
                    _5496 = max(_9165 - vec3(1.0), vec3(0.0)) * _6496;
                    vec3 _9221 = clamp(_9165, vec3(0.0), vec3(1.0));
                    vec3 _9189 = _9221 * 12.9200000762939453125;
                    vec3 _9193 = (pow(_9221, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9183;
                    if (_9221.x <= 0.003130800090730190277099609375)
                    {
                        _9183 = _9189.x;
                    }
                    else
                    {
                        _9183 = _9193.x;
                    }
                    float _9184;
                    if (_9221.y <= 0.003130800090730190277099609375)
                    {
                        _9184 = _9189.y;
                    }
                    else
                    {
                        _9184 = _9193.y;
                    }
                    float _9185;
                    if (_9221.z <= 0.003130800090730190277099609375)
                    {
                        _9185 = _9189.z;
                    }
                    else
                    {
                        _9185 = _9193.z;
                    }
                    _5493 = vec4(vec3(_9183, _9184, _9185), _6496);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6273 == 2)
                {
                    vec3 _9222;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9222 = vNormal.xyz;
                    }
                    else
                    {
                        _9222 = _5509;
                    }
                    if (dot(_9222, vView.xyz) > 0.0)
                    {
                        _9222 = -_9222;
                    }
                    vec3 _9426 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9462 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9466 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9470 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9471 = cross(_9466, _9470);
                    vec3 _9480 = vec3(dot(_9426, _9471), dot(_9426, cross(_9470, _9462)), dot(_9426, cross(_9462, _9466))) / vec3(dot(_9462, _9471));
                    vec3 _9247 = -vView.xyz;
                    vec3 _9571 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9575 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9579 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9580 = cross(_9575, _9579);
                    vec3 _9249 = normalize(vec3(dot(_9247, _9580), dot(_9247, cross(_9579, _9571)), dot(_9247, cross(_9571, _9575))) / vec3(dot(_9571, _9580)));
                    vec3 _9680 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9684 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9688 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9689 = cross(_9684, _9688);
                    vec3 _9252 = normalize(vec3(dot(_9222, _9689), dot(_9222, cross(_9688, _9680)), dot(_9222, cross(_9680, _9684))) / vec3(dot(_9680, _9689)));
                    vec3 _9257 = normalize(vec3(_9252.xy * 0.00999999977648258209228515625, _9252.z));
                    vec3 _9223;
                    if (abs(_9257.z) < 0.89999997615814208984375)
                    {
                        _9223 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9223 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9266 = normalize(cross(_9223, _9257));
                    vec2 _9270 = _6259 * SceneWater_1.gWaterParams.x;
                    vec3 _9278 = normalize((_9257 + (_9266 * _9270.x)) + (cross(_9257, _9266) * _9270.y));
                    vec3 _9280 = reflect(-_9249, _9278);
                    float _9281 = dot(_9280, _9257);
                    vec3 _9224;
                    if (_9281 < 0.0)
                    {
                        _9224 = normalize(_9280 - (_9257 * (2.0 * _9281)));
                    }
                    else
                    {
                        _9224 = _9280;
                    }
                    float _9788 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9809 = vec4(_9480, 1.0);
                    vec3 _9817 = vec3(dot(_9809, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9809, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9809, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9856 = _9817 + (vec3(dot(_9257, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9257, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9257, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9817.z))));
                    vec3 _9305 = normalize(vec3(dot(_9224, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9224, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9224, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9894 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19860;
                    float _19861;
                    float _19862;
                    float _19863;
                    float _19864;
                    do
                    {
                        vec2 _19896 = vec2(0.0);
                        float _19897 = 0.0;
                        float _19898 = 0.0;
                        float _19899 = 0.0;
                        float _19900 = 0.0;
                        bool _9916;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9916 = true;
                        }
                        else
                        {
                            _9916 = _9788 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9916)
                        {
                            _9916 = true;
                        }
                        else
                        {
                            _9916 = _9856.z <= 0.0500000007450580596923828125;
                        }
                        if (_9916)
                        {
                            _19860 = _19896;
                            _19861 = _19897;
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            break;
                        }
                        float _9971 = _9305.z;
                        float _9917;
                        if (_9971 < 0.0)
                        {
                            _9917 = min(SceneWater_1.gWaterSsr.params.z, (_9856.z - 0.0500000007450580596923828125) / (-_9971));
                        }
                        else
                        {
                            _9917 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9917 <= 0.0)
                        {
                            _19860 = _19896;
                            _19861 = _19897;
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            break;
                        }
                        vec3 _9988 = _9856 + (_9305 * _9917);
                        float _10277 = _9856.z;
                        vec3 _10298 = vec3((((vec2(((_9856.x * SceneWater_1.gWaterSsr.projection.x) / _10277) + SceneWater_1.gWaterSsr.projection.z, -(((_9856.y * SceneWater_1.gWaterSsr.projection.y) / _10277) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10277);
                        float _10305 = _9988.z;
                        vec3 _10326 = vec3((((vec2(((_9988.x * SceneWater_1.gWaterSsr.projection.x) / _10305) + SceneWater_1.gWaterSsr.projection.z, -(((_9988.y * SceneWater_1.gWaterSsr.projection.y) / _10305) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10305);
                        vec2 _9998 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10000 = _10298.xy;
                        vec2 _10001 = _10326.xy - _10000;
                        float _10002 = length(_10001);
                        float _10330 = _10001.x;
                        float _10327;
                        if (_10330 > 0.0)
                        {
                            _10327 = min(1.0, (_9998.x - _10298.x) / _10330);
                        }
                        else
                        {
                            if (_10330 < 0.0)
                            {
                                _10327 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10298.x) / _10330);
                            }
                            else
                            {
                                _10327 = 1.0;
                            }
                        }
                        float _10349 = _10001.y;
                        if (_10349 > 0.0)
                        {
                            _10327 = min(_10327, (_9998.y - _10298.y) / _10349);
                        }
                        else
                        {
                            if (_10349 < 0.0)
                            {
                                _10327 = min(_10327, (SceneWater_1.gWaterSsr.viewport.y - _10298.y) / _10349);
                            }
                        }
                        float _10370 = max(_10327, 0.0);
                        if ((_10002 * _10370) < 1.5)
                        {
                            _19860 = _19896;
                            _19861 = _19897;
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _19900;
                            break;
                        }
                        int _10011 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9920 = -1.0;
                        _9916 = true;
                        bool _9918 = false;
                        float _9921 = _9856.z;
                        float _9922 = 0.0;
                        bool _9919 = true;
                        float _9923 = 0.0;
                        int _9924 = 0;
                        int _9925 = 0;
                        float _10013 = _10298.z;
                        float _10018 = float(_10011);
                        float _10022 = _10326.z - _10013;
                        float _9926;
                        float _9927;
                        bool _9928;
                        bool _9929;
                        bool _9930;
                        bool _9931;
                        bool _9932;
                        bool _9933;
                        bool _9934;
                        bool _9938;
                        float _9939;
                        float _9940;
                        for (;;)
                        {
                            if (!(_9924 < 128))
                            {
                                _9926 = -1.0;
                                break;
                            }
                            if (_9925 >= _10011)
                            {
                                _9926 = -1.0;
                                break;
                            }
                            float _10041 = (((float(_9925) + 1.0) - _9894) / _10018) * _10370;
                            float _10043 = 1.0 / mix(_10013, _10326.z, _10041);
                            float _10046 = (_9920 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9916)
                            {
                                _9928 = !_9918;
                            }
                            else
                            {
                                _9928 = false;
                            }
                            if (_9928)
                            {
                                _9929 = _9920 > 0.0;
                            }
                            else
                            {
                                _9929 = false;
                            }
                            if (_9929)
                            {
                                _9930 = _9921 < _10046;
                            }
                            else
                            {
                                _9930 = false;
                            }
                            if (_9930)
                            {
                                _9931 = _10046 < _10043;
                            }
                            else
                            {
                                _9931 = false;
                            }
                            if (_9931)
                            {
                                float _10076 = ((1.0 / _10046) - _10013) / _10022;
                                if (_10076 > _9922)
                                {
                                    _9932 = _10076 < _10041;
                                }
                                else
                                {
                                    _9932 = false;
                                }
                                if (_9932)
                                {
                                    _9926 = _10076;
                                    _9927 = _10046;
                                }
                                else
                                {
                                    _9926 = _10041;
                                    _9927 = _10043;
                                }
                            }
                            else
                            {
                                _9932 = _9931;
                                _9926 = _10041;
                                _9927 = _10043;
                            }
                            if (!_9932)
                            {
                                _9925++;
                            }
                            if ((_9926 * _10002) >= 1.5)
                            {
                                float _10098 = _9926;
                                vec2 _10100 = mix(_10000, _10326.xy, vec2(_10098));
                                vec4 _10380 = texelFetch(tex11, ivec2(int(_10100.x), int(_10100.y)), 0);
                                float _10382 = _10380.w;
                                float _10103 = _9927 - _10382;
                                if (_10103 > 0.0)
                                {
                                    _9933 = _9916;
                                }
                                else
                                {
                                    _9933 = false;
                                }
                                if (_9933)
                                {
                                    _9934 = _10103 < (SceneWater_1.gWaterSsr.params.y + abs(_9927 - _9921));
                                }
                                else
                                {
                                    _9934 = false;
                                }
                                if (_9934)
                                {
                                    float _9935 = _9922;
                                    float _9936 = _9926;
                                    int _9937 = 0;
                                    for (;;)
                                    {
                                        if (!(_9937 < 5))
                                        {
                                            break;
                                        }
                                        float _10134 = (_9935 + _9936) * 0.5;
                                        vec2 _10138 = mix(_10000, _10326.xy, vec2(_10134));
                                        if ((1.0 / mix(_10013, _10326.z, _10134)) > texelFetch(tex11, ivec2(int(_10138.x), int(_10138.y)), 0).w)
                                        {
                                            _9939 = _9935;
                                            _9940 = _10134;
                                        }
                                        else
                                        {
                                            _9939 = _10134;
                                            _9940 = _9936;
                                        }
                                        _9935 = _9939;
                                        _9936 = _9940;
                                        _9937++;
                                        continue;
                                    }
                                    float _10156 = 1.0 / mix(_10013, _10326.z, _9935);
                                    float _10159 = 1.0 / mix(_10013, _10326.z, _9936);
                                    vec2 _10164 = mix(_10000, _10326.xy, vec2(_9936));
                                    if ((_10159 - texelFetch(tex11, ivec2(int(_10164.x), int(_10164.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10159 - _10156)))
                                    {
                                        vec2 _10410 = mix(_10000, _10326.xy, vec2(_9935)) - vec2(0.5);
                                        vec2 _10411 = floor(_10410);
                                        vec2 _10412 = _10410 - _10411;
                                        vec2 _10414 = _10411 + vec2(0.5);
                                        vec2 _10416 = _10411 + vec2(1.5, 0.5);
                                        float _10418 = _10412.x;
                                        vec2 _10420 = _10411 + vec2(0.5, 1.5);
                                        vec2 _10422 = _10411 + vec2(1.5);
                                        float _10174 = _10156 - mix(mix(texelFetch(tex11, ivec2(int(_10414.x), int(_10414.y)), 0).w, texelFetch(tex11, ivec2(int(_10416.x), int(_10416.y)), 0).w, _10418), mix(texelFetch(tex11, ivec2(int(_10420.x), int(_10420.y)), 0).w, texelFetch(tex11, ivec2(int(_10422.x), int(_10422.y)), 0).w, _10418), _10412.y);
                                        vec2 _10478 = mix(_10000, _10326.xy, vec2(_9936)) - vec2(0.5);
                                        vec2 _10479 = floor(_10478);
                                        vec2 _10480 = _10478 - _10479;
                                        vec2 _10482 = _10479 + vec2(0.5);
                                        vec2 _10484 = _10479 + vec2(1.5, 0.5);
                                        float _10486 = _10480.x;
                                        vec2 _10488 = _10479 + vec2(0.5, 1.5);
                                        vec2 _10490 = _10479 + vec2(1.5);
                                        float _10179 = _10159 - mix(mix(texelFetch(tex11, ivec2(int(_10482.x), int(_10482.y)), 0).w, texelFetch(tex11, ivec2(int(_10484.x), int(_10484.y)), 0).w, _10486), mix(texelFetch(tex11, ivec2(int(_10488.x), int(_10488.y)), 0).w, texelFetch(tex11, ivec2(int(_10490.x), int(_10490.y)), 0).w, _10486), _10480.y);
                                        if (_10179 > _10174)
                                        {
                                            _9920 = max(_9935 + ((_9936 - _9935) * clamp((-_10174) / (_10179 - _10174), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9920 = _9936;
                                        }
                                        _9926 = _9920;
                                        break;
                                    }
                                }
                                bool _10199 = _10103 <= 0.0;
                                if (_9919)
                                {
                                    _9938 = _10199;
                                }
                                else
                                {
                                    _9938 = false;
                                }
                                _9919 = _9938;
                                _9920 = _10382;
                                _9916 = _10199;
                            }
                            if (_9919)
                            {
                                _9923 = _9926;
                            }
                            _9918 = _9932;
                            _9921 = _9927;
                            _9922 = _9926;
                            _9924++;
                            continue;
                        }
                        if (_9926 < 0.0)
                        {
                            float _10549 = _9856.z;
                            float _10550 = _9988.z - _10549;
                            float _10543;
                            if (abs(_10550) > 9.9999997473787516355514526367188e-05)
                            {
                                _10543 = clamp(((1.0 / mix(_10013, _10326.z, _9923)) - _10549) / _10550, 0.0, 1.0);
                            }
                            else
                            {
                                _10543 = _9923;
                            }
                            float _10560 = _10543 * _9917;
                            _19900 = _10560;
                            _19860 = _19896;
                            _19861 = _19897;
                            _19862 = _19898;
                            _19863 = _19899;
                            _19864 = _10560;
                            break;
                        }
                        vec2 _19925 = mix(_10000, _10326.xy, vec2(_9926));
                        float _19926 = 1.0 / mix(_10013, _10326.z, _9926);
                        float _10567 = _9856.z;
                        float _10568 = _9988.z - _10567;
                        float _10561;
                        if (abs(_10568) > 9.9999997473787516355514526367188e-05)
                        {
                            _10561 = clamp(((1.0 / mix(_10013, _10326.z, _9926)) - _10567) / _10568, 0.0, 1.0);
                        }
                        else
                        {
                            _10561 = _9926;
                        }
                        float _10578 = _10561 * _9917;
                        float _19927 = _10578;
                        float _19929 = _10578;
                        vec2 _10245 = min(_19925 - SceneWater_1.gWaterSsr.viewport.xy, _9998 - _19925) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9927 = clamp(min(_10245.x, _10245.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9927 = 1.0;
                        }
                        _19860 = _19925;
                        _19861 = _19926;
                        _19862 = _19927;
                        _19863 = ((_9927 * clamp((_9971 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19927 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9788));
                        _19864 = _19929;
                        break;
                    } while(false);
                    vec3 _19826;
                    bool _19827;
                    do
                    {
                        vec3 _19839 = _9224;
                        bool _19840 = false;
                        if (_19862 > 0.0)
                        {
                            vec3 _10592 = (_9480 + (_9224 * _19862)) - SceneWater_1.gWaterProbe.xyz;
                            float _10593 = length(_10592);
                            if (_10593 > 0.5)
                            {
                                vec3 _10597 = _10592 / vec3(_10593);
                                _19839 = _10597;
                                _19826 = _10597;
                                _19827 = _19840;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10625;
                            do
                            {
                                vec3 _10626 = _9480;
                                int _10635 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10635 == 1)
                                {
                                    vec3 _10645 = _10626;
                                    vec2 _10651 = abs(_10645.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10656 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10651.x, _10651.y));
                                    if (_10656 <= 0.0)
                                    {
                                        _10625 = _9224;
                                        break;
                                    }
                                    vec3 _10661 = _10626;
                                    _10661.z = clamp(_10661.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10626 = _10661;
                                    float _10627;
                                    if (abs(_9224.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10627 = _9224.x;
                                    }
                                    else
                                    {
                                        _10627 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10628;
                                    if (abs(_9224.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10628 = _9224.y;
                                    }
                                    else
                                    {
                                        _10628 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10629;
                                    if (abs(_9224.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10629 = _9224.z;
                                    }
                                    else
                                    {
                                        _10629 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10686 = _10627;
                                    vec3 _10689 = vec3(_10686, _10628, _10629);
                                    vec3 _10696 = max((SceneWater_1.gWaterBoxMax.xyz - _10626) / _10689, (SceneWater_1.gWaterBoxMin.xyz - _10626) / _10689);
                                    float _10701 = min(_10696.x, min(_10696.y, _10696.z));
                                    if (_10701 <= 0.0)
                                    {
                                        _10625 = _9224;
                                        break;
                                    }
                                    vec3 _10709 = normalize((_10626 + (_9224 * _10701)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9224.z > 0.0)
                                    {
                                        _10627 = _10656 * clamp((_10709.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10627 = _10656;
                                    }
                                    _10625 = normalize(mix(_9224, _10709, vec3(_10627)));
                                    break;
                                }
                                if (_10635 == 2)
                                {
                                    vec3 _10733;
                                    do
                                    {
                                        vec3 _10737 = _10626 - SceneWater_1.gWaterProbe.xyz;
                                        float _10738 = dot(_10737, _9224);
                                        float _10741 = dot(_10737, _10737) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10741 >= 0.0)
                                        {
                                            _10733 = _9224;
                                            break;
                                        }
                                        _10733 = normalize(_10737 + (_9224 * ((-_10738) + sqrt(max((_10738 * _10738) - _10741, 0.0)))));
                                        break;
                                    } while(false);
                                    _10625 = _10733;
                                    break;
                                }
                                _10625 = _9224;
                                break;
                            } while(false);
                            _19839 = _10625;
                            _19826 = _10625;
                            _19827 = _19840;
                            break;
                        }
                        _10756 = false;
                        vec3 _10582;
                        bool _10757;
                        do
                        {
                            _10582 = _9224;
                            float _10907 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10771 = _9480 - SceneWater_1.gWaterProbe.xyz;
                            float _10773 = max(length(_10771), 0.5);
                            float _10758;
                            if (length(_10771) > 0.5)
                            {
                                _10758 = length(_10771) - textureLod(tex10, vec3(_10771.xzy), 0.0).w;
                            }
                            else
                            {
                                _10758 = -1.0;
                            }
                            float _10759;
                            if (_19864 > 0.0)
                            {
                                vec3 _10785 = _10771 + (_9224 * _19864);
                                vec3 _10938 = vec3(_10785.xzy);
                                vec3 _10940;
                                do
                                {
                                    vec3 _10944 = abs(_10938);
                                    float _10945 = _10944.x;
                                    float _10946 = _10944.y;
                                    float _10949 = max(_10945, max(_10946, _10944.z));
                                    vec3 _10951 = _10938 / vec3(_10949);
                                    vec3 _10966 = (((min(floor(((_10951 * 0.5) + vec3(0.5)) * _10907), vec3(_10907 - 1.0)) + vec3(0.5)) / vec3(_10907)) * 2.0) - vec3(1.0);
                                    if (_10945 >= _10949)
                                    {
                                        _10940 = vec3(_10951.x, _10966.yz);
                                        break;
                                    }
                                    if (_10946 >= _10949)
                                    {
                                        _10940 = vec3(_10966.x, _10951.y, _10966.z);
                                        break;
                                    }
                                    _10940 = vec3(_10966.xy, _10951.z);
                                    break;
                                } while(false);
                                _10758 = _19864;
                                _10759 = length(_10785) - textureLod(tex10, _10940, 0.0).w;
                            }
                            else
                            {
                                float _10782 = _10758;
                                _10758 = 0.0;
                                _10759 = _10782;
                            }
                            int _10760 = 1;
                            bool _10761;
                            float _10766;
                            vec3 _11004;
                            vec3 _11068;
                            for (;;)
                            {
                                bool _10790_ladder_break = false;
                                do
                                {
                                    if (!(_10760 <= 12))
                                    {
                                        _10790_ladder_break = true;
                                        break;
                                    }
                                    float _10799 = float(_10760) * 0.07916666567325592041015625;
                                    float _10802 = (_10773 * _10799) / (1.0 - _10799);
                                    if (_10802 <= _10758)
                                    {
                                        break;
                                    }
                                    vec3 _10808 = _10771 + (_9224 * _10802);
                                    vec3 _11002 = vec3(_10808.xzy);
                                    do
                                    {
                                        vec3 _11008 = abs(_11002);
                                        float _11009 = _11008.x;
                                        float _11010 = _11008.y;
                                        float _11013 = max(_11009, max(_11010, _11008.z));
                                        vec3 _11015 = _11002 / vec3(_11013);
                                        vec3 _11030 = (((min(floor(((_11015 * 0.5) + vec3(0.5)) * _10907), vec3(_10907 - 1.0)) + vec3(0.5)) / vec3(_10907)) * 2.0) - vec3(1.0);
                                        if (_11009 >= _11013)
                                        {
                                            _11004 = vec3(_11015.x, _11030.yz);
                                            break;
                                        }
                                        if (_11010 >= _11013)
                                        {
                                            _11004 = vec3(_11030.x, _11015.y, _11030.z);
                                            break;
                                        }
                                        _11004 = vec3(_11030.xy, _11015.z);
                                        break;
                                    } while(false);
                                    float _10996 = length(_10808) - textureLod(tex10, _11004, 0.0).w;
                                    if (_10996 >= 0.0)
                                    {
                                        _10761 = _10759 < 0.0;
                                    }
                                    else
                                    {
                                        _10761 = false;
                                    }
                                    if (_10761)
                                    {
                                        float _10762 = _10758;
                                        float _10763 = _10802;
                                        float _10764 = _10996;
                                        int _10765 = 0;
                                        for (;;)
                                        {
                                            if (!(_10765 < 5))
                                            {
                                                break;
                                            }
                                            float _10828 = _10763;
                                            float _10830 = (_10762 + _10828) * 0.5;
                                            vec3 _10832 = _10771 + (_9224 * _10830);
                                            vec3 _11066 = vec3(_10832.xzy);
                                            do
                                            {
                                                vec3 _11072 = abs(_11066);
                                                float _11073 = _11072.x;
                                                float _11074 = _11072.y;
                                                float _11077 = max(_11073, max(_11074, _11072.z));
                                                vec3 _11079 = _11066 / vec3(_11077);
                                                vec3 _11094 = (((min(floor(((_11079 * 0.5) + vec3(0.5)) * _10907), vec3(_10907 - 1.0)) + vec3(0.5)) / vec3(_10907)) * 2.0) - vec3(1.0);
                                                if (_11073 >= _11077)
                                                {
                                                    _11068 = vec3(_11079.x, _11094.yz);
                                                    break;
                                                }
                                                if (_11074 >= _11077)
                                                {
                                                    _11068 = vec3(_11094.x, _11079.y, _11094.z);
                                                    break;
                                                }
                                                _11068 = vec3(_11094.xy, _11079.z);
                                                break;
                                            } while(false);
                                            float _11060 = length(_10832) - textureLod(tex10, _11068, 0.0).w;
                                            if (_11060 >= 0.0)
                                            {
                                                _10763 = _10830;
                                                _10764 = _11060;
                                            }
                                            else
                                            {
                                                _10762 = _10830;
                                            }
                                            _10765++;
                                            continue;
                                        }
                                        vec3 _10846 = _10771 + (_9224 * _10763);
                                        if (_10764 <= ((0.5 + ((length(_10846) * 12.0) / _10907)) + (_10763 - _10762)))
                                        {
                                            vec3 _10861 = _10771 + (_9224 * _10762);
                                            float _11123 = length(_10861) - textureLod(tex10, vec3(_10861.xzy), 0.0).w;
                                            float _11138 = length(_10846) - textureLod(tex10, vec3(_10846.xzy), 0.0).w;
                                            if (_11138 > _11123)
                                            {
                                                _10766 = max(_10762 + ((_10763 - _10762) * clamp((-_11123) / (_11138 - _11123), -1.0, 2.0)), 0.5 * _10763);
                                            }
                                            else
                                            {
                                                _10766 = _10763;
                                            }
                                            _10582 = _10771 + (_9224 * _10766);
                                            _10756 = true;
                                            _10757 = true;
                                            _10790_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10758 = _10802;
                                    _10759 = _10996;
                                    break;
                                } while(false);
                                if (_10790_ladder_break)
                                {
                                    break;
                                }
                                _10760++;
                                continue;
                            }
                            if (_10756)
                            {
                                break;
                            }
                            _10756 = true;
                            _10757 = false;
                            break;
                        } while(false);
                        if (_10757)
                        {
                            vec3 _10612 = normalize(_10582);
                            _19839 = _10612;
                            _19826 = _10612;
                            _19827 = _19840;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19840 = true;
                            vec3 _11146;
                            do
                            {
                                vec3 _11150 = _9480 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11151 = dot(_11150, _9224);
                                float _11154 = dot(_11150, _11150) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11154 >= 0.0)
                                {
                                    _11146 = _9224;
                                    break;
                                }
                                _11146 = normalize(_11150 + (_9224 * ((-_11151) + sqrt(max((_11151 * _11151) - _11154, 0.0)))));
                                break;
                            } while(false);
                            _19839 = _11146;
                        }
                        _19826 = _19839;
                        _19827 = _19840;
                        break;
                    } while(false);
                    vec3 _11174 = vec3(_19826.xzy);
                    float _11189 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11191;
                    do
                    {
                        if (_19827)
                        {
                            _11191 = textureLod(tex14, _11174, _11189);
                            break;
                        }
                        _11191 = textureLod(tex10, _11174, _11189);
                        break;
                    } while(false);
                    vec3 _9225;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11211 = vec2(max(_9788, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19799 = _9224;
                        vec3 _19800 = _9257;
                        vec2 _19803 = _11211 * _11211;
                        vec3 _11218 = _9257 - (_9224 * dot(_9257, _9224));
                        float _11219 = length(_11218);
                        vec3 _11206;
                        if (_11219 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9224.z) < 0.89999997615814208984375)
                            {
                                _11206 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11206 = vec3(1.0, 0.0, 0.0);
                            }
                            _11206 = normalize(cross(cross(_9224, _11206), _9224));
                        }
                        else
                        {
                            _11206 = _11218 / vec3(_11219);
                        }
                        vec3 _11240 = cross(_9224, _11206);
                        int _9226 = 0;
                        _9225 = _11191.xyz;
                        vec3 _11250;
                        bool _11251;
                        vec3 _11252;
                        for (;;)
                        {
                            if (!(_9226 < 32))
                            {
                                break;
                            }
                            if (_9226 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11257 = SceneWater_1.gWaterLights.data[_9226].xyz - _9480;
                                float _11258 = length(_11257);
                                if (_11258 < 0.00999999977648258209228515625)
                                {
                                    _11250 = vec3(0.0);
                                    break;
                                }
                                vec3 _11263 = _11257 / vec3(_11258);
                                float _11265 = dot(_11263, _19799);
                                float _11269 = clamp(dot(_11263, _19800) * 20.0, 0.0, 1.0);
                                if (_11265 < 0.001000000047497451305389404296875)
                                {
                                    _11251 = true;
                                }
                                else
                                {
                                    _11251 = _11269 <= 0.0;
                                }
                                if (_11251)
                                {
                                    _11250 = vec3(0.0);
                                    break;
                                }
                                float _11281 = atan(SceneWater_1.gWaterLights.data[_9226].w / max(_11258, 5.0));
                                float _11282 = _11281 * _11281;
                                vec2 _11285 = _19803 + vec2(_11282);
                                vec2 _11292 = vec2(dot(_11263, _11240), dot(_11263, _11206)) / vec2(_11265);
                                float _11293 = _11292.x;
                                float _11295 = _11285.x;
                                float _11298 = _11292.y;
                                float _11300 = _11285.y;
                                float _11302 = (1.0 + ((_11293 * _11293) / _11295)) + ((_11298 * _11298) / _11300);
                                vec3 _11313 = SceneWater_1.gWaterLightColors.data[_9226].xyz * ((_11282 * _11269) / (((((sqrt(_11295 * _11300) * _11302) * _11302) * _11265) * _11265) * _11265));
                                if (max(_11313.x, max(_11313.y, _11313.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11250 = vec3(0.0);
                                    break;
                                }
                                vec3 _11322 = SceneWater_1.gWaterLights.data[_9226].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11323 = length(_11322);
                                if (_11323 > 0.00999999977648258209228515625)
                                {
                                    _11252 = _11313 * clamp(((textureLod(tex10, vec3((_11322 / vec3(_11323)).xzy), 0.0).w - _11323) / max(SceneWater_1.gWaterLightColors.data[_9226].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11252 = _11313;
                                }
                                _11250 = _11252;
                                break;
                            } while(false);
                            _9226++;
                            _9225 += _11250;
                            continue;
                        }
                    }
                    else
                    {
                        _9225 = _11191.xyz;
                    }
                    vec4 _11370;
                    do
                    {
                        if (_19863 <= 0.0)
                        {
                            _11370 = vec4(0.0);
                            break;
                        }
                        float _11387 = ((_9788 * SceneWater_1.gWaterSsr.fade.y) * _19862) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19861, 0.0500000007450580596923828125)));
                        vec3 _11371;
                        if (false)
                        {
                            float _11403 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11412 = clamp(log2(max(max(_11387, _11387 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11372 = 0;
                            _11371 = vec3(0.0);
                            vec3 _11669;
                            float _11824;
                            float _11841;
                            float _11858;
                            for (;;)
                            {
                                if (!(_11372 < 4))
                                {
                                    break;
                                }
                                vec2 _11433 = vec2(_19860.x, clamp(_19860.y + ((((float(_11372) + _9894) * 0.5) - 1.0) * _11387), SceneWater_1.gWaterSsr.viewport.y, _11403));
                                _11668 = false;
                                do
                                {
                                    float _11682 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19861, 0.0500000007450580596923828125)));
                                    vec2 _11685 = _11433 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11670 = 0;
                                    float _11671 = _11412;
                                    float _11672 = 1.0;
                                    vec3 _11673 = vec3(0.0);
                                    vec2 _11687 = _11433 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11670 < 8))
                                        {
                                            break;
                                        }
                                        if (_11671 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11701 = _11671;
                                        vec4 _11702 = textureLod(tex11, _11685, _11701);
                                        float _11829 = (0.25 + (0.0500000007450580596923828125 * _19861)) + (exp2(_11701) * _11682);
                                        float _11831 = abs(_11702.w - _19861);
                                        if (_11831 < (2.0 * _11829))
                                        {
                                            _11824 = clamp(2.0 - (_11831 / _11829), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11824 = 0.0;
                                        }
                                        float _11709 = _11672;
                                        float _11710 = _11824 * _11709;
                                        vec3 _11714 = _11673 + (_11702.xyz * _11710);
                                        float _11716 = _11709 - _11710;
                                        if (_11716 <= 0.001000000047497451305389404296875)
                                        {
                                            _11668 = true;
                                            _11669 = _11714;
                                            break;
                                        }
                                        _11670++;
                                        _11671 -= 1.0;
                                        _11672 = _11716;
                                        _11673 = _11714;
                                        continue;
                                    }
                                    if (_11668)
                                    {
                                        break;
                                    }
                                    vec4 _11731 = textureLod(tex11, _11685, 0.0);
                                    vec4 _11674 = _11731;
                                    float _11846 = (0.25 + (0.0500000007450580596923828125 * _19861)) + _11682;
                                    float _11848 = abs(_11731.w - _19861);
                                    if (_11848 < (2.0 * _11846))
                                    {
                                        _11841 = clamp(2.0 - (_11848 / _11846), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11841 = 0.0;
                                    }
                                    if (_11841 < 1.0)
                                    {
                                        vec2 _11737 = floor(_11687);
                                        vec2 _11738 = _11687 - _11737;
                                        int _11675 = 0;
                                        vec3 _11677 = vec3(0.0);
                                        float _11676 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11675 < 4))
                                            {
                                                break;
                                            }
                                            int _11747 = _11675;
                                            vec2 _11753 = vec2(float(_11747 & 1), float(_11747 >> 1));
                                            vec2 _11756 = (_11737 + _11753) + vec2(0.5);
                                            vec4 _11764 = texelFetch(tex11, ivec2(int(_11756.x), int(_11756.y)), 0);
                                            vec2 _11768 = mix(vec2(1.0) - _11738, _11738, _11753);
                                            float _11863 = (0.25 + (0.0500000007450580596923828125 * _19861)) + _11682;
                                            float _11865 = abs(_11764.w - _19861);
                                            if (_11865 < (2.0 * _11863))
                                            {
                                                _11858 = clamp(2.0 - (_11865 / _11863), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11858 = 0.0;
                                            }
                                            float _11774 = (_11768.x * _11768.y) * _11858;
                                            _11675++;
                                            _11677 += (_11764.xyz * _11774);
                                            _11676 += _11774;
                                            continue;
                                        }
                                        if (_11676 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11794 = _11674;
                                            vec3 _11797 = mix(_11677 / vec3(_11676), _11794.xyz, vec3(_11841));
                                            vec4 _20476 = _11794;
                                            _20476.x = _11797.x;
                                            _20476.y = _11797.y;
                                            _20476.z = _11797.z;
                                            _11674 = _20476;
                                        }
                                    }
                                    _11668 = true;
                                    _11669 = _11673 + (_11674.xyz * _11672);
                                    break;
                                } while(false);
                                _11372++;
                                _11371 += _11669;
                                continue;
                            }
                            _11371 *= vec3(0.25);
                        }
                        else
                        {
                            _11461 = false;
                            vec3 _11462;
                            do
                            {
                                float _11475 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19861, 0.0500000007450580596923828125)));
                                vec2 _11478 = _19860 / SceneWater_1.gWaterSsr.target.xy;
                                int _11463 = 0;
                                float _11464 = clamp(log2(max(_11387, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11465 = 1.0;
                                vec3 _11466 = vec3(0.0);
                                vec2 _11480 = _19860 - vec2(0.5);
                                float _11617;
                                for (;;)
                                {
                                    if (!(_11463 < 8))
                                    {
                                        break;
                                    }
                                    if (_11464 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11494 = _11464;
                                    vec4 _11495 = textureLod(tex11, _11478, _11494);
                                    float _11622 = (0.25 + (0.0500000007450580596923828125 * _19861)) + (exp2(_11494) * _11475);
                                    float _11624 = abs(_11495.w - _19861);
                                    if (_11624 < (2.0 * _11622))
                                    {
                                        _11617 = clamp(2.0 - (_11624 / _11622), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11617 = 0.0;
                                    }
                                    float _11502 = _11465;
                                    float _11503 = _11617 * _11502;
                                    vec3 _11507 = _11466 + (_11495.xyz * _11503);
                                    float _11509 = _11502 - _11503;
                                    if (_11509 <= 0.001000000047497451305389404296875)
                                    {
                                        _11461 = true;
                                        _11462 = _11507;
                                        break;
                                    }
                                    _11463++;
                                    _11464 -= 1.0;
                                    _11465 = _11509;
                                    _11466 = _11507;
                                    continue;
                                }
                                if (_11461)
                                {
                                    break;
                                }
                                vec4 _11524 = textureLod(tex11, _11478, 0.0);
                                vec4 _11467 = _11524;
                                float _11639 = (0.25 + (0.0500000007450580596923828125 * _19861)) + _11475;
                                float _11641 = abs(_11524.w - _19861);
                                float _11634;
                                if (_11641 < (2.0 * _11639))
                                {
                                    _11634 = clamp(2.0 - (_11641 / _11639), 0.0, 1.0);
                                }
                                else
                                {
                                    _11634 = 0.0;
                                }
                                if (_11634 < 1.0)
                                {
                                    vec2 _11530 = floor(_11480);
                                    vec2 _11531 = _11480 - _11530;
                                    int _11468 = 0;
                                    vec3 _11470 = vec3(0.0);
                                    float _11469 = 0.0;
                                    float _11651;
                                    for (;;)
                                    {
                                        if (!(_11468 < 4))
                                        {
                                            break;
                                        }
                                        int _11540 = _11468;
                                        vec2 _11546 = vec2(float(_11540 & 1), float(_11540 >> 1));
                                        vec2 _11549 = (_11530 + _11546) + vec2(0.5);
                                        vec4 _11557 = texelFetch(tex11, ivec2(int(_11549.x), int(_11549.y)), 0);
                                        vec2 _11561 = mix(vec2(1.0) - _11531, _11531, _11546);
                                        float _11656 = (0.25 + (0.0500000007450580596923828125 * _19861)) + _11475;
                                        float _11658 = abs(_11557.w - _19861);
                                        if (_11658 < (2.0 * _11656))
                                        {
                                            _11651 = clamp(2.0 - (_11658 / _11656), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11651 = 0.0;
                                        }
                                        float _11567 = (_11561.x * _11561.y) * _11651;
                                        _11468++;
                                        _11470 += (_11557.xyz * _11567);
                                        _11469 += _11567;
                                        continue;
                                    }
                                    if (_11469 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11587 = _11467;
                                        vec3 _11590 = mix(_11470 / vec3(_11469), _11587.xyz, vec3(_11634));
                                        vec4 _20470 = _11587;
                                        _20470.x = _11590.x;
                                        _20470.y = _11590.y;
                                        _20470.z = _11590.z;
                                        _11467 = _20470;
                                    }
                                }
                                _11461 = true;
                                _11462 = _11466 + (_11467.xyz * _11465);
                                break;
                            } while(false);
                            _11371 = _11462;
                        }
                        _11370 = vec4(_11371, _19863);
                        break;
                    } while(false);
                    vec3 _11894;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11894 = _11370.xyz * _11370.w;
                            break;
                        }
                        _11894 = mix(_9225, _11370.xyz, vec3(_11370.w));
                        break;
                    } while(false);
                    float _9388 = 1.0 - clamp(dot(_9278, _9249), 0.0, 1.0);
                    float _9389 = _9388 * _9388;
                    float _9227;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9227 = 1.0;
                    }
                    else
                    {
                        _9227 = _5494.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9389) * _9389) * _9388), SceneWater_1.gWaterParams.y);
                    }
                    _5496 = max(_11894 - vec3(1.0), vec3(0.0)) * _9227;
                    vec3 _11950 = clamp(_11894, vec3(0.0), vec3(1.0));
                    vec3 _11918 = _11950 * 12.9200000762939453125;
                    vec3 _11922 = (pow(_11950, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11912;
                    if (_11950.x <= 0.003130800090730190277099609375)
                    {
                        _11912 = _11918.x;
                    }
                    else
                    {
                        _11912 = _11922.x;
                    }
                    float _11913;
                    if (_11950.y <= 0.003130800090730190277099609375)
                    {
                        _11913 = _11918.y;
                    }
                    else
                    {
                        _11913 = _11922.y;
                    }
                    float _11914;
                    if (_11950.z <= 0.003130800090730190277099609375)
                    {
                        _11914 = _11918.z;
                    }
                    else
                    {
                        _11914 = _11922.z;
                    }
                    _5494 = vec4(vec3(_11912, _11913, _11914), _9227);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6273 == 3)
                {
                    vec3 _11951;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11951 = vNormal.xyz;
                    }
                    else
                    {
                        _11951 = _5509;
                    }
                    if (dot(_11951, vView.xyz) > 0.0)
                    {
                        _11951 = -_11951;
                    }
                    vec3 _12155 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12191 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12195 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12199 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12200 = cross(_12195, _12199);
                    vec3 _12209 = vec3(dot(_12155, _12200), dot(_12155, cross(_12199, _12191)), dot(_12155, cross(_12191, _12195))) / vec3(dot(_12191, _12200));
                    vec3 _11976 = -vView.xyz;
                    vec3 _12300 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12304 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12308 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12309 = cross(_12304, _12308);
                    vec3 _11978 = normalize(vec3(dot(_11976, _12309), dot(_11976, cross(_12308, _12300)), dot(_11976, cross(_12300, _12304))) / vec3(dot(_12300, _12309)));
                    vec3 _12409 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12413 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12417 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12418 = cross(_12413, _12417);
                    vec3 _11981 = normalize(vec3(dot(_11951, _12418), dot(_11951, cross(_12417, _12409)), dot(_11951, cross(_12409, _12413))) / vec3(dot(_12409, _12418)));
                    vec3 _11986 = normalize(vec3(_11981.xy * 0.00999999977648258209228515625, _11981.z));
                    vec3 _11952;
                    if (abs(_11986.z) < 0.89999997615814208984375)
                    {
                        _11952 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11952 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11995 = normalize(cross(_11952, _11986));
                    vec2 _11999 = _6260 * SceneWater_1.gWaterParams.x;
                    vec3 _12007 = normalize((_11986 + (_11995 * _11999.x)) + (cross(_11986, _11995) * _11999.y));
                    vec3 _12009 = reflect(-_11978, _12007);
                    float _12010 = dot(_12009, _11986);
                    vec3 _11953;
                    if (_12010 < 0.0)
                    {
                        _11953 = normalize(_12009 - (_11986 * (2.0 * _12010)));
                    }
                    else
                    {
                        _11953 = _12009;
                    }
                    float _12517 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12538 = vec4(_12209, 1.0);
                    vec3 _12546 = vec3(dot(_12538, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12538, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12538, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12585 = _12546 + (vec3(dot(_11986, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11986, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11986, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12546.z))));
                    vec3 _12034 = normalize(vec3(dot(_11953, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11953, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11953, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12623 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19602;
                    float _19603;
                    float _19604;
                    float _19605;
                    float _19606;
                    do
                    {
                        vec2 _19638 = vec2(0.0);
                        float _19639 = 0.0;
                        float _19640 = 0.0;
                        float _19641 = 0.0;
                        float _19642 = 0.0;
                        bool _12645;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12645 = true;
                        }
                        else
                        {
                            _12645 = _12517 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12645)
                        {
                            _12645 = true;
                        }
                        else
                        {
                            _12645 = _12585.z <= 0.0500000007450580596923828125;
                        }
                        if (_12645)
                        {
                            _19602 = _19638;
                            _19603 = _19639;
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            break;
                        }
                        float _12700 = _12034.z;
                        float _12646;
                        if (_12700 < 0.0)
                        {
                            _12646 = min(SceneWater_1.gWaterSsr.params.z, (_12585.z - 0.0500000007450580596923828125) / (-_12700));
                        }
                        else
                        {
                            _12646 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12646 <= 0.0)
                        {
                            _19602 = _19638;
                            _19603 = _19639;
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            break;
                        }
                        vec3 _12717 = _12585 + (_12034 * _12646);
                        float _13006 = _12585.z;
                        vec3 _13027 = vec3((((vec2(((_12585.x * SceneWater_1.gWaterSsr.projection.x) / _13006) + SceneWater_1.gWaterSsr.projection.z, -(((_12585.y * SceneWater_1.gWaterSsr.projection.y) / _13006) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13006);
                        float _13034 = _12717.z;
                        vec3 _13055 = vec3((((vec2(((_12717.x * SceneWater_1.gWaterSsr.projection.x) / _13034) + SceneWater_1.gWaterSsr.projection.z, -(((_12717.y * SceneWater_1.gWaterSsr.projection.y) / _13034) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13034);
                        vec2 _12727 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12729 = _13027.xy;
                        vec2 _12730 = _13055.xy - _12729;
                        float _12731 = length(_12730);
                        float _13059 = _12730.x;
                        float _13056;
                        if (_13059 > 0.0)
                        {
                            _13056 = min(1.0, (_12727.x - _13027.x) / _13059);
                        }
                        else
                        {
                            if (_13059 < 0.0)
                            {
                                _13056 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13027.x) / _13059);
                            }
                            else
                            {
                                _13056 = 1.0;
                            }
                        }
                        float _13078 = _12730.y;
                        if (_13078 > 0.0)
                        {
                            _13056 = min(_13056, (_12727.y - _13027.y) / _13078);
                        }
                        else
                        {
                            if (_13078 < 0.0)
                            {
                                _13056 = min(_13056, (SceneWater_1.gWaterSsr.viewport.y - _13027.y) / _13078);
                            }
                        }
                        float _13099 = max(_13056, 0.0);
                        if ((_12731 * _13099) < 1.5)
                        {
                            _19602 = _19638;
                            _19603 = _19639;
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _19642;
                            break;
                        }
                        int _12740 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12649 = -1.0;
                        _12645 = true;
                        bool _12647 = false;
                        float _12650 = _12585.z;
                        float _12651 = 0.0;
                        bool _12648 = true;
                        float _12652 = 0.0;
                        int _12653 = 0;
                        int _12654 = 0;
                        float _12742 = _13027.z;
                        float _12747 = float(_12740);
                        float _12751 = _13055.z - _12742;
                        float _12655;
                        float _12656;
                        bool _12657;
                        bool _12658;
                        bool _12659;
                        bool _12660;
                        bool _12661;
                        bool _12662;
                        bool _12663;
                        bool _12667;
                        float _12668;
                        float _12669;
                        for (;;)
                        {
                            if (!(_12653 < 128))
                            {
                                _12655 = -1.0;
                                break;
                            }
                            if (_12654 >= _12740)
                            {
                                _12655 = -1.0;
                                break;
                            }
                            float _12770 = (((float(_12654) + 1.0) - _12623) / _12747) * _13099;
                            float _12772 = 1.0 / mix(_12742, _13055.z, _12770);
                            float _12775 = (_12649 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12645)
                            {
                                _12657 = !_12647;
                            }
                            else
                            {
                                _12657 = false;
                            }
                            if (_12657)
                            {
                                _12658 = _12649 > 0.0;
                            }
                            else
                            {
                                _12658 = false;
                            }
                            if (_12658)
                            {
                                _12659 = _12650 < _12775;
                            }
                            else
                            {
                                _12659 = false;
                            }
                            if (_12659)
                            {
                                _12660 = _12775 < _12772;
                            }
                            else
                            {
                                _12660 = false;
                            }
                            if (_12660)
                            {
                                float _12805 = ((1.0 / _12775) - _12742) / _12751;
                                if (_12805 > _12651)
                                {
                                    _12661 = _12805 < _12770;
                                }
                                else
                                {
                                    _12661 = false;
                                }
                                if (_12661)
                                {
                                    _12655 = _12805;
                                    _12656 = _12775;
                                }
                                else
                                {
                                    _12655 = _12770;
                                    _12656 = _12772;
                                }
                            }
                            else
                            {
                                _12661 = _12660;
                                _12655 = _12770;
                                _12656 = _12772;
                            }
                            if (!_12661)
                            {
                                _12654++;
                            }
                            if ((_12655 * _12731) >= 1.5)
                            {
                                float _12827 = _12655;
                                vec2 _12829 = mix(_12729, _13055.xy, vec2(_12827));
                                vec4 _13109 = texelFetch(tex11, ivec2(int(_12829.x), int(_12829.y)), 0);
                                float _13111 = _13109.w;
                                float _12832 = _12656 - _13111;
                                if (_12832 > 0.0)
                                {
                                    _12662 = _12645;
                                }
                                else
                                {
                                    _12662 = false;
                                }
                                if (_12662)
                                {
                                    _12663 = _12832 < (SceneWater_1.gWaterSsr.params.y + abs(_12656 - _12650));
                                }
                                else
                                {
                                    _12663 = false;
                                }
                                if (_12663)
                                {
                                    float _12664 = _12651;
                                    float _12665 = _12655;
                                    int _12666 = 0;
                                    for (;;)
                                    {
                                        if (!(_12666 < 5))
                                        {
                                            break;
                                        }
                                        float _12863 = (_12664 + _12665) * 0.5;
                                        vec2 _12867 = mix(_12729, _13055.xy, vec2(_12863));
                                        if ((1.0 / mix(_12742, _13055.z, _12863)) > texelFetch(tex11, ivec2(int(_12867.x), int(_12867.y)), 0).w)
                                        {
                                            _12668 = _12664;
                                            _12669 = _12863;
                                        }
                                        else
                                        {
                                            _12668 = _12863;
                                            _12669 = _12665;
                                        }
                                        _12664 = _12668;
                                        _12665 = _12669;
                                        _12666++;
                                        continue;
                                    }
                                    float _12885 = 1.0 / mix(_12742, _13055.z, _12664);
                                    float _12888 = 1.0 / mix(_12742, _13055.z, _12665);
                                    vec2 _12893 = mix(_12729, _13055.xy, vec2(_12665));
                                    if ((_12888 - texelFetch(tex11, ivec2(int(_12893.x), int(_12893.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12888 - _12885)))
                                    {
                                        vec2 _13139 = mix(_12729, _13055.xy, vec2(_12664)) - vec2(0.5);
                                        vec2 _13140 = floor(_13139);
                                        vec2 _13141 = _13139 - _13140;
                                        vec2 _13143 = _13140 + vec2(0.5);
                                        vec2 _13145 = _13140 + vec2(1.5, 0.5);
                                        float _13147 = _13141.x;
                                        vec2 _13149 = _13140 + vec2(0.5, 1.5);
                                        vec2 _13151 = _13140 + vec2(1.5);
                                        float _12903 = _12885 - mix(mix(texelFetch(tex11, ivec2(int(_13143.x), int(_13143.y)), 0).w, texelFetch(tex11, ivec2(int(_13145.x), int(_13145.y)), 0).w, _13147), mix(texelFetch(tex11, ivec2(int(_13149.x), int(_13149.y)), 0).w, texelFetch(tex11, ivec2(int(_13151.x), int(_13151.y)), 0).w, _13147), _13141.y);
                                        vec2 _13207 = mix(_12729, _13055.xy, vec2(_12665)) - vec2(0.5);
                                        vec2 _13208 = floor(_13207);
                                        vec2 _13209 = _13207 - _13208;
                                        vec2 _13211 = _13208 + vec2(0.5);
                                        vec2 _13213 = _13208 + vec2(1.5, 0.5);
                                        float _13215 = _13209.x;
                                        vec2 _13217 = _13208 + vec2(0.5, 1.5);
                                        vec2 _13219 = _13208 + vec2(1.5);
                                        float _12908 = _12888 - mix(mix(texelFetch(tex11, ivec2(int(_13211.x), int(_13211.y)), 0).w, texelFetch(tex11, ivec2(int(_13213.x), int(_13213.y)), 0).w, _13215), mix(texelFetch(tex11, ivec2(int(_13217.x), int(_13217.y)), 0).w, texelFetch(tex11, ivec2(int(_13219.x), int(_13219.y)), 0).w, _13215), _13209.y);
                                        if (_12908 > _12903)
                                        {
                                            _12649 = max(_12664 + ((_12665 - _12664) * clamp((-_12903) / (_12908 - _12903), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12649 = _12665;
                                        }
                                        _12655 = _12649;
                                        break;
                                    }
                                }
                                bool _12928 = _12832 <= 0.0;
                                if (_12648)
                                {
                                    _12667 = _12928;
                                }
                                else
                                {
                                    _12667 = false;
                                }
                                _12648 = _12667;
                                _12649 = _13111;
                                _12645 = _12928;
                            }
                            if (_12648)
                            {
                                _12652 = _12655;
                            }
                            _12647 = _12661;
                            _12650 = _12656;
                            _12651 = _12655;
                            _12653++;
                            continue;
                        }
                        if (_12655 < 0.0)
                        {
                            float _13278 = _12585.z;
                            float _13279 = _12717.z - _13278;
                            float _13272;
                            if (abs(_13279) > 9.9999997473787516355514526367188e-05)
                            {
                                _13272 = clamp(((1.0 / mix(_12742, _13055.z, _12652)) - _13278) / _13279, 0.0, 1.0);
                            }
                            else
                            {
                                _13272 = _12652;
                            }
                            float _13289 = _13272 * _12646;
                            _19642 = _13289;
                            _19602 = _19638;
                            _19603 = _19639;
                            _19604 = _19640;
                            _19605 = _19641;
                            _19606 = _13289;
                            break;
                        }
                        vec2 _19667 = mix(_12729, _13055.xy, vec2(_12655));
                        float _19668 = 1.0 / mix(_12742, _13055.z, _12655);
                        float _13296 = _12585.z;
                        float _13297 = _12717.z - _13296;
                        float _13290;
                        if (abs(_13297) > 9.9999997473787516355514526367188e-05)
                        {
                            _13290 = clamp(((1.0 / mix(_12742, _13055.z, _12655)) - _13296) / _13297, 0.0, 1.0);
                        }
                        else
                        {
                            _13290 = _12655;
                        }
                        float _13307 = _13290 * _12646;
                        float _19669 = _13307;
                        float _19671 = _13307;
                        vec2 _12974 = min(_19667 - SceneWater_1.gWaterSsr.viewport.xy, _12727 - _19667) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12656 = clamp(min(_12974.x, _12974.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12656 = 1.0;
                        }
                        _19602 = _19667;
                        _19603 = _19668;
                        _19604 = _19669;
                        _19605 = ((_12656 * clamp((_12700 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19669 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12517));
                        _19606 = _19671;
                        break;
                    } while(false);
                    vec3 _19568;
                    bool _19569;
                    do
                    {
                        vec3 _19581 = _11953;
                        bool _19582 = false;
                        if (_19604 > 0.0)
                        {
                            vec3 _13321 = (_12209 + (_11953 * _19604)) - SceneWater_1.gWaterProbe.xyz;
                            float _13322 = length(_13321);
                            if (_13322 > 0.5)
                            {
                                vec3 _13326 = _13321 / vec3(_13322);
                                _19581 = _13326;
                                _19568 = _13326;
                                _19569 = _19582;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13354;
                            do
                            {
                                vec3 _13355 = _12209;
                                int _13364 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13364 == 1)
                                {
                                    vec3 _13374 = _13355;
                                    vec2 _13380 = abs(_13374.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13385 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13380.x, _13380.y));
                                    if (_13385 <= 0.0)
                                    {
                                        _13354 = _11953;
                                        break;
                                    }
                                    vec3 _13390 = _13355;
                                    _13390.z = clamp(_13390.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13355 = _13390;
                                    float _13356;
                                    if (abs(_11953.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13356 = _11953.x;
                                    }
                                    else
                                    {
                                        _13356 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13357;
                                    if (abs(_11953.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13357 = _11953.y;
                                    }
                                    else
                                    {
                                        _13357 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13358;
                                    if (abs(_11953.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13358 = _11953.z;
                                    }
                                    else
                                    {
                                        _13358 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13415 = _13356;
                                    vec3 _13418 = vec3(_13415, _13357, _13358);
                                    vec3 _13425 = max((SceneWater_1.gWaterBoxMax.xyz - _13355) / _13418, (SceneWater_1.gWaterBoxMin.xyz - _13355) / _13418);
                                    float _13430 = min(_13425.x, min(_13425.y, _13425.z));
                                    if (_13430 <= 0.0)
                                    {
                                        _13354 = _11953;
                                        break;
                                    }
                                    vec3 _13438 = normalize((_13355 + (_11953 * _13430)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11953.z > 0.0)
                                    {
                                        _13356 = _13385 * clamp((_13438.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13356 = _13385;
                                    }
                                    _13354 = normalize(mix(_11953, _13438, vec3(_13356)));
                                    break;
                                }
                                if (_13364 == 2)
                                {
                                    vec3 _13462;
                                    do
                                    {
                                        vec3 _13466 = _13355 - SceneWater_1.gWaterProbe.xyz;
                                        float _13467 = dot(_13466, _11953);
                                        float _13470 = dot(_13466, _13466) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13470 >= 0.0)
                                        {
                                            _13462 = _11953;
                                            break;
                                        }
                                        _13462 = normalize(_13466 + (_11953 * ((-_13467) + sqrt(max((_13467 * _13467) - _13470, 0.0)))));
                                        break;
                                    } while(false);
                                    _13354 = _13462;
                                    break;
                                }
                                _13354 = _11953;
                                break;
                            } while(false);
                            _19581 = _13354;
                            _19568 = _13354;
                            _19569 = _19582;
                            break;
                        }
                        _13485 = false;
                        vec3 _13311;
                        bool _13486;
                        do
                        {
                            _13311 = _11953;
                            float _13636 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13500 = _12209 - SceneWater_1.gWaterProbe.xyz;
                            float _13502 = max(length(_13500), 0.5);
                            float _13487;
                            if (length(_13500) > 0.5)
                            {
                                _13487 = length(_13500) - textureLod(tex10, vec3(_13500.xzy), 0.0).w;
                            }
                            else
                            {
                                _13487 = -1.0;
                            }
                            float _13488;
                            if (_19606 > 0.0)
                            {
                                vec3 _13514 = _13500 + (_11953 * _19606);
                                vec3 _13667 = vec3(_13514.xzy);
                                vec3 _13669;
                                do
                                {
                                    vec3 _13673 = abs(_13667);
                                    float _13674 = _13673.x;
                                    float _13675 = _13673.y;
                                    float _13678 = max(_13674, max(_13675, _13673.z));
                                    vec3 _13680 = _13667 / vec3(_13678);
                                    vec3 _13695 = (((min(floor(((_13680 * 0.5) + vec3(0.5)) * _13636), vec3(_13636 - 1.0)) + vec3(0.5)) / vec3(_13636)) * 2.0) - vec3(1.0);
                                    if (_13674 >= _13678)
                                    {
                                        _13669 = vec3(_13680.x, _13695.yz);
                                        break;
                                    }
                                    if (_13675 >= _13678)
                                    {
                                        _13669 = vec3(_13695.x, _13680.y, _13695.z);
                                        break;
                                    }
                                    _13669 = vec3(_13695.xy, _13680.z);
                                    break;
                                } while(false);
                                _13487 = _19606;
                                _13488 = length(_13514) - textureLod(tex10, _13669, 0.0).w;
                            }
                            else
                            {
                                float _13511 = _13487;
                                _13487 = 0.0;
                                _13488 = _13511;
                            }
                            int _13489 = 1;
                            bool _13490;
                            float _13495;
                            vec3 _13733;
                            vec3 _13797;
                            for (;;)
                            {
                                bool _13519_ladder_break = false;
                                do
                                {
                                    if (!(_13489 <= 12))
                                    {
                                        _13519_ladder_break = true;
                                        break;
                                    }
                                    float _13528 = float(_13489) * 0.07916666567325592041015625;
                                    float _13531 = (_13502 * _13528) / (1.0 - _13528);
                                    if (_13531 <= _13487)
                                    {
                                        break;
                                    }
                                    vec3 _13537 = _13500 + (_11953 * _13531);
                                    vec3 _13731 = vec3(_13537.xzy);
                                    do
                                    {
                                        vec3 _13737 = abs(_13731);
                                        float _13738 = _13737.x;
                                        float _13739 = _13737.y;
                                        float _13742 = max(_13738, max(_13739, _13737.z));
                                        vec3 _13744 = _13731 / vec3(_13742);
                                        vec3 _13759 = (((min(floor(((_13744 * 0.5) + vec3(0.5)) * _13636), vec3(_13636 - 1.0)) + vec3(0.5)) / vec3(_13636)) * 2.0) - vec3(1.0);
                                        if (_13738 >= _13742)
                                        {
                                            _13733 = vec3(_13744.x, _13759.yz);
                                            break;
                                        }
                                        if (_13739 >= _13742)
                                        {
                                            _13733 = vec3(_13759.x, _13744.y, _13759.z);
                                            break;
                                        }
                                        _13733 = vec3(_13759.xy, _13744.z);
                                        break;
                                    } while(false);
                                    float _13725 = length(_13537) - textureLod(tex10, _13733, 0.0).w;
                                    if (_13725 >= 0.0)
                                    {
                                        _13490 = _13488 < 0.0;
                                    }
                                    else
                                    {
                                        _13490 = false;
                                    }
                                    if (_13490)
                                    {
                                        float _13491 = _13487;
                                        float _13492 = _13531;
                                        float _13493 = _13725;
                                        int _13494 = 0;
                                        for (;;)
                                        {
                                            if (!(_13494 < 5))
                                            {
                                                break;
                                            }
                                            float _13557 = _13492;
                                            float _13559 = (_13491 + _13557) * 0.5;
                                            vec3 _13561 = _13500 + (_11953 * _13559);
                                            vec3 _13795 = vec3(_13561.xzy);
                                            do
                                            {
                                                vec3 _13801 = abs(_13795);
                                                float _13802 = _13801.x;
                                                float _13803 = _13801.y;
                                                float _13806 = max(_13802, max(_13803, _13801.z));
                                                vec3 _13808 = _13795 / vec3(_13806);
                                                vec3 _13823 = (((min(floor(((_13808 * 0.5) + vec3(0.5)) * _13636), vec3(_13636 - 1.0)) + vec3(0.5)) / vec3(_13636)) * 2.0) - vec3(1.0);
                                                if (_13802 >= _13806)
                                                {
                                                    _13797 = vec3(_13808.x, _13823.yz);
                                                    break;
                                                }
                                                if (_13803 >= _13806)
                                                {
                                                    _13797 = vec3(_13823.x, _13808.y, _13823.z);
                                                    break;
                                                }
                                                _13797 = vec3(_13823.xy, _13808.z);
                                                break;
                                            } while(false);
                                            float _13789 = length(_13561) - textureLod(tex10, _13797, 0.0).w;
                                            if (_13789 >= 0.0)
                                            {
                                                _13492 = _13559;
                                                _13493 = _13789;
                                            }
                                            else
                                            {
                                                _13491 = _13559;
                                            }
                                            _13494++;
                                            continue;
                                        }
                                        vec3 _13575 = _13500 + (_11953 * _13492);
                                        if (_13493 <= ((0.5 + ((length(_13575) * 12.0) / _13636)) + (_13492 - _13491)))
                                        {
                                            vec3 _13590 = _13500 + (_11953 * _13491);
                                            float _13852 = length(_13590) - textureLod(tex10, vec3(_13590.xzy), 0.0).w;
                                            float _13867 = length(_13575) - textureLod(tex10, vec3(_13575.xzy), 0.0).w;
                                            if (_13867 > _13852)
                                            {
                                                _13495 = max(_13491 + ((_13492 - _13491) * clamp((-_13852) / (_13867 - _13852), -1.0, 2.0)), 0.5 * _13492);
                                            }
                                            else
                                            {
                                                _13495 = _13492;
                                            }
                                            _13311 = _13500 + (_11953 * _13495);
                                            _13485 = true;
                                            _13486 = true;
                                            _13519_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13487 = _13531;
                                    _13488 = _13725;
                                    break;
                                } while(false);
                                if (_13519_ladder_break)
                                {
                                    break;
                                }
                                _13489++;
                                continue;
                            }
                            if (_13485)
                            {
                                break;
                            }
                            _13485 = true;
                            _13486 = false;
                            break;
                        } while(false);
                        if (_13486)
                        {
                            vec3 _13341 = normalize(_13311);
                            _19581 = _13341;
                            _19568 = _13341;
                            _19569 = _19582;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19582 = true;
                            vec3 _13875;
                            do
                            {
                                vec3 _13879 = _12209 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13880 = dot(_13879, _11953);
                                float _13883 = dot(_13879, _13879) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13883 >= 0.0)
                                {
                                    _13875 = _11953;
                                    break;
                                }
                                _13875 = normalize(_13879 + (_11953 * ((-_13880) + sqrt(max((_13880 * _13880) - _13883, 0.0)))));
                                break;
                            } while(false);
                            _19581 = _13875;
                        }
                        _19568 = _19581;
                        _19569 = _19582;
                        break;
                    } while(false);
                    vec3 _13903 = vec3(_19568.xzy);
                    float _13918 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13920;
                    do
                    {
                        if (_19569)
                        {
                            _13920 = textureLod(tex14, _13903, _13918);
                            break;
                        }
                        _13920 = textureLod(tex10, _13903, _13918);
                        break;
                    } while(false);
                    vec3 _11954;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13940 = vec2(max(_12517, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19541 = _11953;
                        vec3 _19542 = _11986;
                        vec2 _19545 = _13940 * _13940;
                        vec3 _13947 = _11986 - (_11953 * dot(_11986, _11953));
                        float _13948 = length(_13947);
                        vec3 _13935;
                        if (_13948 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11953.z) < 0.89999997615814208984375)
                            {
                                _13935 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13935 = vec3(1.0, 0.0, 0.0);
                            }
                            _13935 = normalize(cross(cross(_11953, _13935), _11953));
                        }
                        else
                        {
                            _13935 = _13947 / vec3(_13948);
                        }
                        vec3 _13969 = cross(_11953, _13935);
                        int _11955 = 0;
                        _11954 = _13920.xyz;
                        vec3 _13979;
                        bool _13980;
                        vec3 _13981;
                        for (;;)
                        {
                            if (!(_11955 < 32))
                            {
                                break;
                            }
                            if (_11955 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13986 = SceneWater_1.gWaterLights.data[_11955].xyz - _12209;
                                float _13987 = length(_13986);
                                if (_13987 < 0.00999999977648258209228515625)
                                {
                                    _13979 = vec3(0.0);
                                    break;
                                }
                                vec3 _13992 = _13986 / vec3(_13987);
                                float _13994 = dot(_13992, _19541);
                                float _13998 = clamp(dot(_13992, _19542) * 20.0, 0.0, 1.0);
                                if (_13994 < 0.001000000047497451305389404296875)
                                {
                                    _13980 = true;
                                }
                                else
                                {
                                    _13980 = _13998 <= 0.0;
                                }
                                if (_13980)
                                {
                                    _13979 = vec3(0.0);
                                    break;
                                }
                                float _14010 = atan(SceneWater_1.gWaterLights.data[_11955].w / max(_13987, 5.0));
                                float _14011 = _14010 * _14010;
                                vec2 _14014 = _19545 + vec2(_14011);
                                vec2 _14021 = vec2(dot(_13992, _13969), dot(_13992, _13935)) / vec2(_13994);
                                float _14022 = _14021.x;
                                float _14024 = _14014.x;
                                float _14027 = _14021.y;
                                float _14029 = _14014.y;
                                float _14031 = (1.0 + ((_14022 * _14022) / _14024)) + ((_14027 * _14027) / _14029);
                                vec3 _14042 = SceneWater_1.gWaterLightColors.data[_11955].xyz * ((_14011 * _13998) / (((((sqrt(_14024 * _14029) * _14031) * _14031) * _13994) * _13994) * _13994));
                                if (max(_14042.x, max(_14042.y, _14042.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13979 = vec3(0.0);
                                    break;
                                }
                                vec3 _14051 = SceneWater_1.gWaterLights.data[_11955].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14052 = length(_14051);
                                if (_14052 > 0.00999999977648258209228515625)
                                {
                                    _13981 = _14042 * clamp(((textureLod(tex10, vec3((_14051 / vec3(_14052)).xzy), 0.0).w - _14052) / max(SceneWater_1.gWaterLightColors.data[_11955].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13981 = _14042;
                                }
                                _13979 = _13981;
                                break;
                            } while(false);
                            _11955++;
                            _11954 += _13979;
                            continue;
                        }
                    }
                    else
                    {
                        _11954 = _13920.xyz;
                    }
                    vec4 _14099;
                    do
                    {
                        if (_19605 <= 0.0)
                        {
                            _14099 = vec4(0.0);
                            break;
                        }
                        float _14116 = ((_12517 * SceneWater_1.gWaterSsr.fade.y) * _19604) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19603, 0.0500000007450580596923828125)));
                        vec3 _14100;
                        if (false)
                        {
                            float _14132 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14141 = clamp(log2(max(max(_14116, _14116 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14101 = 0;
                            _14100 = vec3(0.0);
                            vec3 _14398;
                            float _14553;
                            float _14570;
                            float _14587;
                            for (;;)
                            {
                                if (!(_14101 < 4))
                                {
                                    break;
                                }
                                vec2 _14162 = vec2(_19602.x, clamp(_19602.y + ((((float(_14101) + _12623) * 0.5) - 1.0) * _14116), SceneWater_1.gWaterSsr.viewport.y, _14132));
                                _14397 = false;
                                do
                                {
                                    float _14411 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19603, 0.0500000007450580596923828125)));
                                    vec2 _14414 = _14162 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14399 = 0;
                                    float _14400 = _14141;
                                    float _14401 = 1.0;
                                    vec3 _14402 = vec3(0.0);
                                    vec2 _14416 = _14162 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14399 < 8))
                                        {
                                            break;
                                        }
                                        if (_14400 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14430 = _14400;
                                        vec4 _14431 = textureLod(tex11, _14414, _14430);
                                        float _14558 = (0.25 + (0.0500000007450580596923828125 * _19603)) + (exp2(_14430) * _14411);
                                        float _14560 = abs(_14431.w - _19603);
                                        if (_14560 < (2.0 * _14558))
                                        {
                                            _14553 = clamp(2.0 - (_14560 / _14558), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14553 = 0.0;
                                        }
                                        float _14438 = _14401;
                                        float _14439 = _14553 * _14438;
                                        vec3 _14443 = _14402 + (_14431.xyz * _14439);
                                        float _14445 = _14438 - _14439;
                                        if (_14445 <= 0.001000000047497451305389404296875)
                                        {
                                            _14397 = true;
                                            _14398 = _14443;
                                            break;
                                        }
                                        _14399++;
                                        _14400 -= 1.0;
                                        _14401 = _14445;
                                        _14402 = _14443;
                                        continue;
                                    }
                                    if (_14397)
                                    {
                                        break;
                                    }
                                    vec4 _14460 = textureLod(tex11, _14414, 0.0);
                                    vec4 _14403 = _14460;
                                    float _14575 = (0.25 + (0.0500000007450580596923828125 * _19603)) + _14411;
                                    float _14577 = abs(_14460.w - _19603);
                                    if (_14577 < (2.0 * _14575))
                                    {
                                        _14570 = clamp(2.0 - (_14577 / _14575), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14570 = 0.0;
                                    }
                                    if (_14570 < 1.0)
                                    {
                                        vec2 _14466 = floor(_14416);
                                        vec2 _14467 = _14416 - _14466;
                                        int _14404 = 0;
                                        vec3 _14406 = vec3(0.0);
                                        float _14405 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14404 < 4))
                                            {
                                                break;
                                            }
                                            int _14476 = _14404;
                                            vec2 _14482 = vec2(float(_14476 & 1), float(_14476 >> 1));
                                            vec2 _14485 = (_14466 + _14482) + vec2(0.5);
                                            vec4 _14493 = texelFetch(tex11, ivec2(int(_14485.x), int(_14485.y)), 0);
                                            vec2 _14497 = mix(vec2(1.0) - _14467, _14467, _14482);
                                            float _14592 = (0.25 + (0.0500000007450580596923828125 * _19603)) + _14411;
                                            float _14594 = abs(_14493.w - _19603);
                                            if (_14594 < (2.0 * _14592))
                                            {
                                                _14587 = clamp(2.0 - (_14594 / _14592), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14587 = 0.0;
                                            }
                                            float _14503 = (_14497.x * _14497.y) * _14587;
                                            _14404++;
                                            _14406 += (_14493.xyz * _14503);
                                            _14405 += _14503;
                                            continue;
                                        }
                                        if (_14405 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14523 = _14403;
                                            vec3 _14526 = mix(_14406 / vec3(_14405), _14523.xyz, vec3(_14570));
                                            vec4 _20490 = _14523;
                                            _20490.x = _14526.x;
                                            _20490.y = _14526.y;
                                            _20490.z = _14526.z;
                                            _14403 = _20490;
                                        }
                                    }
                                    _14397 = true;
                                    _14398 = _14402 + (_14403.xyz * _14401);
                                    break;
                                } while(false);
                                _14101++;
                                _14100 += _14398;
                                continue;
                            }
                            _14100 *= vec3(0.25);
                        }
                        else
                        {
                            _14190 = false;
                            vec3 _14191;
                            do
                            {
                                float _14204 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19603, 0.0500000007450580596923828125)));
                                vec2 _14207 = _19602 / SceneWater_1.gWaterSsr.target.xy;
                                int _14192 = 0;
                                float _14193 = clamp(log2(max(_14116, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14194 = 1.0;
                                vec3 _14195 = vec3(0.0);
                                vec2 _14209 = _19602 - vec2(0.5);
                                float _14346;
                                for (;;)
                                {
                                    if (!(_14192 < 8))
                                    {
                                        break;
                                    }
                                    if (_14193 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14223 = _14193;
                                    vec4 _14224 = textureLod(tex11, _14207, _14223);
                                    float _14351 = (0.25 + (0.0500000007450580596923828125 * _19603)) + (exp2(_14223) * _14204);
                                    float _14353 = abs(_14224.w - _19603);
                                    if (_14353 < (2.0 * _14351))
                                    {
                                        _14346 = clamp(2.0 - (_14353 / _14351), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14346 = 0.0;
                                    }
                                    float _14231 = _14194;
                                    float _14232 = _14346 * _14231;
                                    vec3 _14236 = _14195 + (_14224.xyz * _14232);
                                    float _14238 = _14231 - _14232;
                                    if (_14238 <= 0.001000000047497451305389404296875)
                                    {
                                        _14190 = true;
                                        _14191 = _14236;
                                        break;
                                    }
                                    _14192++;
                                    _14193 -= 1.0;
                                    _14194 = _14238;
                                    _14195 = _14236;
                                    continue;
                                }
                                if (_14190)
                                {
                                    break;
                                }
                                vec4 _14253 = textureLod(tex11, _14207, 0.0);
                                vec4 _14196 = _14253;
                                float _14368 = (0.25 + (0.0500000007450580596923828125 * _19603)) + _14204;
                                float _14370 = abs(_14253.w - _19603);
                                float _14363;
                                if (_14370 < (2.0 * _14368))
                                {
                                    _14363 = clamp(2.0 - (_14370 / _14368), 0.0, 1.0);
                                }
                                else
                                {
                                    _14363 = 0.0;
                                }
                                if (_14363 < 1.0)
                                {
                                    vec2 _14259 = floor(_14209);
                                    vec2 _14260 = _14209 - _14259;
                                    int _14197 = 0;
                                    vec3 _14199 = vec3(0.0);
                                    float _14198 = 0.0;
                                    float _14380;
                                    for (;;)
                                    {
                                        if (!(_14197 < 4))
                                        {
                                            break;
                                        }
                                        int _14269 = _14197;
                                        vec2 _14275 = vec2(float(_14269 & 1), float(_14269 >> 1));
                                        vec2 _14278 = (_14259 + _14275) + vec2(0.5);
                                        vec4 _14286 = texelFetch(tex11, ivec2(int(_14278.x), int(_14278.y)), 0);
                                        vec2 _14290 = mix(vec2(1.0) - _14260, _14260, _14275);
                                        float _14385 = (0.25 + (0.0500000007450580596923828125 * _19603)) + _14204;
                                        float _14387 = abs(_14286.w - _19603);
                                        if (_14387 < (2.0 * _14385))
                                        {
                                            _14380 = clamp(2.0 - (_14387 / _14385), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14380 = 0.0;
                                        }
                                        float _14296 = (_14290.x * _14290.y) * _14380;
                                        _14197++;
                                        _14199 += (_14286.xyz * _14296);
                                        _14198 += _14296;
                                        continue;
                                    }
                                    if (_14198 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14316 = _14196;
                                        vec3 _14319 = mix(_14199 / vec3(_14198), _14316.xyz, vec3(_14363));
                                        vec4 _20484 = _14316;
                                        _20484.x = _14319.x;
                                        _20484.y = _14319.y;
                                        _20484.z = _14319.z;
                                        _14196 = _20484;
                                    }
                                }
                                _14190 = true;
                                _14191 = _14195 + (_14196.xyz * _14194);
                                break;
                            } while(false);
                            _14100 = _14191;
                        }
                        _14099 = vec4(_14100, _19605);
                        break;
                    } while(false);
                    vec3 _14623;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14623 = _14099.xyz * _14099.w;
                            break;
                        }
                        _14623 = mix(_11954, _14099.xyz, vec3(_14099.w));
                        break;
                    } while(false);
                    float _12117 = 1.0 - clamp(dot(_12007, _11978), 0.0, 1.0);
                    float _12118 = _12117 * _12117;
                    float _11956;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11956 = 1.0;
                    }
                    else
                    {
                        _11956 = _5495.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12118) * _12118) * _12117), SceneWater_1.gWaterParams.y);
                    }
                    _5496 = max(_14623 - vec3(1.0), vec3(0.0)) * _11956;
                    vec3 _14679 = clamp(_14623, vec3(0.0), vec3(1.0));
                    vec3 _14647 = _14679 * 12.9200000762939453125;
                    vec3 _14651 = (pow(_14679, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14641;
                    if (_14679.x <= 0.003130800090730190277099609375)
                    {
                        _14641 = _14647.x;
                    }
                    else
                    {
                        _14641 = _14651.x;
                    }
                    float _14642;
                    if (_14679.y <= 0.003130800090730190277099609375)
                    {
                        _14642 = _14647.y;
                    }
                    else
                    {
                        _14642 = _14651.y;
                    }
                    float _14643;
                    if (_14679.z <= 0.003130800090730190277099609375)
                    {
                        _14643 = _14647.z;
                    }
                    else
                    {
                        _14643 = _14651.z;
                    }
                    _5495 = vec4(vec3(_14641, _14642, _14643), _11956);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5487 = _207;
    }
    else
    {
        _5487 = vDiffuse;
    }
    vec4 _14680;
    if (STAGES > 0)
    {
        int _14720 = S0_COLOR_ARG1 & 15;
        vec4 _14717;
        if (_14720 == 0)
        {
            _14717 = _5487;
        }
        else
        {
            if (_14720 == 2)
            {
                _14717 = _5996;
            }
            else
            {
                if (_14720 == 3)
                {
                    _14717 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14717 = _5487;
                }
            }
        }
        int _14737 = S0_COLOR_ARG2 & 15;
        vec4 _14734;
        if (_14737 == 0)
        {
            _14734 = _5487;
        }
        else
        {
            if (_14737 == 2)
            {
                _14734 = _5996;
            }
            else
            {
                if (_14737 == 3)
                {
                    _14734 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14734 = _5487;
                }
            }
        }
        vec4 _14751;
        if (S0_COLOR_OP == 2)
        {
            _14751 = _14717;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14751 = _14734;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14751 = _14717 * _14734;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14751 = (_14717 * _14734) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14751 = _14717 + _14734;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14751 = mix(_14734, _14717, vec4(_5996.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14751 = mix(_14734, _14717, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14751 = mix(_14734, _14717, vec4(_5487.w));
                                    }
                                    else
                                    {
                                        _14751 = _5487;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14803 = S0_ALPHA_ARG1 & 15;
        vec4 _14800;
        if (_14803 == 0)
        {
            _14800 = _5487;
        }
        else
        {
            if (_14803 == 2)
            {
                _14800 = _5996;
            }
            else
            {
                if (_14803 == 3)
                {
                    _14800 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14800 = _5487;
                }
            }
        }
        int _14820 = S0_ALPHA_ARG2 & 15;
        vec4 _14817;
        if (_14820 == 0)
        {
            _14817 = _5487;
        }
        else
        {
            if (_14820 == 2)
            {
                _14817 = _5996;
            }
            else
            {
                if (_14820 == 3)
                {
                    _14817 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14817 = _5487;
                }
            }
        }
        vec4 _14834;
        if (S0_ALPHA_OP == 2)
        {
            _14834 = _14800;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14834 = _14817;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14834 = _14800 * _14817;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14834 = (_14800 * _14817) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14834 = _14800 + _14817;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14834 = mix(_14817, _14800, vec4(_5996.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14834 = mix(_14817, _14800, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14834 = mix(_14817, _14800, vec4(_5487.w));
                                    }
                                    else
                                    {
                                        _14834 = _5487;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14680 = vec4(_14751.xyz, _14834.w);
    }
    else
    {
        _14680 = _5487;
    }
    if (STAGES > 1)
    {
        int _14897 = S1_COLOR_ARG1 & 15;
        vec4 _14894;
        if (_14897 == 0)
        {
            _14894 = _5487;
        }
        else
        {
            if (_14897 == 2)
            {
                _14894 = _5493;
            }
            else
            {
                if (_14897 == 3)
                {
                    _14894 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14894 = _14680;
                }
            }
        }
        int _14914 = S1_COLOR_ARG2 & 15;
        vec4 _14911;
        if (_14914 == 0)
        {
            _14911 = _5487;
        }
        else
        {
            if (_14914 == 2)
            {
                _14911 = _5493;
            }
            else
            {
                if (_14914 == 3)
                {
                    _14911 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14911 = _14680;
                }
            }
        }
        vec4 _14928;
        if (S1_COLOR_OP == 2)
        {
            _14928 = _14894;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14928 = _14911;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14928 = _14894 * _14911;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14928 = (_14894 * _14911) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14928 = _14894 + _14911;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14928 = mix(_14911, _14894, vec4(_5493.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14928 = mix(_14911, _14894, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14928 = mix(_14911, _14894, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _14928 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14980 = S1_ALPHA_ARG1 & 15;
        vec4 _14977;
        if (_14980 == 0)
        {
            _14977 = _5487;
        }
        else
        {
            if (_14980 == 2)
            {
                _14977 = _5493;
            }
            else
            {
                if (_14980 == 3)
                {
                    _14977 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14977 = _14680;
                }
            }
        }
        int _14997 = S1_ALPHA_ARG2 & 15;
        vec4 _14994;
        if (_14997 == 0)
        {
            _14994 = _5487;
        }
        else
        {
            if (_14997 == 2)
            {
                _14994 = _5493;
            }
            else
            {
                if (_14997 == 3)
                {
                    _14994 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14994 = _14680;
                }
            }
        }
        vec4 _15011;
        if (S1_ALPHA_OP == 2)
        {
            _15011 = _14977;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15011 = _14994;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15011 = _14977 * _14994;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15011 = (_14977 * _14994) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15011 = _14977 + _14994;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15011 = mix(_14994, _14977, vec4(_5493.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15011 = mix(_14994, _14977, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15011 = mix(_14994, _14977, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _15011 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14680 = vec4(_14928.xyz, _15011.w);
    }
    if (STAGES > 2)
    {
        int _15074 = S2_COLOR_ARG1 & 15;
        vec4 _15071;
        if (_15074 == 0)
        {
            _15071 = _5487;
        }
        else
        {
            if (_15074 == 2)
            {
                _15071 = _5494;
            }
            else
            {
                if (_15074 == 3)
                {
                    _15071 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15071 = _14680;
                }
            }
        }
        int _15091 = S2_COLOR_ARG2 & 15;
        vec4 _15088;
        if (_15091 == 0)
        {
            _15088 = _5487;
        }
        else
        {
            if (_15091 == 2)
            {
                _15088 = _5494;
            }
            else
            {
                if (_15091 == 3)
                {
                    _15088 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15088 = _14680;
                }
            }
        }
        vec4 _15105;
        if (S2_COLOR_OP == 2)
        {
            _15105 = _15071;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15105 = _15088;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15105 = _15071 * _15088;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15105 = (_15071 * _15088) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15105 = _15071 + _15088;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15105 = mix(_15088, _15071, vec4(_5494.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15105 = mix(_15088, _15071, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15105 = mix(_15088, _15071, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _15105 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15157 = S2_ALPHA_ARG1 & 15;
        vec4 _15154;
        if (_15157 == 0)
        {
            _15154 = _5487;
        }
        else
        {
            if (_15157 == 2)
            {
                _15154 = _5494;
            }
            else
            {
                if (_15157 == 3)
                {
                    _15154 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15154 = _14680;
                }
            }
        }
        int _15174 = S2_ALPHA_ARG2 & 15;
        vec4 _15171;
        if (_15174 == 0)
        {
            _15171 = _5487;
        }
        else
        {
            if (_15174 == 2)
            {
                _15171 = _5494;
            }
            else
            {
                if (_15174 == 3)
                {
                    _15171 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15171 = _14680;
                }
            }
        }
        vec4 _15188;
        if (S2_ALPHA_OP == 2)
        {
            _15188 = _15154;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15188 = _15171;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15188 = _15154 * _15171;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15188 = (_15154 * _15171) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15188 = _15154 + _15171;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15188 = mix(_15171, _15154, vec4(_5494.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15188 = mix(_15171, _15154, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15188 = mix(_15171, _15154, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _15188 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14680 = vec4(_15105.xyz, _15188.w);
    }
    if (STAGES > 3)
    {
        int _15251 = S3_COLOR_ARG1 & 15;
        vec4 _15248;
        if (_15251 == 0)
        {
            _15248 = _5487;
        }
        else
        {
            if (_15251 == 2)
            {
                _15248 = _5495;
            }
            else
            {
                if (_15251 == 3)
                {
                    _15248 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15248 = _14680;
                }
            }
        }
        int _15268 = S3_COLOR_ARG2 & 15;
        vec4 _15265;
        if (_15268 == 0)
        {
            _15265 = _5487;
        }
        else
        {
            if (_15268 == 2)
            {
                _15265 = _5495;
            }
            else
            {
                if (_15268 == 3)
                {
                    _15265 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15265 = _14680;
                }
            }
        }
        vec4 _15282;
        if (S3_COLOR_OP == 2)
        {
            _15282 = _15248;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15282 = _15265;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15282 = _15248 * _15265;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15282 = (_15248 * _15265) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15282 = _15248 + _15265;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15282 = mix(_15265, _15248, vec4(_5495.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15282 = mix(_15265, _15248, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15282 = mix(_15265, _15248, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _15282 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15334 = S3_ALPHA_ARG1 & 15;
        vec4 _15331;
        if (_15334 == 0)
        {
            _15331 = _5487;
        }
        else
        {
            if (_15334 == 2)
            {
                _15331 = _5495;
            }
            else
            {
                if (_15334 == 3)
                {
                    _15331 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15331 = _14680;
                }
            }
        }
        int _15351 = S3_ALPHA_ARG2 & 15;
        vec4 _15348;
        if (_15351 == 0)
        {
            _15348 = _5487;
        }
        else
        {
            if (_15351 == 2)
            {
                _15348 = _5495;
            }
            else
            {
                if (_15351 == 3)
                {
                    _15348 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15348 = _14680;
                }
            }
        }
        vec4 _15365;
        if (S3_ALPHA_OP == 2)
        {
            _15365 = _15331;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15365 = _15348;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15365 = _15331 * _15348;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15365 = (_15331 * _15348) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15365 = _15331 + _15348;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15365 = mix(_15348, _15331, vec4(_5495.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15365 = mix(_15348, _15331, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15365 = mix(_15348, _15331, vec4(_14680.w));
                                    }
                                    else
                                    {
                                        _15365 = _14680;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14680 = vec4(_15282.xyz, _15365.w);
    }
    vec4 _20278 = _14680;
    vec4 _20279 = _14680;
    vec4 _20280 = _14680;
    vec3 _20281 = _5496;
    if (lit)
    {
        vec4 _5685 = vec4(0.0, 0.0, 0.0, _5439);
        vec4 _15414;
        if (STAGES > 0)
        {
            int _15454 = S0_COLOR_ARG1 & 15;
            vec4 _15451;
            if (_15454 == 0)
            {
                _15451 = _5685;
            }
            else
            {
                if (_15454 == 2)
                {
                    _15451 = _5996;
                }
                else
                {
                    if (_15454 == 3)
                    {
                        _15451 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15451 = _5685;
                    }
                }
            }
            int _15471 = S0_COLOR_ARG2 & 15;
            vec4 _15468;
            if (_15471 == 0)
            {
                _15468 = _5685;
            }
            else
            {
                if (_15471 == 2)
                {
                    _15468 = _5996;
                }
                else
                {
                    if (_15471 == 3)
                    {
                        _15468 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15468 = _5685;
                    }
                }
            }
            vec4 _15485;
            if (S0_COLOR_OP == 2)
            {
                _15485 = _15451;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15485 = _15468;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15485 = _15451 * _15468;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15485 = (_15451 * _15468) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15485 = _15451 + _15468;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15485 = mix(_15468, _15451, vec4(_5996.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15485 = mix(_15468, _15451, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15485 = mix(_15468, _15451, vec4(_5439));
                                        }
                                        else
                                        {
                                            _15485 = _5685;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15537 = S0_ALPHA_ARG1 & 15;
            vec4 _15534;
            if (_15537 == 0)
            {
                _15534 = _5685;
            }
            else
            {
                if (_15537 == 2)
                {
                    _15534 = _5996;
                }
                else
                {
                    if (_15537 == 3)
                    {
                        _15534 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15534 = _5685;
                    }
                }
            }
            int _15554 = S0_ALPHA_ARG2 & 15;
            vec4 _15551;
            if (_15554 == 0)
            {
                _15551 = _5685;
            }
            else
            {
                if (_15554 == 2)
                {
                    _15551 = _5996;
                }
                else
                {
                    if (_15554 == 3)
                    {
                        _15551 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15551 = _5685;
                    }
                }
            }
            vec4 _15568;
            if (S0_ALPHA_OP == 2)
            {
                _15568 = _15534;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15568 = _15551;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15568 = _15534 * _15551;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15568 = (_15534 * _15551) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15568 = _15534 + _15551;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15568 = mix(_15551, _15534, vec4(_5996.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15568 = mix(_15551, _15534, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15568 = mix(_15551, _15534, vec4(_5439));
                                        }
                                        else
                                        {
                                            _15568 = _5685;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15414 = vec4(_15485.xyz, _15568.w);
        }
        else
        {
            _15414 = _5685;
        }
        if (STAGES > 1)
        {
            int _15631 = S1_COLOR_ARG1 & 15;
            vec4 _15628;
            if (_15631 == 0)
            {
                _15628 = _5685;
            }
            else
            {
                if (_15631 == 2)
                {
                    _15628 = _5493;
                }
                else
                {
                    if (_15631 == 3)
                    {
                        _15628 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15628 = _15414;
                    }
                }
            }
            int _15648 = S1_COLOR_ARG2 & 15;
            vec4 _15645;
            if (_15648 == 0)
            {
                _15645 = _5685;
            }
            else
            {
                if (_15648 == 2)
                {
                    _15645 = _5493;
                }
                else
                {
                    if (_15648 == 3)
                    {
                        _15645 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15645 = _15414;
                    }
                }
            }
            vec4 _15662;
            if (S1_COLOR_OP == 2)
            {
                _15662 = _15628;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15662 = _15645;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15662 = _15628 * _15645;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15662 = (_15628 * _15645) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15662 = _15628 + _15645;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15662 = mix(_15645, _15628, vec4(_5493.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15662 = mix(_15645, _15628, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15662 = mix(_15645, _15628, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _15662 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15714 = S1_ALPHA_ARG1 & 15;
            vec4 _15711;
            if (_15714 == 0)
            {
                _15711 = _5685;
            }
            else
            {
                if (_15714 == 2)
                {
                    _15711 = _5493;
                }
                else
                {
                    if (_15714 == 3)
                    {
                        _15711 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15711 = _15414;
                    }
                }
            }
            int _15731 = S1_ALPHA_ARG2 & 15;
            vec4 _15728;
            if (_15731 == 0)
            {
                _15728 = _5685;
            }
            else
            {
                if (_15731 == 2)
                {
                    _15728 = _5493;
                }
                else
                {
                    if (_15731 == 3)
                    {
                        _15728 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15728 = _15414;
                    }
                }
            }
            vec4 _15745;
            if (S1_ALPHA_OP == 2)
            {
                _15745 = _15711;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15745 = _15728;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15745 = _15711 * _15728;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15745 = (_15711 * _15728) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15745 = _15711 + _15728;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15745 = mix(_15728, _15711, vec4(_5493.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15745 = mix(_15728, _15711, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15745 = mix(_15728, _15711, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _15745 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15414 = vec4(_15662.xyz, _15745.w);
        }
        if (STAGES > 2)
        {
            int _15808 = S2_COLOR_ARG1 & 15;
            vec4 _15805;
            if (_15808 == 0)
            {
                _15805 = _5685;
            }
            else
            {
                if (_15808 == 2)
                {
                    _15805 = _5494;
                }
                else
                {
                    if (_15808 == 3)
                    {
                        _15805 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15805 = _15414;
                    }
                }
            }
            int _15825 = S2_COLOR_ARG2 & 15;
            vec4 _15822;
            if (_15825 == 0)
            {
                _15822 = _5685;
            }
            else
            {
                if (_15825 == 2)
                {
                    _15822 = _5494;
                }
                else
                {
                    if (_15825 == 3)
                    {
                        _15822 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15822 = _15414;
                    }
                }
            }
            vec4 _15839;
            if (S2_COLOR_OP == 2)
            {
                _15839 = _15805;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15839 = _15822;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15839 = _15805 * _15822;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15839 = (_15805 * _15822) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15839 = _15805 + _15822;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15839 = mix(_15822, _15805, vec4(_5494.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15839 = mix(_15822, _15805, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15839 = mix(_15822, _15805, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _15839 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15891 = S2_ALPHA_ARG1 & 15;
            vec4 _15888;
            if (_15891 == 0)
            {
                _15888 = _5685;
            }
            else
            {
                if (_15891 == 2)
                {
                    _15888 = _5494;
                }
                else
                {
                    if (_15891 == 3)
                    {
                        _15888 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15888 = _15414;
                    }
                }
            }
            int _15908 = S2_ALPHA_ARG2 & 15;
            vec4 _15905;
            if (_15908 == 0)
            {
                _15905 = _5685;
            }
            else
            {
                if (_15908 == 2)
                {
                    _15905 = _5494;
                }
                else
                {
                    if (_15908 == 3)
                    {
                        _15905 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15905 = _15414;
                    }
                }
            }
            vec4 _15922;
            if (S2_ALPHA_OP == 2)
            {
                _15922 = _15888;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15922 = _15905;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15922 = _15888 * _15905;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15922 = (_15888 * _15905) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15922 = _15888 + _15905;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15922 = mix(_15905, _15888, vec4(_5494.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15922 = mix(_15905, _15888, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15922 = mix(_15905, _15888, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _15922 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15414 = vec4(_15839.xyz, _15922.w);
        }
        if (STAGES > 3)
        {
            int _15985 = S3_COLOR_ARG1 & 15;
            vec4 _15982;
            if (_15985 == 0)
            {
                _15982 = _5685;
            }
            else
            {
                if (_15985 == 2)
                {
                    _15982 = _5495;
                }
                else
                {
                    if (_15985 == 3)
                    {
                        _15982 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15982 = _15414;
                    }
                }
            }
            int _16002 = S3_COLOR_ARG2 & 15;
            vec4 _15999;
            if (_16002 == 0)
            {
                _15999 = _5685;
            }
            else
            {
                if (_16002 == 2)
                {
                    _15999 = _5495;
                }
                else
                {
                    if (_16002 == 3)
                    {
                        _15999 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15999 = _15414;
                    }
                }
            }
            vec4 _16016;
            if (S3_COLOR_OP == 2)
            {
                _16016 = _15982;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16016 = _15999;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16016 = _15982 * _15999;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16016 = (_15982 * _15999) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16016 = _15982 + _15999;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16016 = mix(_15999, _15982, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16016 = mix(_15999, _15982, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16016 = mix(_15999, _15982, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _16016 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16068 = S3_ALPHA_ARG1 & 15;
            vec4 _16065;
            if (_16068 == 0)
            {
                _16065 = _5685;
            }
            else
            {
                if (_16068 == 2)
                {
                    _16065 = _5495;
                }
                else
                {
                    if (_16068 == 3)
                    {
                        _16065 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16065 = _15414;
                    }
                }
            }
            int _16085 = S3_ALPHA_ARG2 & 15;
            vec4 _16082;
            if (_16085 == 0)
            {
                _16082 = _5685;
            }
            else
            {
                if (_16085 == 2)
                {
                    _16082 = _5495;
                }
                else
                {
                    if (_16085 == 3)
                    {
                        _16082 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16082 = _15414;
                    }
                }
            }
            vec4 _16099;
            if (S3_ALPHA_OP == 2)
            {
                _16099 = _16065;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16099 = _16082;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16099 = _16065 * _16082;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16099 = (_16065 * _16082) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16099 = _16065 + _16082;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16099 = mix(_16082, _16065, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16099 = mix(_16082, _16065, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16099 = mix(_16082, _16065, vec4(_15414.w));
                                        }
                                        else
                                        {
                                            _16099 = _15414;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15414 = vec4(_16016.xyz, _16099.w);
        }
        _20279 = _15414;
        vec4 _16149;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16149 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5439);
                break;
            }
            _16149 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5439);
            break;
        } while(false);
        vec4 _16193;
        if (STAGES > 0)
        {
            int _16233 = S0_COLOR_ARG1 & 15;
            vec4 _16230;
            if (_16233 == 0)
            {
                _16230 = _16149;
            }
            else
            {
                if (_16233 == 2)
                {
                    _16230 = _5996;
                }
                else
                {
                    if (_16233 == 3)
                    {
                        _16230 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16230 = _16149;
                    }
                }
            }
            int _16250 = S0_COLOR_ARG2 & 15;
            vec4 _16247;
            if (_16250 == 0)
            {
                _16247 = _16149;
            }
            else
            {
                if (_16250 == 2)
                {
                    _16247 = _5996;
                }
                else
                {
                    if (_16250 == 3)
                    {
                        _16247 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16247 = _16149;
                    }
                }
            }
            vec4 _16264;
            if (S0_COLOR_OP == 2)
            {
                _16264 = _16230;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16264 = _16247;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16264 = _16230 * _16247;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16264 = (_16230 * _16247) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16264 = _16230 + _16247;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16264 = mix(_16247, _16230, vec4(_5996.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16264 = mix(_16247, _16230, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16264 = mix(_16247, _16230, vec4(_16149.w));
                                        }
                                        else
                                        {
                                            _16264 = _16149;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16316 = S0_ALPHA_ARG1 & 15;
            vec4 _16313;
            if (_16316 == 0)
            {
                _16313 = _16149;
            }
            else
            {
                if (_16316 == 2)
                {
                    _16313 = _5996;
                }
                else
                {
                    if (_16316 == 3)
                    {
                        _16313 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16313 = _16149;
                    }
                }
            }
            int _16333 = S0_ALPHA_ARG2 & 15;
            vec4 _16330;
            if (_16333 == 0)
            {
                _16330 = _16149;
            }
            else
            {
                if (_16333 == 2)
                {
                    _16330 = _5996;
                }
                else
                {
                    if (_16333 == 3)
                    {
                        _16330 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16330 = _16149;
                    }
                }
            }
            vec4 _16347;
            if (S0_ALPHA_OP == 2)
            {
                _16347 = _16313;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16347 = _16330;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16347 = _16313 * _16330;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16347 = (_16313 * _16330) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16347 = _16313 + _16330;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16347 = mix(_16330, _16313, vec4(_5996.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16347 = mix(_16330, _16313, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16347 = mix(_16330, _16313, vec4(_16149.w));
                                        }
                                        else
                                        {
                                            _16347 = _16149;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16193 = vec4(_16264.xyz, _16347.w);
        }
        else
        {
            _16193 = _16149;
        }
        if (STAGES > 1)
        {
            int _16410 = S1_COLOR_ARG1 & 15;
            vec4 _16407;
            if (_16410 == 0)
            {
                _16407 = _16149;
            }
            else
            {
                if (_16410 == 2)
                {
                    _16407 = _5493;
                }
                else
                {
                    if (_16410 == 3)
                    {
                        _16407 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16407 = _16193;
                    }
                }
            }
            int _16427 = S1_COLOR_ARG2 & 15;
            vec4 _16424;
            if (_16427 == 0)
            {
                _16424 = _16149;
            }
            else
            {
                if (_16427 == 2)
                {
                    _16424 = _5493;
                }
                else
                {
                    if (_16427 == 3)
                    {
                        _16424 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16424 = _16193;
                    }
                }
            }
            vec4 _16441;
            if (S1_COLOR_OP == 2)
            {
                _16441 = _16407;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16441 = _16424;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16441 = _16407 * _16424;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16441 = (_16407 * _16424) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16441 = _16407 + _16424;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16441 = mix(_16424, _16407, vec4(_5493.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16441 = mix(_16424, _16407, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16441 = mix(_16424, _16407, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16441 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16493 = S1_ALPHA_ARG1 & 15;
            vec4 _16490;
            if (_16493 == 0)
            {
                _16490 = _16149;
            }
            else
            {
                if (_16493 == 2)
                {
                    _16490 = _5493;
                }
                else
                {
                    if (_16493 == 3)
                    {
                        _16490 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16490 = _16193;
                    }
                }
            }
            int _16510 = S1_ALPHA_ARG2 & 15;
            vec4 _16507;
            if (_16510 == 0)
            {
                _16507 = _16149;
            }
            else
            {
                if (_16510 == 2)
                {
                    _16507 = _5493;
                }
                else
                {
                    if (_16510 == 3)
                    {
                        _16507 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16507 = _16193;
                    }
                }
            }
            vec4 _16524;
            if (S1_ALPHA_OP == 2)
            {
                _16524 = _16490;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16524 = _16507;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16524 = _16490 * _16507;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16524 = (_16490 * _16507) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16524 = _16490 + _16507;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16524 = mix(_16507, _16490, vec4(_5493.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16524 = mix(_16507, _16490, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16524 = mix(_16507, _16490, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16524 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16193 = vec4(_16441.xyz, _16524.w);
        }
        if (STAGES > 2)
        {
            int _16587 = S2_COLOR_ARG1 & 15;
            vec4 _16584;
            if (_16587 == 0)
            {
                _16584 = _16149;
            }
            else
            {
                if (_16587 == 2)
                {
                    _16584 = _5494;
                }
                else
                {
                    if (_16587 == 3)
                    {
                        _16584 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16584 = _16193;
                    }
                }
            }
            int _16604 = S2_COLOR_ARG2 & 15;
            vec4 _16601;
            if (_16604 == 0)
            {
                _16601 = _16149;
            }
            else
            {
                if (_16604 == 2)
                {
                    _16601 = _5494;
                }
                else
                {
                    if (_16604 == 3)
                    {
                        _16601 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16601 = _16193;
                    }
                }
            }
            vec4 _16618;
            if (S2_COLOR_OP == 2)
            {
                _16618 = _16584;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16618 = _16601;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16618 = _16584 * _16601;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16618 = (_16584 * _16601) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16618 = _16584 + _16601;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16618 = mix(_16601, _16584, vec4(_5494.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16618 = mix(_16601, _16584, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16618 = mix(_16601, _16584, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16618 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16670 = S2_ALPHA_ARG1 & 15;
            vec4 _16667;
            if (_16670 == 0)
            {
                _16667 = _16149;
            }
            else
            {
                if (_16670 == 2)
                {
                    _16667 = _5494;
                }
                else
                {
                    if (_16670 == 3)
                    {
                        _16667 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16667 = _16193;
                    }
                }
            }
            int _16687 = S2_ALPHA_ARG2 & 15;
            vec4 _16684;
            if (_16687 == 0)
            {
                _16684 = _16149;
            }
            else
            {
                if (_16687 == 2)
                {
                    _16684 = _5494;
                }
                else
                {
                    if (_16687 == 3)
                    {
                        _16684 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16684 = _16193;
                    }
                }
            }
            vec4 _16701;
            if (S2_ALPHA_OP == 2)
            {
                _16701 = _16667;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16701 = _16684;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16701 = _16667 * _16684;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16701 = (_16667 * _16684) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16701 = _16667 + _16684;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16701 = mix(_16684, _16667, vec4(_5494.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16701 = mix(_16684, _16667, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16701 = mix(_16684, _16667, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16701 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16193 = vec4(_16618.xyz, _16701.w);
        }
        if (STAGES > 3)
        {
            int _16764 = S3_COLOR_ARG1 & 15;
            vec4 _16761;
            if (_16764 == 0)
            {
                _16761 = _16149;
            }
            else
            {
                if (_16764 == 2)
                {
                    _16761 = _5495;
                }
                else
                {
                    if (_16764 == 3)
                    {
                        _16761 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16761 = _16193;
                    }
                }
            }
            int _16781 = S3_COLOR_ARG2 & 15;
            vec4 _16778;
            if (_16781 == 0)
            {
                _16778 = _16149;
            }
            else
            {
                if (_16781 == 2)
                {
                    _16778 = _5495;
                }
                else
                {
                    if (_16781 == 3)
                    {
                        _16778 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16778 = _16193;
                    }
                }
            }
            vec4 _16795;
            if (S3_COLOR_OP == 2)
            {
                _16795 = _16761;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16795 = _16778;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16795 = _16761 * _16778;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16795 = (_16761 * _16778) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16795 = _16761 + _16778;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16795 = mix(_16778, _16761, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16795 = mix(_16778, _16761, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16795 = mix(_16778, _16761, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16795 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16847 = S3_ALPHA_ARG1 & 15;
            vec4 _16844;
            if (_16847 == 0)
            {
                _16844 = _16149;
            }
            else
            {
                if (_16847 == 2)
                {
                    _16844 = _5495;
                }
                else
                {
                    if (_16847 == 3)
                    {
                        _16844 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16844 = _16193;
                    }
                }
            }
            int _16864 = S3_ALPHA_ARG2 & 15;
            vec4 _16861;
            if (_16864 == 0)
            {
                _16861 = _16149;
            }
            else
            {
                if (_16864 == 2)
                {
                    _16861 = _5495;
                }
                else
                {
                    if (_16864 == 3)
                    {
                        _16861 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16861 = _16193;
                    }
                }
            }
            vec4 _16878;
            if (S3_ALPHA_OP == 2)
            {
                _16878 = _16844;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16878 = _16861;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16878 = _16844 * _16861;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16878 = (_16844 * _16861) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16878 = _16844 + _16861;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16878 = mix(_16861, _16844, vec4(_5495.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16878 = mix(_16861, _16844, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16878 = mix(_16861, _16844, vec4(_16193.w));
                                        }
                                        else
                                        {
                                            _16878 = _16193;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16193 = vec4(_16795.xyz, _16878.w);
        }
        _20280 = _16193;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20278.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20287 = _20278;
    vec4 _20288 = _20279;
    vec4 _20289 = _20280;
    vec3 _20290 = _20281;
    vec4 _16928;
    do
    {
        float _17088;
        if (vView.w != 0.0)
        {
            _17088 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17088 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17113 = clamp(_20287.xyz, vec3(0.0), vec3(1.0));
            vec3 _16951 = _17113 * clamp(_20287.w, 0.0, 1.0);
            vec3 _17119 = abs(_16951);
            vec3 _17121 = _17119 * vec3(0.077399380505084991455078125);
            vec3 _17126 = pow((_17119 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17114;
            if (_17119.x <= 0.040449999272823333740234375)
            {
                _17114 = _17121.x;
            }
            else
            {
                _17114 = _17126.x;
            }
            float _17115;
            if (_17119.y <= 0.040449999272823333740234375)
            {
                _17115 = _17121.y;
            }
            else
            {
                _17115 = _17126.y;
            }
            float _17116;
            if (_17119.z <= 0.040449999272823333740234375)
            {
                _17116 = _17121.z;
            }
            else
            {
                _17116 = _17126.z;
            }
            vec3 _17161 = abs(_17113);
            vec3 _17163 = _17161 * vec3(0.077399380505084991455078125);
            vec3 _17168 = pow((_17161 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17156;
            if (_17161.x <= 0.040449999272823333740234375)
            {
                _17156 = _17163.x;
            }
            else
            {
                _17156 = _17168.x;
            }
            float _17157;
            if (_17161.y <= 0.040449999272823333740234375)
            {
                _17157 = _17163.y;
            }
            else
            {
                _17157 = _17168.y;
            }
            float _17158;
            if (_17161.z <= 0.040449999272823333740234375)
            {
                _17158 = _17163.z;
            }
            else
            {
                _17158 = _17168.z;
            }
            _16928 = vec4(min((vec3(ivec3(sign(_16951))) * vec3(_17114, _17115, _17116)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17113))) * vec3(_17156, _17157, _17158)) * _17088, 1.0);
            break;
        }
        vec3 _17200 = clamp(_20287.xyz, vec3(0.0), vec3(1.0));
        vec3 _17206 = abs(_17200);
        vec3 _17208 = _17206 * vec3(0.077399380505084991455078125);
        vec3 _17213 = pow((_17206 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17201;
        if (_17206.x <= 0.040449999272823333740234375)
        {
            _17201 = _17208.x;
        }
        else
        {
            _17201 = _17213.x;
        }
        float _17202;
        if (_17206.y <= 0.040449999272823333740234375)
        {
            _17202 = _17208.y;
        }
        else
        {
            _17202 = _17213.y;
        }
        float _17203;
        if (_17206.z <= 0.040449999272823333740234375)
        {
            _17203 = _17208.z;
        }
        else
        {
            _17203 = _17213.z;
        }
        vec3 _17242 = vec3(ivec3(sign(_17200))) * vec3(_17201, _17202, _17203);
        vec3 _16929;
        vec3 _16930;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17245 = clamp(_20288.xyz, vec3(0.0), vec3(1.0));
            vec3 _17251 = abs(_17245);
            vec3 _17253 = _17251 * vec3(0.077399380505084991455078125);
            vec3 _17258 = pow((_17251 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17246;
            if (_17251.x <= 0.040449999272823333740234375)
            {
                _17246 = _17253.x;
            }
            else
            {
                _17246 = _17258.x;
            }
            float _17247;
            if (_17251.y <= 0.040449999272823333740234375)
            {
                _17247 = _17253.y;
            }
            else
            {
                _17247 = _17258.y;
            }
            float _17248;
            if (_17251.z <= 0.040449999272823333740234375)
            {
                _17248 = _17253.z;
            }
            else
            {
                _17248 = _17258.z;
            }
            vec3 _17287 = vec3(ivec3(sign(_17245))) * vec3(_17246, _17247, _17248);
            vec3 _16980 = normalize(-vView.xyz);
            float _16984 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16931 = vec3(0.0);
            vec3 _16932 = vec3(0.0);
            float _16933 = 1.0;
            int _16934 = 0;
            vec3 _17290 = clamp(_20289.xyz, vec3(0.0), vec3(1.0));
            vec3 _17296 = abs(_17290);
            vec3 _17298 = _17296 * vec3(0.077399380505084991455078125);
            vec3 _17303 = pow((_17296 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17291;
            if (_17296.x <= 0.040449999272823333740234375)
            {
                _17291 = _17298.x;
            }
            else
            {
                _17291 = _17303.x;
            }
            float _17292;
            if (_17296.y <= 0.040449999272823333740234375)
            {
                _17292 = _17298.y;
            }
            else
            {
                _17292 = _17303.y;
            }
            float _17293;
            if (_17296.z <= 0.040449999272823333740234375)
            {
                _17293 = _17298.z;
            }
            else
            {
                _17293 = _17303.z;
            }
            vec3 _17332 = vec3(ivec3(sign(_17290))) * vec3(_17291, _17292, _17293);
            float _16935;
            float _17347;
            bool _17351;
            float _17352;
            float _17502;
            bool _17503;
            float _17532;
            bool _17545;
            bool _17547;
            float _17548;
            float _17640;
            bool _17659;
            int _17660;
            float _17661;
            float _17746;
            bool _17747;
            float _17791;
            bool _17792;
            float _17821;
            bool _17862;
            int _17863;
            float _17864;
            float _17949;
            bool _17950;
            float _17994;
            bool _17995;
            float _18024;
            float _18066;
            float _18083;
            bool _18084;
            float _18184;
            float _18206;
            float _18228;
            float _18250;
            float _18272;
            vec4 _18293;
            vec4 _18294;
            vec4 _18295;
            vec4 _18296;
            float _18495;
            float _18569;
            float _18591;
            float _18613;
            float _18630;
            bool _18631;
            float _18731;
            float _18753;
            float _18775;
            float _18797;
            float _18819;
            vec4 _18840;
            vec4 _18841;
            vec4 _18842;
            vec4 _18843;
            float _19042;
            float _19116;
            float _19138;
            float _19160;
            float _19161;
            vec3 _19162;
            vec2 _19423;
            float _19424;
            int _19425;
            float _19426;
            float _19427;
            vec2 _19450;
            float _19451;
            int _19452;
            float _19453;
            float _19454;
            vec4 _20300;
            float _20301;
            float _20302;
            vec4 _20321;
            float _20322;
            float _20323;
            for (;;)
            {
                if (!(_16934 < 10))
                {
                    break;
                }
                if (_16934 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16934].shadow.x > 0.5)
                {
                    do
                    {
                        int _17360 = int(SceneLights_1.gObjectLights.data[_16934].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16934].shadow.y <= 0.0)
                        {
                            _17347 = 1.0;
                            break;
                        }
                        float _17350 = 0.0;
                        if (_17360 == 16)
                        {
                            _17544 = false;
                            do
                            {
                                int _17556 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17350 = 0.0;
                                int _17546 = 0;
                                for (;;)
                                {
                                    bool _17564_ladder_break = false;
                                    do
                                    {
                                        if (!(_17546 < 4))
                                        {
                                            _17564_ladder_break = true;
                                            break;
                                        }
                                        if (_17546 >= _17556)
                                        {
                                            _17564_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17640 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17546].xyz);
                                        }
                                        else
                                        {
                                            _17640 = vView.z;
                                        }
                                        if (_17640 > DeferredShadows_1.gCascadeSplit[_17546])
                                        {
                                            _17547 = true;
                                        }
                                        else
                                        {
                                            int _17668 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17747 = true;
                                                }
                                                else
                                                {
                                                    _17747 = DeferredShadows_1.gCascadeTexel[_17546] <= 0.0;
                                                }
                                                if (_17747)
                                                {
                                                    _17746 = 1.0;
                                                    break;
                                                }
                                                _17746 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17546]);
                                                break;
                                            } while(false);
                                            if (_17668 >= 3)
                                            {
                                                _17659 = _17668 <= 5;
                                            }
                                            else
                                            {
                                                _17659 = false;
                                            }
                                            if (_17659)
                                            {
                                                _17660 = clamp(int(floor((((float(3 + (2 * (_17668 - 3))) * _17746) - 1.0) * 0.5) + 0.5)), 1, _17668 + (-2)) + 2;
                                                _17661 = 1.0;
                                            }
                                            else
                                            {
                                                _17660 = _17668;
                                                _17661 = _17746;
                                            }
                                            do
                                            {
                                                if (_17660 == 1)
                                                {
                                                    _17791 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17660 == 2)
                                                {
                                                    _17792 = true;
                                                }
                                                else
                                                {
                                                    _17792 = _17660 == 6;
                                                }
                                                if (_17792)
                                                {
                                                    _17791 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17660 >= 3)
                                                {
                                                    _17792 = _17660 <= 5;
                                                }
                                                else
                                                {
                                                    _17792 = false;
                                                }
                                                if (_17792)
                                                {
                                                    _17791 = float(_17660 - 3) + 1.5;
                                                    break;
                                                }
                                                _17791 = 0.0;
                                                break;
                                            } while(false);
                                            float _17684 = _17661;
                                            float _17685 = _17791 * _17684;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17821 = max(1.0, _17685);
                                            }
                                            else
                                            {
                                                _17821 = 1.0;
                                            }
                                            vec3 _17693 = vView.xyz + (_5403 * ((SceneLights_1.gObjectLights.data[_16934].shadow.z * _17821) * DeferredShadows_1.gCascadeTexel[_17546]));
                                            int _17835 = _17546 * 4;
                                            vec3 _17861 = (((DeferredShadows_1.gCascadeMatrix.data[_17835].xyz * _17693.x) + (DeferredShadows_1.gCascadeMatrix.data[_17835 + 1].xyz * _17693.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17835 + 2].xyz * _17693.z)) + DeferredShadows_1.gCascadeMatrix.data[_17835 + 3].xyz;
                                            float _17699 = (_17685 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17700 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17702 = 1.0 - _17700;
                                            float _17705 = _17861.z;
                                            _20300 = vec4(_17700, _17700, _17702, _17702);
                                            _20301 = float(_17546);
                                            _20302 = _17705;
                                            _19423 = _17861.xy;
                                            _19424 = DeferredShadows_1.gCascadeParams.z * _17661;
                                            _19425 = _17660;
                                            _19426 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17705 >= 1.0)
                                            {
                                                _17661 = 1.0;
                                            }
                                            else
                                            {
                                                _17661 = -1.0;
                                            }
                                            _19427 = _17661;
                                            float _17723 = _17861.x;
                                            if (_17723 < _17699)
                                            {
                                                _17659 = true;
                                            }
                                            else
                                            {
                                                _17659 = _17861.y < _17699;
                                            }
                                            if (_17659)
                                            {
                                                _17659 = true;
                                            }
                                            else
                                            {
                                                _17659 = _17723 > (1.0 - _17699);
                                            }
                                            if (_17659)
                                            {
                                                _17659 = true;
                                            }
                                            else
                                            {
                                                _17659 = _17861.y > (1.0 - _17699);
                                            }
                                            _17547 = !(!_17659);
                                        }
                                        if (_17547)
                                        {
                                            break;
                                        }
                                        _20321 = _20300;
                                        _20322 = _20301;
                                        _20323 = _20302;
                                        _19450 = _19423;
                                        _19451 = _19424;
                                        _19452 = _19425;
                                        _19453 = _19426;
                                        _19454 = _19427;
                                        if (_17546 > 0)
                                        {
                                            _17548 = DeferredShadows_1.gCascadeSplit[_17546 - 1];
                                        }
                                        else
                                        {
                                            _17548 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17605 = (DeferredShadows_1.gCascadeSplit[_17546] - _17548) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17605 > 0.0)
                                        {
                                            _17548 = clamp((_17640 - (DeferredShadows_1.gCascadeSplit[_17546] - _17605)) / _17605, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17548 = 0.0;
                                        }
                                        _17350 = _17548;
                                        if (_17548 > 0.0)
                                        {
                                            if ((_17546 + 1) >= _17556)
                                            {
                                                _19454 = 1.0;
                                            }
                                            else
                                            {
                                                int _17622 = _17546 + 1;
                                                int _17871 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17950 = true;
                                                    }
                                                    else
                                                    {
                                                        _17950 = DeferredShadows_1.gCascadeTexel[_17622] <= 0.0;
                                                    }
                                                    if (_17950)
                                                    {
                                                        _17949 = 1.0;
                                                        break;
                                                    }
                                                    _17949 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17622]);
                                                    break;
                                                } while(false);
                                                if (_17871 >= 3)
                                                {
                                                    _17862 = _17871 <= 5;
                                                }
                                                else
                                                {
                                                    _17862 = false;
                                                }
                                                if (_17862)
                                                {
                                                    _17863 = clamp(int(floor((((float(3 + (2 * (_17871 - 3))) * _17949) - 1.0) * 0.5) + 0.5)), 1, _17871 + (-2)) + 2;
                                                    _17864 = 1.0;
                                                }
                                                else
                                                {
                                                    _17863 = _17871;
                                                    _17864 = _17949;
                                                }
                                                do
                                                {
                                                    if (_17863 == 1)
                                                    {
                                                        _17994 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17863 == 2)
                                                    {
                                                        _17995 = true;
                                                    }
                                                    else
                                                    {
                                                        _17995 = _17863 == 6;
                                                    }
                                                    if (_17995)
                                                    {
                                                        _17994 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17863 >= 3)
                                                    {
                                                        _17995 = _17863 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17995 = false;
                                                    }
                                                    if (_17995)
                                                    {
                                                        _17994 = float(_17863 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17994 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17887 = _17864;
                                                float _17888 = _17994 * _17887;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18024 = max(1.0, _17888);
                                                }
                                                else
                                                {
                                                    _18024 = 1.0;
                                                }
                                                vec3 _17896 = vView.xyz + (_5403 * ((SceneLights_1.gObjectLights.data[_16934].shadow.z * _18024) * DeferredShadows_1.gCascadeTexel[_17622]));
                                                int _18038 = _17622 * 4;
                                                vec3 _18064 = (((DeferredShadows_1.gCascadeMatrix.data[_18038].xyz * _17896.x) + (DeferredShadows_1.gCascadeMatrix.data[_18038 + 1].xyz * _17896.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18038 + 2].xyz * _17896.z)) + DeferredShadows_1.gCascadeMatrix.data[_18038 + 3].xyz;
                                                float _17902 = (_17888 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17903 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17905 = 1.0 - _17903;
                                                float _17908 = _18064.z;
                                                _20321 = vec4(_17903, _17903, _17905, _17905);
                                                _20322 = float(_17622);
                                                _20323 = _17908;
                                                _19450 = _18064.xy;
                                                _19451 = DeferredShadows_1.gCascadeParams.z * _17864;
                                                _19452 = _17863;
                                                _19453 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17908 >= 1.0)
                                                {
                                                    _17864 = 1.0;
                                                }
                                                else
                                                {
                                                    _17864 = -1.0;
                                                }
                                                _19454 = _17864;
                                                float _17926 = _18064.x;
                                                if (_17926 < _17902)
                                                {
                                                    _17862 = true;
                                                }
                                                else
                                                {
                                                    _17862 = _18064.y < _17902;
                                                }
                                                if (_17862)
                                                {
                                                    _17862 = true;
                                                }
                                                else
                                                {
                                                    _17862 = _17926 > (1.0 - _17902);
                                                }
                                                if (_17862)
                                                {
                                                    _17862 = true;
                                                }
                                                else
                                                {
                                                    _17862 = _18064.y > (1.0 - _17902);
                                                }
                                                if (!(!_17862))
                                                {
                                                    _17350 = 0.0;
                                                }
                                            }
                                        }
                                        _17544 = true;
                                        _17545 = true;
                                        _17564_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17564_ladder_break)
                                    {
                                        break;
                                    }
                                    _17546++;
                                    continue;
                                }
                                if (_17544)
                                {
                                    break;
                                }
                                _17544 = true;
                                _17545 = false;
                                break;
                            } while(false);
                            if (!_17545)
                            {
                                _17347 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17360 < 0)
                            {
                                _17351 = true;
                            }
                            else
                            {
                                _17351 = _17360 >= 16;
                            }
                            if (_17351)
                            {
                                _17347 = 1.0;
                                break;
                            }
                            int _17379 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17379 == 1)
                                {
                                    _17502 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17379 == 2)
                                {
                                    _17503 = true;
                                }
                                else
                                {
                                    _17503 = _17379 == 6;
                                }
                                if (_17503)
                                {
                                    _17502 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17379 >= 3)
                                {
                                    _17503 = _17379 <= 5;
                                }
                                else
                                {
                                    _17503 = false;
                                }
                                if (_17503)
                                {
                                    _17502 = float(_17379 - 3) + 1.5;
                                    break;
                                }
                                _17502 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17532 = max(1.0, _17502);
                            }
                            else
                            {
                                _17532 = 1.0;
                            }
                            vec3 _17392 = vView.xyz + (_5403 * ((SceneLights_1.gObjectLights.data[_16934].shadow.z * _17532) * length(SceneLights_1.gObjectLights.data[_16934].position.xyz - vView.xyz)));
                            int _17393 = _17360 * 4;
                            vec4 _17415 = (((DeferredShadows_1.gShadowMatrix.data[_17393] * _17392.x) + (DeferredShadows_1.gShadowMatrix.data[_17393 + 1] * _17392.y)) + (DeferredShadows_1.gShadowMatrix.data[_17393 + 2] * _17392.z)) + DeferredShadows_1.gShadowMatrix.data[_17393 + 3];
                            float _17416 = _17415.w;
                            if (_17416 <= 0.0)
                            {
                                _17347 = 1.0;
                                break;
                            }
                            vec3 _17422 = _17415.xyz / vec3(_17416);
                            float _17427 = _17422.z;
                            if (_17427 >= 1.0)
                            {
                                _17351 = true;
                            }
                            else
                            {
                                _17351 = _17422.x < DeferredShadows_1.gShadowRect.data[_17360].x;
                            }
                            if (_17351)
                            {
                                _17351 = true;
                            }
                            else
                            {
                                _17351 = _17422.y < DeferredShadows_1.gShadowRect.data[_17360].y;
                            }
                            if (_17351)
                            {
                                _17351 = true;
                            }
                            else
                            {
                                _17351 = _17422.x > DeferredShadows_1.gShadowRect.data[_17360].z;
                            }
                            if (_17351)
                            {
                                _17351 = true;
                            }
                            else
                            {
                                _17351 = _17422.y > DeferredShadows_1.gShadowRect.data[_17360].w;
                            }
                            if (_17351)
                            {
                                _17347 = 1.0;
                                break;
                            }
                            float _17461 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17469 = vec4(DeferredShadows_1.gShadowRect.data[_17360].xy + vec2(_17461), DeferredShadows_1.gShadowRect.data[_17360].zw - vec2(_17461));
                            _20300 = _17469;
                            _20301 = -1.0;
                            _20302 = _17427;
                            vec2 _17472 = _17422.xy;
                            _19423 = _17472;
                            _19424 = DeferredShadows_1.gShadowParams.x;
                            _19425 = _17379;
                            _19426 = DeferredShadows_1.gShadowParams.z;
                            _19427 = -1.0;
                            _20321 = _17469;
                            _20322 = -1.0;
                            _20323 = _17427;
                            _19450 = _17472;
                            _19451 = DeferredShadows_1.gShadowParams.x;
                            _19452 = _17379;
                            _19453 = DeferredShadows_1.gShadowParams.z;
                            _19454 = -1.0;
                        }
                        do
                        {
                            if (_19427 >= 0.0)
                            {
                                _18066 = _19427;
                                break;
                            }
                            do
                            {
                                if (_19425 == 1)
                                {
                                    float _18093 = _19426 * _19424;
                                    float _18094 = _18093 * 0.5;
                                    float _18095 = _18093 * (-0.5);
                                    do
                                    {
                                        vec2 _18191 = clamp(_19423 + vec2(_18095), _20300.xy, _20300.zw);
                                        if (_20301 < 0.0)
                                        {
                                            _18184 = texture(tex8, vec3(_18191, _20302));
                                            break;
                                        }
                                        _18184 = texture(tex9, vec4(vec3(_18191, _20301), _20302));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18213 = clamp(_19423 + vec2(_18094, _18095), _20300.xy, _20300.zw);
                                        if (_20301 < 0.0)
                                        {
                                            _18206 = texture(tex8, vec3(_18213, _20302));
                                            break;
                                        }
                                        _18206 = texture(tex9, vec4(vec3(_18213, _20301), _20302));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18235 = clamp(_19423 + vec2(_18095, _18094), _20300.xy, _20300.zw);
                                        if (_20301 < 0.0)
                                        {
                                            _18228 = texture(tex8, vec3(_18235, _20302));
                                            break;
                                        }
                                        _18228 = texture(tex9, vec4(vec3(_18235, _20301), _20302));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18257 = clamp(_19423 + vec2(_18094), _20300.xy, _20300.zw);
                                        if (_20301 < 0.0)
                                        {
                                            _18250 = texture(tex8, vec3(_18257, _20302));
                                            break;
                                        }
                                        _18250 = texture(tex9, vec4(vec3(_18257, _20301), _20302));
                                        break;
                                    } while(false);
                                    _18083 = (((_18184 + _18206) + _18228) + _18250) * 0.25;
                                    break;
                                }
                                if (_19425 == 2)
                                {
                                    int _18085 = -1;
                                    float _18086 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18085 <= 1))
                                        {
                                            break;
                                        }
                                        int _18087 = -1;
                                        for (;;)
                                        {
                                            if (!(_18087 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18279 = clamp(_19423 + (vec2(float(_18087), float(_18085)) * (_19426 * _19424)), _20300.xy, _20300.zw);
                                                if (_20301 < 0.0)
                                                {
                                                    _18272 = texture(tex8, vec3(_18279, _20302));
                                                    break;
                                                }
                                                _18272 = texture(tex9, vec4(vec3(_18279, _20301), _20302));
                                                break;
                                            } while(false);
                                            _18087++;
                                            _18086 += _18272;
                                            continue;
                                        }
                                        _18085++;
                                        continue;
                                    }
                                    _18083 = _18086 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19425 >= 3)
                                {
                                    _18084 = _19425 <= 5;
                                }
                                else
                                {
                                    _18084 = false;
                                }
                                if (_18084)
                                {
                                    int _18166 = 3 + (2 * (_19425 - 3));
                                    vec2 _18305 = (_19423 / vec2(_19424)) + vec2(0.5);
                                    vec2 _18306 = floor(_18305);
                                    vec2 _18307 = _18305 - _18306;
                                    vec2 _18310 = (_18306 - vec2(0.5)) * _19424;
                                    float _18311 = _18307.x;
                                    if (_18166 == 3)
                                    {
                                        float _18426 = 2.0 * _18311;
                                        float _18427 = 3.0 - _18426;
                                        float _18428 = 1.0 + _18426;
                                        _18293 = vec4(_18427, _18428, 0.0, 0.0);
                                        _18294 = vec4(((2.0 - _18311) / _18427) - 1.0, (_18311 / _18428) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18166 == 5)
                                        {
                                            float _18411 = 3.0 * _18311;
                                            float _18412 = 4.0 - _18411;
                                            float _18413 = 1.0 + _18411;
                                            _18293 = vec4(_18412, 7.0, _18413, 0.0);
                                            _18294 = vec4(((3.0 - (2.0 * _18311)) / _18412) - 2.0, (3.0 + _18311) * 0.14285714924335479736328125, (_18311 / _18413) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18385 = 5.0 * _18311;
                                            float _18386 = _18385 - 6.0;
                                            float _18387 = 11.0 * _18311;
                                            float _18388 = _18387 - 28.0;
                                            float _18390 = (-17.0) - _18387;
                                            float _18392 = (-1.0) - _18385;
                                            _18293 = vec4(_18386, _18388, _18390, _18392);
                                            float _18394 = 4.0 * _18311;
                                            _18294 = vec4(((_18394 - 5.0) / _18386) - 3.0, ((_18394 - 16.0) / _18388) - 1.0, (((-5.0) - (7.0 * _18311)) / _18390) + 1.0, ((-_18311) / _18392) + 3.0);
                                        }
                                    }
                                    float _18313 = _18307.y;
                                    if (_18166 == 3)
                                    {
                                        float _18483 = 2.0 * _18313;
                                        float _18484 = 3.0 - _18483;
                                        float _18485 = 1.0 + _18483;
                                        _18295 = vec4(_18484, _18485, 0.0, 0.0);
                                        _18296 = vec4(((2.0 - _18313) / _18484) - 1.0, (_18313 / _18485) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18166 == 5)
                                        {
                                            float _18468 = 3.0 * _18313;
                                            float _18469 = 4.0 - _18468;
                                            float _18470 = 1.0 + _18468;
                                            _18295 = vec4(_18469, 7.0, _18470, 0.0);
                                            _18296 = vec4(((3.0 - (2.0 * _18313)) / _18469) - 2.0, (3.0 + _18313) * 0.14285714924335479736328125, (_18313 / _18470) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18442 = 5.0 * _18313;
                                            float _18443 = _18442 - 6.0;
                                            float _18444 = 11.0 * _18313;
                                            float _18445 = _18444 - 28.0;
                                            float _18447 = (-17.0) - _18444;
                                            float _18449 = (-1.0) - _18442;
                                            _18295 = vec4(_18443, _18445, _18447, _18449);
                                            float _18451 = 4.0 * _18313;
                                            _18296 = vec4(((_18451 - 5.0) / _18443) - 3.0, ((_18451 - 16.0) / _18445) - 1.0, (((-5.0) - (7.0 * _18313)) / _18447) + 1.0, ((-_18313) / _18449) + 3.0);
                                        }
                                    }
                                    int _18316 = (_18166 / 2) + 1;
                                    int _18297 = 0;
                                    float _18298 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18297 < 4))
                                        {
                                            break;
                                        }
                                        if (_18297 >= _18316)
                                        {
                                            break;
                                        }
                                        int _18299 = 0;
                                        for (;;)
                                        {
                                            if (!(_18299 < 4))
                                            {
                                                break;
                                            }
                                            if (_18299 >= _18316)
                                            {
                                                break;
                                            }
                                            int _18341 = _18299;
                                            do
                                            {
                                                vec2 _18502 = clamp(_18310 + (vec2(_18294[_18341], _18296[_18297]) * _19424), _20300.xy, _20300.zw);
                                                if (_20301 < 0.0)
                                                {
                                                    _18495 = texture(tex8, vec3(_18502, _20302));
                                                    break;
                                                }
                                                _18495 = texture(tex9, vec4(vec3(_18502, _20301), _20302));
                                                break;
                                            } while(false);
                                            _18299++;
                                            _18298 += ((_18293[_18341] * _18295[_18297]) * _18495);
                                            continue;
                                        }
                                        _18297++;
                                        continue;
                                    }
                                    _18083 = _18298 / (dot(_18293, vec4(1.0)) * dot(_18295, vec4(1.0)));
                                    break;
                                }
                                if (_19425 == 6)
                                {
                                    int _18176 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18177 = _19426 * _19424;
                                    float _18521 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18516 = 0;
                                    float _18517 = 0.0;
                                    float _18522 = float(_18176);
                                    for (;;)
                                    {
                                        if (!(_18516 < 32))
                                        {
                                            break;
                                        }
                                        if (_18516 >= _18176)
                                        {
                                            break;
                                        }
                                        float _18543 = (float(_18516) * 2.3999631404876708984375) + _18521;
                                        do
                                        {
                                            vec2 _18576 = clamp(_19423 + (vec2(cos(_18543), sin(_18543)) * (sqrt((float(_18516) + 0.5) / _18522) * _18177)), _20300.xy, _20300.zw);
                                            if (_20301 < 0.0)
                                            {
                                                _18569 = texture(tex8, vec3(_18576, _20302));
                                                break;
                                            }
                                            _18569 = texture(tex9, vec4(vec3(_18576, _20301), _20302));
                                            break;
                                        } while(false);
                                        _18516++;
                                        _18517 += _18569;
                                        continue;
                                    }
                                    _18083 = _18517 / _18522;
                                    break;
                                }
                                do
                                {
                                    vec2 _18598 = clamp(_19423, _20300.xy, _20300.zw);
                                    if (_20301 < 0.0)
                                    {
                                        _18591 = texture(tex8, vec3(_18598, _20302));
                                        break;
                                    }
                                    _18591 = texture(tex9, vec4(vec3(_18598, _20301), _20302));
                                    break;
                                } while(false);
                                _18083 = _18591;
                                break;
                            } while(false);
                            _18066 = _18083;
                            break;
                        } while(false);
                        if (_17350 > 0.0)
                        {
                            do
                            {
                                if (_19454 >= 0.0)
                                {
                                    _18613 = _19454;
                                    break;
                                }
                                do
                                {
                                    if (_19452 == 1)
                                    {
                                        float _18640 = _19453 * _19451;
                                        float _18641 = _18640 * 0.5;
                                        float _18642 = _18640 * (-0.5);
                                        do
                                        {
                                            vec2 _18738 = clamp(_19450 + vec2(_18642), _20321.xy, _20321.zw);
                                            if (_20322 < 0.0)
                                            {
                                                _18731 = texture(tex8, vec3(_18738, _20323));
                                                break;
                                            }
                                            _18731 = texture(tex9, vec4(vec3(_18738, _20322), _20323));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18760 = clamp(_19450 + vec2(_18641, _18642), _20321.xy, _20321.zw);
                                            if (_20322 < 0.0)
                                            {
                                                _18753 = texture(tex8, vec3(_18760, _20323));
                                                break;
                                            }
                                            _18753 = texture(tex9, vec4(vec3(_18760, _20322), _20323));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18782 = clamp(_19450 + vec2(_18642, _18641), _20321.xy, _20321.zw);
                                            if (_20322 < 0.0)
                                            {
                                                _18775 = texture(tex8, vec3(_18782, _20323));
                                                break;
                                            }
                                            _18775 = texture(tex9, vec4(vec3(_18782, _20322), _20323));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18804 = clamp(_19450 + vec2(_18641), _20321.xy, _20321.zw);
                                            if (_20322 < 0.0)
                                            {
                                                _18797 = texture(tex8, vec3(_18804, _20323));
                                                break;
                                            }
                                            _18797 = texture(tex9, vec4(vec3(_18804, _20322), _20323));
                                            break;
                                        } while(false);
                                        _18630 = (((_18731 + _18753) + _18775) + _18797) * 0.25;
                                        break;
                                    }
                                    if (_19452 == 2)
                                    {
                                        int _18632 = -1;
                                        float _18633 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18632 <= 1))
                                            {
                                                break;
                                            }
                                            int _18634 = -1;
                                            for (;;)
                                            {
                                                if (!(_18634 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18826 = clamp(_19450 + (vec2(float(_18634), float(_18632)) * (_19453 * _19451)), _20321.xy, _20321.zw);
                                                    if (_20322 < 0.0)
                                                    {
                                                        _18819 = texture(tex8, vec3(_18826, _20323));
                                                        break;
                                                    }
                                                    _18819 = texture(tex9, vec4(vec3(_18826, _20322), _20323));
                                                    break;
                                                } while(false);
                                                _18634++;
                                                _18633 += _18819;
                                                continue;
                                            }
                                            _18632++;
                                            continue;
                                        }
                                        _18630 = _18633 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19452 >= 3)
                                    {
                                        _18631 = _19452 <= 5;
                                    }
                                    else
                                    {
                                        _18631 = false;
                                    }
                                    if (_18631)
                                    {
                                        int _18713 = 3 + (2 * (_19452 - 3));
                                        vec2 _18852 = (_19450 / vec2(_19451)) + vec2(0.5);
                                        vec2 _18853 = floor(_18852);
                                        vec2 _18854 = _18852 - _18853;
                                        vec2 _18857 = (_18853 - vec2(0.5)) * _19451;
                                        float _18858 = _18854.x;
                                        if (_18713 == 3)
                                        {
                                            float _18973 = 2.0 * _18858;
                                            float _18974 = 3.0 - _18973;
                                            float _18975 = 1.0 + _18973;
                                            _18840 = vec4(_18974, _18975, 0.0, 0.0);
                                            _18841 = vec4(((2.0 - _18858) / _18974) - 1.0, (_18858 / _18975) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18713 == 5)
                                            {
                                                float _18958 = 3.0 * _18858;
                                                float _18959 = 4.0 - _18958;
                                                float _18960 = 1.0 + _18958;
                                                _18840 = vec4(_18959, 7.0, _18960, 0.0);
                                                _18841 = vec4(((3.0 - (2.0 * _18858)) / _18959) - 2.0, (3.0 + _18858) * 0.14285714924335479736328125, (_18858 / _18960) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18932 = 5.0 * _18858;
                                                float _18933 = _18932 - 6.0;
                                                float _18934 = 11.0 * _18858;
                                                float _18935 = _18934 - 28.0;
                                                float _18937 = (-17.0) - _18934;
                                                float _18939 = (-1.0) - _18932;
                                                _18840 = vec4(_18933, _18935, _18937, _18939);
                                                float _18941 = 4.0 * _18858;
                                                _18841 = vec4(((_18941 - 5.0) / _18933) - 3.0, ((_18941 - 16.0) / _18935) - 1.0, (((-5.0) - (7.0 * _18858)) / _18937) + 1.0, ((-_18858) / _18939) + 3.0);
                                            }
                                        }
                                        float _18860 = _18854.y;
                                        if (_18713 == 3)
                                        {
                                            float _19030 = 2.0 * _18860;
                                            float _19031 = 3.0 - _19030;
                                            float _19032 = 1.0 + _19030;
                                            _18842 = vec4(_19031, _19032, 0.0, 0.0);
                                            _18843 = vec4(((2.0 - _18860) / _19031) - 1.0, (_18860 / _19032) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18713 == 5)
                                            {
                                                float _19015 = 3.0 * _18860;
                                                float _19016 = 4.0 - _19015;
                                                float _19017 = 1.0 + _19015;
                                                _18842 = vec4(_19016, 7.0, _19017, 0.0);
                                                _18843 = vec4(((3.0 - (2.0 * _18860)) / _19016) - 2.0, (3.0 + _18860) * 0.14285714924335479736328125, (_18860 / _19017) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18989 = 5.0 * _18860;
                                                float _18990 = _18989 - 6.0;
                                                float _18991 = 11.0 * _18860;
                                                float _18992 = _18991 - 28.0;
                                                float _18994 = (-17.0) - _18991;
                                                float _18996 = (-1.0) - _18989;
                                                _18842 = vec4(_18990, _18992, _18994, _18996);
                                                float _18998 = 4.0 * _18860;
                                                _18843 = vec4(((_18998 - 5.0) / _18990) - 3.0, ((_18998 - 16.0) / _18992) - 1.0, (((-5.0) - (7.0 * _18860)) / _18994) + 1.0, ((-_18860) / _18996) + 3.0);
                                            }
                                        }
                                        int _18863 = (_18713 / 2) + 1;
                                        int _18844 = 0;
                                        float _18845 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18844 < 4))
                                            {
                                                break;
                                            }
                                            if (_18844 >= _18863)
                                            {
                                                break;
                                            }
                                            int _18846 = 0;
                                            for (;;)
                                            {
                                                if (!(_18846 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18846 >= _18863)
                                                {
                                                    break;
                                                }
                                                int _18888 = _18846;
                                                do
                                                {
                                                    vec2 _19049 = clamp(_18857 + (vec2(_18841[_18888], _18843[_18844]) * _19451), _20321.xy, _20321.zw);
                                                    if (_20322 < 0.0)
                                                    {
                                                        _19042 = texture(tex8, vec3(_19049, _20323));
                                                        break;
                                                    }
                                                    _19042 = texture(tex9, vec4(vec3(_19049, _20322), _20323));
                                                    break;
                                                } while(false);
                                                _18846++;
                                                _18845 += ((_18840[_18888] * _18842[_18844]) * _19042);
                                                continue;
                                            }
                                            _18844++;
                                            continue;
                                        }
                                        _18630 = _18845 / (dot(_18840, vec4(1.0)) * dot(_18842, vec4(1.0)));
                                        break;
                                    }
                                    if (_19452 == 6)
                                    {
                                        int _18723 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18724 = _19453 * _19451;
                                        float _19068 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19063 = 0;
                                        float _19064 = 0.0;
                                        float _19069 = float(_18723);
                                        for (;;)
                                        {
                                            if (!(_19063 < 32))
                                            {
                                                break;
                                            }
                                            if (_19063 >= _18723)
                                            {
                                                break;
                                            }
                                            float _19090 = (float(_19063) * 2.3999631404876708984375) + _19068;
                                            do
                                            {
                                                vec2 _19123 = clamp(_19450 + (vec2(cos(_19090), sin(_19090)) * (sqrt((float(_19063) + 0.5) / _19069) * _18724)), _20321.xy, _20321.zw);
                                                if (_20322 < 0.0)
                                                {
                                                    _19116 = texture(tex8, vec3(_19123, _20323));
                                                    break;
                                                }
                                                _19116 = texture(tex9, vec4(vec3(_19123, _20322), _20323));
                                                break;
                                            } while(false);
                                            _19063++;
                                            _19064 += _19116;
                                            continue;
                                        }
                                        _18630 = _19064 / _19069;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19145 = clamp(_19450, _20321.xy, _20321.zw);
                                        if (_20322 < 0.0)
                                        {
                                            _19138 = texture(tex8, vec3(_19145, _20323));
                                            break;
                                        }
                                        _19138 = texture(tex9, vec4(vec3(_19145, _20322), _20323));
                                        break;
                                    } while(false);
                                    _18630 = _19138;
                                    break;
                                } while(false);
                                _18613 = _18630;
                                break;
                            } while(false);
                            _17352 = mix(_18066, _18613, _17350);
                        }
                        else
                        {
                            _17352 = _18066;
                        }
                        _17347 = mix(1.0, _17352, SceneLights_1.gObjectLights.data[_16934].shadow.y);
                        break;
                    } while(false);
                    _16935 = _17347;
                }
                else
                {
                    _16935 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16934].shadow.x + 0.5) - 1) == 16)
                {
                    _16933 = _16935;
                }
                do
                {
                    int _19167 = int(SceneLights_1.gObjectLights.data[_16934].color.w);
                    if (_19167 == 3)
                    {
                        _19162 = -SceneLights_1.gObjectLights.data[_16934].direction.xyz;
                        _19160 = 0.0;
                        _19161 = 1.0;
                    }
                    else
                    {
                        vec3 _19172 = SceneLights_1.gObjectLights.data[_16934].position.xyz - vView.xyz;
                        float _19174 = max(length(_19172), 9.9999999747524270787835121154785e-07);
                        if (_19174 >= SceneLights_1.gObjectLights.data[_16934].position.w)
                        {
                            break;
                        }
                        vec3 _19180 = _19172 / vec3(_19174);
                        float _19181 = _19174 / SceneLights_1.gObjectLights.data[_16934].position.w;
                        float _19186 = clamp(1.0 - (((_19181 * _19181) * _19181) * _19181), 0.0, 1.0);
                        float _19198 = (_19186 * _19186) / max((SceneLights_1.gObjectLights.data[_16934].attenuation.x + (SceneLights_1.gObjectLights.data[_16934].attenuation.y * _19174)) + ((SceneLights_1.gObjectLights.data[_16934].attenuation.z * _19174) * _19174), 9.9999999747524270787835121154785e-07);
                        if (_19167 == 2)
                        {
                            float _19240 = dot(-_19180, SceneLights_1.gObjectLights.data[_16934].direction.xyz);
                            if (_19240 <= SceneLights_1.gObjectLights.data[_16934].spot.y)
                            {
                                break;
                            }
                            if (_19240 < SceneLights_1.gObjectLights.data[_16934].spot.x)
                            {
                                _19161 = _19198 * pow(max((_19240 - SceneLights_1.gObjectLights.data[_16934].spot.y) / max(SceneLights_1.gObjectLights.data[_16934].spot.x - SceneLights_1.gObjectLights.data[_16934].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16934].direction.w);
                            }
                            else
                            {
                                _19161 = _19198;
                            }
                            _19160 = 0.0;
                        }
                        else
                        {
                            if (_19167 == 4)
                            {
                                vec3 _19205 = -_19172;
                                float _19208 = dot(_19205, SceneLights_1.gObjectLights.data[_16934].direction.xyz);
                                if (_19208 <= SceneLights_1.gObjectLights.data[_16934].attenuation.w)
                                {
                                    break;
                                }
                                float _19220 = sqrt(SceneLights_1.gObjectLights.data[_16934].attenuation.w * 0.5);
                                if (_19220 > 0.0)
                                {
                                    _19160 = smoothstep(SceneLights_1.gObjectLights.data[_16934].attenuation.w, SceneLights_1.gObjectLights.data[_16934].attenuation.w + _19220, _19208);
                                }
                                else
                                {
                                    _19160 = 1.0;
                                }
                                float _19228 = dot(_19205, cross(SceneLights_1.gObjectLights.data[_16934].direction.xyz, SceneLights_1.gObjectLights.data[_16934].up.xyz) * SceneLights_1.gObjectLights.data[_16934].up.w) / _19208;
                                float _19230 = dot(_19205, SceneLights_1.gObjectLights.data[_16934].up.xyz) / _19208;
                                float _19311 = SceneLights_1.gObjectLights.data[_16934].beam.y + (SceneLights_1.gObjectLights.data[_16934].beam.w * clamp(_19228 / SceneLights_1.gObjectLights.data[_16934].shape.z, 0.0, 1.0));
                                float _19328 = SceneLights_1.gObjectLights.data[_16934].spot.y / max(abs(_19230 - SceneLights_1.gObjectLights.data[_16934].spot.x), SceneLights_1.gObjectLights.data[_16934].spot.y);
                                float _19232 = _19160;
                                _19160 = max(0.0, SceneLights_1.gObjectLights.data[_16934].direction.w);
                                _19161 = _19198 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16934].shape.x, SceneLights_1.gObjectLights.data[_16934].beam.x, abs(_19228))) * (1.0 - smoothstep(_19311 - SceneLights_1.gObjectLights.data[_16934].spot.w, _19311 + SceneLights_1.gObjectLights.data[_16934].spot.w, _19230))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16934].shape.y, SceneLights_1.gObjectLights.data[_16934].beam.z, -_19230))) * mix(SceneLights_1.gObjectLights.data[_16934].shape.w, 1.0, _19328 * _19328)) * _19232);
                            }
                            else
                            {
                                _19160 = 0.0;
                                _19161 = _19198;
                            }
                        }
                        _19162 = _19180;
                    }
                    float _19266 = _19161 * _16935;
                    float _19268 = dot(_5403, _19162);
                    float _19273 = (_19268 + _19160) / (1.0 + _19160);
                    if (_19273 <= 0.0)
                    {
                        break;
                    }
                    _16931 += ((SceneLights_1.gObjectLights.data[_16934].color.xyz * _19273) * _19266);
                    if (_19268 <= 0.0)
                    {
                        break;
                    }
                    _16932 += ((SceneLights_1.gObjectLights.data[_16934].color.xyz * pow(max(dot(_5403, normalize(_19162 + _16980)), 0.0), _16984)) * _19266);
                    break;
                } while(false);
                _16934++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16935 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16935 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16929 = max(_17332 - (_17287 * ((1.0 - _16933) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16930 = _20290 * (1.0 - ((1.0 - _16933) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16929 = _17332;
                _16930 = _20290;
            }
            _16929 = (_16929 + (max(_17242 - _17287, vec3(0.0)) * min(_16931, vec3(1.0)))) + min(_16932 * _16935, vec3(1.0));
        }
        else
        {
            _16930 = _20290;
            _16929 = _17242;
        }
        vec3 _19340 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19342 = _19340 * vec3(0.077399380505084991455078125);
        vec3 _19347 = pow((_19340 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19335;
        if (_19340.x <= 0.040449999272823333740234375)
        {
            _19335 = _19342.x;
        }
        else
        {
            _19335 = _19347.x;
        }
        float _19336;
        if (_19340.y <= 0.040449999272823333740234375)
        {
            _19336 = _19342.y;
        }
        else
        {
            _19336 = _19347.y;
        }
        float _19337;
        if (_19340.z <= 0.040449999272823333740234375)
        {
            _19337 = _19342.z;
        }
        else
        {
            _19337 = _19347.z;
        }
        _16928 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19335, _19336, _19337), _16929 + _16930, vec3(_17088)), _20287.w);
        break;
    } while(false);
    rhi_FragColor = _16928;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _16928.w);
}

