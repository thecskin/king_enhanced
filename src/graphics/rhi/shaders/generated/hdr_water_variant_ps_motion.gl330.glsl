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
    bool _17778 = false;
    bool _14631 = false;
    bool _14424 = false;
    bool _13719 = false;
    bool _11902 = false;
    bool _11695 = false;
    bool _10990 = false;
    bool _9173 = false;
    bool _8966 = false;
    bool _8261 = false;
    vec3 _5571 = dFdx(vView.xyz);
    vec3 _5574 = dFdy(vView.xyz);
    vec3 _5546 = normalize(cross(_5571, _5574));
    vec3 _5540;
    if (dot(_5546, vView.xyz) > 0.0)
    {
        _5540 = -_5546;
    }
    else
    {
        _5540 = _5546;
    }
    float _5553 = length(vNormal.xyz);
    if (_5553 > 9.9999999747524270787835121154785e-07)
    {
        _5540 = vNormal.xyz / vec3(_5553);
    }
    else
    {
        _5540 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5540, _5540) < (-0.89999997615814208984375))
    {
        _5540 = -_5540;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5576;
    do
    {
        int _5577;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5577 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5577 = -1;
        }
        bool _5578;
        if (_5577 >= 0)
        {
            _5578 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5578 = false;
        }
        if (_5578)
        {
            float _5612 = (SceneMaterial_1.gMatParams.z * float(_5577)) * 0.0039215688593685626983642578125;
            float _5579;
            if (_5612 > 0.9900000095367431640625)
            {
                _5579 = 1.0;
            }
            else
            {
                _5579 = _5612;
            }
            _5576 = _5579;
            break;
        }
        _5576 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5576);
    bool _5641 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5871 = dFdx(vView.xyz);
    vec3 _5874 = dFdy(vView.xyz);
    vec3 _5646 = cross(_5871, _5874);
    bool _5647 = STAGES > 0;
    vec4 _5624;
    if (_5647)
    {
        if (S0_TEX != 0)
        {
            vec2 _5875;
            if (S0_UV == 1)
            {
                _5875 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5875 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5875 = vUv3;
                    }
                    else
                    {
                        _5875 = vUv0;
                    }
                }
            }
            _5624 = texture(tex0, _5875);
        }
        else
        {
            _5624 = vec4(1.0);
        }
    }
    else
    {
        _5624 = vec4(1.0);
    }
    bool _5659 = STAGES > 1;
    vec4 _5625;
    vec2 _5626;
    if (_5659)
    {
        if (S1_TEX != 0)
        {
            vec2 _5895;
            if (S1_UV == 1)
            {
                _5895 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5895 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5895 = vUv3;
                    }
                    else
                    {
                        _5895 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5915;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5934 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5937 = cos(_5934) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5939 = sin(_5934) * SceneMaterial_1.gStageBump.data[0].x;
                        _5915 = vec4(_5937, _5939, -_5939, _5937);
                    }
                    else
                    {
                        _5915 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5951 = ((_5624.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5953 = _5951.x;
                    float _5956 = _5951.y;
                    _5626 = _5895 + vec2((_5915.x * _5953) + (_5915.z * _5956), (_5915.y * _5953) + (_5915.w * _5956));
                }
                else
                {
                    _5626 = _5895;
                }
            }
            else
            {
                _5626 = _5895;
            }
            _5625 = texture(tex1, _5626);
        }
        else
        {
            _5625 = vec4(1.0);
        }
    }
    else
    {
        _5625 = vec4(1.0);
    }
    bool _5684 = STAGES > 2;
    vec4 _5627;
    if (_5684)
    {
        if (S2_TEX != 0)
        {
            vec2 _5965;
            if (S2_UV == 1)
            {
                _5965 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5965 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5965 = vUv3;
                    }
                    else
                    {
                        _5965 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5985;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _6004 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _6007 = cos(_6004) * SceneMaterial_1.gStageBump.data[1].x;
                        float _6009 = sin(_6004) * SceneMaterial_1.gStageBump.data[1].x;
                        _5985 = vec4(_6007, _6009, -_6009, _6007);
                    }
                    else
                    {
                        _5985 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _6021 = ((_5625.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _6023 = _6021.x;
                    float _6026 = _6021.y;
                    _5626 = _5965 + vec2((_5985.x * _6023) + (_5985.z * _6026), (_5985.y * _6023) + (_5985.w * _6026));
                }
                else
                {
                    _5626 = _5965;
                }
            }
            else
            {
                _5626 = _5965;
            }
            _5627 = texture(tex2, _5626);
        }
        else
        {
            _5627 = vec4(1.0);
        }
    }
    else
    {
        _5627 = vec4(1.0);
    }
    bool _5709 = STAGES > 3;
    vec4 _5628;
    if (_5709)
    {
        if (S3_TEX != 0)
        {
            vec2 _6035;
            if (S3_UV == 1)
            {
                _6035 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _6035 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _6035 = vUv3;
                    }
                    else
                    {
                        _6035 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _6055;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _6074 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _6077 = cos(_6074) * SceneMaterial_1.gStageBump.data[2].x;
                        float _6079 = sin(_6074) * SceneMaterial_1.gStageBump.data[2].x;
                        _6055 = vec4(_6077, _6079, -_6079, _6077);
                    }
                    else
                    {
                        _6055 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _6091 = ((_5627.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _6093 = _6091.x;
                    float _6096 = _6091.y;
                    _5626 = _6035 + vec2((_6055.x * _6093) + (_6055.z * _6096), (_6055.y * _6093) + (_6055.w * _6096));
                }
                else
                {
                    _5626 = _6035;
                }
            }
            else
            {
                _5626 = _6035;
            }
            _5628 = texture(tex3, _5626);
        }
        else
        {
            _5628 = vec4(1.0);
        }
    }
    else
    {
        _5628 = vec4(1.0);
    }
    if (_5647)
    {
        if (S0_TEX == 2)
        {
            if (_5624.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5659)
    {
        if (S1_TEX == 2)
        {
            if (_5625.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5684)
    {
        if (S2_TEX == 2)
        {
            if (_5627.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5709)
    {
        if (S3_TEX == 2)
        {
            if (_5628.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5629;
    if (_5641)
    {
        _5629 = S0_COLOR_OP != 22;
    }
    else
    {
        _5629 = false;
    }
    vec4 _6105;
    if (_5629)
    {
        vec3 _6154 = clamp(_5624.xyz, vec3(0.0), vec3(1.0));
        vec3 _6122 = _6154 * 12.9200000762939453125;
        vec3 _6126 = (pow(_6154, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6116;
        if (_6154.x <= 0.003130800090730190277099609375)
        {
            _6116 = _6122.x;
        }
        else
        {
            _6116 = _6126.x;
        }
        float _6117;
        if (_6154.y <= 0.003130800090730190277099609375)
        {
            _6117 = _6122.y;
        }
        else
        {
            _6117 = _6126.y;
        }
        float _6118;
        if (_6154.z <= 0.003130800090730190277099609375)
        {
            _6118 = _6122.z;
        }
        else
        {
            _6118 = _6126.z;
        }
        _6105 = vec4(vec3(_6116, _6117, _6118), _5624.w);
    }
    else
    {
        _6105 = _5624;
    }
    bool _6155;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6155 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _6155 = false;
    }
    vec4 _6156;
    if (_6155)
    {
        _6156 = vec4(0.0, 0.0, 0.0, _6105.w);
    }
    else
    {
        _6156 = _6105;
    }
    if (_5641)
    {
        _5629 = S1_COLOR_OP != 22;
    }
    else
    {
        _5629 = false;
    }
    vec4 _6183;
    if (_5629)
    {
        vec3 _6232 = clamp(_5625.xyz, vec3(0.0), vec3(1.0));
        vec3 _6200 = _6232 * 12.9200000762939453125;
        vec3 _6204 = (pow(_6232, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6194;
        if (_6232.x <= 0.003130800090730190277099609375)
        {
            _6194 = _6200.x;
        }
        else
        {
            _6194 = _6204.x;
        }
        float _6195;
        if (_6232.y <= 0.003130800090730190277099609375)
        {
            _6195 = _6200.y;
        }
        else
        {
            _6195 = _6204.y;
        }
        float _6196;
        if (_6232.z <= 0.003130800090730190277099609375)
        {
            _6196 = _6200.z;
        }
        else
        {
            _6196 = _6204.z;
        }
        _6183 = vec4(vec3(_6194, _6195, _6196), _5625.w);
    }
    else
    {
        _6183 = _5625;
    }
    bool _6233;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6233 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6233 = false;
    }
    vec4 _6234;
    if (_6233)
    {
        _6234 = vec4(0.0, 0.0, 0.0, _6183.w);
    }
    else
    {
        _6234 = _6183;
    }
    vec4 _5630 = _6234;
    if (_5641)
    {
        _5629 = S2_COLOR_OP != 22;
    }
    else
    {
        _5629 = false;
    }
    vec4 _6261;
    if (_5629)
    {
        vec3 _6310 = clamp(_5627.xyz, vec3(0.0), vec3(1.0));
        vec3 _6278 = _6310 * 12.9200000762939453125;
        vec3 _6282 = (pow(_6310, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6272;
        if (_6310.x <= 0.003130800090730190277099609375)
        {
            _6272 = _6278.x;
        }
        else
        {
            _6272 = _6282.x;
        }
        float _6273;
        if (_6310.y <= 0.003130800090730190277099609375)
        {
            _6273 = _6278.y;
        }
        else
        {
            _6273 = _6282.y;
        }
        float _6274;
        if (_6310.z <= 0.003130800090730190277099609375)
        {
            _6274 = _6278.z;
        }
        else
        {
            _6274 = _6282.z;
        }
        _6261 = vec4(vec3(_6272, _6273, _6274), _5627.w);
    }
    else
    {
        _6261 = _5627;
    }
    bool _6311;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6311 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6311 = false;
    }
    vec4 _6312;
    if (_6311)
    {
        _6312 = vec4(0.0, 0.0, 0.0, _6261.w);
    }
    else
    {
        _6312 = _6261;
    }
    vec4 _5631 = _6312;
    vec4 _6339;
    if (_5641)
    {
        vec3 _6388 = clamp(_5628.xyz, vec3(0.0), vec3(1.0));
        vec3 _6356 = _6388 * 12.9200000762939453125;
        vec3 _6360 = (pow(_6388, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6350;
        if (_6388.x <= 0.003130800090730190277099609375)
        {
            _6350 = _6356.x;
        }
        else
        {
            _6350 = _6360.x;
        }
        float _6351;
        if (_6388.y <= 0.003130800090730190277099609375)
        {
            _6351 = _6356.y;
        }
        else
        {
            _6351 = _6360.y;
        }
        float _6352;
        if (_6388.z <= 0.003130800090730190277099609375)
        {
            _6352 = _6356.z;
        }
        else
        {
            _6352 = _6360.z;
        }
        _6339 = vec4(vec3(_6350, _6351, _6352), _5628.w);
    }
    else
    {
        _6339 = _5628;
    }
    bool _6389;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6389 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6389 = false;
    }
    vec4 _6390;
    if (_6389)
    {
        _6390 = vec4(0.0, 0.0, 0.0, _6339.w);
    }
    else
    {
        _6390 = _6339;
    }
    vec4 _5632 = _6390;
    if (_5659)
    {
        _5629 = S1_TEX != 0;
    }
    else
    {
        _5629 = false;
    }
    if (_5629)
    {
        _5629 = S1_COLOR_OP != 22;
    }
    else
    {
        _5629 = false;
    }
    if (_5629)
    {
        _5629 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _5629 = false;
    }
    if (_5629)
    {
        vec4 _6418;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _6418 = _5625;
                break;
            }
            bool _6431 = _5625.w > 0.5;
            vec3 _6419;
            if (_6431)
            {
                _6419 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _6419 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _6451 = _6419;
            vec3 _6452 = _5625.xyz * _6451;
            float _6458 = max(max(_6452.x, _6452.y), max(_6452.z, 0.001000000047497451305389404296875));
            vec3 _6465 = _6452 * ((0.800000011920928955078125 * (1.0 - exp(_6458 * (-1.25)))) / _6458);
            if (!_6431)
            {
                _6419 = _6465 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _5625.w) * (1.0 - dot(_6156.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _6419 = _6465;
            }
            _6418 = vec4(_6419 * SceneEnvironment_1.gDialTint.w, _5625.w);
            break;
        } while(false);
        _5630 = _6418;
    }
    vec3 _5633 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6507 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6492;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6575;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6594 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6597 = cos(_6594) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6599 = sin(_6594) * SceneMaterial_1.gStageBump.data[0].x;
                    _6575 = vec4(_6597, _6599, -_6599, _6597);
                }
                else
                {
                    _6575 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6611 = ((_5624.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6613 = _6611.x;
                float _6616 = _6611.y;
                _6492 = vec2((_6575.x * _6613) + (_6575.z * _6616), (_6575.y * _6613) + (_6575.w * _6616));
            }
            else
            {
                _6492 = vec2(0.0);
            }
        }
        else
        {
            _6492 = vec2(0.0);
        }
        vec2 _6493;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6625;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6644 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6647 = cos(_6644) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6649 = sin(_6644) * SceneMaterial_1.gStageBump.data[1].x;
                    _6625 = vec4(_6647, _6649, -_6649, _6647);
                }
                else
                {
                    _6625 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6661 = ((_5625.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6663 = _6661.x;
                float _6666 = _6661.y;
                _6493 = vec2((_6625.x * _6663) + (_6625.z * _6666), (_6625.y * _6663) + (_6625.w * _6666));
            }
            else
            {
                _6493 = vec2(0.0);
            }
        }
        else
        {
            _6493 = vec2(0.0);
        }
        vec2 _6494;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6675;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6694 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6697 = cos(_6694) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6699 = sin(_6694) * SceneMaterial_1.gStageBump.data[2].x;
                    _6675 = vec4(_6697, _6699, -_6699, _6697);
                }
                else
                {
                    _6675 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6711 = ((_5627.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6713 = _6711.x;
                float _6716 = _6711.y;
                _6494 = vec2((_6675.x * _6713) + (_6675.z * _6716), (_6675.y * _6713) + (_6675.w * _6716));
            }
            else
            {
                _6494 = vec2(0.0);
            }
        }
        else
        {
            _6494 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6507 == 1)
                {
                    vec3 _6725;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6725 = vNormal.xyz;
                    }
                    else
                    {
                        _6725 = _5646;
                    }
                    if (dot(_6725, vView.xyz) > 0.0)
                    {
                        _6725 = -_6725;
                    }
                    vec3 _6929 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6966 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6970 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6974 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6975 = cross(_6970, _6974);
                    vec3 _6984 = vec3(dot(_6929, _6975), dot(_6929, cross(_6974, _6966)), dot(_6929, cross(_6966, _6970))) / vec3(dot(_6966, _6975));
                    vec3 _6750 = -vView.xyz;
                    vec3 _7075 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7079 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7083 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7084 = cross(_7079, _7083);
                    vec3 _6752 = normalize(vec3(dot(_6750, _7084), dot(_6750, cross(_7083, _7075)), dot(_6750, cross(_7075, _7079))) / vec3(dot(_7075, _7084)));
                    vec3 _7184 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7188 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7192 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7193 = cross(_7188, _7192);
                    vec3 _6755 = normalize(vec3(dot(_6725, _7193), dot(_6725, cross(_7192, _7184)), dot(_6725, cross(_7184, _7188))) / vec3(dot(_7184, _7193)));
                    vec3 _6760 = normalize(vec3(_6755.xy * 0.00999999977648258209228515625, _6755.z));
                    vec3 _6726;
                    if (abs(_6760.z) < 0.89999997615814208984375)
                    {
                        _6726 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6726 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6769 = normalize(cross(_6726, _6760));
                    vec2 _6773 = _6492 * SceneWater_1.gWaterParams.x;
                    vec3 _6781 = normalize((_6760 + (_6769 * _6773.x)) + (cross(_6760, _6769) * _6773.y));
                    vec3 _6783 = reflect(-_6752, _6781);
                    float _6784 = dot(_6783, _6760);
                    vec3 _6727;
                    if (_6784 < 0.0)
                    {
                        _6727 = normalize(_6783 - (_6760 * (2.0 * _6784)));
                    }
                    else
                    {
                        _6727 = _6783;
                    }
                    float _7292 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7314 = vec4(_6984, 1.0);
                    vec3 _7322 = vec3(dot(_7314, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7314, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7314, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7361 = _7322 + (vec3(dot(_6760, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6760, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6760, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7322.z))));
                    vec3 _6808 = normalize(vec3(dot(_6727, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6727, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6727, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7399 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20352;
                    float _20353;
                    float _20354;
                    float _20355;
                    float _20356;
                    do
                    {
                        vec2 _20388 = vec2(0.0);
                        float _20389 = 0.0;
                        float _20390 = 0.0;
                        float _20391 = 0.0;
                        float _20392 = 0.0;
                        bool _7421;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7421 = true;
                        }
                        else
                        {
                            _7421 = _7292 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7421)
                        {
                            _7421 = true;
                        }
                        else
                        {
                            _7421 = _7361.z <= 0.0500000007450580596923828125;
                        }
                        if (_7421)
                        {
                            _20352 = _20388;
                            _20353 = _20389;
                            _20354 = _20390;
                            _20355 = _20391;
                            _20356 = _20392;
                            break;
                        }
                        float _7476 = _6808.z;
                        float _7422;
                        if (_7476 < 0.0)
                        {
                            _7422 = min(SceneWater_1.gWaterSsr.params.z, (_7361.z - 0.0500000007450580596923828125) / (-_7476));
                        }
                        else
                        {
                            _7422 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7422 <= 0.0)
                        {
                            _20352 = _20388;
                            _20353 = _20389;
                            _20354 = _20390;
                            _20355 = _20391;
                            _20356 = _20392;
                            break;
                        }
                        vec3 _7493 = _7361 + (_6808 * _7422);
                        float _7782 = _7361.z;
                        vec3 _7803 = vec3((((vec2(((_7361.x * SceneWater_1.gWaterSsr.projection.x) / _7782) + SceneWater_1.gWaterSsr.projection.z, -(((_7361.y * SceneWater_1.gWaterSsr.projection.y) / _7782) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7782);
                        float _7810 = _7493.z;
                        vec3 _7831 = vec3((((vec2(((_7493.x * SceneWater_1.gWaterSsr.projection.x) / _7810) + SceneWater_1.gWaterSsr.projection.z, -(((_7493.y * SceneWater_1.gWaterSsr.projection.y) / _7810) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7810);
                        vec2 _7503 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7505 = _7803.xy;
                        vec2 _7506 = _7831.xy - _7505;
                        float _7507 = length(_7506);
                        float _7835 = _7506.x;
                        float _7832;
                        if (_7835 > 0.0)
                        {
                            _7832 = min(1.0, (_7503.x - _7803.x) / _7835);
                        }
                        else
                        {
                            if (_7835 < 0.0)
                            {
                                _7832 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7803.x) / _7835);
                            }
                            else
                            {
                                _7832 = 1.0;
                            }
                        }
                        float _7854 = _7506.y;
                        if (_7854 > 0.0)
                        {
                            _7832 = min(_7832, (_7503.y - _7803.y) / _7854);
                        }
                        else
                        {
                            if (_7854 < 0.0)
                            {
                                _7832 = min(_7832, (SceneWater_1.gWaterSsr.viewport.y - _7803.y) / _7854);
                            }
                        }
                        float _7875 = max(_7832, 0.0);
                        if ((_7507 * _7875) < 1.5)
                        {
                            _20352 = _20388;
                            _20353 = _20389;
                            _20354 = _20390;
                            _20355 = _20391;
                            _20356 = _20392;
                            break;
                        }
                        int _7516 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7425 = -1.0;
                        _7421 = true;
                        bool _7423 = false;
                        float _7426 = _7361.z;
                        float _7427 = 0.0;
                        bool _7424 = true;
                        float _7428 = 0.0;
                        int _7429 = 0;
                        int _7430 = 0;
                        float _7518 = _7803.z;
                        float _7523 = float(_7516);
                        float _7527 = _7831.z - _7518;
                        float _7431;
                        float _7432;
                        bool _7433;
                        bool _7434;
                        bool _7435;
                        bool _7436;
                        bool _7437;
                        bool _7438;
                        bool _7439;
                        bool _7443;
                        float _7444;
                        float _7445;
                        for (;;)
                        {
                            if (!(_7429 < 128))
                            {
                                _7431 = -1.0;
                                break;
                            }
                            if (_7430 >= _7516)
                            {
                                _7431 = -1.0;
                                break;
                            }
                            float _7546 = (((float(_7430) + 1.0) - _7399) / _7523) * _7875;
                            float _7548 = 1.0 / mix(_7518, _7831.z, _7546);
                            float _7551 = (_7425 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7421)
                            {
                                _7433 = !_7423;
                            }
                            else
                            {
                                _7433 = false;
                            }
                            if (_7433)
                            {
                                _7434 = _7425 > 0.0;
                            }
                            else
                            {
                                _7434 = false;
                            }
                            if (_7434)
                            {
                                _7435 = _7426 < _7551;
                            }
                            else
                            {
                                _7435 = false;
                            }
                            if (_7435)
                            {
                                _7436 = _7551 < _7548;
                            }
                            else
                            {
                                _7436 = false;
                            }
                            if (_7436)
                            {
                                float _7581 = ((1.0 / _7551) - _7518) / _7527;
                                if (_7581 > _7427)
                                {
                                    _7437 = _7581 < _7546;
                                }
                                else
                                {
                                    _7437 = false;
                                }
                                if (_7437)
                                {
                                    _7431 = _7581;
                                    _7432 = _7551;
                                }
                                else
                                {
                                    _7431 = _7546;
                                    _7432 = _7548;
                                }
                            }
                            else
                            {
                                _7437 = _7436;
                                _7431 = _7546;
                                _7432 = _7548;
                            }
                            if (!_7437)
                            {
                                _7430++;
                            }
                            if ((_7431 * _7507) >= 1.5)
                            {
                                float _7603 = _7431;
                                vec2 _7605 = mix(_7505, _7831.xy, vec2(_7603));
                                vec4 _7885 = texelFetch(tex11, ivec2(int(_7605.x), int(_7605.y)), 0);
                                float _7887 = _7885.w;
                                float _7608 = _7432 - _7887;
                                if (_7608 > 0.0)
                                {
                                    _7438 = _7421;
                                }
                                else
                                {
                                    _7438 = false;
                                }
                                if (_7438)
                                {
                                    _7439 = _7608 < (SceneWater_1.gWaterSsr.params.y + abs(_7432 - _7426));
                                }
                                else
                                {
                                    _7439 = false;
                                }
                                if (_7439)
                                {
                                    float _7440 = _7427;
                                    float _7441 = _7431;
                                    int _7442 = 0;
                                    for (;;)
                                    {
                                        if (!(_7442 < 5))
                                        {
                                            break;
                                        }
                                        float _7639 = (_7440 + _7441) * 0.5;
                                        vec2 _7643 = mix(_7505, _7831.xy, vec2(_7639));
                                        if ((1.0 / mix(_7518, _7831.z, _7639)) > texelFetch(tex11, ivec2(int(_7643.x), int(_7643.y)), 0).w)
                                        {
                                            _7444 = _7440;
                                            _7445 = _7639;
                                        }
                                        else
                                        {
                                            _7444 = _7639;
                                            _7445 = _7441;
                                        }
                                        _7440 = _7444;
                                        _7441 = _7445;
                                        _7442++;
                                        continue;
                                    }
                                    float _7661 = 1.0 / mix(_7518, _7831.z, _7440);
                                    float _7664 = 1.0 / mix(_7518, _7831.z, _7441);
                                    vec2 _7669 = mix(_7505, _7831.xy, vec2(_7441));
                                    if ((_7664 - texelFetch(tex11, ivec2(int(_7669.x), int(_7669.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7664 - _7661)))
                                    {
                                        vec2 _7915 = mix(_7505, _7831.xy, vec2(_7440)) - vec2(0.5);
                                        vec2 _7916 = floor(_7915);
                                        vec2 _7917 = _7915 - _7916;
                                        vec2 _7919 = _7916 + vec2(0.5);
                                        vec2 _7921 = _7916 + vec2(1.5, 0.5);
                                        float _7923 = _7917.x;
                                        vec2 _7925 = _7916 + vec2(0.5, 1.5);
                                        vec2 _7927 = _7916 + vec2(1.5);
                                        float _7679 = _7661 - mix(mix(texelFetch(tex11, ivec2(int(_7919.x), int(_7919.y)), 0).w, texelFetch(tex11, ivec2(int(_7921.x), int(_7921.y)), 0).w, _7923), mix(texelFetch(tex11, ivec2(int(_7925.x), int(_7925.y)), 0).w, texelFetch(tex11, ivec2(int(_7927.x), int(_7927.y)), 0).w, _7923), _7917.y);
                                        vec2 _7983 = mix(_7505, _7831.xy, vec2(_7441)) - vec2(0.5);
                                        vec2 _7984 = floor(_7983);
                                        vec2 _7985 = _7983 - _7984;
                                        vec2 _7987 = _7984 + vec2(0.5);
                                        vec2 _7989 = _7984 + vec2(1.5, 0.5);
                                        float _7991 = _7985.x;
                                        vec2 _7993 = _7984 + vec2(0.5, 1.5);
                                        vec2 _7995 = _7984 + vec2(1.5);
                                        float _7684 = _7664 - mix(mix(texelFetch(tex11, ivec2(int(_7987.x), int(_7987.y)), 0).w, texelFetch(tex11, ivec2(int(_7989.x), int(_7989.y)), 0).w, _7991), mix(texelFetch(tex11, ivec2(int(_7993.x), int(_7993.y)), 0).w, texelFetch(tex11, ivec2(int(_7995.x), int(_7995.y)), 0).w, _7991), _7985.y);
                                        if (_7684 > _7679)
                                        {
                                            _7425 = max(_7440 + ((_7441 - _7440) * clamp((-_7679) / (_7684 - _7679), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7425 = _7441;
                                        }
                                        _7431 = _7425;
                                        break;
                                    }
                                }
                                bool _7704 = _7608 <= 0.0;
                                if (_7424)
                                {
                                    _7443 = _7704;
                                }
                                else
                                {
                                    _7443 = false;
                                }
                                _7424 = _7443;
                                _7425 = _7887;
                                _7421 = _7704;
                            }
                            if (_7424)
                            {
                                _7428 = _7431;
                            }
                            _7423 = _7437;
                            _7426 = _7432;
                            _7427 = _7431;
                            _7429++;
                            continue;
                        }
                        if (_7431 < 0.0)
                        {
                            float _8054 = _7361.z;
                            float _8055 = _7493.z - _8054;
                            float _8048;
                            if (abs(_8055) > 9.9999997473787516355514526367188e-05)
                            {
                                _8048 = clamp(((1.0 / mix(_7518, _7831.z, _7428)) - _8054) / _8055, 0.0, 1.0);
                            }
                            else
                            {
                                _8048 = _7428;
                            }
                            float _8065 = _8048 * _7422;
                            _20392 = _8065;
                            _20352 = _20388;
                            _20353 = _20389;
                            _20354 = _20390;
                            _20355 = _20391;
                            _20356 = _8065;
                            break;
                        }
                        vec2 _20417 = mix(_7505, _7831.xy, vec2(_7431));
                        float _20418 = 1.0 / mix(_7518, _7831.z, _7431);
                        float _8072 = _7361.z;
                        float _8073 = _7493.z - _8072;
                        float _8066;
                        if (abs(_8073) > 9.9999997473787516355514526367188e-05)
                        {
                            _8066 = clamp(((1.0 / mix(_7518, _7831.z, _7431)) - _8072) / _8073, 0.0, 1.0);
                        }
                        else
                        {
                            _8066 = _7431;
                        }
                        float _8083 = _8066 * _7422;
                        float _20419 = _8083;
                        float _20421 = _8083;
                        vec2 _7750 = min(_20417 - SceneWater_1.gWaterSsr.viewport.xy, _7503 - _20417) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7432 = clamp(min(_7750.x, _7750.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7432 = 1.0;
                        }
                        _20352 = _20417;
                        _20353 = _20418;
                        _20354 = _20419;
                        _20355 = ((_7432 * clamp((_7476 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20419 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7292));
                        _20356 = _20421;
                        break;
                    } while(false);
                    vec3 _20318;
                    bool _20319;
                    do
                    {
                        vec3 _20331 = _6727;
                        bool _20332 = false;
                        if (_20354 > 0.0)
                        {
                            vec3 _8097 = (_6984 + (_6727 * _20354)) - SceneWater_1.gWaterProbe.xyz;
                            float _8098 = length(_8097);
                            if (_8098 > 0.5)
                            {
                                vec3 _8102 = _8097 / vec3(_8098);
                                _20331 = _8102;
                                _20318 = _8102;
                                _20319 = _20332;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _8130;
                            do
                            {
                                vec3 _8131 = _6984;
                                int _8140 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_8140 == 1)
                                {
                                    vec3 _8150 = _8131;
                                    vec2 _8156 = abs(_8150.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _8161 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_8156.x, _8156.y));
                                    if (_8161 <= 0.0)
                                    {
                                        _8130 = _6727;
                                        break;
                                    }
                                    vec3 _8166 = _8131;
                                    _8166.z = clamp(_8166.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _8131 = _8166;
                                    float _8132;
                                    if (abs(_6727.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8132 = _6727.x;
                                    }
                                    else
                                    {
                                        _8132 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8133;
                                    if (abs(_6727.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8133 = _6727.y;
                                    }
                                    else
                                    {
                                        _8133 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8134;
                                    if (abs(_6727.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8134 = _6727.z;
                                    }
                                    else
                                    {
                                        _8134 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8191 = _8132;
                                    vec3 _8194 = vec3(_8191, _8133, _8134);
                                    vec3 _8201 = max((SceneWater_1.gWaterBoxMax.xyz - _8131) / _8194, (SceneWater_1.gWaterBoxMin.xyz - _8131) / _8194);
                                    float _8206 = min(_8201.x, min(_8201.y, _8201.z));
                                    if (_8206 <= 0.0)
                                    {
                                        _8130 = _6727;
                                        break;
                                    }
                                    vec3 _8214 = normalize((_8131 + (_6727 * _8206)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6727.z > 0.0)
                                    {
                                        _8132 = _8161 * clamp((_8214.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8132 = _8161;
                                    }
                                    _8130 = normalize(mix(_6727, _8214, vec3(_8132)));
                                    break;
                                }
                                if (_8140 == 2)
                                {
                                    vec3 _8238;
                                    do
                                    {
                                        vec3 _8242 = _8131 - SceneWater_1.gWaterProbe.xyz;
                                        float _8243 = dot(_8242, _6727);
                                        float _8246 = dot(_8242, _8242) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8246 >= 0.0)
                                        {
                                            _8238 = _6727;
                                            break;
                                        }
                                        _8238 = normalize(_8242 + (_6727 * ((-_8243) + sqrt(max((_8243 * _8243) - _8246, 0.0)))));
                                        break;
                                    } while(false);
                                    _8130 = _8238;
                                    break;
                                }
                                _8130 = _6727;
                                break;
                            } while(false);
                            _20331 = _8130;
                            _20318 = _8130;
                            _20319 = _20332;
                            break;
                        }
                        _8261 = false;
                        vec3 _8087;
                        bool _8262;
                        do
                        {
                            _8087 = _6727;
                            float _8412 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8276 = _6984 - SceneWater_1.gWaterProbe.xyz;
                            float _8278 = max(length(_8276), 0.5);
                            float _8263;
                            if (length(_8276) > 0.5)
                            {
                                _8263 = length(_8276) - textureLod(tex10, vec3(_8276.xzy), 0.0).w;
                            }
                            else
                            {
                                _8263 = -1.0;
                            }
                            float _8264;
                            if (_20356 > 0.0)
                            {
                                vec3 _8290 = _8276 + (_6727 * _20356);
                                vec3 _8443 = vec3(_8290.xzy);
                                vec3 _8445;
                                do
                                {
                                    vec3 _8449 = abs(_8443);
                                    float _8450 = _8449.x;
                                    float _8451 = _8449.y;
                                    float _8454 = max(_8450, max(_8451, _8449.z));
                                    vec3 _8456 = _8443 / vec3(_8454);
                                    vec3 _8471 = (((min(floor(((_8456 * 0.5) + vec3(0.5)) * _8412), vec3(_8412 - 1.0)) + vec3(0.5)) / vec3(_8412)) * 2.0) - vec3(1.0);
                                    if (_8450 >= _8454)
                                    {
                                        _8445 = vec3(_8456.x, _8471.yz);
                                        break;
                                    }
                                    if (_8451 >= _8454)
                                    {
                                        _8445 = vec3(_8471.x, _8456.y, _8471.z);
                                        break;
                                    }
                                    _8445 = vec3(_8471.xy, _8456.z);
                                    break;
                                } while(false);
                                _8263 = _20356;
                                _8264 = length(_8290) - textureLod(tex10, _8445, 0.0).w;
                            }
                            else
                            {
                                float _8287 = _8263;
                                _8263 = 0.0;
                                _8264 = _8287;
                            }
                            int _8265 = 1;
                            bool _8266;
                            float _8271;
                            vec3 _8509;
                            vec3 _8573;
                            for (;;)
                            {
                                bool _8295_ladder_break = false;
                                do
                                {
                                    if (!(_8265 <= 12))
                                    {
                                        _8295_ladder_break = true;
                                        break;
                                    }
                                    float _8304 = float(_8265) * 0.07916666567325592041015625;
                                    float _8307 = (_8278 * _8304) / (1.0 - _8304);
                                    if (_8307 <= _8263)
                                    {
                                        break;
                                    }
                                    vec3 _8313 = _8276 + (_6727 * _8307);
                                    vec3 _8507 = vec3(_8313.xzy);
                                    do
                                    {
                                        vec3 _8513 = abs(_8507);
                                        float _8514 = _8513.x;
                                        float _8515 = _8513.y;
                                        float _8518 = max(_8514, max(_8515, _8513.z));
                                        vec3 _8520 = _8507 / vec3(_8518);
                                        vec3 _8535 = (((min(floor(((_8520 * 0.5) + vec3(0.5)) * _8412), vec3(_8412 - 1.0)) + vec3(0.5)) / vec3(_8412)) * 2.0) - vec3(1.0);
                                        if (_8514 >= _8518)
                                        {
                                            _8509 = vec3(_8520.x, _8535.yz);
                                            break;
                                        }
                                        if (_8515 >= _8518)
                                        {
                                            _8509 = vec3(_8535.x, _8520.y, _8535.z);
                                            break;
                                        }
                                        _8509 = vec3(_8535.xy, _8520.z);
                                        break;
                                    } while(false);
                                    float _8501 = length(_8313) - textureLod(tex10, _8509, 0.0).w;
                                    if (_8501 >= 0.0)
                                    {
                                        _8266 = _8264 < 0.0;
                                    }
                                    else
                                    {
                                        _8266 = false;
                                    }
                                    if (_8266)
                                    {
                                        float _8267 = _8263;
                                        float _8268 = _8307;
                                        float _8269 = _8501;
                                        int _8270 = 0;
                                        for (;;)
                                        {
                                            if (!(_8270 < 5))
                                            {
                                                break;
                                            }
                                            float _8333 = _8268;
                                            float _8335 = (_8267 + _8333) * 0.5;
                                            vec3 _8337 = _8276 + (_6727 * _8335);
                                            vec3 _8571 = vec3(_8337.xzy);
                                            do
                                            {
                                                vec3 _8577 = abs(_8571);
                                                float _8578 = _8577.x;
                                                float _8579 = _8577.y;
                                                float _8582 = max(_8578, max(_8579, _8577.z));
                                                vec3 _8584 = _8571 / vec3(_8582);
                                                vec3 _8599 = (((min(floor(((_8584 * 0.5) + vec3(0.5)) * _8412), vec3(_8412 - 1.0)) + vec3(0.5)) / vec3(_8412)) * 2.0) - vec3(1.0);
                                                if (_8578 >= _8582)
                                                {
                                                    _8573 = vec3(_8584.x, _8599.yz);
                                                    break;
                                                }
                                                if (_8579 >= _8582)
                                                {
                                                    _8573 = vec3(_8599.x, _8584.y, _8599.z);
                                                    break;
                                                }
                                                _8573 = vec3(_8599.xy, _8584.z);
                                                break;
                                            } while(false);
                                            float _8565 = length(_8337) - textureLod(tex10, _8573, 0.0).w;
                                            if (_8565 >= 0.0)
                                            {
                                                _8268 = _8335;
                                                _8269 = _8565;
                                            }
                                            else
                                            {
                                                _8267 = _8335;
                                            }
                                            _8270++;
                                            continue;
                                        }
                                        vec3 _8351 = _8276 + (_6727 * _8268);
                                        if (_8269 <= ((0.5 + ((length(_8351) * 12.0) / _8412)) + (_8268 - _8267)))
                                        {
                                            vec3 _8366 = _8276 + (_6727 * _8267);
                                            float _8628 = length(_8366) - textureLod(tex10, vec3(_8366.xzy), 0.0).w;
                                            float _8643 = length(_8351) - textureLod(tex10, vec3(_8351.xzy), 0.0).w;
                                            if (_8643 > _8628)
                                            {
                                                _8271 = max(_8267 + ((_8268 - _8267) * clamp((-_8628) / (_8643 - _8628), -1.0, 2.0)), 0.5 * _8268);
                                            }
                                            else
                                            {
                                                _8271 = _8268;
                                            }
                                            _8087 = _8276 + (_6727 * _8271);
                                            _8261 = true;
                                            _8262 = true;
                                            _8295_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8263 = _8307;
                                    _8264 = _8501;
                                    break;
                                } while(false);
                                if (_8295_ladder_break)
                                {
                                    break;
                                }
                                _8265++;
                                continue;
                            }
                            if (_8261)
                            {
                                break;
                            }
                            _8261 = true;
                            _8262 = false;
                            break;
                        } while(false);
                        if (_8262)
                        {
                            vec3 _8117 = normalize(_8087);
                            _20331 = _8117;
                            _20318 = _8117;
                            _20319 = _20332;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20332 = true;
                            vec3 _8651;
                            do
                            {
                                vec3 _8655 = _6984 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8656 = dot(_8655, _6727);
                                float _8659 = dot(_8655, _8655) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8659 >= 0.0)
                                {
                                    _8651 = _6727;
                                    break;
                                }
                                _8651 = normalize(_8655 + (_6727 * ((-_8656) + sqrt(max((_8656 * _8656) - _8659, 0.0)))));
                                break;
                            } while(false);
                            _20331 = _8651;
                        }
                        _20318 = _20331;
                        _20319 = _20332;
                        break;
                    } while(false);
                    vec3 _8679 = vec3(_20318.xzy);
                    float _8694 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8696;
                    do
                    {
                        if (_20319)
                        {
                            _8696 = textureLod(tex14, _8679, _8694);
                            break;
                        }
                        _8696 = textureLod(tex10, _8679, _8694);
                        break;
                    } while(false);
                    vec3 _6728;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8716 = vec2(max(_7292, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20291 = _6727;
                        vec3 _20292 = _6760;
                        vec2 _20295 = _8716 * _8716;
                        vec3 _8723 = _6760 - (_6727 * dot(_6760, _6727));
                        float _8724 = length(_8723);
                        vec3 _8711;
                        if (_8724 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6727.z) < 0.89999997615814208984375)
                            {
                                _8711 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8711 = vec3(1.0, 0.0, 0.0);
                            }
                            _8711 = normalize(cross(cross(_6727, _8711), _6727));
                        }
                        else
                        {
                            _8711 = _8723 / vec3(_8724);
                        }
                        vec3 _8745 = cross(_6727, _8711);
                        int _6729 = 0;
                        _6728 = _8696.xyz;
                        vec3 _8755;
                        bool _8756;
                        vec3 _8757;
                        for (;;)
                        {
                            if (!(_6729 < 32))
                            {
                                break;
                            }
                            if (_6729 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8762 = SceneWater_1.gWaterLights.data[_6729].xyz - _6984;
                                float _8763 = length(_8762);
                                if (_8763 < 0.00999999977648258209228515625)
                                {
                                    _8755 = vec3(0.0);
                                    break;
                                }
                                vec3 _8768 = _8762 / vec3(_8763);
                                float _8770 = dot(_8768, _20291);
                                float _8774 = clamp(dot(_8768, _20292) * 20.0, 0.0, 1.0);
                                if (_8770 < 0.001000000047497451305389404296875)
                                {
                                    _8756 = true;
                                }
                                else
                                {
                                    _8756 = _8774 <= 0.0;
                                }
                                if (_8756)
                                {
                                    _8755 = vec3(0.0);
                                    break;
                                }
                                float _8786 = atan(SceneWater_1.gWaterLights.data[_6729].w / max(_8763, 5.0));
                                float _8787 = _8786 * _8786;
                                vec2 _8790 = _20295 + vec2(_8787);
                                vec2 _8797 = vec2(dot(_8768, _8745), dot(_8768, _8711)) / vec2(_8770);
                                float _8798 = _8797.x;
                                float _8800 = _8790.x;
                                float _8803 = _8797.y;
                                float _8805 = _8790.y;
                                float _8807 = (1.0 + ((_8798 * _8798) / _8800)) + ((_8803 * _8803) / _8805);
                                vec3 _8818 = SceneWater_1.gWaterLightColors.data[_6729].xyz * ((_8787 * _8774) / (((((sqrt(_8800 * _8805) * _8807) * _8807) * _8770) * _8770) * _8770));
                                if (max(_8818.x, max(_8818.y, _8818.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8755 = vec3(0.0);
                                    break;
                                }
                                vec3 _8827 = SceneWater_1.gWaterLights.data[_6729].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8828 = length(_8827);
                                if (_8828 > 0.00999999977648258209228515625)
                                {
                                    _8757 = _8818 * clamp(((textureLod(tex10, vec3((_8827 / vec3(_8828)).xzy), 0.0).w - _8828) / max(SceneWater_1.gWaterLightColors.data[_6729].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8757 = _8818;
                                }
                                _8755 = _8757;
                                break;
                            } while(false);
                            _6729++;
                            _6728 += _8755;
                            continue;
                        }
                    }
                    else
                    {
                        _6728 = _8696.xyz;
                    }
                    vec4 _8875;
                    do
                    {
                        if (_20355 <= 0.0)
                        {
                            _8875 = vec4(0.0);
                            break;
                        }
                        float _8892 = ((_7292 * SceneWater_1.gWaterSsr.fade.y) * _20354) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20353, 0.0500000007450580596923828125)));
                        vec3 _8876;
                        if (false)
                        {
                            float _8908 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8917 = clamp(log2(max(max(_8892, _8892 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8877 = 0;
                            _8876 = vec3(0.0);
                            vec3 _9174;
                            float _9329;
                            float _9346;
                            float _9363;
                            for (;;)
                            {
                                if (!(_8877 < 4))
                                {
                                    break;
                                }
                                vec2 _8938 = vec2(_20352.x, clamp(_20352.y + ((((float(_8877) + _7399) * 0.5) - 1.0) * _8892), SceneWater_1.gWaterSsr.viewport.y, _8908));
                                _9173 = false;
                                do
                                {
                                    float _9187 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20353, 0.0500000007450580596923828125)));
                                    vec2 _9190 = _8938 / SceneWater_1.gWaterSsr.target.xy;
                                    int _9175 = 0;
                                    float _9176 = _8917;
                                    float _9177 = 1.0;
                                    vec3 _9178 = vec3(0.0);
                                    vec2 _9192 = _8938 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_9175 < 8))
                                        {
                                            break;
                                        }
                                        if (_9176 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _9206 = _9176;
                                        vec4 _9207 = textureLod(tex11, _9190, _9206);
                                        float _9334 = (0.25 + (0.0500000007450580596923828125 * _20353)) + (exp2(_9206) * _9187);
                                        float _9336 = abs(_9207.w - _20353);
                                        if (_9336 < (2.0 * _9334))
                                        {
                                            _9329 = clamp(2.0 - (_9336 / _9334), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9329 = 0.0;
                                        }
                                        float _9214 = _9177;
                                        float _9215 = _9329 * _9214;
                                        vec3 _9219 = _9178 + (_9207.xyz * _9215);
                                        float _9221 = _9214 - _9215;
                                        if (_9221 <= 0.001000000047497451305389404296875)
                                        {
                                            _9173 = true;
                                            _9174 = _9219;
                                            break;
                                        }
                                        _9175++;
                                        _9176 -= 1.0;
                                        _9177 = _9221;
                                        _9178 = _9219;
                                        continue;
                                    }
                                    if (_9173)
                                    {
                                        break;
                                    }
                                    vec4 _9236 = textureLod(tex11, _9190, 0.0);
                                    vec4 _9179 = _9236;
                                    float _9351 = (0.25 + (0.0500000007450580596923828125 * _20353)) + _9187;
                                    float _9353 = abs(_9236.w - _20353);
                                    if (_9353 < (2.0 * _9351))
                                    {
                                        _9346 = clamp(2.0 - (_9353 / _9351), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9346 = 0.0;
                                    }
                                    if (_9346 < 1.0)
                                    {
                                        vec2 _9242 = floor(_9192);
                                        vec2 _9243 = _9192 - _9242;
                                        int _9180 = 0;
                                        vec3 _9182 = vec3(0.0);
                                        float _9181 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_9180 < 4))
                                            {
                                                break;
                                            }
                                            int _9252 = _9180;
                                            vec2 _9258 = vec2(float(_9252 & 1), float(_9252 >> 1));
                                            vec2 _9261 = (_9242 + _9258) + vec2(0.5);
                                            vec4 _9269 = texelFetch(tex11, ivec2(int(_9261.x), int(_9261.y)), 0);
                                            vec2 _9273 = mix(vec2(1.0) - _9243, _9243, _9258);
                                            float _9368 = (0.25 + (0.0500000007450580596923828125 * _20353)) + _9187;
                                            float _9370 = abs(_9269.w - _20353);
                                            if (_9370 < (2.0 * _9368))
                                            {
                                                _9363 = clamp(2.0 - (_9370 / _9368), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9363 = 0.0;
                                            }
                                            float _9279 = (_9273.x * _9273.y) * _9363;
                                            _9180++;
                                            _9182 += (_9269.xyz * _9279);
                                            _9181 += _9279;
                                            continue;
                                        }
                                        if (_9181 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9299 = _9179;
                                            vec3 _9302 = mix(_9182 / vec3(_9181), _9299.xyz, vec3(_9346));
                                            vec4 _20698 = _9299;
                                            _20698.x = _9302.x;
                                            _20698.y = _9302.y;
                                            _20698.z = _9302.z;
                                            _9179 = _20698;
                                        }
                                    }
                                    _9173 = true;
                                    _9174 = _9178 + (_9179.xyz * _9177);
                                    break;
                                } while(false);
                                _8877++;
                                _8876 += _9174;
                                continue;
                            }
                            _8876 *= vec3(0.25);
                        }
                        else
                        {
                            _8966 = false;
                            vec3 _8967;
                            do
                            {
                                float _8980 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20353, 0.0500000007450580596923828125)));
                                vec2 _8983 = _20352 / SceneWater_1.gWaterSsr.target.xy;
                                int _8968 = 0;
                                float _8969 = clamp(log2(max(_8892, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8970 = 1.0;
                                vec3 _8971 = vec3(0.0);
                                vec2 _8985 = _20352 - vec2(0.5);
                                float _9122;
                                for (;;)
                                {
                                    if (!(_8968 < 8))
                                    {
                                        break;
                                    }
                                    if (_8969 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8999 = _8969;
                                    vec4 _9000 = textureLod(tex11, _8983, _8999);
                                    float _9127 = (0.25 + (0.0500000007450580596923828125 * _20353)) + (exp2(_8999) * _8980);
                                    float _9129 = abs(_9000.w - _20353);
                                    if (_9129 < (2.0 * _9127))
                                    {
                                        _9122 = clamp(2.0 - (_9129 / _9127), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9122 = 0.0;
                                    }
                                    float _9007 = _8970;
                                    float _9008 = _9122 * _9007;
                                    vec3 _9012 = _8971 + (_9000.xyz * _9008);
                                    float _9014 = _9007 - _9008;
                                    if (_9014 <= 0.001000000047497451305389404296875)
                                    {
                                        _8966 = true;
                                        _8967 = _9012;
                                        break;
                                    }
                                    _8968++;
                                    _8969 -= 1.0;
                                    _8970 = _9014;
                                    _8971 = _9012;
                                    continue;
                                }
                                if (_8966)
                                {
                                    break;
                                }
                                vec4 _9029 = textureLod(tex11, _8983, 0.0);
                                vec4 _8972 = _9029;
                                float _9144 = (0.25 + (0.0500000007450580596923828125 * _20353)) + _8980;
                                float _9146 = abs(_9029.w - _20353);
                                float _9139;
                                if (_9146 < (2.0 * _9144))
                                {
                                    _9139 = clamp(2.0 - (_9146 / _9144), 0.0, 1.0);
                                }
                                else
                                {
                                    _9139 = 0.0;
                                }
                                if (_9139 < 1.0)
                                {
                                    vec2 _9035 = floor(_8985);
                                    vec2 _9036 = _8985 - _9035;
                                    int _8973 = 0;
                                    vec3 _8975 = vec3(0.0);
                                    float _8974 = 0.0;
                                    float _9156;
                                    for (;;)
                                    {
                                        if (!(_8973 < 4))
                                        {
                                            break;
                                        }
                                        int _9045 = _8973;
                                        vec2 _9051 = vec2(float(_9045 & 1), float(_9045 >> 1));
                                        vec2 _9054 = (_9035 + _9051) + vec2(0.5);
                                        vec4 _9062 = texelFetch(tex11, ivec2(int(_9054.x), int(_9054.y)), 0);
                                        vec2 _9066 = mix(vec2(1.0) - _9036, _9036, _9051);
                                        float _9161 = (0.25 + (0.0500000007450580596923828125 * _20353)) + _8980;
                                        float _9163 = abs(_9062.w - _20353);
                                        if (_9163 < (2.0 * _9161))
                                        {
                                            _9156 = clamp(2.0 - (_9163 / _9161), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9156 = 0.0;
                                        }
                                        float _9072 = (_9066.x * _9066.y) * _9156;
                                        _8973++;
                                        _8975 += (_9062.xyz * _9072);
                                        _8974 += _9072;
                                        continue;
                                    }
                                    if (_8974 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _9092 = _8972;
                                        vec3 _9095 = mix(_8975 / vec3(_8974), _9092.xyz, vec3(_9139));
                                        vec4 _20692 = _9092;
                                        _20692.x = _9095.x;
                                        _20692.y = _9095.y;
                                        _20692.z = _9095.z;
                                        _8972 = _20692;
                                    }
                                }
                                _8966 = true;
                                _8967 = _8971 + (_8972.xyz * _8970);
                                break;
                            } while(false);
                            _8876 = _8967;
                        }
                        _8875 = vec4(_8876, _20355);
                        break;
                    } while(false);
                    vec3 _9399;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9399 = _8875.xyz * _8875.w;
                            break;
                        }
                        _9399 = mix(_6728, _8875.xyz, vec3(_8875.w));
                        break;
                    } while(false);
                    float _6891 = 1.0 - clamp(dot(_6781, _6752), 0.0, 1.0);
                    float _6892 = _6891 * _6891;
                    float _6730;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6730 = 1.0;
                    }
                    else
                    {
                        _6730 = _5630.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6892) * _6892) * _6891), SceneWater_1.gWaterParams.y);
                    }
                    _5633 = max(_9399 - vec3(1.0), vec3(0.0)) * _6730;
                    vec3 _9455 = clamp(_9399, vec3(0.0), vec3(1.0));
                    vec3 _9423 = _9455 * 12.9200000762939453125;
                    vec3 _9427 = (pow(_9455, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9417;
                    if (_9455.x <= 0.003130800090730190277099609375)
                    {
                        _9417 = _9423.x;
                    }
                    else
                    {
                        _9417 = _9427.x;
                    }
                    float _9418;
                    if (_9455.y <= 0.003130800090730190277099609375)
                    {
                        _9418 = _9423.y;
                    }
                    else
                    {
                        _9418 = _9427.y;
                    }
                    float _9419;
                    if (_9455.z <= 0.003130800090730190277099609375)
                    {
                        _9419 = _9423.z;
                    }
                    else
                    {
                        _9419 = _9427.z;
                    }
                    _5630 = vec4(vec3(_9417, _9418, _9419), _6730);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6507 == 2)
                {
                    vec3 _9456;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9456 = vNormal.xyz;
                    }
                    else
                    {
                        _9456 = _5646;
                    }
                    if (dot(_9456, vView.xyz) > 0.0)
                    {
                        _9456 = -_9456;
                    }
                    vec3 _9660 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9696 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9700 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9704 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9705 = cross(_9700, _9704);
                    vec3 _9714 = vec3(dot(_9660, _9705), dot(_9660, cross(_9704, _9696)), dot(_9660, cross(_9696, _9700))) / vec3(dot(_9696, _9705));
                    vec3 _9481 = -vView.xyz;
                    vec3 _9805 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9809 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9813 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9814 = cross(_9809, _9813);
                    vec3 _9483 = normalize(vec3(dot(_9481, _9814), dot(_9481, cross(_9813, _9805)), dot(_9481, cross(_9805, _9809))) / vec3(dot(_9805, _9814)));
                    vec3 _9914 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9918 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9922 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9923 = cross(_9918, _9922);
                    vec3 _9486 = normalize(vec3(dot(_9456, _9923), dot(_9456, cross(_9922, _9914)), dot(_9456, cross(_9914, _9918))) / vec3(dot(_9914, _9923)));
                    vec3 _9491 = normalize(vec3(_9486.xy * 0.00999999977648258209228515625, _9486.z));
                    vec3 _9457;
                    if (abs(_9491.z) < 0.89999997615814208984375)
                    {
                        _9457 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9457 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9500 = normalize(cross(_9457, _9491));
                    vec2 _9504 = _6493 * SceneWater_1.gWaterParams.x;
                    vec3 _9512 = normalize((_9491 + (_9500 * _9504.x)) + (cross(_9491, _9500) * _9504.y));
                    vec3 _9514 = reflect(-_9483, _9512);
                    float _9515 = dot(_9514, _9491);
                    vec3 _9458;
                    if (_9515 < 0.0)
                    {
                        _9458 = normalize(_9514 - (_9491 * (2.0 * _9515)));
                    }
                    else
                    {
                        _9458 = _9514;
                    }
                    float _10022 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _10043 = vec4(_9714, 1.0);
                    vec3 _10051 = vec3(dot(_10043, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_10043, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_10043, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _10090 = _10051 + (vec3(dot(_9491, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9491, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9491, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_10051.z))));
                    vec3 _9539 = normalize(vec3(dot(_9458, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9458, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9458, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _10128 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20094;
                    float _20095;
                    float _20096;
                    float _20097;
                    float _20098;
                    do
                    {
                        vec2 _20130 = vec2(0.0);
                        float _20131 = 0.0;
                        float _20132 = 0.0;
                        float _20133 = 0.0;
                        float _20134 = 0.0;
                        bool _10150;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _10150 = true;
                        }
                        else
                        {
                            _10150 = _10022 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_10150)
                        {
                            _10150 = true;
                        }
                        else
                        {
                            _10150 = _10090.z <= 0.0500000007450580596923828125;
                        }
                        if (_10150)
                        {
                            _20094 = _20130;
                            _20095 = _20131;
                            _20096 = _20132;
                            _20097 = _20133;
                            _20098 = _20134;
                            break;
                        }
                        float _10205 = _9539.z;
                        float _10151;
                        if (_10205 < 0.0)
                        {
                            _10151 = min(SceneWater_1.gWaterSsr.params.z, (_10090.z - 0.0500000007450580596923828125) / (-_10205));
                        }
                        else
                        {
                            _10151 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_10151 <= 0.0)
                        {
                            _20094 = _20130;
                            _20095 = _20131;
                            _20096 = _20132;
                            _20097 = _20133;
                            _20098 = _20134;
                            break;
                        }
                        vec3 _10222 = _10090 + (_9539 * _10151);
                        float _10511 = _10090.z;
                        vec3 _10532 = vec3((((vec2(((_10090.x * SceneWater_1.gWaterSsr.projection.x) / _10511) + SceneWater_1.gWaterSsr.projection.z, -(((_10090.y * SceneWater_1.gWaterSsr.projection.y) / _10511) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10511);
                        float _10539 = _10222.z;
                        vec3 _10560 = vec3((((vec2(((_10222.x * SceneWater_1.gWaterSsr.projection.x) / _10539) + SceneWater_1.gWaterSsr.projection.z, -(((_10222.y * SceneWater_1.gWaterSsr.projection.y) / _10539) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10539);
                        vec2 _10232 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10234 = _10532.xy;
                        vec2 _10235 = _10560.xy - _10234;
                        float _10236 = length(_10235);
                        float _10564 = _10235.x;
                        float _10561;
                        if (_10564 > 0.0)
                        {
                            _10561 = min(1.0, (_10232.x - _10532.x) / _10564);
                        }
                        else
                        {
                            if (_10564 < 0.0)
                            {
                                _10561 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10532.x) / _10564);
                            }
                            else
                            {
                                _10561 = 1.0;
                            }
                        }
                        float _10583 = _10235.y;
                        if (_10583 > 0.0)
                        {
                            _10561 = min(_10561, (_10232.y - _10532.y) / _10583);
                        }
                        else
                        {
                            if (_10583 < 0.0)
                            {
                                _10561 = min(_10561, (SceneWater_1.gWaterSsr.viewport.y - _10532.y) / _10583);
                            }
                        }
                        float _10604 = max(_10561, 0.0);
                        if ((_10236 * _10604) < 1.5)
                        {
                            _20094 = _20130;
                            _20095 = _20131;
                            _20096 = _20132;
                            _20097 = _20133;
                            _20098 = _20134;
                            break;
                        }
                        int _10245 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _10154 = -1.0;
                        _10150 = true;
                        bool _10152 = false;
                        float _10155 = _10090.z;
                        float _10156 = 0.0;
                        bool _10153 = true;
                        float _10157 = 0.0;
                        int _10158 = 0;
                        int _10159 = 0;
                        float _10247 = _10532.z;
                        float _10252 = float(_10245);
                        float _10256 = _10560.z - _10247;
                        float _10160;
                        float _10161;
                        bool _10162;
                        bool _10163;
                        bool _10164;
                        bool _10165;
                        bool _10166;
                        bool _10167;
                        bool _10168;
                        bool _10172;
                        float _10173;
                        float _10174;
                        for (;;)
                        {
                            if (!(_10158 < 128))
                            {
                                _10160 = -1.0;
                                break;
                            }
                            if (_10159 >= _10245)
                            {
                                _10160 = -1.0;
                                break;
                            }
                            float _10275 = (((float(_10159) + 1.0) - _10128) / _10252) * _10604;
                            float _10277 = 1.0 / mix(_10247, _10560.z, _10275);
                            float _10280 = (_10154 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_10150)
                            {
                                _10162 = !_10152;
                            }
                            else
                            {
                                _10162 = false;
                            }
                            if (_10162)
                            {
                                _10163 = _10154 > 0.0;
                            }
                            else
                            {
                                _10163 = false;
                            }
                            if (_10163)
                            {
                                _10164 = _10155 < _10280;
                            }
                            else
                            {
                                _10164 = false;
                            }
                            if (_10164)
                            {
                                _10165 = _10280 < _10277;
                            }
                            else
                            {
                                _10165 = false;
                            }
                            if (_10165)
                            {
                                float _10310 = ((1.0 / _10280) - _10247) / _10256;
                                if (_10310 > _10156)
                                {
                                    _10166 = _10310 < _10275;
                                }
                                else
                                {
                                    _10166 = false;
                                }
                                if (_10166)
                                {
                                    _10160 = _10310;
                                    _10161 = _10280;
                                }
                                else
                                {
                                    _10160 = _10275;
                                    _10161 = _10277;
                                }
                            }
                            else
                            {
                                _10166 = _10165;
                                _10160 = _10275;
                                _10161 = _10277;
                            }
                            if (!_10166)
                            {
                                _10159++;
                            }
                            if ((_10160 * _10236) >= 1.5)
                            {
                                float _10332 = _10160;
                                vec2 _10334 = mix(_10234, _10560.xy, vec2(_10332));
                                vec4 _10614 = texelFetch(tex11, ivec2(int(_10334.x), int(_10334.y)), 0);
                                float _10616 = _10614.w;
                                float _10337 = _10161 - _10616;
                                if (_10337 > 0.0)
                                {
                                    _10167 = _10150;
                                }
                                else
                                {
                                    _10167 = false;
                                }
                                if (_10167)
                                {
                                    _10168 = _10337 < (SceneWater_1.gWaterSsr.params.y + abs(_10161 - _10155));
                                }
                                else
                                {
                                    _10168 = false;
                                }
                                if (_10168)
                                {
                                    float _10169 = _10156;
                                    float _10170 = _10160;
                                    int _10171 = 0;
                                    for (;;)
                                    {
                                        if (!(_10171 < 5))
                                        {
                                            break;
                                        }
                                        float _10368 = (_10169 + _10170) * 0.5;
                                        vec2 _10372 = mix(_10234, _10560.xy, vec2(_10368));
                                        if ((1.0 / mix(_10247, _10560.z, _10368)) > texelFetch(tex11, ivec2(int(_10372.x), int(_10372.y)), 0).w)
                                        {
                                            _10173 = _10169;
                                            _10174 = _10368;
                                        }
                                        else
                                        {
                                            _10173 = _10368;
                                            _10174 = _10170;
                                        }
                                        _10169 = _10173;
                                        _10170 = _10174;
                                        _10171++;
                                        continue;
                                    }
                                    float _10390 = 1.0 / mix(_10247, _10560.z, _10169);
                                    float _10393 = 1.0 / mix(_10247, _10560.z, _10170);
                                    vec2 _10398 = mix(_10234, _10560.xy, vec2(_10170));
                                    if ((_10393 - texelFetch(tex11, ivec2(int(_10398.x), int(_10398.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10393 - _10390)))
                                    {
                                        vec2 _10644 = mix(_10234, _10560.xy, vec2(_10169)) - vec2(0.5);
                                        vec2 _10645 = floor(_10644);
                                        vec2 _10646 = _10644 - _10645;
                                        vec2 _10648 = _10645 + vec2(0.5);
                                        vec2 _10650 = _10645 + vec2(1.5, 0.5);
                                        float _10652 = _10646.x;
                                        vec2 _10654 = _10645 + vec2(0.5, 1.5);
                                        vec2 _10656 = _10645 + vec2(1.5);
                                        float _10408 = _10390 - mix(mix(texelFetch(tex11, ivec2(int(_10648.x), int(_10648.y)), 0).w, texelFetch(tex11, ivec2(int(_10650.x), int(_10650.y)), 0).w, _10652), mix(texelFetch(tex11, ivec2(int(_10654.x), int(_10654.y)), 0).w, texelFetch(tex11, ivec2(int(_10656.x), int(_10656.y)), 0).w, _10652), _10646.y);
                                        vec2 _10712 = mix(_10234, _10560.xy, vec2(_10170)) - vec2(0.5);
                                        vec2 _10713 = floor(_10712);
                                        vec2 _10714 = _10712 - _10713;
                                        vec2 _10716 = _10713 + vec2(0.5);
                                        vec2 _10718 = _10713 + vec2(1.5, 0.5);
                                        float _10720 = _10714.x;
                                        vec2 _10722 = _10713 + vec2(0.5, 1.5);
                                        vec2 _10724 = _10713 + vec2(1.5);
                                        float _10413 = _10393 - mix(mix(texelFetch(tex11, ivec2(int(_10716.x), int(_10716.y)), 0).w, texelFetch(tex11, ivec2(int(_10718.x), int(_10718.y)), 0).w, _10720), mix(texelFetch(tex11, ivec2(int(_10722.x), int(_10722.y)), 0).w, texelFetch(tex11, ivec2(int(_10724.x), int(_10724.y)), 0).w, _10720), _10714.y);
                                        if (_10413 > _10408)
                                        {
                                            _10154 = max(_10169 + ((_10170 - _10169) * clamp((-_10408) / (_10413 - _10408), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _10154 = _10170;
                                        }
                                        _10160 = _10154;
                                        break;
                                    }
                                }
                                bool _10433 = _10337 <= 0.0;
                                if (_10153)
                                {
                                    _10172 = _10433;
                                }
                                else
                                {
                                    _10172 = false;
                                }
                                _10153 = _10172;
                                _10154 = _10616;
                                _10150 = _10433;
                            }
                            if (_10153)
                            {
                                _10157 = _10160;
                            }
                            _10152 = _10166;
                            _10155 = _10161;
                            _10156 = _10160;
                            _10158++;
                            continue;
                        }
                        if (_10160 < 0.0)
                        {
                            float _10783 = _10090.z;
                            float _10784 = _10222.z - _10783;
                            float _10777;
                            if (abs(_10784) > 9.9999997473787516355514526367188e-05)
                            {
                                _10777 = clamp(((1.0 / mix(_10247, _10560.z, _10157)) - _10783) / _10784, 0.0, 1.0);
                            }
                            else
                            {
                                _10777 = _10157;
                            }
                            float _10794 = _10777 * _10151;
                            _20134 = _10794;
                            _20094 = _20130;
                            _20095 = _20131;
                            _20096 = _20132;
                            _20097 = _20133;
                            _20098 = _10794;
                            break;
                        }
                        vec2 _20159 = mix(_10234, _10560.xy, vec2(_10160));
                        float _20160 = 1.0 / mix(_10247, _10560.z, _10160);
                        float _10801 = _10090.z;
                        float _10802 = _10222.z - _10801;
                        float _10795;
                        if (abs(_10802) > 9.9999997473787516355514526367188e-05)
                        {
                            _10795 = clamp(((1.0 / mix(_10247, _10560.z, _10160)) - _10801) / _10802, 0.0, 1.0);
                        }
                        else
                        {
                            _10795 = _10160;
                        }
                        float _10812 = _10795 * _10151;
                        float _20161 = _10812;
                        float _20163 = _10812;
                        vec2 _10479 = min(_20159 - SceneWater_1.gWaterSsr.viewport.xy, _10232 - _20159) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _10161 = clamp(min(_10479.x, _10479.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _10161 = 1.0;
                        }
                        _20094 = _20159;
                        _20095 = _20160;
                        _20096 = _20161;
                        _20097 = ((_10161 * clamp((_10205 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20161 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _10022));
                        _20098 = _20163;
                        break;
                    } while(false);
                    vec3 _20060;
                    bool _20061;
                    do
                    {
                        vec3 _20073 = _9458;
                        bool _20074 = false;
                        if (_20096 > 0.0)
                        {
                            vec3 _10826 = (_9714 + (_9458 * _20096)) - SceneWater_1.gWaterProbe.xyz;
                            float _10827 = length(_10826);
                            if (_10827 > 0.5)
                            {
                                vec3 _10831 = _10826 / vec3(_10827);
                                _20073 = _10831;
                                _20060 = _10831;
                                _20061 = _20074;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10859;
                            do
                            {
                                vec3 _10860 = _9714;
                                int _10869 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10869 == 1)
                                {
                                    vec3 _10879 = _10860;
                                    vec2 _10885 = abs(_10879.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10890 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10885.x, _10885.y));
                                    if (_10890 <= 0.0)
                                    {
                                        _10859 = _9458;
                                        break;
                                    }
                                    vec3 _10895 = _10860;
                                    _10895.z = clamp(_10895.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10860 = _10895;
                                    float _10861;
                                    if (abs(_9458.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10861 = _9458.x;
                                    }
                                    else
                                    {
                                        _10861 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10862;
                                    if (abs(_9458.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10862 = _9458.y;
                                    }
                                    else
                                    {
                                        _10862 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10863;
                                    if (abs(_9458.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10863 = _9458.z;
                                    }
                                    else
                                    {
                                        _10863 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10920 = _10861;
                                    vec3 _10923 = vec3(_10920, _10862, _10863);
                                    vec3 _10930 = max((SceneWater_1.gWaterBoxMax.xyz - _10860) / _10923, (SceneWater_1.gWaterBoxMin.xyz - _10860) / _10923);
                                    float _10935 = min(_10930.x, min(_10930.y, _10930.z));
                                    if (_10935 <= 0.0)
                                    {
                                        _10859 = _9458;
                                        break;
                                    }
                                    vec3 _10943 = normalize((_10860 + (_9458 * _10935)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9458.z > 0.0)
                                    {
                                        _10861 = _10890 * clamp((_10943.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10861 = _10890;
                                    }
                                    _10859 = normalize(mix(_9458, _10943, vec3(_10861)));
                                    break;
                                }
                                if (_10869 == 2)
                                {
                                    vec3 _10967;
                                    do
                                    {
                                        vec3 _10971 = _10860 - SceneWater_1.gWaterProbe.xyz;
                                        float _10972 = dot(_10971, _9458);
                                        float _10975 = dot(_10971, _10971) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10975 >= 0.0)
                                        {
                                            _10967 = _9458;
                                            break;
                                        }
                                        _10967 = normalize(_10971 + (_9458 * ((-_10972) + sqrt(max((_10972 * _10972) - _10975, 0.0)))));
                                        break;
                                    } while(false);
                                    _10859 = _10967;
                                    break;
                                }
                                _10859 = _9458;
                                break;
                            } while(false);
                            _20073 = _10859;
                            _20060 = _10859;
                            _20061 = _20074;
                            break;
                        }
                        _10990 = false;
                        vec3 _10816;
                        bool _10991;
                        do
                        {
                            _10816 = _9458;
                            float _11141 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _11005 = _9714 - SceneWater_1.gWaterProbe.xyz;
                            float _11007 = max(length(_11005), 0.5);
                            float _10992;
                            if (length(_11005) > 0.5)
                            {
                                _10992 = length(_11005) - textureLod(tex10, vec3(_11005.xzy), 0.0).w;
                            }
                            else
                            {
                                _10992 = -1.0;
                            }
                            float _10993;
                            if (_20098 > 0.0)
                            {
                                vec3 _11019 = _11005 + (_9458 * _20098);
                                vec3 _11172 = vec3(_11019.xzy);
                                vec3 _11174;
                                do
                                {
                                    vec3 _11178 = abs(_11172);
                                    float _11179 = _11178.x;
                                    float _11180 = _11178.y;
                                    float _11183 = max(_11179, max(_11180, _11178.z));
                                    vec3 _11185 = _11172 / vec3(_11183);
                                    vec3 _11200 = (((min(floor(((_11185 * 0.5) + vec3(0.5)) * _11141), vec3(_11141 - 1.0)) + vec3(0.5)) / vec3(_11141)) * 2.0) - vec3(1.0);
                                    if (_11179 >= _11183)
                                    {
                                        _11174 = vec3(_11185.x, _11200.yz);
                                        break;
                                    }
                                    if (_11180 >= _11183)
                                    {
                                        _11174 = vec3(_11200.x, _11185.y, _11200.z);
                                        break;
                                    }
                                    _11174 = vec3(_11200.xy, _11185.z);
                                    break;
                                } while(false);
                                _10992 = _20098;
                                _10993 = length(_11019) - textureLod(tex10, _11174, 0.0).w;
                            }
                            else
                            {
                                float _11016 = _10992;
                                _10992 = 0.0;
                                _10993 = _11016;
                            }
                            int _10994 = 1;
                            bool _10995;
                            float _11000;
                            vec3 _11238;
                            vec3 _11302;
                            for (;;)
                            {
                                bool _11024_ladder_break = false;
                                do
                                {
                                    if (!(_10994 <= 12))
                                    {
                                        _11024_ladder_break = true;
                                        break;
                                    }
                                    float _11033 = float(_10994) * 0.07916666567325592041015625;
                                    float _11036 = (_11007 * _11033) / (1.0 - _11033);
                                    if (_11036 <= _10992)
                                    {
                                        break;
                                    }
                                    vec3 _11042 = _11005 + (_9458 * _11036);
                                    vec3 _11236 = vec3(_11042.xzy);
                                    do
                                    {
                                        vec3 _11242 = abs(_11236);
                                        float _11243 = _11242.x;
                                        float _11244 = _11242.y;
                                        float _11247 = max(_11243, max(_11244, _11242.z));
                                        vec3 _11249 = _11236 / vec3(_11247);
                                        vec3 _11264 = (((min(floor(((_11249 * 0.5) + vec3(0.5)) * _11141), vec3(_11141 - 1.0)) + vec3(0.5)) / vec3(_11141)) * 2.0) - vec3(1.0);
                                        if (_11243 >= _11247)
                                        {
                                            _11238 = vec3(_11249.x, _11264.yz);
                                            break;
                                        }
                                        if (_11244 >= _11247)
                                        {
                                            _11238 = vec3(_11264.x, _11249.y, _11264.z);
                                            break;
                                        }
                                        _11238 = vec3(_11264.xy, _11249.z);
                                        break;
                                    } while(false);
                                    float _11230 = length(_11042) - textureLod(tex10, _11238, 0.0).w;
                                    if (_11230 >= 0.0)
                                    {
                                        _10995 = _10993 < 0.0;
                                    }
                                    else
                                    {
                                        _10995 = false;
                                    }
                                    if (_10995)
                                    {
                                        float _10996 = _10992;
                                        float _10997 = _11036;
                                        float _10998 = _11230;
                                        int _10999 = 0;
                                        for (;;)
                                        {
                                            if (!(_10999 < 5))
                                            {
                                                break;
                                            }
                                            float _11062 = _10997;
                                            float _11064 = (_10996 + _11062) * 0.5;
                                            vec3 _11066 = _11005 + (_9458 * _11064);
                                            vec3 _11300 = vec3(_11066.xzy);
                                            do
                                            {
                                                vec3 _11306 = abs(_11300);
                                                float _11307 = _11306.x;
                                                float _11308 = _11306.y;
                                                float _11311 = max(_11307, max(_11308, _11306.z));
                                                vec3 _11313 = _11300 / vec3(_11311);
                                                vec3 _11328 = (((min(floor(((_11313 * 0.5) + vec3(0.5)) * _11141), vec3(_11141 - 1.0)) + vec3(0.5)) / vec3(_11141)) * 2.0) - vec3(1.0);
                                                if (_11307 >= _11311)
                                                {
                                                    _11302 = vec3(_11313.x, _11328.yz);
                                                    break;
                                                }
                                                if (_11308 >= _11311)
                                                {
                                                    _11302 = vec3(_11328.x, _11313.y, _11328.z);
                                                    break;
                                                }
                                                _11302 = vec3(_11328.xy, _11313.z);
                                                break;
                                            } while(false);
                                            float _11294 = length(_11066) - textureLod(tex10, _11302, 0.0).w;
                                            if (_11294 >= 0.0)
                                            {
                                                _10997 = _11064;
                                                _10998 = _11294;
                                            }
                                            else
                                            {
                                                _10996 = _11064;
                                            }
                                            _10999++;
                                            continue;
                                        }
                                        vec3 _11080 = _11005 + (_9458 * _10997);
                                        if (_10998 <= ((0.5 + ((length(_11080) * 12.0) / _11141)) + (_10997 - _10996)))
                                        {
                                            vec3 _11095 = _11005 + (_9458 * _10996);
                                            float _11357 = length(_11095) - textureLod(tex10, vec3(_11095.xzy), 0.0).w;
                                            float _11372 = length(_11080) - textureLod(tex10, vec3(_11080.xzy), 0.0).w;
                                            if (_11372 > _11357)
                                            {
                                                _11000 = max(_10996 + ((_10997 - _10996) * clamp((-_11357) / (_11372 - _11357), -1.0, 2.0)), 0.5 * _10997);
                                            }
                                            else
                                            {
                                                _11000 = _10997;
                                            }
                                            _10816 = _11005 + (_9458 * _11000);
                                            _10990 = true;
                                            _10991 = true;
                                            _11024_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10992 = _11036;
                                    _10993 = _11230;
                                    break;
                                } while(false);
                                if (_11024_ladder_break)
                                {
                                    break;
                                }
                                _10994++;
                                continue;
                            }
                            if (_10990)
                            {
                                break;
                            }
                            _10990 = true;
                            _10991 = false;
                            break;
                        } while(false);
                        if (_10991)
                        {
                            vec3 _10846 = normalize(_10816);
                            _20073 = _10846;
                            _20060 = _10846;
                            _20061 = _20074;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20074 = true;
                            vec3 _11380;
                            do
                            {
                                vec3 _11384 = _9714 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11385 = dot(_11384, _9458);
                                float _11388 = dot(_11384, _11384) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11388 >= 0.0)
                                {
                                    _11380 = _9458;
                                    break;
                                }
                                _11380 = normalize(_11384 + (_9458 * ((-_11385) + sqrt(max((_11385 * _11385) - _11388, 0.0)))));
                                break;
                            } while(false);
                            _20073 = _11380;
                        }
                        _20060 = _20073;
                        _20061 = _20074;
                        break;
                    } while(false);
                    vec3 _11408 = vec3(_20060.xzy);
                    float _11423 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11425;
                    do
                    {
                        if (_20061)
                        {
                            _11425 = textureLod(tex14, _11408, _11423);
                            break;
                        }
                        _11425 = textureLod(tex10, _11408, _11423);
                        break;
                    } while(false);
                    vec3 _9459;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11445 = vec2(max(_10022, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20033 = _9458;
                        vec3 _20034 = _9491;
                        vec2 _20037 = _11445 * _11445;
                        vec3 _11452 = _9491 - (_9458 * dot(_9491, _9458));
                        float _11453 = length(_11452);
                        vec3 _11440;
                        if (_11453 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9458.z) < 0.89999997615814208984375)
                            {
                                _11440 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11440 = vec3(1.0, 0.0, 0.0);
                            }
                            _11440 = normalize(cross(cross(_9458, _11440), _9458));
                        }
                        else
                        {
                            _11440 = _11452 / vec3(_11453);
                        }
                        vec3 _11474 = cross(_9458, _11440);
                        int _9460 = 0;
                        _9459 = _11425.xyz;
                        vec3 _11484;
                        bool _11485;
                        vec3 _11486;
                        for (;;)
                        {
                            if (!(_9460 < 32))
                            {
                                break;
                            }
                            if (_9460 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11491 = SceneWater_1.gWaterLights.data[_9460].xyz - _9714;
                                float _11492 = length(_11491);
                                if (_11492 < 0.00999999977648258209228515625)
                                {
                                    _11484 = vec3(0.0);
                                    break;
                                }
                                vec3 _11497 = _11491 / vec3(_11492);
                                float _11499 = dot(_11497, _20033);
                                float _11503 = clamp(dot(_11497, _20034) * 20.0, 0.0, 1.0);
                                if (_11499 < 0.001000000047497451305389404296875)
                                {
                                    _11485 = true;
                                }
                                else
                                {
                                    _11485 = _11503 <= 0.0;
                                }
                                if (_11485)
                                {
                                    _11484 = vec3(0.0);
                                    break;
                                }
                                float _11515 = atan(SceneWater_1.gWaterLights.data[_9460].w / max(_11492, 5.0));
                                float _11516 = _11515 * _11515;
                                vec2 _11519 = _20037 + vec2(_11516);
                                vec2 _11526 = vec2(dot(_11497, _11474), dot(_11497, _11440)) / vec2(_11499);
                                float _11527 = _11526.x;
                                float _11529 = _11519.x;
                                float _11532 = _11526.y;
                                float _11534 = _11519.y;
                                float _11536 = (1.0 + ((_11527 * _11527) / _11529)) + ((_11532 * _11532) / _11534);
                                vec3 _11547 = SceneWater_1.gWaterLightColors.data[_9460].xyz * ((_11516 * _11503) / (((((sqrt(_11529 * _11534) * _11536) * _11536) * _11499) * _11499) * _11499));
                                if (max(_11547.x, max(_11547.y, _11547.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11484 = vec3(0.0);
                                    break;
                                }
                                vec3 _11556 = SceneWater_1.gWaterLights.data[_9460].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11557 = length(_11556);
                                if (_11557 > 0.00999999977648258209228515625)
                                {
                                    _11486 = _11547 * clamp(((textureLod(tex10, vec3((_11556 / vec3(_11557)).xzy), 0.0).w - _11557) / max(SceneWater_1.gWaterLightColors.data[_9460].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11486 = _11547;
                                }
                                _11484 = _11486;
                                break;
                            } while(false);
                            _9460++;
                            _9459 += _11484;
                            continue;
                        }
                    }
                    else
                    {
                        _9459 = _11425.xyz;
                    }
                    vec4 _11604;
                    do
                    {
                        if (_20097 <= 0.0)
                        {
                            _11604 = vec4(0.0);
                            break;
                        }
                        float _11621 = ((_10022 * SceneWater_1.gWaterSsr.fade.y) * _20096) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20095, 0.0500000007450580596923828125)));
                        vec3 _11605;
                        if (false)
                        {
                            float _11637 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11646 = clamp(log2(max(max(_11621, _11621 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11606 = 0;
                            _11605 = vec3(0.0);
                            vec3 _11903;
                            float _12058;
                            float _12075;
                            float _12092;
                            for (;;)
                            {
                                if (!(_11606 < 4))
                                {
                                    break;
                                }
                                vec2 _11667 = vec2(_20094.x, clamp(_20094.y + ((((float(_11606) + _10128) * 0.5) - 1.0) * _11621), SceneWater_1.gWaterSsr.viewport.y, _11637));
                                _11902 = false;
                                do
                                {
                                    float _11916 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20095, 0.0500000007450580596923828125)));
                                    vec2 _11919 = _11667 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11904 = 0;
                                    float _11905 = _11646;
                                    float _11906 = 1.0;
                                    vec3 _11907 = vec3(0.0);
                                    vec2 _11921 = _11667 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11904 < 8))
                                        {
                                            break;
                                        }
                                        if (_11905 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11935 = _11905;
                                        vec4 _11936 = textureLod(tex11, _11919, _11935);
                                        float _12063 = (0.25 + (0.0500000007450580596923828125 * _20095)) + (exp2(_11935) * _11916);
                                        float _12065 = abs(_11936.w - _20095);
                                        if (_12065 < (2.0 * _12063))
                                        {
                                            _12058 = clamp(2.0 - (_12065 / _12063), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12058 = 0.0;
                                        }
                                        float _11943 = _11906;
                                        float _11944 = _12058 * _11943;
                                        vec3 _11948 = _11907 + (_11936.xyz * _11944);
                                        float _11950 = _11943 - _11944;
                                        if (_11950 <= 0.001000000047497451305389404296875)
                                        {
                                            _11902 = true;
                                            _11903 = _11948;
                                            break;
                                        }
                                        _11904++;
                                        _11905 -= 1.0;
                                        _11906 = _11950;
                                        _11907 = _11948;
                                        continue;
                                    }
                                    if (_11902)
                                    {
                                        break;
                                    }
                                    vec4 _11965 = textureLod(tex11, _11919, 0.0);
                                    vec4 _11908 = _11965;
                                    float _12080 = (0.25 + (0.0500000007450580596923828125 * _20095)) + _11916;
                                    float _12082 = abs(_11965.w - _20095);
                                    if (_12082 < (2.0 * _12080))
                                    {
                                        _12075 = clamp(2.0 - (_12082 / _12080), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12075 = 0.0;
                                    }
                                    if (_12075 < 1.0)
                                    {
                                        vec2 _11971 = floor(_11921);
                                        vec2 _11972 = _11921 - _11971;
                                        int _11909 = 0;
                                        vec3 _11911 = vec3(0.0);
                                        float _11910 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11909 < 4))
                                            {
                                                break;
                                            }
                                            int _11981 = _11909;
                                            vec2 _11987 = vec2(float(_11981 & 1), float(_11981 >> 1));
                                            vec2 _11990 = (_11971 + _11987) + vec2(0.5);
                                            vec4 _11998 = texelFetch(tex11, ivec2(int(_11990.x), int(_11990.y)), 0);
                                            vec2 _12002 = mix(vec2(1.0) - _11972, _11972, _11987);
                                            float _12097 = (0.25 + (0.0500000007450580596923828125 * _20095)) + _11916;
                                            float _12099 = abs(_11998.w - _20095);
                                            if (_12099 < (2.0 * _12097))
                                            {
                                                _12092 = clamp(2.0 - (_12099 / _12097), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _12092 = 0.0;
                                            }
                                            float _12008 = (_12002.x * _12002.y) * _12092;
                                            _11909++;
                                            _11911 += (_11998.xyz * _12008);
                                            _11910 += _12008;
                                            continue;
                                        }
                                        if (_11910 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _12028 = _11908;
                                            vec3 _12031 = mix(_11911 / vec3(_11910), _12028.xyz, vec3(_12075));
                                            vec4 _20712 = _12028;
                                            _20712.x = _12031.x;
                                            _20712.y = _12031.y;
                                            _20712.z = _12031.z;
                                            _11908 = _20712;
                                        }
                                    }
                                    _11902 = true;
                                    _11903 = _11907 + (_11908.xyz * _11906);
                                    break;
                                } while(false);
                                _11606++;
                                _11605 += _11903;
                                continue;
                            }
                            _11605 *= vec3(0.25);
                        }
                        else
                        {
                            _11695 = false;
                            vec3 _11696;
                            do
                            {
                                float _11709 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20095, 0.0500000007450580596923828125)));
                                vec2 _11712 = _20094 / SceneWater_1.gWaterSsr.target.xy;
                                int _11697 = 0;
                                float _11698 = clamp(log2(max(_11621, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11699 = 1.0;
                                vec3 _11700 = vec3(0.0);
                                vec2 _11714 = _20094 - vec2(0.5);
                                float _11851;
                                for (;;)
                                {
                                    if (!(_11697 < 8))
                                    {
                                        break;
                                    }
                                    if (_11698 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11728 = _11698;
                                    vec4 _11729 = textureLod(tex11, _11712, _11728);
                                    float _11856 = (0.25 + (0.0500000007450580596923828125 * _20095)) + (exp2(_11728) * _11709);
                                    float _11858 = abs(_11729.w - _20095);
                                    if (_11858 < (2.0 * _11856))
                                    {
                                        _11851 = clamp(2.0 - (_11858 / _11856), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11851 = 0.0;
                                    }
                                    float _11736 = _11699;
                                    float _11737 = _11851 * _11736;
                                    vec3 _11741 = _11700 + (_11729.xyz * _11737);
                                    float _11743 = _11736 - _11737;
                                    if (_11743 <= 0.001000000047497451305389404296875)
                                    {
                                        _11695 = true;
                                        _11696 = _11741;
                                        break;
                                    }
                                    _11697++;
                                    _11698 -= 1.0;
                                    _11699 = _11743;
                                    _11700 = _11741;
                                    continue;
                                }
                                if (_11695)
                                {
                                    break;
                                }
                                vec4 _11758 = textureLod(tex11, _11712, 0.0);
                                vec4 _11701 = _11758;
                                float _11873 = (0.25 + (0.0500000007450580596923828125 * _20095)) + _11709;
                                float _11875 = abs(_11758.w - _20095);
                                float _11868;
                                if (_11875 < (2.0 * _11873))
                                {
                                    _11868 = clamp(2.0 - (_11875 / _11873), 0.0, 1.0);
                                }
                                else
                                {
                                    _11868 = 0.0;
                                }
                                if (_11868 < 1.0)
                                {
                                    vec2 _11764 = floor(_11714);
                                    vec2 _11765 = _11714 - _11764;
                                    int _11702 = 0;
                                    vec3 _11704 = vec3(0.0);
                                    float _11703 = 0.0;
                                    float _11885;
                                    for (;;)
                                    {
                                        if (!(_11702 < 4))
                                        {
                                            break;
                                        }
                                        int _11774 = _11702;
                                        vec2 _11780 = vec2(float(_11774 & 1), float(_11774 >> 1));
                                        vec2 _11783 = (_11764 + _11780) + vec2(0.5);
                                        vec4 _11791 = texelFetch(tex11, ivec2(int(_11783.x), int(_11783.y)), 0);
                                        vec2 _11795 = mix(vec2(1.0) - _11765, _11765, _11780);
                                        float _11890 = (0.25 + (0.0500000007450580596923828125 * _20095)) + _11709;
                                        float _11892 = abs(_11791.w - _20095);
                                        if (_11892 < (2.0 * _11890))
                                        {
                                            _11885 = clamp(2.0 - (_11892 / _11890), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11885 = 0.0;
                                        }
                                        float _11801 = (_11795.x * _11795.y) * _11885;
                                        _11702++;
                                        _11704 += (_11791.xyz * _11801);
                                        _11703 += _11801;
                                        continue;
                                    }
                                    if (_11703 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11821 = _11701;
                                        vec3 _11824 = mix(_11704 / vec3(_11703), _11821.xyz, vec3(_11868));
                                        vec4 _20706 = _11821;
                                        _20706.x = _11824.x;
                                        _20706.y = _11824.y;
                                        _20706.z = _11824.z;
                                        _11701 = _20706;
                                    }
                                }
                                _11695 = true;
                                _11696 = _11700 + (_11701.xyz * _11699);
                                break;
                            } while(false);
                            _11605 = _11696;
                        }
                        _11604 = vec4(_11605, _20097);
                        break;
                    } while(false);
                    vec3 _12128;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _12128 = _11604.xyz * _11604.w;
                            break;
                        }
                        _12128 = mix(_9459, _11604.xyz, vec3(_11604.w));
                        break;
                    } while(false);
                    float _9622 = 1.0 - clamp(dot(_9512, _9483), 0.0, 1.0);
                    float _9623 = _9622 * _9622;
                    float _9461;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9461 = 1.0;
                    }
                    else
                    {
                        _9461 = _5631.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9623) * _9623) * _9622), SceneWater_1.gWaterParams.y);
                    }
                    _5633 = max(_12128 - vec3(1.0), vec3(0.0)) * _9461;
                    vec3 _12184 = clamp(_12128, vec3(0.0), vec3(1.0));
                    vec3 _12152 = _12184 * 12.9200000762939453125;
                    vec3 _12156 = (pow(_12184, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _12146;
                    if (_12184.x <= 0.003130800090730190277099609375)
                    {
                        _12146 = _12152.x;
                    }
                    else
                    {
                        _12146 = _12156.x;
                    }
                    float _12147;
                    if (_12184.y <= 0.003130800090730190277099609375)
                    {
                        _12147 = _12152.y;
                    }
                    else
                    {
                        _12147 = _12156.y;
                    }
                    float _12148;
                    if (_12184.z <= 0.003130800090730190277099609375)
                    {
                        _12148 = _12152.z;
                    }
                    else
                    {
                        _12148 = _12156.z;
                    }
                    _5631 = vec4(vec3(_12146, _12147, _12148), _9461);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6507 == 3)
                {
                    vec3 _12185;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _12185 = vNormal.xyz;
                    }
                    else
                    {
                        _12185 = _5646;
                    }
                    if (dot(_12185, vView.xyz) > 0.0)
                    {
                        _12185 = -_12185;
                    }
                    vec3 _12389 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12425 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12429 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12433 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12434 = cross(_12429, _12433);
                    vec3 _12443 = vec3(dot(_12389, _12434), dot(_12389, cross(_12433, _12425)), dot(_12389, cross(_12425, _12429))) / vec3(dot(_12425, _12434));
                    vec3 _12210 = -vView.xyz;
                    vec3 _12534 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12538 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12542 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12543 = cross(_12538, _12542);
                    vec3 _12212 = normalize(vec3(dot(_12210, _12543), dot(_12210, cross(_12542, _12534)), dot(_12210, cross(_12534, _12538))) / vec3(dot(_12534, _12543)));
                    vec3 _12643 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12647 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12651 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12652 = cross(_12647, _12651);
                    vec3 _12215 = normalize(vec3(dot(_12185, _12652), dot(_12185, cross(_12651, _12643)), dot(_12185, cross(_12643, _12647))) / vec3(dot(_12643, _12652)));
                    vec3 _12220 = normalize(vec3(_12215.xy * 0.00999999977648258209228515625, _12215.z));
                    vec3 _12186;
                    if (abs(_12220.z) < 0.89999997615814208984375)
                    {
                        _12186 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _12186 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _12229 = normalize(cross(_12186, _12220));
                    vec2 _12233 = _6494 * SceneWater_1.gWaterParams.x;
                    vec3 _12241 = normalize((_12220 + (_12229 * _12233.x)) + (cross(_12220, _12229) * _12233.y));
                    vec3 _12243 = reflect(-_12212, _12241);
                    float _12244 = dot(_12243, _12220);
                    vec3 _12187;
                    if (_12244 < 0.0)
                    {
                        _12187 = normalize(_12243 - (_12220 * (2.0 * _12244)));
                    }
                    else
                    {
                        _12187 = _12243;
                    }
                    float _12751 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12772 = vec4(_12443, 1.0);
                    vec3 _12780 = vec3(dot(_12772, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12772, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12772, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12819 = _12780 + (vec3(dot(_12220, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12220, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12220, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12780.z))));
                    vec3 _12268 = normalize(vec3(dot(_12187, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12187, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12187, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12857 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19836;
                    float _19837;
                    float _19838;
                    float _19839;
                    float _19840;
                    do
                    {
                        vec2 _19872 = vec2(0.0);
                        float _19873 = 0.0;
                        float _19874 = 0.0;
                        float _19875 = 0.0;
                        float _19876 = 0.0;
                        bool _12879;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12879 = true;
                        }
                        else
                        {
                            _12879 = _12751 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12879)
                        {
                            _12879 = true;
                        }
                        else
                        {
                            _12879 = _12819.z <= 0.0500000007450580596923828125;
                        }
                        if (_12879)
                        {
                            _19836 = _19872;
                            _19837 = _19873;
                            _19838 = _19874;
                            _19839 = _19875;
                            _19840 = _19876;
                            break;
                        }
                        float _12934 = _12268.z;
                        float _12880;
                        if (_12934 < 0.0)
                        {
                            _12880 = min(SceneWater_1.gWaterSsr.params.z, (_12819.z - 0.0500000007450580596923828125) / (-_12934));
                        }
                        else
                        {
                            _12880 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12880 <= 0.0)
                        {
                            _19836 = _19872;
                            _19837 = _19873;
                            _19838 = _19874;
                            _19839 = _19875;
                            _19840 = _19876;
                            break;
                        }
                        vec3 _12951 = _12819 + (_12268 * _12880);
                        float _13240 = _12819.z;
                        vec3 _13261 = vec3((((vec2(((_12819.x * SceneWater_1.gWaterSsr.projection.x) / _13240) + SceneWater_1.gWaterSsr.projection.z, -(((_12819.y * SceneWater_1.gWaterSsr.projection.y) / _13240) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13240);
                        float _13268 = _12951.z;
                        vec3 _13289 = vec3((((vec2(((_12951.x * SceneWater_1.gWaterSsr.projection.x) / _13268) + SceneWater_1.gWaterSsr.projection.z, -(((_12951.y * SceneWater_1.gWaterSsr.projection.y) / _13268) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13268);
                        vec2 _12961 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12963 = _13261.xy;
                        vec2 _12964 = _13289.xy - _12963;
                        float _12965 = length(_12964);
                        float _13293 = _12964.x;
                        float _13290;
                        if (_13293 > 0.0)
                        {
                            _13290 = min(1.0, (_12961.x - _13261.x) / _13293);
                        }
                        else
                        {
                            if (_13293 < 0.0)
                            {
                                _13290 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13261.x) / _13293);
                            }
                            else
                            {
                                _13290 = 1.0;
                            }
                        }
                        float _13312 = _12964.y;
                        if (_13312 > 0.0)
                        {
                            _13290 = min(_13290, (_12961.y - _13261.y) / _13312);
                        }
                        else
                        {
                            if (_13312 < 0.0)
                            {
                                _13290 = min(_13290, (SceneWater_1.gWaterSsr.viewport.y - _13261.y) / _13312);
                            }
                        }
                        float _13333 = max(_13290, 0.0);
                        if ((_12965 * _13333) < 1.5)
                        {
                            _19836 = _19872;
                            _19837 = _19873;
                            _19838 = _19874;
                            _19839 = _19875;
                            _19840 = _19876;
                            break;
                        }
                        int _12974 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12883 = -1.0;
                        _12879 = true;
                        bool _12881 = false;
                        float _12884 = _12819.z;
                        float _12885 = 0.0;
                        bool _12882 = true;
                        float _12886 = 0.0;
                        int _12887 = 0;
                        int _12888 = 0;
                        float _12976 = _13261.z;
                        float _12981 = float(_12974);
                        float _12985 = _13289.z - _12976;
                        float _12889;
                        float _12890;
                        bool _12891;
                        bool _12892;
                        bool _12893;
                        bool _12894;
                        bool _12895;
                        bool _12896;
                        bool _12897;
                        bool _12901;
                        float _12902;
                        float _12903;
                        for (;;)
                        {
                            if (!(_12887 < 128))
                            {
                                _12889 = -1.0;
                                break;
                            }
                            if (_12888 >= _12974)
                            {
                                _12889 = -1.0;
                                break;
                            }
                            float _13004 = (((float(_12888) + 1.0) - _12857) / _12981) * _13333;
                            float _13006 = 1.0 / mix(_12976, _13289.z, _13004);
                            float _13009 = (_12883 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12879)
                            {
                                _12891 = !_12881;
                            }
                            else
                            {
                                _12891 = false;
                            }
                            if (_12891)
                            {
                                _12892 = _12883 > 0.0;
                            }
                            else
                            {
                                _12892 = false;
                            }
                            if (_12892)
                            {
                                _12893 = _12884 < _13009;
                            }
                            else
                            {
                                _12893 = false;
                            }
                            if (_12893)
                            {
                                _12894 = _13009 < _13006;
                            }
                            else
                            {
                                _12894 = false;
                            }
                            if (_12894)
                            {
                                float _13039 = ((1.0 / _13009) - _12976) / _12985;
                                if (_13039 > _12885)
                                {
                                    _12895 = _13039 < _13004;
                                }
                                else
                                {
                                    _12895 = false;
                                }
                                if (_12895)
                                {
                                    _12889 = _13039;
                                    _12890 = _13009;
                                }
                                else
                                {
                                    _12889 = _13004;
                                    _12890 = _13006;
                                }
                            }
                            else
                            {
                                _12895 = _12894;
                                _12889 = _13004;
                                _12890 = _13006;
                            }
                            if (!_12895)
                            {
                                _12888++;
                            }
                            if ((_12889 * _12965) >= 1.5)
                            {
                                float _13061 = _12889;
                                vec2 _13063 = mix(_12963, _13289.xy, vec2(_13061));
                                vec4 _13343 = texelFetch(tex11, ivec2(int(_13063.x), int(_13063.y)), 0);
                                float _13345 = _13343.w;
                                float _13066 = _12890 - _13345;
                                if (_13066 > 0.0)
                                {
                                    _12896 = _12879;
                                }
                                else
                                {
                                    _12896 = false;
                                }
                                if (_12896)
                                {
                                    _12897 = _13066 < (SceneWater_1.gWaterSsr.params.y + abs(_12890 - _12884));
                                }
                                else
                                {
                                    _12897 = false;
                                }
                                if (_12897)
                                {
                                    float _12898 = _12885;
                                    float _12899 = _12889;
                                    int _12900 = 0;
                                    for (;;)
                                    {
                                        if (!(_12900 < 5))
                                        {
                                            break;
                                        }
                                        float _13097 = (_12898 + _12899) * 0.5;
                                        vec2 _13101 = mix(_12963, _13289.xy, vec2(_13097));
                                        if ((1.0 / mix(_12976, _13289.z, _13097)) > texelFetch(tex11, ivec2(int(_13101.x), int(_13101.y)), 0).w)
                                        {
                                            _12902 = _12898;
                                            _12903 = _13097;
                                        }
                                        else
                                        {
                                            _12902 = _13097;
                                            _12903 = _12899;
                                        }
                                        _12898 = _12902;
                                        _12899 = _12903;
                                        _12900++;
                                        continue;
                                    }
                                    float _13119 = 1.0 / mix(_12976, _13289.z, _12898);
                                    float _13122 = 1.0 / mix(_12976, _13289.z, _12899);
                                    vec2 _13127 = mix(_12963, _13289.xy, vec2(_12899));
                                    if ((_13122 - texelFetch(tex11, ivec2(int(_13127.x), int(_13127.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_13122 - _13119)))
                                    {
                                        vec2 _13373 = mix(_12963, _13289.xy, vec2(_12898)) - vec2(0.5);
                                        vec2 _13374 = floor(_13373);
                                        vec2 _13375 = _13373 - _13374;
                                        vec2 _13377 = _13374 + vec2(0.5);
                                        vec2 _13379 = _13374 + vec2(1.5, 0.5);
                                        float _13381 = _13375.x;
                                        vec2 _13383 = _13374 + vec2(0.5, 1.5);
                                        vec2 _13385 = _13374 + vec2(1.5);
                                        float _13137 = _13119 - mix(mix(texelFetch(tex11, ivec2(int(_13377.x), int(_13377.y)), 0).w, texelFetch(tex11, ivec2(int(_13379.x), int(_13379.y)), 0).w, _13381), mix(texelFetch(tex11, ivec2(int(_13383.x), int(_13383.y)), 0).w, texelFetch(tex11, ivec2(int(_13385.x), int(_13385.y)), 0).w, _13381), _13375.y);
                                        vec2 _13441 = mix(_12963, _13289.xy, vec2(_12899)) - vec2(0.5);
                                        vec2 _13442 = floor(_13441);
                                        vec2 _13443 = _13441 - _13442;
                                        vec2 _13445 = _13442 + vec2(0.5);
                                        vec2 _13447 = _13442 + vec2(1.5, 0.5);
                                        float _13449 = _13443.x;
                                        vec2 _13451 = _13442 + vec2(0.5, 1.5);
                                        vec2 _13453 = _13442 + vec2(1.5);
                                        float _13142 = _13122 - mix(mix(texelFetch(tex11, ivec2(int(_13445.x), int(_13445.y)), 0).w, texelFetch(tex11, ivec2(int(_13447.x), int(_13447.y)), 0).w, _13449), mix(texelFetch(tex11, ivec2(int(_13451.x), int(_13451.y)), 0).w, texelFetch(tex11, ivec2(int(_13453.x), int(_13453.y)), 0).w, _13449), _13443.y);
                                        if (_13142 > _13137)
                                        {
                                            _12883 = max(_12898 + ((_12899 - _12898) * clamp((-_13137) / (_13142 - _13137), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12883 = _12899;
                                        }
                                        _12889 = _12883;
                                        break;
                                    }
                                }
                                bool _13162 = _13066 <= 0.0;
                                if (_12882)
                                {
                                    _12901 = _13162;
                                }
                                else
                                {
                                    _12901 = false;
                                }
                                _12882 = _12901;
                                _12883 = _13345;
                                _12879 = _13162;
                            }
                            if (_12882)
                            {
                                _12886 = _12889;
                            }
                            _12881 = _12895;
                            _12884 = _12890;
                            _12885 = _12889;
                            _12887++;
                            continue;
                        }
                        if (_12889 < 0.0)
                        {
                            float _13512 = _12819.z;
                            float _13513 = _12951.z - _13512;
                            float _13506;
                            if (abs(_13513) > 9.9999997473787516355514526367188e-05)
                            {
                                _13506 = clamp(((1.0 / mix(_12976, _13289.z, _12886)) - _13512) / _13513, 0.0, 1.0);
                            }
                            else
                            {
                                _13506 = _12886;
                            }
                            float _13523 = _13506 * _12880;
                            _19876 = _13523;
                            _19836 = _19872;
                            _19837 = _19873;
                            _19838 = _19874;
                            _19839 = _19875;
                            _19840 = _13523;
                            break;
                        }
                        vec2 _19901 = mix(_12963, _13289.xy, vec2(_12889));
                        float _19902 = 1.0 / mix(_12976, _13289.z, _12889);
                        float _13530 = _12819.z;
                        float _13531 = _12951.z - _13530;
                        float _13524;
                        if (abs(_13531) > 9.9999997473787516355514526367188e-05)
                        {
                            _13524 = clamp(((1.0 / mix(_12976, _13289.z, _12889)) - _13530) / _13531, 0.0, 1.0);
                        }
                        else
                        {
                            _13524 = _12889;
                        }
                        float _13541 = _13524 * _12880;
                        float _19903 = _13541;
                        float _19905 = _13541;
                        vec2 _13208 = min(_19901 - SceneWater_1.gWaterSsr.viewport.xy, _12961 - _19901) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12890 = clamp(min(_13208.x, _13208.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12890 = 1.0;
                        }
                        _19836 = _19901;
                        _19837 = _19902;
                        _19838 = _19903;
                        _19839 = ((_12890 * clamp((_12934 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19903 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12751));
                        _19840 = _19905;
                        break;
                    } while(false);
                    vec3 _19802;
                    bool _19803;
                    do
                    {
                        vec3 _19815 = _12187;
                        bool _19816 = false;
                        if (_19838 > 0.0)
                        {
                            vec3 _13555 = (_12443 + (_12187 * _19838)) - SceneWater_1.gWaterProbe.xyz;
                            float _13556 = length(_13555);
                            if (_13556 > 0.5)
                            {
                                vec3 _13560 = _13555 / vec3(_13556);
                                _19815 = _13560;
                                _19802 = _13560;
                                _19803 = _19816;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13588;
                            do
                            {
                                vec3 _13589 = _12443;
                                int _13598 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13598 == 1)
                                {
                                    vec3 _13608 = _13589;
                                    vec2 _13614 = abs(_13608.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13619 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13614.x, _13614.y));
                                    if (_13619 <= 0.0)
                                    {
                                        _13588 = _12187;
                                        break;
                                    }
                                    vec3 _13624 = _13589;
                                    _13624.z = clamp(_13624.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13589 = _13624;
                                    float _13590;
                                    if (abs(_12187.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13590 = _12187.x;
                                    }
                                    else
                                    {
                                        _13590 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13591;
                                    if (abs(_12187.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13591 = _12187.y;
                                    }
                                    else
                                    {
                                        _13591 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13592;
                                    if (abs(_12187.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13592 = _12187.z;
                                    }
                                    else
                                    {
                                        _13592 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13649 = _13590;
                                    vec3 _13652 = vec3(_13649, _13591, _13592);
                                    vec3 _13659 = max((SceneWater_1.gWaterBoxMax.xyz - _13589) / _13652, (SceneWater_1.gWaterBoxMin.xyz - _13589) / _13652);
                                    float _13664 = min(_13659.x, min(_13659.y, _13659.z));
                                    if (_13664 <= 0.0)
                                    {
                                        _13588 = _12187;
                                        break;
                                    }
                                    vec3 _13672 = normalize((_13589 + (_12187 * _13664)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_12187.z > 0.0)
                                    {
                                        _13590 = _13619 * clamp((_13672.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13590 = _13619;
                                    }
                                    _13588 = normalize(mix(_12187, _13672, vec3(_13590)));
                                    break;
                                }
                                if (_13598 == 2)
                                {
                                    vec3 _13696;
                                    do
                                    {
                                        vec3 _13700 = _13589 - SceneWater_1.gWaterProbe.xyz;
                                        float _13701 = dot(_13700, _12187);
                                        float _13704 = dot(_13700, _13700) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13704 >= 0.0)
                                        {
                                            _13696 = _12187;
                                            break;
                                        }
                                        _13696 = normalize(_13700 + (_12187 * ((-_13701) + sqrt(max((_13701 * _13701) - _13704, 0.0)))));
                                        break;
                                    } while(false);
                                    _13588 = _13696;
                                    break;
                                }
                                _13588 = _12187;
                                break;
                            } while(false);
                            _19815 = _13588;
                            _19802 = _13588;
                            _19803 = _19816;
                            break;
                        }
                        _13719 = false;
                        vec3 _13545;
                        bool _13720;
                        do
                        {
                            _13545 = _12187;
                            float _13870 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13734 = _12443 - SceneWater_1.gWaterProbe.xyz;
                            float _13736 = max(length(_13734), 0.5);
                            float _13721;
                            if (length(_13734) > 0.5)
                            {
                                _13721 = length(_13734) - textureLod(tex10, vec3(_13734.xzy), 0.0).w;
                            }
                            else
                            {
                                _13721 = -1.0;
                            }
                            float _13722;
                            if (_19840 > 0.0)
                            {
                                vec3 _13748 = _13734 + (_12187 * _19840);
                                vec3 _13901 = vec3(_13748.xzy);
                                vec3 _13903;
                                do
                                {
                                    vec3 _13907 = abs(_13901);
                                    float _13908 = _13907.x;
                                    float _13909 = _13907.y;
                                    float _13912 = max(_13908, max(_13909, _13907.z));
                                    vec3 _13914 = _13901 / vec3(_13912);
                                    vec3 _13929 = (((min(floor(((_13914 * 0.5) + vec3(0.5)) * _13870), vec3(_13870 - 1.0)) + vec3(0.5)) / vec3(_13870)) * 2.0) - vec3(1.0);
                                    if (_13908 >= _13912)
                                    {
                                        _13903 = vec3(_13914.x, _13929.yz);
                                        break;
                                    }
                                    if (_13909 >= _13912)
                                    {
                                        _13903 = vec3(_13929.x, _13914.y, _13929.z);
                                        break;
                                    }
                                    _13903 = vec3(_13929.xy, _13914.z);
                                    break;
                                } while(false);
                                _13721 = _19840;
                                _13722 = length(_13748) - textureLod(tex10, _13903, 0.0).w;
                            }
                            else
                            {
                                float _13745 = _13721;
                                _13721 = 0.0;
                                _13722 = _13745;
                            }
                            int _13723 = 1;
                            bool _13724;
                            float _13729;
                            vec3 _13967;
                            vec3 _14031;
                            for (;;)
                            {
                                bool _13753_ladder_break = false;
                                do
                                {
                                    if (!(_13723 <= 12))
                                    {
                                        _13753_ladder_break = true;
                                        break;
                                    }
                                    float _13762 = float(_13723) * 0.07916666567325592041015625;
                                    float _13765 = (_13736 * _13762) / (1.0 - _13762);
                                    if (_13765 <= _13721)
                                    {
                                        break;
                                    }
                                    vec3 _13771 = _13734 + (_12187 * _13765);
                                    vec3 _13965 = vec3(_13771.xzy);
                                    do
                                    {
                                        vec3 _13971 = abs(_13965);
                                        float _13972 = _13971.x;
                                        float _13973 = _13971.y;
                                        float _13976 = max(_13972, max(_13973, _13971.z));
                                        vec3 _13978 = _13965 / vec3(_13976);
                                        vec3 _13993 = (((min(floor(((_13978 * 0.5) + vec3(0.5)) * _13870), vec3(_13870 - 1.0)) + vec3(0.5)) / vec3(_13870)) * 2.0) - vec3(1.0);
                                        if (_13972 >= _13976)
                                        {
                                            _13967 = vec3(_13978.x, _13993.yz);
                                            break;
                                        }
                                        if (_13973 >= _13976)
                                        {
                                            _13967 = vec3(_13993.x, _13978.y, _13993.z);
                                            break;
                                        }
                                        _13967 = vec3(_13993.xy, _13978.z);
                                        break;
                                    } while(false);
                                    float _13959 = length(_13771) - textureLod(tex10, _13967, 0.0).w;
                                    if (_13959 >= 0.0)
                                    {
                                        _13724 = _13722 < 0.0;
                                    }
                                    else
                                    {
                                        _13724 = false;
                                    }
                                    if (_13724)
                                    {
                                        float _13725 = _13721;
                                        float _13726 = _13765;
                                        float _13727 = _13959;
                                        int _13728 = 0;
                                        for (;;)
                                        {
                                            if (!(_13728 < 5))
                                            {
                                                break;
                                            }
                                            float _13791 = _13726;
                                            float _13793 = (_13725 + _13791) * 0.5;
                                            vec3 _13795 = _13734 + (_12187 * _13793);
                                            vec3 _14029 = vec3(_13795.xzy);
                                            do
                                            {
                                                vec3 _14035 = abs(_14029);
                                                float _14036 = _14035.x;
                                                float _14037 = _14035.y;
                                                float _14040 = max(_14036, max(_14037, _14035.z));
                                                vec3 _14042 = _14029 / vec3(_14040);
                                                vec3 _14057 = (((min(floor(((_14042 * 0.5) + vec3(0.5)) * _13870), vec3(_13870 - 1.0)) + vec3(0.5)) / vec3(_13870)) * 2.0) - vec3(1.0);
                                                if (_14036 >= _14040)
                                                {
                                                    _14031 = vec3(_14042.x, _14057.yz);
                                                    break;
                                                }
                                                if (_14037 >= _14040)
                                                {
                                                    _14031 = vec3(_14057.x, _14042.y, _14057.z);
                                                    break;
                                                }
                                                _14031 = vec3(_14057.xy, _14042.z);
                                                break;
                                            } while(false);
                                            float _14023 = length(_13795) - textureLod(tex10, _14031, 0.0).w;
                                            if (_14023 >= 0.0)
                                            {
                                                _13726 = _13793;
                                                _13727 = _14023;
                                            }
                                            else
                                            {
                                                _13725 = _13793;
                                            }
                                            _13728++;
                                            continue;
                                        }
                                        vec3 _13809 = _13734 + (_12187 * _13726);
                                        if (_13727 <= ((0.5 + ((length(_13809) * 12.0) / _13870)) + (_13726 - _13725)))
                                        {
                                            vec3 _13824 = _13734 + (_12187 * _13725);
                                            float _14086 = length(_13824) - textureLod(tex10, vec3(_13824.xzy), 0.0).w;
                                            float _14101 = length(_13809) - textureLod(tex10, vec3(_13809.xzy), 0.0).w;
                                            if (_14101 > _14086)
                                            {
                                                _13729 = max(_13725 + ((_13726 - _13725) * clamp((-_14086) / (_14101 - _14086), -1.0, 2.0)), 0.5 * _13726);
                                            }
                                            else
                                            {
                                                _13729 = _13726;
                                            }
                                            _13545 = _13734 + (_12187 * _13729);
                                            _13719 = true;
                                            _13720 = true;
                                            _13753_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13721 = _13765;
                                    _13722 = _13959;
                                    break;
                                } while(false);
                                if (_13753_ladder_break)
                                {
                                    break;
                                }
                                _13723++;
                                continue;
                            }
                            if (_13719)
                            {
                                break;
                            }
                            _13719 = true;
                            _13720 = false;
                            break;
                        } while(false);
                        if (_13720)
                        {
                            vec3 _13575 = normalize(_13545);
                            _19815 = _13575;
                            _19802 = _13575;
                            _19803 = _19816;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19816 = true;
                            vec3 _14109;
                            do
                            {
                                vec3 _14113 = _12443 - SceneWater_1.gWaterFarProbe.xyz;
                                float _14114 = dot(_14113, _12187);
                                float _14117 = dot(_14113, _14113) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_14117 >= 0.0)
                                {
                                    _14109 = _12187;
                                    break;
                                }
                                _14109 = normalize(_14113 + (_12187 * ((-_14114) + sqrt(max((_14114 * _14114) - _14117, 0.0)))));
                                break;
                            } while(false);
                            _19815 = _14109;
                        }
                        _19802 = _19815;
                        _19803 = _19816;
                        break;
                    } while(false);
                    vec3 _14137 = vec3(_19802.xzy);
                    float _14152 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _14154;
                    do
                    {
                        if (_19803)
                        {
                            _14154 = textureLod(tex14, _14137, _14152);
                            break;
                        }
                        _14154 = textureLod(tex10, _14137, _14152);
                        break;
                    } while(false);
                    vec3 _12188;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _14174 = vec2(max(_12751, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19775 = _12187;
                        vec3 _19776 = _12220;
                        vec2 _19779 = _14174 * _14174;
                        vec3 _14181 = _12220 - (_12187 * dot(_12220, _12187));
                        float _14182 = length(_14181);
                        vec3 _14169;
                        if (_14182 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_12187.z) < 0.89999997615814208984375)
                            {
                                _14169 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _14169 = vec3(1.0, 0.0, 0.0);
                            }
                            _14169 = normalize(cross(cross(_12187, _14169), _12187));
                        }
                        else
                        {
                            _14169 = _14181 / vec3(_14182);
                        }
                        vec3 _14203 = cross(_12187, _14169);
                        int _12189 = 0;
                        _12188 = _14154.xyz;
                        vec3 _14213;
                        bool _14214;
                        vec3 _14215;
                        for (;;)
                        {
                            if (!(_12189 < 32))
                            {
                                break;
                            }
                            if (_12189 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _14220 = SceneWater_1.gWaterLights.data[_12189].xyz - _12443;
                                float _14221 = length(_14220);
                                if (_14221 < 0.00999999977648258209228515625)
                                {
                                    _14213 = vec3(0.0);
                                    break;
                                }
                                vec3 _14226 = _14220 / vec3(_14221);
                                float _14228 = dot(_14226, _19775);
                                float _14232 = clamp(dot(_14226, _19776) * 20.0, 0.0, 1.0);
                                if (_14228 < 0.001000000047497451305389404296875)
                                {
                                    _14214 = true;
                                }
                                else
                                {
                                    _14214 = _14232 <= 0.0;
                                }
                                if (_14214)
                                {
                                    _14213 = vec3(0.0);
                                    break;
                                }
                                float _14244 = atan(SceneWater_1.gWaterLights.data[_12189].w / max(_14221, 5.0));
                                float _14245 = _14244 * _14244;
                                vec2 _14248 = _19779 + vec2(_14245);
                                vec2 _14255 = vec2(dot(_14226, _14203), dot(_14226, _14169)) / vec2(_14228);
                                float _14256 = _14255.x;
                                float _14258 = _14248.x;
                                float _14261 = _14255.y;
                                float _14263 = _14248.y;
                                float _14265 = (1.0 + ((_14256 * _14256) / _14258)) + ((_14261 * _14261) / _14263);
                                vec3 _14276 = SceneWater_1.gWaterLightColors.data[_12189].xyz * ((_14245 * _14232) / (((((sqrt(_14258 * _14263) * _14265) * _14265) * _14228) * _14228) * _14228));
                                if (max(_14276.x, max(_14276.y, _14276.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _14213 = vec3(0.0);
                                    break;
                                }
                                vec3 _14285 = SceneWater_1.gWaterLights.data[_12189].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14286 = length(_14285);
                                if (_14286 > 0.00999999977648258209228515625)
                                {
                                    _14215 = _14276 * clamp(((textureLod(tex10, vec3((_14285 / vec3(_14286)).xzy), 0.0).w - _14286) / max(SceneWater_1.gWaterLightColors.data[_12189].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _14215 = _14276;
                                }
                                _14213 = _14215;
                                break;
                            } while(false);
                            _12189++;
                            _12188 += _14213;
                            continue;
                        }
                    }
                    else
                    {
                        _12188 = _14154.xyz;
                    }
                    vec4 _14333;
                    do
                    {
                        if (_19839 <= 0.0)
                        {
                            _14333 = vec4(0.0);
                            break;
                        }
                        float _14350 = ((_12751 * SceneWater_1.gWaterSsr.fade.y) * _19838) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19837, 0.0500000007450580596923828125)));
                        vec3 _14334;
                        if (false)
                        {
                            float _14366 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14375 = clamp(log2(max(max(_14350, _14350 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14335 = 0;
                            _14334 = vec3(0.0);
                            vec3 _14632;
                            float _14787;
                            float _14804;
                            float _14821;
                            for (;;)
                            {
                                if (!(_14335 < 4))
                                {
                                    break;
                                }
                                vec2 _14396 = vec2(_19836.x, clamp(_19836.y + ((((float(_14335) + _12857) * 0.5) - 1.0) * _14350), SceneWater_1.gWaterSsr.viewport.y, _14366));
                                _14631 = false;
                                do
                                {
                                    float _14645 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19837, 0.0500000007450580596923828125)));
                                    vec2 _14648 = _14396 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14633 = 0;
                                    float _14634 = _14375;
                                    float _14635 = 1.0;
                                    vec3 _14636 = vec3(0.0);
                                    vec2 _14650 = _14396 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14633 < 8))
                                        {
                                            break;
                                        }
                                        if (_14634 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14664 = _14634;
                                        vec4 _14665 = textureLod(tex11, _14648, _14664);
                                        float _14792 = (0.25 + (0.0500000007450580596923828125 * _19837)) + (exp2(_14664) * _14645);
                                        float _14794 = abs(_14665.w - _19837);
                                        if (_14794 < (2.0 * _14792))
                                        {
                                            _14787 = clamp(2.0 - (_14794 / _14792), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14787 = 0.0;
                                        }
                                        float _14672 = _14635;
                                        float _14673 = _14787 * _14672;
                                        vec3 _14677 = _14636 + (_14665.xyz * _14673);
                                        float _14679 = _14672 - _14673;
                                        if (_14679 <= 0.001000000047497451305389404296875)
                                        {
                                            _14631 = true;
                                            _14632 = _14677;
                                            break;
                                        }
                                        _14633++;
                                        _14634 -= 1.0;
                                        _14635 = _14679;
                                        _14636 = _14677;
                                        continue;
                                    }
                                    if (_14631)
                                    {
                                        break;
                                    }
                                    vec4 _14694 = textureLod(tex11, _14648, 0.0);
                                    vec4 _14637 = _14694;
                                    float _14809 = (0.25 + (0.0500000007450580596923828125 * _19837)) + _14645;
                                    float _14811 = abs(_14694.w - _19837);
                                    if (_14811 < (2.0 * _14809))
                                    {
                                        _14804 = clamp(2.0 - (_14811 / _14809), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14804 = 0.0;
                                    }
                                    if (_14804 < 1.0)
                                    {
                                        vec2 _14700 = floor(_14650);
                                        vec2 _14701 = _14650 - _14700;
                                        int _14638 = 0;
                                        vec3 _14640 = vec3(0.0);
                                        float _14639 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14638 < 4))
                                            {
                                                break;
                                            }
                                            int _14710 = _14638;
                                            vec2 _14716 = vec2(float(_14710 & 1), float(_14710 >> 1));
                                            vec2 _14719 = (_14700 + _14716) + vec2(0.5);
                                            vec4 _14727 = texelFetch(tex11, ivec2(int(_14719.x), int(_14719.y)), 0);
                                            vec2 _14731 = mix(vec2(1.0) - _14701, _14701, _14716);
                                            float _14826 = (0.25 + (0.0500000007450580596923828125 * _19837)) + _14645;
                                            float _14828 = abs(_14727.w - _19837);
                                            if (_14828 < (2.0 * _14826))
                                            {
                                                _14821 = clamp(2.0 - (_14828 / _14826), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14821 = 0.0;
                                            }
                                            float _14737 = (_14731.x * _14731.y) * _14821;
                                            _14638++;
                                            _14640 += (_14727.xyz * _14737);
                                            _14639 += _14737;
                                            continue;
                                        }
                                        if (_14639 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14757 = _14637;
                                            vec3 _14760 = mix(_14640 / vec3(_14639), _14757.xyz, vec3(_14804));
                                            vec4 _20726 = _14757;
                                            _20726.x = _14760.x;
                                            _20726.y = _14760.y;
                                            _20726.z = _14760.z;
                                            _14637 = _20726;
                                        }
                                    }
                                    _14631 = true;
                                    _14632 = _14636 + (_14637.xyz * _14635);
                                    break;
                                } while(false);
                                _14335++;
                                _14334 += _14632;
                                continue;
                            }
                            _14334 *= vec3(0.25);
                        }
                        else
                        {
                            _14424 = false;
                            vec3 _14425;
                            do
                            {
                                float _14438 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19837, 0.0500000007450580596923828125)));
                                vec2 _14441 = _19836 / SceneWater_1.gWaterSsr.target.xy;
                                int _14426 = 0;
                                float _14427 = clamp(log2(max(_14350, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14428 = 1.0;
                                vec3 _14429 = vec3(0.0);
                                vec2 _14443 = _19836 - vec2(0.5);
                                float _14580;
                                for (;;)
                                {
                                    if (!(_14426 < 8))
                                    {
                                        break;
                                    }
                                    if (_14427 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14457 = _14427;
                                    vec4 _14458 = textureLod(tex11, _14441, _14457);
                                    float _14585 = (0.25 + (0.0500000007450580596923828125 * _19837)) + (exp2(_14457) * _14438);
                                    float _14587 = abs(_14458.w - _19837);
                                    if (_14587 < (2.0 * _14585))
                                    {
                                        _14580 = clamp(2.0 - (_14587 / _14585), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14580 = 0.0;
                                    }
                                    float _14465 = _14428;
                                    float _14466 = _14580 * _14465;
                                    vec3 _14470 = _14429 + (_14458.xyz * _14466);
                                    float _14472 = _14465 - _14466;
                                    if (_14472 <= 0.001000000047497451305389404296875)
                                    {
                                        _14424 = true;
                                        _14425 = _14470;
                                        break;
                                    }
                                    _14426++;
                                    _14427 -= 1.0;
                                    _14428 = _14472;
                                    _14429 = _14470;
                                    continue;
                                }
                                if (_14424)
                                {
                                    break;
                                }
                                vec4 _14487 = textureLod(tex11, _14441, 0.0);
                                vec4 _14430 = _14487;
                                float _14602 = (0.25 + (0.0500000007450580596923828125 * _19837)) + _14438;
                                float _14604 = abs(_14487.w - _19837);
                                float _14597;
                                if (_14604 < (2.0 * _14602))
                                {
                                    _14597 = clamp(2.0 - (_14604 / _14602), 0.0, 1.0);
                                }
                                else
                                {
                                    _14597 = 0.0;
                                }
                                if (_14597 < 1.0)
                                {
                                    vec2 _14493 = floor(_14443);
                                    vec2 _14494 = _14443 - _14493;
                                    int _14431 = 0;
                                    vec3 _14433 = vec3(0.0);
                                    float _14432 = 0.0;
                                    float _14614;
                                    for (;;)
                                    {
                                        if (!(_14431 < 4))
                                        {
                                            break;
                                        }
                                        int _14503 = _14431;
                                        vec2 _14509 = vec2(float(_14503 & 1), float(_14503 >> 1));
                                        vec2 _14512 = (_14493 + _14509) + vec2(0.5);
                                        vec4 _14520 = texelFetch(tex11, ivec2(int(_14512.x), int(_14512.y)), 0);
                                        vec2 _14524 = mix(vec2(1.0) - _14494, _14494, _14509);
                                        float _14619 = (0.25 + (0.0500000007450580596923828125 * _19837)) + _14438;
                                        float _14621 = abs(_14520.w - _19837);
                                        if (_14621 < (2.0 * _14619))
                                        {
                                            _14614 = clamp(2.0 - (_14621 / _14619), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14614 = 0.0;
                                        }
                                        float _14530 = (_14524.x * _14524.y) * _14614;
                                        _14431++;
                                        _14433 += (_14520.xyz * _14530);
                                        _14432 += _14530;
                                        continue;
                                    }
                                    if (_14432 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14550 = _14430;
                                        vec3 _14553 = mix(_14433 / vec3(_14432), _14550.xyz, vec3(_14597));
                                        vec4 _20720 = _14550;
                                        _20720.x = _14553.x;
                                        _20720.y = _14553.y;
                                        _20720.z = _14553.z;
                                        _14430 = _20720;
                                    }
                                }
                                _14424 = true;
                                _14425 = _14429 + (_14430.xyz * _14428);
                                break;
                            } while(false);
                            _14334 = _14425;
                        }
                        _14333 = vec4(_14334, _19839);
                        break;
                    } while(false);
                    vec3 _14857;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14857 = _14333.xyz * _14333.w;
                            break;
                        }
                        _14857 = mix(_12188, _14333.xyz, vec3(_14333.w));
                        break;
                    } while(false);
                    float _12351 = 1.0 - clamp(dot(_12241, _12212), 0.0, 1.0);
                    float _12352 = _12351 * _12351;
                    float _12190;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _12190 = 1.0;
                    }
                    else
                    {
                        _12190 = _5632.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12352) * _12352) * _12351), SceneWater_1.gWaterParams.y);
                    }
                    _5633 = max(_14857 - vec3(1.0), vec3(0.0)) * _12190;
                    vec3 _14913 = clamp(_14857, vec3(0.0), vec3(1.0));
                    vec3 _14881 = _14913 * 12.9200000762939453125;
                    vec3 _14885 = (pow(_14913, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14875;
                    if (_14913.x <= 0.003130800090730190277099609375)
                    {
                        _14875 = _14881.x;
                    }
                    else
                    {
                        _14875 = _14885.x;
                    }
                    float _14876;
                    if (_14913.y <= 0.003130800090730190277099609375)
                    {
                        _14876 = _14881.y;
                    }
                    else
                    {
                        _14876 = _14885.y;
                    }
                    float _14877;
                    if (_14913.z <= 0.003130800090730190277099609375)
                    {
                        _14877 = _14881.z;
                    }
                    else
                    {
                        _14877 = _14885.z;
                    }
                    _5632 = vec4(vec3(_14875, _14876, _14877), _12190);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5624 = _207;
    }
    else
    {
        _5624 = vDiffuse;
    }
    vec4 _14914;
    if (STAGES > 0)
    {
        int _14954 = S0_COLOR_ARG1 & 15;
        vec4 _14951;
        if (_14954 == 0)
        {
            _14951 = _5624;
        }
        else
        {
            if (_14954 == 2)
            {
                _14951 = _6156;
            }
            else
            {
                if (_14954 == 3)
                {
                    _14951 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14951 = _5624;
                }
            }
        }
        int _14971 = S0_COLOR_ARG2 & 15;
        vec4 _14968;
        if (_14971 == 0)
        {
            _14968 = _5624;
        }
        else
        {
            if (_14971 == 2)
            {
                _14968 = _6156;
            }
            else
            {
                if (_14971 == 3)
                {
                    _14968 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14968 = _5624;
                }
            }
        }
        vec4 _14985;
        if (S0_COLOR_OP == 2)
        {
            _14985 = _14951;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14985 = _14968;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14985 = _14951 * _14968;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14985 = (_14951 * _14968) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14985 = _14951 + _14968;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14985 = mix(_14968, _14951, vec4(_6156.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14985 = mix(_14968, _14951, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14985 = mix(_14968, _14951, vec4(_5624.w));
                                    }
                                    else
                                    {
                                        _14985 = _5624;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15037 = S0_ALPHA_ARG1 & 15;
        vec4 _15034;
        if (_15037 == 0)
        {
            _15034 = _5624;
        }
        else
        {
            if (_15037 == 2)
            {
                _15034 = _6156;
            }
            else
            {
                if (_15037 == 3)
                {
                    _15034 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15034 = _5624;
                }
            }
        }
        int _15054 = S0_ALPHA_ARG2 & 15;
        vec4 _15051;
        if (_15054 == 0)
        {
            _15051 = _5624;
        }
        else
        {
            if (_15054 == 2)
            {
                _15051 = _6156;
            }
            else
            {
                if (_15054 == 3)
                {
                    _15051 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15051 = _5624;
                }
            }
        }
        vec4 _15068;
        if (S0_ALPHA_OP == 2)
        {
            _15068 = _15034;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _15068 = _15051;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _15068 = _15034 * _15051;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _15068 = (_15034 * _15051) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _15068 = _15034 + _15051;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _15068 = mix(_15051, _15034, vec4(_6156.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _15068 = mix(_15051, _15034, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _15068 = mix(_15051, _15034, vec4(_5624.w));
                                    }
                                    else
                                    {
                                        _15068 = _5624;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14914 = vec4(_14985.xyz, _15068.w);
    }
    else
    {
        _14914 = _5624;
    }
    if (STAGES > 1)
    {
        int _15131 = S1_COLOR_ARG1 & 15;
        vec4 _15128;
        if (_15131 == 0)
        {
            _15128 = _5624;
        }
        else
        {
            if (_15131 == 2)
            {
                _15128 = _5630;
            }
            else
            {
                if (_15131 == 3)
                {
                    _15128 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15128 = _14914;
                }
            }
        }
        int _15148 = S1_COLOR_ARG2 & 15;
        vec4 _15145;
        if (_15148 == 0)
        {
            _15145 = _5624;
        }
        else
        {
            if (_15148 == 2)
            {
                _15145 = _5630;
            }
            else
            {
                if (_15148 == 3)
                {
                    _15145 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15145 = _14914;
                }
            }
        }
        vec4 _15162;
        if (S1_COLOR_OP == 2)
        {
            _15162 = _15128;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _15162 = _15145;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _15162 = _15128 * _15145;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _15162 = (_15128 * _15145) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _15162 = _15128 + _15145;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _15162 = mix(_15145, _15128, vec4(_5630.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _15162 = mix(_15145, _15128, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _15162 = mix(_15145, _15128, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15162 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15214 = S1_ALPHA_ARG1 & 15;
        vec4 _15211;
        if (_15214 == 0)
        {
            _15211 = _5624;
        }
        else
        {
            if (_15214 == 2)
            {
                _15211 = _5630;
            }
            else
            {
                if (_15214 == 3)
                {
                    _15211 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15211 = _14914;
                }
            }
        }
        int _15231 = S1_ALPHA_ARG2 & 15;
        vec4 _15228;
        if (_15231 == 0)
        {
            _15228 = _5624;
        }
        else
        {
            if (_15231 == 2)
            {
                _15228 = _5630;
            }
            else
            {
                if (_15231 == 3)
                {
                    _15228 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15228 = _14914;
                }
            }
        }
        vec4 _15245;
        if (S1_ALPHA_OP == 2)
        {
            _15245 = _15211;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15245 = _15228;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15245 = _15211 * _15228;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15245 = (_15211 * _15228) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15245 = _15211 + _15228;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15245 = mix(_15228, _15211, vec4(_5630.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15245 = mix(_15228, _15211, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15245 = mix(_15228, _15211, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15245 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14914 = vec4(_15162.xyz, _15245.w);
    }
    if (STAGES > 2)
    {
        int _15308 = S2_COLOR_ARG1 & 15;
        vec4 _15305;
        if (_15308 == 0)
        {
            _15305 = _5624;
        }
        else
        {
            if (_15308 == 2)
            {
                _15305 = _5631;
            }
            else
            {
                if (_15308 == 3)
                {
                    _15305 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15305 = _14914;
                }
            }
        }
        int _15325 = S2_COLOR_ARG2 & 15;
        vec4 _15322;
        if (_15325 == 0)
        {
            _15322 = _5624;
        }
        else
        {
            if (_15325 == 2)
            {
                _15322 = _5631;
            }
            else
            {
                if (_15325 == 3)
                {
                    _15322 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15322 = _14914;
                }
            }
        }
        vec4 _15339;
        if (S2_COLOR_OP == 2)
        {
            _15339 = _15305;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15339 = _15322;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15339 = _15305 * _15322;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15339 = (_15305 * _15322) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15339 = _15305 + _15322;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15339 = mix(_15322, _15305, vec4(_5631.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15339 = mix(_15322, _15305, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15339 = mix(_15322, _15305, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15339 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15391 = S2_ALPHA_ARG1 & 15;
        vec4 _15388;
        if (_15391 == 0)
        {
            _15388 = _5624;
        }
        else
        {
            if (_15391 == 2)
            {
                _15388 = _5631;
            }
            else
            {
                if (_15391 == 3)
                {
                    _15388 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15388 = _14914;
                }
            }
        }
        int _15408 = S2_ALPHA_ARG2 & 15;
        vec4 _15405;
        if (_15408 == 0)
        {
            _15405 = _5624;
        }
        else
        {
            if (_15408 == 2)
            {
                _15405 = _5631;
            }
            else
            {
                if (_15408 == 3)
                {
                    _15405 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15405 = _14914;
                }
            }
        }
        vec4 _15422;
        if (S2_ALPHA_OP == 2)
        {
            _15422 = _15388;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15422 = _15405;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15422 = _15388 * _15405;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15422 = (_15388 * _15405) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15422 = _15388 + _15405;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15422 = mix(_15405, _15388, vec4(_5631.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15422 = mix(_15405, _15388, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15422 = mix(_15405, _15388, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15422 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14914 = vec4(_15339.xyz, _15422.w);
    }
    if (STAGES > 3)
    {
        int _15485 = S3_COLOR_ARG1 & 15;
        vec4 _15482;
        if (_15485 == 0)
        {
            _15482 = _5624;
        }
        else
        {
            if (_15485 == 2)
            {
                _15482 = _5632;
            }
            else
            {
                if (_15485 == 3)
                {
                    _15482 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15482 = _14914;
                }
            }
        }
        int _15502 = S3_COLOR_ARG2 & 15;
        vec4 _15499;
        if (_15502 == 0)
        {
            _15499 = _5624;
        }
        else
        {
            if (_15502 == 2)
            {
                _15499 = _5632;
            }
            else
            {
                if (_15502 == 3)
                {
                    _15499 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15499 = _14914;
                }
            }
        }
        vec4 _15516;
        if (S3_COLOR_OP == 2)
        {
            _15516 = _15482;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15516 = _15499;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15516 = _15482 * _15499;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15516 = (_15482 * _15499) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15516 = _15482 + _15499;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15516 = mix(_15499, _15482, vec4(_5632.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15516 = mix(_15499, _15482, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15516 = mix(_15499, _15482, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15516 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15568 = S3_ALPHA_ARG1 & 15;
        vec4 _15565;
        if (_15568 == 0)
        {
            _15565 = _5624;
        }
        else
        {
            if (_15568 == 2)
            {
                _15565 = _5632;
            }
            else
            {
                if (_15568 == 3)
                {
                    _15565 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15565 = _14914;
                }
            }
        }
        int _15585 = S3_ALPHA_ARG2 & 15;
        vec4 _15582;
        if (_15585 == 0)
        {
            _15582 = _5624;
        }
        else
        {
            if (_15585 == 2)
            {
                _15582 = _5632;
            }
            else
            {
                if (_15585 == 3)
                {
                    _15582 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15582 = _14914;
                }
            }
        }
        vec4 _15599;
        if (S3_ALPHA_OP == 2)
        {
            _15599 = _15565;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15599 = _15582;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15599 = _15565 * _15582;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15599 = (_15565 * _15582) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15599 = _15565 + _15582;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15599 = mix(_15582, _15565, vec4(_5632.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15599 = mix(_15582, _15565, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15599 = mix(_15582, _15565, vec4(_14914.w));
                                    }
                                    else
                                    {
                                        _15599 = _14914;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14914 = vec4(_15516.xyz, _15599.w);
    }
    vec4 _20512 = _14914;
    vec4 _20513 = _14914;
    vec4 _20514 = _14914;
    vec3 _20515 = _5633;
    if (lit)
    {
        vec4 _5845 = vec4(0.0, 0.0, 0.0, _5576);
        vec4 _15648;
        if (STAGES > 0)
        {
            int _15688 = S0_COLOR_ARG1 & 15;
            vec4 _15685;
            if (_15688 == 0)
            {
                _15685 = _5845;
            }
            else
            {
                if (_15688 == 2)
                {
                    _15685 = _6156;
                }
                else
                {
                    if (_15688 == 3)
                    {
                        _15685 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15685 = _5845;
                    }
                }
            }
            int _15705 = S0_COLOR_ARG2 & 15;
            vec4 _15702;
            if (_15705 == 0)
            {
                _15702 = _5845;
            }
            else
            {
                if (_15705 == 2)
                {
                    _15702 = _6156;
                }
                else
                {
                    if (_15705 == 3)
                    {
                        _15702 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15702 = _5845;
                    }
                }
            }
            vec4 _15719;
            if (S0_COLOR_OP == 2)
            {
                _15719 = _15685;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15719 = _15702;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15719 = _15685 * _15702;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15719 = (_15685 * _15702) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15719 = _15685 + _15702;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15719 = mix(_15702, _15685, vec4(_6156.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15719 = mix(_15702, _15685, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15719 = mix(_15702, _15685, vec4(_5576));
                                        }
                                        else
                                        {
                                            _15719 = _5845;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15771 = S0_ALPHA_ARG1 & 15;
            vec4 _15768;
            if (_15771 == 0)
            {
                _15768 = _5845;
            }
            else
            {
                if (_15771 == 2)
                {
                    _15768 = _6156;
                }
                else
                {
                    if (_15771 == 3)
                    {
                        _15768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15768 = _5845;
                    }
                }
            }
            int _15788 = S0_ALPHA_ARG2 & 15;
            vec4 _15785;
            if (_15788 == 0)
            {
                _15785 = _5845;
            }
            else
            {
                if (_15788 == 2)
                {
                    _15785 = _6156;
                }
                else
                {
                    if (_15788 == 3)
                    {
                        _15785 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15785 = _5845;
                    }
                }
            }
            vec4 _15802;
            if (S0_ALPHA_OP == 2)
            {
                _15802 = _15768;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15802 = _15785;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15802 = _15768 * _15785;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15802 = (_15768 * _15785) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15802 = _15768 + _15785;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15802 = mix(_15785, _15768, vec4(_6156.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15802 = mix(_15785, _15768, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15802 = mix(_15785, _15768, vec4(_5576));
                                        }
                                        else
                                        {
                                            _15802 = _5845;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15648 = vec4(_15719.xyz, _15802.w);
        }
        else
        {
            _15648 = _5845;
        }
        if (STAGES > 1)
        {
            int _15865 = S1_COLOR_ARG1 & 15;
            vec4 _15862;
            if (_15865 == 0)
            {
                _15862 = _5845;
            }
            else
            {
                if (_15865 == 2)
                {
                    _15862 = _5630;
                }
                else
                {
                    if (_15865 == 3)
                    {
                        _15862 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15862 = _15648;
                    }
                }
            }
            int _15882 = S1_COLOR_ARG2 & 15;
            vec4 _15879;
            if (_15882 == 0)
            {
                _15879 = _5845;
            }
            else
            {
                if (_15882 == 2)
                {
                    _15879 = _5630;
                }
                else
                {
                    if (_15882 == 3)
                    {
                        _15879 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15879 = _15648;
                    }
                }
            }
            vec4 _15896;
            if (S1_COLOR_OP == 2)
            {
                _15896 = _15862;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15896 = _15879;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15896 = _15862 * _15879;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15896 = (_15862 * _15879) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15896 = _15862 + _15879;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15896 = mix(_15879, _15862, vec4(_5630.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15896 = mix(_15879, _15862, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15896 = mix(_15879, _15862, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _15896 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15948 = S1_ALPHA_ARG1 & 15;
            vec4 _15945;
            if (_15948 == 0)
            {
                _15945 = _5845;
            }
            else
            {
                if (_15948 == 2)
                {
                    _15945 = _5630;
                }
                else
                {
                    if (_15948 == 3)
                    {
                        _15945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15945 = _15648;
                    }
                }
            }
            int _15965 = S1_ALPHA_ARG2 & 15;
            vec4 _15962;
            if (_15965 == 0)
            {
                _15962 = _5845;
            }
            else
            {
                if (_15965 == 2)
                {
                    _15962 = _5630;
                }
                else
                {
                    if (_15965 == 3)
                    {
                        _15962 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15962 = _15648;
                    }
                }
            }
            vec4 _15979;
            if (S1_ALPHA_OP == 2)
            {
                _15979 = _15945;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15979 = _15962;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15979 = _15945 * _15962;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15979 = (_15945 * _15962) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15979 = _15945 + _15962;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15979 = mix(_15962, _15945, vec4(_5630.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15979 = mix(_15962, _15945, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15979 = mix(_15962, _15945, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _15979 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15648 = vec4(_15896.xyz, _15979.w);
        }
        if (STAGES > 2)
        {
            int _16042 = S2_COLOR_ARG1 & 15;
            vec4 _16039;
            if (_16042 == 0)
            {
                _16039 = _5845;
            }
            else
            {
                if (_16042 == 2)
                {
                    _16039 = _5631;
                }
                else
                {
                    if (_16042 == 3)
                    {
                        _16039 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16039 = _15648;
                    }
                }
            }
            int _16059 = S2_COLOR_ARG2 & 15;
            vec4 _16056;
            if (_16059 == 0)
            {
                _16056 = _5845;
            }
            else
            {
                if (_16059 == 2)
                {
                    _16056 = _5631;
                }
                else
                {
                    if (_16059 == 3)
                    {
                        _16056 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16056 = _15648;
                    }
                }
            }
            vec4 _16073;
            if (S2_COLOR_OP == 2)
            {
                _16073 = _16039;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16073 = _16056;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16073 = _16039 * _16056;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16073 = (_16039 * _16056) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16073 = _16039 + _16056;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16073 = mix(_16056, _16039, vec4(_5631.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16073 = mix(_16056, _16039, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16073 = mix(_16056, _16039, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _16073 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16125 = S2_ALPHA_ARG1 & 15;
            vec4 _16122;
            if (_16125 == 0)
            {
                _16122 = _5845;
            }
            else
            {
                if (_16125 == 2)
                {
                    _16122 = _5631;
                }
                else
                {
                    if (_16125 == 3)
                    {
                        _16122 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16122 = _15648;
                    }
                }
            }
            int _16142 = S2_ALPHA_ARG2 & 15;
            vec4 _16139;
            if (_16142 == 0)
            {
                _16139 = _5845;
            }
            else
            {
                if (_16142 == 2)
                {
                    _16139 = _5631;
                }
                else
                {
                    if (_16142 == 3)
                    {
                        _16139 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16139 = _15648;
                    }
                }
            }
            vec4 _16156;
            if (S2_ALPHA_OP == 2)
            {
                _16156 = _16122;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16156 = _16139;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16156 = _16122 * _16139;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16156 = (_16122 * _16139) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16156 = _16122 + _16139;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16156 = mix(_16139, _16122, vec4(_5631.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16156 = mix(_16139, _16122, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16156 = mix(_16139, _16122, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _16156 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15648 = vec4(_16073.xyz, _16156.w);
        }
        if (STAGES > 3)
        {
            int _16219 = S3_COLOR_ARG1 & 15;
            vec4 _16216;
            if (_16219 == 0)
            {
                _16216 = _5845;
            }
            else
            {
                if (_16219 == 2)
                {
                    _16216 = _5632;
                }
                else
                {
                    if (_16219 == 3)
                    {
                        _16216 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16216 = _15648;
                    }
                }
            }
            int _16236 = S3_COLOR_ARG2 & 15;
            vec4 _16233;
            if (_16236 == 0)
            {
                _16233 = _5845;
            }
            else
            {
                if (_16236 == 2)
                {
                    _16233 = _5632;
                }
                else
                {
                    if (_16236 == 3)
                    {
                        _16233 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16233 = _15648;
                    }
                }
            }
            vec4 _16250;
            if (S3_COLOR_OP == 2)
            {
                _16250 = _16216;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16250 = _16233;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16250 = _16216 * _16233;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16250 = (_16216 * _16233) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16250 = _16216 + _16233;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16250 = mix(_16233, _16216, vec4(_5632.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16250 = mix(_16233, _16216, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16250 = mix(_16233, _16216, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _16250 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16302 = S3_ALPHA_ARG1 & 15;
            vec4 _16299;
            if (_16302 == 0)
            {
                _16299 = _5845;
            }
            else
            {
                if (_16302 == 2)
                {
                    _16299 = _5632;
                }
                else
                {
                    if (_16302 == 3)
                    {
                        _16299 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16299 = _15648;
                    }
                }
            }
            int _16319 = S3_ALPHA_ARG2 & 15;
            vec4 _16316;
            if (_16319 == 0)
            {
                _16316 = _5845;
            }
            else
            {
                if (_16319 == 2)
                {
                    _16316 = _5632;
                }
                else
                {
                    if (_16319 == 3)
                    {
                        _16316 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16316 = _15648;
                    }
                }
            }
            vec4 _16333;
            if (S3_ALPHA_OP == 2)
            {
                _16333 = _16299;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16333 = _16316;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16333 = _16299 * _16316;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16333 = (_16299 * _16316) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16333 = _16299 + _16316;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16333 = mix(_16316, _16299, vec4(_5632.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16333 = mix(_16316, _16299, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16333 = mix(_16316, _16299, vec4(_15648.w));
                                        }
                                        else
                                        {
                                            _16333 = _15648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15648 = vec4(_16250.xyz, _16333.w);
        }
        _20513 = _15648;
        vec4 _16383;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16383 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5576);
                break;
            }
            _16383 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5576);
            break;
        } while(false);
        vec4 _16427;
        if (STAGES > 0)
        {
            int _16467 = S0_COLOR_ARG1 & 15;
            vec4 _16464;
            if (_16467 == 0)
            {
                _16464 = _16383;
            }
            else
            {
                if (_16467 == 2)
                {
                    _16464 = _6156;
                }
                else
                {
                    if (_16467 == 3)
                    {
                        _16464 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16464 = _16383;
                    }
                }
            }
            int _16484 = S0_COLOR_ARG2 & 15;
            vec4 _16481;
            if (_16484 == 0)
            {
                _16481 = _16383;
            }
            else
            {
                if (_16484 == 2)
                {
                    _16481 = _6156;
                }
                else
                {
                    if (_16484 == 3)
                    {
                        _16481 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16481 = _16383;
                    }
                }
            }
            vec4 _16498;
            if (S0_COLOR_OP == 2)
            {
                _16498 = _16464;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16498 = _16481;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16498 = _16464 * _16481;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16498 = (_16464 * _16481) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16498 = _16464 + _16481;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16498 = mix(_16481, _16464, vec4(_6156.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16498 = mix(_16481, _16464, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16498 = mix(_16481, _16464, vec4(_16383.w));
                                        }
                                        else
                                        {
                                            _16498 = _16383;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16550 = S0_ALPHA_ARG1 & 15;
            vec4 _16547;
            if (_16550 == 0)
            {
                _16547 = _16383;
            }
            else
            {
                if (_16550 == 2)
                {
                    _16547 = _6156;
                }
                else
                {
                    if (_16550 == 3)
                    {
                        _16547 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16547 = _16383;
                    }
                }
            }
            int _16567 = S0_ALPHA_ARG2 & 15;
            vec4 _16564;
            if (_16567 == 0)
            {
                _16564 = _16383;
            }
            else
            {
                if (_16567 == 2)
                {
                    _16564 = _6156;
                }
                else
                {
                    if (_16567 == 3)
                    {
                        _16564 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16564 = _16383;
                    }
                }
            }
            vec4 _16581;
            if (S0_ALPHA_OP == 2)
            {
                _16581 = _16547;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16581 = _16564;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16581 = _16547 * _16564;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16581 = (_16547 * _16564) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16581 = _16547 + _16564;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16581 = mix(_16564, _16547, vec4(_6156.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16581 = mix(_16564, _16547, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16581 = mix(_16564, _16547, vec4(_16383.w));
                                        }
                                        else
                                        {
                                            _16581 = _16383;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16427 = vec4(_16498.xyz, _16581.w);
        }
        else
        {
            _16427 = _16383;
        }
        if (STAGES > 1)
        {
            int _16644 = S1_COLOR_ARG1 & 15;
            vec4 _16641;
            if (_16644 == 0)
            {
                _16641 = _16383;
            }
            else
            {
                if (_16644 == 2)
                {
                    _16641 = _5630;
                }
                else
                {
                    if (_16644 == 3)
                    {
                        _16641 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16641 = _16427;
                    }
                }
            }
            int _16661 = S1_COLOR_ARG2 & 15;
            vec4 _16658;
            if (_16661 == 0)
            {
                _16658 = _16383;
            }
            else
            {
                if (_16661 == 2)
                {
                    _16658 = _5630;
                }
                else
                {
                    if (_16661 == 3)
                    {
                        _16658 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16658 = _16427;
                    }
                }
            }
            vec4 _16675;
            if (S1_COLOR_OP == 2)
            {
                _16675 = _16641;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16675 = _16658;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16675 = _16641 * _16658;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16675 = (_16641 * _16658) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16675 = _16641 + _16658;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16675 = mix(_16658, _16641, vec4(_5630.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16675 = mix(_16658, _16641, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16675 = mix(_16658, _16641, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _16675 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16727 = S1_ALPHA_ARG1 & 15;
            vec4 _16724;
            if (_16727 == 0)
            {
                _16724 = _16383;
            }
            else
            {
                if (_16727 == 2)
                {
                    _16724 = _5630;
                }
                else
                {
                    if (_16727 == 3)
                    {
                        _16724 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16724 = _16427;
                    }
                }
            }
            int _16744 = S1_ALPHA_ARG2 & 15;
            vec4 _16741;
            if (_16744 == 0)
            {
                _16741 = _16383;
            }
            else
            {
                if (_16744 == 2)
                {
                    _16741 = _5630;
                }
                else
                {
                    if (_16744 == 3)
                    {
                        _16741 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16741 = _16427;
                    }
                }
            }
            vec4 _16758;
            if (S1_ALPHA_OP == 2)
            {
                _16758 = _16724;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16758 = _16741;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16758 = _16724 * _16741;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16758 = (_16724 * _16741) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16758 = _16724 + _16741;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16758 = mix(_16741, _16724, vec4(_5630.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16758 = mix(_16741, _16724, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16758 = mix(_16741, _16724, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _16758 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16427 = vec4(_16675.xyz, _16758.w);
        }
        if (STAGES > 2)
        {
            int _16821 = S2_COLOR_ARG1 & 15;
            vec4 _16818;
            if (_16821 == 0)
            {
                _16818 = _16383;
            }
            else
            {
                if (_16821 == 2)
                {
                    _16818 = _5631;
                }
                else
                {
                    if (_16821 == 3)
                    {
                        _16818 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16818 = _16427;
                    }
                }
            }
            int _16838 = S2_COLOR_ARG2 & 15;
            vec4 _16835;
            if (_16838 == 0)
            {
                _16835 = _16383;
            }
            else
            {
                if (_16838 == 2)
                {
                    _16835 = _5631;
                }
                else
                {
                    if (_16838 == 3)
                    {
                        _16835 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16835 = _16427;
                    }
                }
            }
            vec4 _16852;
            if (S2_COLOR_OP == 2)
            {
                _16852 = _16818;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16852 = _16835;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16852 = _16818 * _16835;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16852 = (_16818 * _16835) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16852 = _16818 + _16835;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16852 = mix(_16835, _16818, vec4(_5631.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16852 = mix(_16835, _16818, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16852 = mix(_16835, _16818, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _16852 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16904 = S2_ALPHA_ARG1 & 15;
            vec4 _16901;
            if (_16904 == 0)
            {
                _16901 = _16383;
            }
            else
            {
                if (_16904 == 2)
                {
                    _16901 = _5631;
                }
                else
                {
                    if (_16904 == 3)
                    {
                        _16901 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16901 = _16427;
                    }
                }
            }
            int _16921 = S2_ALPHA_ARG2 & 15;
            vec4 _16918;
            if (_16921 == 0)
            {
                _16918 = _16383;
            }
            else
            {
                if (_16921 == 2)
                {
                    _16918 = _5631;
                }
                else
                {
                    if (_16921 == 3)
                    {
                        _16918 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16918 = _16427;
                    }
                }
            }
            vec4 _16935;
            if (S2_ALPHA_OP == 2)
            {
                _16935 = _16901;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16935 = _16918;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16935 = _16901 * _16918;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16935 = (_16901 * _16918) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16935 = _16901 + _16918;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16935 = mix(_16918, _16901, vec4(_5631.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16935 = mix(_16918, _16901, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16935 = mix(_16918, _16901, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _16935 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16427 = vec4(_16852.xyz, _16935.w);
        }
        if (STAGES > 3)
        {
            int _16998 = S3_COLOR_ARG1 & 15;
            vec4 _16995;
            if (_16998 == 0)
            {
                _16995 = _16383;
            }
            else
            {
                if (_16998 == 2)
                {
                    _16995 = _5632;
                }
                else
                {
                    if (_16998 == 3)
                    {
                        _16995 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16995 = _16427;
                    }
                }
            }
            int _17015 = S3_COLOR_ARG2 & 15;
            vec4 _17012;
            if (_17015 == 0)
            {
                _17012 = _16383;
            }
            else
            {
                if (_17015 == 2)
                {
                    _17012 = _5632;
                }
                else
                {
                    if (_17015 == 3)
                    {
                        _17012 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17012 = _16427;
                    }
                }
            }
            vec4 _17029;
            if (S3_COLOR_OP == 2)
            {
                _17029 = _16995;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _17029 = _17012;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _17029 = _16995 * _17012;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _17029 = (_16995 * _17012) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _17029 = _16995 + _17012;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _17029 = mix(_17012, _16995, vec4(_5632.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _17029 = mix(_17012, _16995, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _17029 = mix(_17012, _16995, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _17029 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _17081 = S3_ALPHA_ARG1 & 15;
            vec4 _17078;
            if (_17081 == 0)
            {
                _17078 = _16383;
            }
            else
            {
                if (_17081 == 2)
                {
                    _17078 = _5632;
                }
                else
                {
                    if (_17081 == 3)
                    {
                        _17078 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17078 = _16427;
                    }
                }
            }
            int _17098 = S3_ALPHA_ARG2 & 15;
            vec4 _17095;
            if (_17098 == 0)
            {
                _17095 = _16383;
            }
            else
            {
                if (_17098 == 2)
                {
                    _17095 = _5632;
                }
                else
                {
                    if (_17098 == 3)
                    {
                        _17095 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17095 = _16427;
                    }
                }
            }
            vec4 _17112;
            if (S3_ALPHA_OP == 2)
            {
                _17112 = _17078;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _17112 = _17095;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _17112 = _17078 * _17095;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _17112 = (_17078 * _17095) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _17112 = _17078 + _17095;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _17112 = mix(_17095, _17078, vec4(_5632.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _17112 = mix(_17095, _17078, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _17112 = mix(_17095, _17078, vec4(_16427.w));
                                        }
                                        else
                                        {
                                            _17112 = _16427;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16427 = vec4(_17029.xyz, _17112.w);
        }
        _20514 = _16427;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20512.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20521 = _20512;
    vec4 _20522 = _20513;
    vec4 _20523 = _20514;
    vec3 _20524 = _20515;
    vec4 _17162;
    do
    {
        float _17322;
        if (vView.w != 0.0)
        {
            _17322 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17322 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17347 = clamp(_20521.xyz, vec3(0.0), vec3(1.0));
            vec3 _17185 = _17347 * clamp(_20521.w, 0.0, 1.0);
            vec3 _17353 = abs(_17185);
            vec3 _17355 = _17353 * vec3(0.077399380505084991455078125);
            vec3 _17360 = pow((_17353 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17348;
            if (_17353.x <= 0.040449999272823333740234375)
            {
                _17348 = _17355.x;
            }
            else
            {
                _17348 = _17360.x;
            }
            float _17349;
            if (_17353.y <= 0.040449999272823333740234375)
            {
                _17349 = _17355.y;
            }
            else
            {
                _17349 = _17360.y;
            }
            float _17350;
            if (_17353.z <= 0.040449999272823333740234375)
            {
                _17350 = _17355.z;
            }
            else
            {
                _17350 = _17360.z;
            }
            vec3 _17395 = abs(_17347);
            vec3 _17397 = _17395 * vec3(0.077399380505084991455078125);
            vec3 _17402 = pow((_17395 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17390;
            if (_17395.x <= 0.040449999272823333740234375)
            {
                _17390 = _17397.x;
            }
            else
            {
                _17390 = _17402.x;
            }
            float _17391;
            if (_17395.y <= 0.040449999272823333740234375)
            {
                _17391 = _17397.y;
            }
            else
            {
                _17391 = _17402.y;
            }
            float _17392;
            if (_17395.z <= 0.040449999272823333740234375)
            {
                _17392 = _17397.z;
            }
            else
            {
                _17392 = _17402.z;
            }
            _17162 = vec4(min((vec3(ivec3(sign(_17185))) * vec3(_17348, _17349, _17350)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17347))) * vec3(_17390, _17391, _17392)) * _17322, 1.0);
            break;
        }
        vec3 _17434 = clamp(_20521.xyz, vec3(0.0), vec3(1.0));
        vec3 _17440 = abs(_17434);
        vec3 _17442 = _17440 * vec3(0.077399380505084991455078125);
        vec3 _17447 = pow((_17440 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17435;
        if (_17440.x <= 0.040449999272823333740234375)
        {
            _17435 = _17442.x;
        }
        else
        {
            _17435 = _17447.x;
        }
        float _17436;
        if (_17440.y <= 0.040449999272823333740234375)
        {
            _17436 = _17442.y;
        }
        else
        {
            _17436 = _17447.y;
        }
        float _17437;
        if (_17440.z <= 0.040449999272823333740234375)
        {
            _17437 = _17442.z;
        }
        else
        {
            _17437 = _17447.z;
        }
        vec3 _17476 = vec3(ivec3(sign(_17434))) * vec3(_17435, _17436, _17437);
        vec3 _17163;
        vec3 _17164;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17479 = clamp(_20522.xyz, vec3(0.0), vec3(1.0));
            vec3 _17485 = abs(_17479);
            vec3 _17487 = _17485 * vec3(0.077399380505084991455078125);
            vec3 _17492 = pow((_17485 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17480;
            if (_17485.x <= 0.040449999272823333740234375)
            {
                _17480 = _17487.x;
            }
            else
            {
                _17480 = _17492.x;
            }
            float _17481;
            if (_17485.y <= 0.040449999272823333740234375)
            {
                _17481 = _17487.y;
            }
            else
            {
                _17481 = _17492.y;
            }
            float _17482;
            if (_17485.z <= 0.040449999272823333740234375)
            {
                _17482 = _17487.z;
            }
            else
            {
                _17482 = _17492.z;
            }
            vec3 _17521 = vec3(ivec3(sign(_17479))) * vec3(_17480, _17481, _17482);
            vec3 _17214 = normalize(-vView.xyz);
            float _17218 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _17165 = vec3(0.0);
            vec3 _17166 = vec3(0.0);
            float _17167 = 1.0;
            int _17168 = 0;
            vec3 _17524 = clamp(_20523.xyz, vec3(0.0), vec3(1.0));
            vec3 _17530 = abs(_17524);
            vec3 _17532 = _17530 * vec3(0.077399380505084991455078125);
            vec3 _17537 = pow((_17530 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17525;
            if (_17530.x <= 0.040449999272823333740234375)
            {
                _17525 = _17532.x;
            }
            else
            {
                _17525 = _17537.x;
            }
            float _17526;
            if (_17530.y <= 0.040449999272823333740234375)
            {
                _17526 = _17532.y;
            }
            else
            {
                _17526 = _17537.y;
            }
            float _17527;
            if (_17530.z <= 0.040449999272823333740234375)
            {
                _17527 = _17532.z;
            }
            else
            {
                _17527 = _17537.z;
            }
            vec3 _17566 = vec3(ivec3(sign(_17524))) * vec3(_17525, _17526, _17527);
            float _17169;
            float _17581;
            bool _17585;
            float _17586;
            float _17736;
            bool _17737;
            float _17766;
            bool _17779;
            bool _17781;
            float _17782;
            float _17874;
            bool _17893;
            int _17894;
            float _17895;
            float _17980;
            bool _17981;
            float _18025;
            bool _18026;
            float _18055;
            bool _18096;
            int _18097;
            float _18098;
            float _18183;
            bool _18184;
            float _18228;
            bool _18229;
            float _18258;
            float _18300;
            float _18317;
            bool _18318;
            float _18418;
            float _18440;
            float _18462;
            float _18484;
            float _18506;
            vec4 _18527;
            vec4 _18528;
            vec4 _18529;
            vec4 _18530;
            float _18729;
            float _18803;
            float _18825;
            float _18847;
            float _18864;
            bool _18865;
            float _18965;
            float _18987;
            float _19009;
            float _19031;
            float _19053;
            vec4 _19074;
            vec4 _19075;
            vec4 _19076;
            vec4 _19077;
            float _19276;
            float _19350;
            float _19372;
            float _19394;
            float _19395;
            vec3 _19396;
            vec2 _19657;
            float _19658;
            int _19659;
            float _19660;
            float _19661;
            vec2 _19684;
            float _19685;
            int _19686;
            float _19687;
            float _19688;
            vec4 _20534;
            float _20535;
            float _20536;
            vec4 _20555;
            float _20556;
            float _20557;
            for (;;)
            {
                if (!(_17168 < 10))
                {
                    break;
                }
                if (_17168 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_17168].shadow.x > 0.5)
                {
                    do
                    {
                        int _17594 = int(SceneLights_1.gObjectLights.data[_17168].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_17168].shadow.y <= 0.0)
                        {
                            _17581 = 1.0;
                            break;
                        }
                        float _17584 = 0.0;
                        if (_17594 == 16)
                        {
                            _17778 = false;
                            do
                            {
                                int _17790 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17584 = 0.0;
                                int _17780 = 0;
                                for (;;)
                                {
                                    bool _17798_ladder_break = false;
                                    do
                                    {
                                        if (!(_17780 < 4))
                                        {
                                            _17798_ladder_break = true;
                                            break;
                                        }
                                        if (_17780 >= _17790)
                                        {
                                            _17798_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17874 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17780].xyz);
                                        }
                                        else
                                        {
                                            _17874 = vView.z;
                                        }
                                        if (_17874 > DeferredShadows_1.gCascadeSplit[_17780])
                                        {
                                            _17781 = true;
                                        }
                                        else
                                        {
                                            int _17902 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17981 = true;
                                                }
                                                else
                                                {
                                                    _17981 = DeferredShadows_1.gCascadeTexel[_17780] <= 0.0;
                                                }
                                                if (_17981)
                                                {
                                                    _17980 = 1.0;
                                                    break;
                                                }
                                                _17980 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17780]);
                                                break;
                                            } while(false);
                                            if (_17902 >= 3)
                                            {
                                                _17893 = _17902 <= 5;
                                            }
                                            else
                                            {
                                                _17893 = false;
                                            }
                                            if (_17893)
                                            {
                                                _17894 = clamp(int(floor((((float(3 + (2 * (_17902 - 3))) * _17980) - 1.0) * 0.5) + 0.5)), 1, _17902 + (-2)) + 2;
                                                _17895 = 1.0;
                                            }
                                            else
                                            {
                                                _17894 = _17902;
                                                _17895 = _17980;
                                            }
                                            do
                                            {
                                                if (_17894 == 1)
                                                {
                                                    _18025 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17894 == 2)
                                                {
                                                    _18026 = true;
                                                }
                                                else
                                                {
                                                    _18026 = _17894 == 6;
                                                }
                                                if (_18026)
                                                {
                                                    _18025 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17894 >= 3)
                                                {
                                                    _18026 = _17894 <= 5;
                                                }
                                                else
                                                {
                                                    _18026 = false;
                                                }
                                                if (_18026)
                                                {
                                                    _18025 = float(_17894 - 3) + 1.5;
                                                    break;
                                                }
                                                _18025 = 0.0;
                                                break;
                                            } while(false);
                                            float _17918 = _17895;
                                            float _17919 = _18025 * _17918;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _18055 = max(1.0, _17919);
                                            }
                                            else
                                            {
                                                _18055 = 1.0;
                                            }
                                            vec3 _17927 = vView.xyz + (_5540 * ((SceneLights_1.gObjectLights.data[_17168].shadow.z * _18055) * DeferredShadows_1.gCascadeTexel[_17780]));
                                            int _18069 = _17780 * 4;
                                            vec3 _18095 = (((DeferredShadows_1.gCascadeMatrix.data[_18069].xyz * _17927.x) + (DeferredShadows_1.gCascadeMatrix.data[_18069 + 1].xyz * _17927.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18069 + 2].xyz * _17927.z)) + DeferredShadows_1.gCascadeMatrix.data[_18069 + 3].xyz;
                                            float _17933 = (_17919 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17934 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17936 = 1.0 - _17934;
                                            float _17939 = _18095.z;
                                            _20534 = vec4(_17934, _17934, _17936, _17936);
                                            _20535 = float(_17780);
                                            _20536 = _17939;
                                            _19657 = _18095.xy;
                                            _19658 = DeferredShadows_1.gCascadeParams.z * _17895;
                                            _19659 = _17894;
                                            _19660 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17939 >= 1.0)
                                            {
                                                _17895 = 1.0;
                                            }
                                            else
                                            {
                                                _17895 = -1.0;
                                            }
                                            _19661 = _17895;
                                            float _17957 = _18095.x;
                                            if (_17957 < _17933)
                                            {
                                                _17893 = true;
                                            }
                                            else
                                            {
                                                _17893 = _18095.y < _17933;
                                            }
                                            if (_17893)
                                            {
                                                _17893 = true;
                                            }
                                            else
                                            {
                                                _17893 = _17957 > (1.0 - _17933);
                                            }
                                            if (_17893)
                                            {
                                                _17893 = true;
                                            }
                                            else
                                            {
                                                _17893 = _18095.y > (1.0 - _17933);
                                            }
                                            _17781 = !(!_17893);
                                        }
                                        if (_17781)
                                        {
                                            break;
                                        }
                                        _20555 = _20534;
                                        _20556 = _20535;
                                        _20557 = _20536;
                                        _19684 = _19657;
                                        _19685 = _19658;
                                        _19686 = _19659;
                                        _19687 = _19660;
                                        _19688 = _19661;
                                        if (_17780 > 0)
                                        {
                                            _17782 = DeferredShadows_1.gCascadeSplit[_17780 - 1];
                                        }
                                        else
                                        {
                                            _17782 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17839 = (DeferredShadows_1.gCascadeSplit[_17780] - _17782) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17839 > 0.0)
                                        {
                                            _17782 = clamp((_17874 - (DeferredShadows_1.gCascadeSplit[_17780] - _17839)) / _17839, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17782 = 0.0;
                                        }
                                        _17584 = _17782;
                                        if (_17782 > 0.0)
                                        {
                                            if ((_17780 + 1) >= _17790)
                                            {
                                                _19688 = 1.0;
                                            }
                                            else
                                            {
                                                int _17856 = _17780 + 1;
                                                int _18105 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _18184 = true;
                                                    }
                                                    else
                                                    {
                                                        _18184 = DeferredShadows_1.gCascadeTexel[_17856] <= 0.0;
                                                    }
                                                    if (_18184)
                                                    {
                                                        _18183 = 1.0;
                                                        break;
                                                    }
                                                    _18183 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17856]);
                                                    break;
                                                } while(false);
                                                if (_18105 >= 3)
                                                {
                                                    _18096 = _18105 <= 5;
                                                }
                                                else
                                                {
                                                    _18096 = false;
                                                }
                                                if (_18096)
                                                {
                                                    _18097 = clamp(int(floor((((float(3 + (2 * (_18105 - 3))) * _18183) - 1.0) * 0.5) + 0.5)), 1, _18105 + (-2)) + 2;
                                                    _18098 = 1.0;
                                                }
                                                else
                                                {
                                                    _18097 = _18105;
                                                    _18098 = _18183;
                                                }
                                                do
                                                {
                                                    if (_18097 == 1)
                                                    {
                                                        _18228 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_18097 == 2)
                                                    {
                                                        _18229 = true;
                                                    }
                                                    else
                                                    {
                                                        _18229 = _18097 == 6;
                                                    }
                                                    if (_18229)
                                                    {
                                                        _18228 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_18097 >= 3)
                                                    {
                                                        _18229 = _18097 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _18229 = false;
                                                    }
                                                    if (_18229)
                                                    {
                                                        _18228 = float(_18097 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _18228 = 0.0;
                                                    break;
                                                } while(false);
                                                float _18121 = _18098;
                                                float _18122 = _18228 * _18121;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18258 = max(1.0, _18122);
                                                }
                                                else
                                                {
                                                    _18258 = 1.0;
                                                }
                                                vec3 _18130 = vView.xyz + (_5540 * ((SceneLights_1.gObjectLights.data[_17168].shadow.z * _18258) * DeferredShadows_1.gCascadeTexel[_17856]));
                                                int _18272 = _17856 * 4;
                                                vec3 _18298 = (((DeferredShadows_1.gCascadeMatrix.data[_18272].xyz * _18130.x) + (DeferredShadows_1.gCascadeMatrix.data[_18272 + 1].xyz * _18130.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18272 + 2].xyz * _18130.z)) + DeferredShadows_1.gCascadeMatrix.data[_18272 + 3].xyz;
                                                float _18136 = (_18122 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _18137 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _18139 = 1.0 - _18137;
                                                float _18142 = _18298.z;
                                                _20555 = vec4(_18137, _18137, _18139, _18139);
                                                _20556 = float(_17856);
                                                _20557 = _18142;
                                                _19684 = _18298.xy;
                                                _19685 = DeferredShadows_1.gCascadeParams.z * _18098;
                                                _19686 = _18097;
                                                _19687 = DeferredShadows_1.gCascadePcf.y;
                                                if (_18142 >= 1.0)
                                                {
                                                    _18098 = 1.0;
                                                }
                                                else
                                                {
                                                    _18098 = -1.0;
                                                }
                                                _19688 = _18098;
                                                float _18160 = _18298.x;
                                                if (_18160 < _18136)
                                                {
                                                    _18096 = true;
                                                }
                                                else
                                                {
                                                    _18096 = _18298.y < _18136;
                                                }
                                                if (_18096)
                                                {
                                                    _18096 = true;
                                                }
                                                else
                                                {
                                                    _18096 = _18160 > (1.0 - _18136);
                                                }
                                                if (_18096)
                                                {
                                                    _18096 = true;
                                                }
                                                else
                                                {
                                                    _18096 = _18298.y > (1.0 - _18136);
                                                }
                                                if (!(!_18096))
                                                {
                                                    _17584 = 0.0;
                                                }
                                            }
                                        }
                                        _17778 = true;
                                        _17779 = true;
                                        _17798_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17798_ladder_break)
                                    {
                                        break;
                                    }
                                    _17780++;
                                    continue;
                                }
                                if (_17778)
                                {
                                    break;
                                }
                                _17778 = true;
                                _17779 = false;
                                break;
                            } while(false);
                            if (!_17779)
                            {
                                _17581 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17594 < 0)
                            {
                                _17585 = true;
                            }
                            else
                            {
                                _17585 = _17594 >= 16;
                            }
                            if (_17585)
                            {
                                _17581 = 1.0;
                                break;
                            }
                            int _17613 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17613 == 1)
                                {
                                    _17736 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17613 == 2)
                                {
                                    _17737 = true;
                                }
                                else
                                {
                                    _17737 = _17613 == 6;
                                }
                                if (_17737)
                                {
                                    _17736 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17613 >= 3)
                                {
                                    _17737 = _17613 <= 5;
                                }
                                else
                                {
                                    _17737 = false;
                                }
                                if (_17737)
                                {
                                    _17736 = float(_17613 - 3) + 1.5;
                                    break;
                                }
                                _17736 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17766 = max(1.0, _17736);
                            }
                            else
                            {
                                _17766 = 1.0;
                            }
                            vec3 _17626 = vView.xyz + (_5540 * ((SceneLights_1.gObjectLights.data[_17168].shadow.z * _17766) * length(SceneLights_1.gObjectLights.data[_17168].position.xyz - vView.xyz)));
                            int _17627 = _17594 * 4;
                            vec4 _17649 = (((DeferredShadows_1.gShadowMatrix.data[_17627] * _17626.x) + (DeferredShadows_1.gShadowMatrix.data[_17627 + 1] * _17626.y)) + (DeferredShadows_1.gShadowMatrix.data[_17627 + 2] * _17626.z)) + DeferredShadows_1.gShadowMatrix.data[_17627 + 3];
                            float _17650 = _17649.w;
                            if (_17650 <= 0.0)
                            {
                                _17581 = 1.0;
                                break;
                            }
                            vec3 _17656 = _17649.xyz / vec3(_17650);
                            float _17661 = _17656.z;
                            if (_17661 >= 1.0)
                            {
                                _17585 = true;
                            }
                            else
                            {
                                _17585 = _17656.x < DeferredShadows_1.gShadowRect.data[_17594].x;
                            }
                            if (_17585)
                            {
                                _17585 = true;
                            }
                            else
                            {
                                _17585 = _17656.y < DeferredShadows_1.gShadowRect.data[_17594].y;
                            }
                            if (_17585)
                            {
                                _17585 = true;
                            }
                            else
                            {
                                _17585 = _17656.x > DeferredShadows_1.gShadowRect.data[_17594].z;
                            }
                            if (_17585)
                            {
                                _17585 = true;
                            }
                            else
                            {
                                _17585 = _17656.y > DeferredShadows_1.gShadowRect.data[_17594].w;
                            }
                            if (_17585)
                            {
                                _17581 = 1.0;
                                break;
                            }
                            float _17695 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17703 = vec4(DeferredShadows_1.gShadowRect.data[_17594].xy + vec2(_17695), DeferredShadows_1.gShadowRect.data[_17594].zw - vec2(_17695));
                            _20534 = _17703;
                            _20535 = -1.0;
                            _20536 = _17661;
                            vec2 _17706 = _17656.xy;
                            _19657 = _17706;
                            _19658 = DeferredShadows_1.gShadowParams.x;
                            _19659 = _17613;
                            _19660 = DeferredShadows_1.gShadowParams.z;
                            _19661 = -1.0;
                            _20555 = _17703;
                            _20556 = -1.0;
                            _20557 = _17661;
                            _19684 = _17706;
                            _19685 = DeferredShadows_1.gShadowParams.x;
                            _19686 = _17613;
                            _19687 = DeferredShadows_1.gShadowParams.z;
                            _19688 = -1.0;
                        }
                        do
                        {
                            if (_19661 >= 0.0)
                            {
                                _18300 = _19661;
                                break;
                            }
                            do
                            {
                                if (_19659 == 1)
                                {
                                    float _18327 = _19660 * _19658;
                                    float _18328 = _18327 * 0.5;
                                    float _18329 = _18327 * (-0.5);
                                    do
                                    {
                                        vec2 _18425 = clamp(_19657 + vec2(_18329), _20534.xy, _20534.zw);
                                        if (_20535 < 0.0)
                                        {
                                            _18418 = texture(tex8, vec3(_18425, _20536));
                                            break;
                                        }
                                        _18418 = texture(tex9, vec4(vec3(_18425, _20535), _20536));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18447 = clamp(_19657 + vec2(_18328, _18329), _20534.xy, _20534.zw);
                                        if (_20535 < 0.0)
                                        {
                                            _18440 = texture(tex8, vec3(_18447, _20536));
                                            break;
                                        }
                                        _18440 = texture(tex9, vec4(vec3(_18447, _20535), _20536));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18469 = clamp(_19657 + vec2(_18329, _18328), _20534.xy, _20534.zw);
                                        if (_20535 < 0.0)
                                        {
                                            _18462 = texture(tex8, vec3(_18469, _20536));
                                            break;
                                        }
                                        _18462 = texture(tex9, vec4(vec3(_18469, _20535), _20536));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18491 = clamp(_19657 + vec2(_18328), _20534.xy, _20534.zw);
                                        if (_20535 < 0.0)
                                        {
                                            _18484 = texture(tex8, vec3(_18491, _20536));
                                            break;
                                        }
                                        _18484 = texture(tex9, vec4(vec3(_18491, _20535), _20536));
                                        break;
                                    } while(false);
                                    _18317 = (((_18418 + _18440) + _18462) + _18484) * 0.25;
                                    break;
                                }
                                if (_19659 == 2)
                                {
                                    int _18319 = -1;
                                    float _18320 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18319 <= 1))
                                        {
                                            break;
                                        }
                                        int _18321 = -1;
                                        for (;;)
                                        {
                                            if (!(_18321 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18513 = clamp(_19657 + (vec2(float(_18321), float(_18319)) * (_19660 * _19658)), _20534.xy, _20534.zw);
                                                if (_20535 < 0.0)
                                                {
                                                    _18506 = texture(tex8, vec3(_18513, _20536));
                                                    break;
                                                }
                                                _18506 = texture(tex9, vec4(vec3(_18513, _20535), _20536));
                                                break;
                                            } while(false);
                                            _18321++;
                                            _18320 += _18506;
                                            continue;
                                        }
                                        _18319++;
                                        continue;
                                    }
                                    _18317 = _18320 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19659 >= 3)
                                {
                                    _18318 = _19659 <= 5;
                                }
                                else
                                {
                                    _18318 = false;
                                }
                                if (_18318)
                                {
                                    int _18400 = 3 + (2 * (_19659 - 3));
                                    vec2 _18539 = (_19657 / vec2(_19658)) + vec2(0.5);
                                    vec2 _18540 = floor(_18539);
                                    vec2 _18541 = _18539 - _18540;
                                    vec2 _18544 = (_18540 - vec2(0.5)) * _19658;
                                    float _18545 = _18541.x;
                                    if (_18400 == 3)
                                    {
                                        float _18660 = 2.0 * _18545;
                                        float _18661 = 3.0 - _18660;
                                        float _18662 = 1.0 + _18660;
                                        _18527 = vec4(_18661, _18662, 0.0, 0.0);
                                        _18528 = vec4(((2.0 - _18545) / _18661) - 1.0, (_18545 / _18662) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18400 == 5)
                                        {
                                            float _18645 = 3.0 * _18545;
                                            float _18646 = 4.0 - _18645;
                                            float _18647 = 1.0 + _18645;
                                            _18527 = vec4(_18646, 7.0, _18647, 0.0);
                                            _18528 = vec4(((3.0 - (2.0 * _18545)) / _18646) - 2.0, (3.0 + _18545) * 0.14285714924335479736328125, (_18545 / _18647) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18619 = 5.0 * _18545;
                                            float _18620 = _18619 - 6.0;
                                            float _18621 = 11.0 * _18545;
                                            float _18622 = _18621 - 28.0;
                                            float _18624 = (-17.0) - _18621;
                                            float _18626 = (-1.0) - _18619;
                                            _18527 = vec4(_18620, _18622, _18624, _18626);
                                            float _18628 = 4.0 * _18545;
                                            _18528 = vec4(((_18628 - 5.0) / _18620) - 3.0, ((_18628 - 16.0) / _18622) - 1.0, (((-5.0) - (7.0 * _18545)) / _18624) + 1.0, ((-_18545) / _18626) + 3.0);
                                        }
                                    }
                                    float _18547 = _18541.y;
                                    if (_18400 == 3)
                                    {
                                        float _18717 = 2.0 * _18547;
                                        float _18718 = 3.0 - _18717;
                                        float _18719 = 1.0 + _18717;
                                        _18529 = vec4(_18718, _18719, 0.0, 0.0);
                                        _18530 = vec4(((2.0 - _18547) / _18718) - 1.0, (_18547 / _18719) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18400 == 5)
                                        {
                                            float _18702 = 3.0 * _18547;
                                            float _18703 = 4.0 - _18702;
                                            float _18704 = 1.0 + _18702;
                                            _18529 = vec4(_18703, 7.0, _18704, 0.0);
                                            _18530 = vec4(((3.0 - (2.0 * _18547)) / _18703) - 2.0, (3.0 + _18547) * 0.14285714924335479736328125, (_18547 / _18704) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18676 = 5.0 * _18547;
                                            float _18677 = _18676 - 6.0;
                                            float _18678 = 11.0 * _18547;
                                            float _18679 = _18678 - 28.0;
                                            float _18681 = (-17.0) - _18678;
                                            float _18683 = (-1.0) - _18676;
                                            _18529 = vec4(_18677, _18679, _18681, _18683);
                                            float _18685 = 4.0 * _18547;
                                            _18530 = vec4(((_18685 - 5.0) / _18677) - 3.0, ((_18685 - 16.0) / _18679) - 1.0, (((-5.0) - (7.0 * _18547)) / _18681) + 1.0, ((-_18547) / _18683) + 3.0);
                                        }
                                    }
                                    int _18550 = (_18400 / 2) + 1;
                                    int _18531 = 0;
                                    float _18532 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18531 < 4))
                                        {
                                            break;
                                        }
                                        if (_18531 >= _18550)
                                        {
                                            break;
                                        }
                                        int _18533 = 0;
                                        for (;;)
                                        {
                                            if (!(_18533 < 4))
                                            {
                                                break;
                                            }
                                            if (_18533 >= _18550)
                                            {
                                                break;
                                            }
                                            int _18575 = _18533;
                                            do
                                            {
                                                vec2 _18736 = clamp(_18544 + (vec2(_18528[_18575], _18530[_18531]) * _19658), _20534.xy, _20534.zw);
                                                if (_20535 < 0.0)
                                                {
                                                    _18729 = texture(tex8, vec3(_18736, _20536));
                                                    break;
                                                }
                                                _18729 = texture(tex9, vec4(vec3(_18736, _20535), _20536));
                                                break;
                                            } while(false);
                                            _18533++;
                                            _18532 += ((_18527[_18575] * _18529[_18531]) * _18729);
                                            continue;
                                        }
                                        _18531++;
                                        continue;
                                    }
                                    _18317 = _18532 / (dot(_18527, vec4(1.0)) * dot(_18529, vec4(1.0)));
                                    break;
                                }
                                if (_19659 == 6)
                                {
                                    int _18410 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18411 = _19660 * _19658;
                                    float _18755 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18750 = 0;
                                    float _18751 = 0.0;
                                    float _18756 = float(_18410);
                                    for (;;)
                                    {
                                        if (!(_18750 < 32))
                                        {
                                            break;
                                        }
                                        if (_18750 >= _18410)
                                        {
                                            break;
                                        }
                                        float _18777 = (float(_18750) * 2.3999631404876708984375) + _18755;
                                        do
                                        {
                                            vec2 _18810 = clamp(_19657 + (vec2(cos(_18777), sin(_18777)) * (sqrt((float(_18750) + 0.5) / _18756) * _18411)), _20534.xy, _20534.zw);
                                            if (_20535 < 0.0)
                                            {
                                                _18803 = texture(tex8, vec3(_18810, _20536));
                                                break;
                                            }
                                            _18803 = texture(tex9, vec4(vec3(_18810, _20535), _20536));
                                            break;
                                        } while(false);
                                        _18750++;
                                        _18751 += _18803;
                                        continue;
                                    }
                                    _18317 = _18751 / _18756;
                                    break;
                                }
                                do
                                {
                                    vec2 _18832 = clamp(_19657, _20534.xy, _20534.zw);
                                    if (_20535 < 0.0)
                                    {
                                        _18825 = texture(tex8, vec3(_18832, _20536));
                                        break;
                                    }
                                    _18825 = texture(tex9, vec4(vec3(_18832, _20535), _20536));
                                    break;
                                } while(false);
                                _18317 = _18825;
                                break;
                            } while(false);
                            _18300 = _18317;
                            break;
                        } while(false);
                        if (_17584 > 0.0)
                        {
                            do
                            {
                                if (_19688 >= 0.0)
                                {
                                    _18847 = _19688;
                                    break;
                                }
                                do
                                {
                                    if (_19686 == 1)
                                    {
                                        float _18874 = _19687 * _19685;
                                        float _18875 = _18874 * 0.5;
                                        float _18876 = _18874 * (-0.5);
                                        do
                                        {
                                            vec2 _18972 = clamp(_19684 + vec2(_18876), _20555.xy, _20555.zw);
                                            if (_20556 < 0.0)
                                            {
                                                _18965 = texture(tex8, vec3(_18972, _20557));
                                                break;
                                            }
                                            _18965 = texture(tex9, vec4(vec3(_18972, _20556), _20557));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18994 = clamp(_19684 + vec2(_18875, _18876), _20555.xy, _20555.zw);
                                            if (_20556 < 0.0)
                                            {
                                                _18987 = texture(tex8, vec3(_18994, _20557));
                                                break;
                                            }
                                            _18987 = texture(tex9, vec4(vec3(_18994, _20556), _20557));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _19016 = clamp(_19684 + vec2(_18876, _18875), _20555.xy, _20555.zw);
                                            if (_20556 < 0.0)
                                            {
                                                _19009 = texture(tex8, vec3(_19016, _20557));
                                                break;
                                            }
                                            _19009 = texture(tex9, vec4(vec3(_19016, _20556), _20557));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _19038 = clamp(_19684 + vec2(_18875), _20555.xy, _20555.zw);
                                            if (_20556 < 0.0)
                                            {
                                                _19031 = texture(tex8, vec3(_19038, _20557));
                                                break;
                                            }
                                            _19031 = texture(tex9, vec4(vec3(_19038, _20556), _20557));
                                            break;
                                        } while(false);
                                        _18864 = (((_18965 + _18987) + _19009) + _19031) * 0.25;
                                        break;
                                    }
                                    if (_19686 == 2)
                                    {
                                        int _18866 = -1;
                                        float _18867 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18866 <= 1))
                                            {
                                                break;
                                            }
                                            int _18868 = -1;
                                            for (;;)
                                            {
                                                if (!(_18868 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _19060 = clamp(_19684 + (vec2(float(_18868), float(_18866)) * (_19687 * _19685)), _20555.xy, _20555.zw);
                                                    if (_20556 < 0.0)
                                                    {
                                                        _19053 = texture(tex8, vec3(_19060, _20557));
                                                        break;
                                                    }
                                                    _19053 = texture(tex9, vec4(vec3(_19060, _20556), _20557));
                                                    break;
                                                } while(false);
                                                _18868++;
                                                _18867 += _19053;
                                                continue;
                                            }
                                            _18866++;
                                            continue;
                                        }
                                        _18864 = _18867 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19686 >= 3)
                                    {
                                        _18865 = _19686 <= 5;
                                    }
                                    else
                                    {
                                        _18865 = false;
                                    }
                                    if (_18865)
                                    {
                                        int _18947 = 3 + (2 * (_19686 - 3));
                                        vec2 _19086 = (_19684 / vec2(_19685)) + vec2(0.5);
                                        vec2 _19087 = floor(_19086);
                                        vec2 _19088 = _19086 - _19087;
                                        vec2 _19091 = (_19087 - vec2(0.5)) * _19685;
                                        float _19092 = _19088.x;
                                        if (_18947 == 3)
                                        {
                                            float _19207 = 2.0 * _19092;
                                            float _19208 = 3.0 - _19207;
                                            float _19209 = 1.0 + _19207;
                                            _19074 = vec4(_19208, _19209, 0.0, 0.0);
                                            _19075 = vec4(((2.0 - _19092) / _19208) - 1.0, (_19092 / _19209) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18947 == 5)
                                            {
                                                float _19192 = 3.0 * _19092;
                                                float _19193 = 4.0 - _19192;
                                                float _19194 = 1.0 + _19192;
                                                _19074 = vec4(_19193, 7.0, _19194, 0.0);
                                                _19075 = vec4(((3.0 - (2.0 * _19092)) / _19193) - 2.0, (3.0 + _19092) * 0.14285714924335479736328125, (_19092 / _19194) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19166 = 5.0 * _19092;
                                                float _19167 = _19166 - 6.0;
                                                float _19168 = 11.0 * _19092;
                                                float _19169 = _19168 - 28.0;
                                                float _19171 = (-17.0) - _19168;
                                                float _19173 = (-1.0) - _19166;
                                                _19074 = vec4(_19167, _19169, _19171, _19173);
                                                float _19175 = 4.0 * _19092;
                                                _19075 = vec4(((_19175 - 5.0) / _19167) - 3.0, ((_19175 - 16.0) / _19169) - 1.0, (((-5.0) - (7.0 * _19092)) / _19171) + 1.0, ((-_19092) / _19173) + 3.0);
                                            }
                                        }
                                        float _19094 = _19088.y;
                                        if (_18947 == 3)
                                        {
                                            float _19264 = 2.0 * _19094;
                                            float _19265 = 3.0 - _19264;
                                            float _19266 = 1.0 + _19264;
                                            _19076 = vec4(_19265, _19266, 0.0, 0.0);
                                            _19077 = vec4(((2.0 - _19094) / _19265) - 1.0, (_19094 / _19266) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18947 == 5)
                                            {
                                                float _19249 = 3.0 * _19094;
                                                float _19250 = 4.0 - _19249;
                                                float _19251 = 1.0 + _19249;
                                                _19076 = vec4(_19250, 7.0, _19251, 0.0);
                                                _19077 = vec4(((3.0 - (2.0 * _19094)) / _19250) - 2.0, (3.0 + _19094) * 0.14285714924335479736328125, (_19094 / _19251) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19223 = 5.0 * _19094;
                                                float _19224 = _19223 - 6.0;
                                                float _19225 = 11.0 * _19094;
                                                float _19226 = _19225 - 28.0;
                                                float _19228 = (-17.0) - _19225;
                                                float _19230 = (-1.0) - _19223;
                                                _19076 = vec4(_19224, _19226, _19228, _19230);
                                                float _19232 = 4.0 * _19094;
                                                _19077 = vec4(((_19232 - 5.0) / _19224) - 3.0, ((_19232 - 16.0) / _19226) - 1.0, (((-5.0) - (7.0 * _19094)) / _19228) + 1.0, ((-_19094) / _19230) + 3.0);
                                            }
                                        }
                                        int _19097 = (_18947 / 2) + 1;
                                        int _19078 = 0;
                                        float _19079 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_19078 < 4))
                                            {
                                                break;
                                            }
                                            if (_19078 >= _19097)
                                            {
                                                break;
                                            }
                                            int _19080 = 0;
                                            for (;;)
                                            {
                                                if (!(_19080 < 4))
                                                {
                                                    break;
                                                }
                                                if (_19080 >= _19097)
                                                {
                                                    break;
                                                }
                                                int _19122 = _19080;
                                                do
                                                {
                                                    vec2 _19283 = clamp(_19091 + (vec2(_19075[_19122], _19077[_19078]) * _19685), _20555.xy, _20555.zw);
                                                    if (_20556 < 0.0)
                                                    {
                                                        _19276 = texture(tex8, vec3(_19283, _20557));
                                                        break;
                                                    }
                                                    _19276 = texture(tex9, vec4(vec3(_19283, _20556), _20557));
                                                    break;
                                                } while(false);
                                                _19080++;
                                                _19079 += ((_19074[_19122] * _19076[_19078]) * _19276);
                                                continue;
                                            }
                                            _19078++;
                                            continue;
                                        }
                                        _18864 = _19079 / (dot(_19074, vec4(1.0)) * dot(_19076, vec4(1.0)));
                                        break;
                                    }
                                    if (_19686 == 6)
                                    {
                                        int _18957 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18958 = _19687 * _19685;
                                        float _19302 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19297 = 0;
                                        float _19298 = 0.0;
                                        float _19303 = float(_18957);
                                        for (;;)
                                        {
                                            if (!(_19297 < 32))
                                            {
                                                break;
                                            }
                                            if (_19297 >= _18957)
                                            {
                                                break;
                                            }
                                            float _19324 = (float(_19297) * 2.3999631404876708984375) + _19302;
                                            do
                                            {
                                                vec2 _19357 = clamp(_19684 + (vec2(cos(_19324), sin(_19324)) * (sqrt((float(_19297) + 0.5) / _19303) * _18958)), _20555.xy, _20555.zw);
                                                if (_20556 < 0.0)
                                                {
                                                    _19350 = texture(tex8, vec3(_19357, _20557));
                                                    break;
                                                }
                                                _19350 = texture(tex9, vec4(vec3(_19357, _20556), _20557));
                                                break;
                                            } while(false);
                                            _19297++;
                                            _19298 += _19350;
                                            continue;
                                        }
                                        _18864 = _19298 / _19303;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19379 = clamp(_19684, _20555.xy, _20555.zw);
                                        if (_20556 < 0.0)
                                        {
                                            _19372 = texture(tex8, vec3(_19379, _20557));
                                            break;
                                        }
                                        _19372 = texture(tex9, vec4(vec3(_19379, _20556), _20557));
                                        break;
                                    } while(false);
                                    _18864 = _19372;
                                    break;
                                } while(false);
                                _18847 = _18864;
                                break;
                            } while(false);
                            _17586 = mix(_18300, _18847, _17584);
                        }
                        else
                        {
                            _17586 = _18300;
                        }
                        _17581 = mix(1.0, _17586, SceneLights_1.gObjectLights.data[_17168].shadow.y);
                        break;
                    } while(false);
                    _17169 = _17581;
                }
                else
                {
                    _17169 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_17168].shadow.x + 0.5) - 1) == 16)
                {
                    _17167 = _17169;
                }
                do
                {
                    int _19401 = int(SceneLights_1.gObjectLights.data[_17168].color.w);
                    if (_19401 == 3)
                    {
                        _19396 = -SceneLights_1.gObjectLights.data[_17168].direction.xyz;
                        _19394 = 0.0;
                        _19395 = 1.0;
                    }
                    else
                    {
                        vec3 _19406 = SceneLights_1.gObjectLights.data[_17168].position.xyz - vView.xyz;
                        float _19408 = max(length(_19406), 9.9999999747524270787835121154785e-07);
                        if (_19408 >= SceneLights_1.gObjectLights.data[_17168].position.w)
                        {
                            break;
                        }
                        vec3 _19414 = _19406 / vec3(_19408);
                        float _19415 = _19408 / SceneLights_1.gObjectLights.data[_17168].position.w;
                        float _19420 = clamp(1.0 - (((_19415 * _19415) * _19415) * _19415), 0.0, 1.0);
                        float _19432 = (_19420 * _19420) / max((SceneLights_1.gObjectLights.data[_17168].attenuation.x + (SceneLights_1.gObjectLights.data[_17168].attenuation.y * _19408)) + ((SceneLights_1.gObjectLights.data[_17168].attenuation.z * _19408) * _19408), 9.9999999747524270787835121154785e-07);
                        if (_19401 == 2)
                        {
                            float _19474 = dot(-_19414, SceneLights_1.gObjectLights.data[_17168].direction.xyz);
                            if (_19474 <= SceneLights_1.gObjectLights.data[_17168].spot.y)
                            {
                                break;
                            }
                            if (_19474 < SceneLights_1.gObjectLights.data[_17168].spot.x)
                            {
                                _19395 = _19432 * pow(max((_19474 - SceneLights_1.gObjectLights.data[_17168].spot.y) / max(SceneLights_1.gObjectLights.data[_17168].spot.x - SceneLights_1.gObjectLights.data[_17168].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_17168].direction.w);
                            }
                            else
                            {
                                _19395 = _19432;
                            }
                            _19394 = 0.0;
                        }
                        else
                        {
                            if (_19401 == 4)
                            {
                                vec3 _19439 = -_19406;
                                float _19442 = dot(_19439, SceneLights_1.gObjectLights.data[_17168].direction.xyz);
                                if (_19442 <= SceneLights_1.gObjectLights.data[_17168].attenuation.w)
                                {
                                    break;
                                }
                                float _19454 = sqrt(SceneLights_1.gObjectLights.data[_17168].attenuation.w * 0.5);
                                if (_19454 > 0.0)
                                {
                                    _19394 = smoothstep(SceneLights_1.gObjectLights.data[_17168].attenuation.w, SceneLights_1.gObjectLights.data[_17168].attenuation.w + _19454, _19442);
                                }
                                else
                                {
                                    _19394 = 1.0;
                                }
                                float _19462 = dot(_19439, cross(SceneLights_1.gObjectLights.data[_17168].direction.xyz, SceneLights_1.gObjectLights.data[_17168].up.xyz) * SceneLights_1.gObjectLights.data[_17168].up.w) / _19442;
                                float _19464 = dot(_19439, SceneLights_1.gObjectLights.data[_17168].up.xyz) / _19442;
                                float _19545 = SceneLights_1.gObjectLights.data[_17168].beam.y + (SceneLights_1.gObjectLights.data[_17168].beam.w * clamp(_19462 / SceneLights_1.gObjectLights.data[_17168].shape.z, 0.0, 1.0));
                                float _19562 = SceneLights_1.gObjectLights.data[_17168].spot.y / max(abs(_19464 - SceneLights_1.gObjectLights.data[_17168].spot.x), SceneLights_1.gObjectLights.data[_17168].spot.y);
                                float _19466 = _19394;
                                _19394 = max(0.0, SceneLights_1.gObjectLights.data[_17168].direction.w);
                                _19395 = _19432 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17168].shape.x, SceneLights_1.gObjectLights.data[_17168].beam.x, abs(_19462))) * (1.0 - smoothstep(_19545 - SceneLights_1.gObjectLights.data[_17168].spot.w, _19545 + SceneLights_1.gObjectLights.data[_17168].spot.w, _19464))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17168].shape.y, SceneLights_1.gObjectLights.data[_17168].beam.z, -_19464))) * mix(SceneLights_1.gObjectLights.data[_17168].shape.w, 1.0, _19562 * _19562)) * _19466);
                            }
                            else
                            {
                                _19394 = 0.0;
                                _19395 = _19432;
                            }
                        }
                        _19396 = _19414;
                    }
                    float _19500 = _19395 * _17169;
                    float _19502 = dot(_5540, _19396);
                    float _19507 = (_19502 + _19394) / (1.0 + _19394);
                    if (_19507 <= 0.0)
                    {
                        break;
                    }
                    _17165 += ((SceneLights_1.gObjectLights.data[_17168].color.xyz * _19507) * _19500);
                    if (_19502 <= 0.0)
                    {
                        break;
                    }
                    _17166 += ((SceneLights_1.gObjectLights.data[_17168].color.xyz * pow(max(dot(_5540, normalize(_19396 + _17214)), 0.0), _17218)) * _19500);
                    break;
                } while(false);
                _17168++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _17169 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _17169 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _17163 = max(_17566 - (_17521 * ((1.0 - _17167) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _17164 = _20524 * (1.0 - ((1.0 - _17167) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _17163 = _17566;
                _17164 = _20524;
            }
            _17163 = (_17163 + (max(_17476 - _17521, vec3(0.0)) * min(_17165, vec3(1.0)))) + min(_17166 * _17169, vec3(1.0));
        }
        else
        {
            _17164 = _20524;
            _17163 = _17476;
        }
        vec3 _19574 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19576 = _19574 * vec3(0.077399380505084991455078125);
        vec3 _19581 = pow((_19574 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19569;
        if (_19574.x <= 0.040449999272823333740234375)
        {
            _19569 = _19576.x;
        }
        else
        {
            _19569 = _19581.x;
        }
        float _19570;
        if (_19574.y <= 0.040449999272823333740234375)
        {
            _19570 = _19576.y;
        }
        else
        {
            _19570 = _19581.y;
        }
        float _19571;
        if (_19574.z <= 0.040449999272823333740234375)
        {
            _19571 = _19576.z;
        }
        else
        {
            _19571 = _19581.z;
        }
        _17162 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19569, _19570, _19571), _17163 + _17164, vec3(_17322)), _20521.w);
        break;
    } while(false);
    rhi_FragColor = _17162;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _17162.w);
}

