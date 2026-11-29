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
    bool _17538 = false;
    bool _14391 = false;
    bool _14184 = false;
    bool _13479 = false;
    bool _11662 = false;
    bool _11455 = false;
    bool _10750 = false;
    bool _8933 = false;
    bool _8726 = false;
    bool _8021 = false;
    vec3 _5428 = dFdx(vView.xyz);
    vec3 _5431 = dFdy(vView.xyz);
    vec3 _5403 = normalize(cross(_5428, _5431));
    vec3 _5397;
    if (dot(_5403, vView.xyz) > 0.0)
    {
        _5397 = -_5403;
    }
    else
    {
        _5397 = _5403;
    }
    float _5410 = length(vNormal.xyz);
    if (_5410 > 9.9999999747524270787835121154785e-07)
    {
        _5397 = vNormal.xyz / vec3(_5410);
    }
    else
    {
        _5397 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5397, _5397) < (-0.89999997615814208984375))
    {
        _5397 = -_5397;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5433;
    do
    {
        int _5434;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5434 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5434 = -1;
        }
        bool _5435;
        if (_5434 >= 0)
        {
            _5435 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5435 = false;
        }
        if (_5435)
        {
            float _5469 = (SceneMaterial_1.gMatParams.z * float(_5434)) * 0.0039215688593685626983642578125;
            float _5436;
            if (_5469 > 0.9900000095367431640625)
            {
                _5436 = 1.0;
            }
            else
            {
                _5436 = _5469;
            }
            _5433 = _5436;
            break;
        }
        _5433 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5433);
    bool _5498 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5705 = dFdx(vView.xyz);
    vec3 _5708 = dFdy(vView.xyz);
    vec3 _5503 = cross(_5705, _5708);
    bool _5504 = STAGES > 0;
    vec4 _5481;
    if (_5504)
    {
        if (S0_TEX != 0)
        {
            vec2 _5709;
            if (S0_UV == 1)
            {
                _5709 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5709 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5709 = vUv3;
                    }
                    else
                    {
                        _5709 = vUv0;
                    }
                }
            }
            _5481 = texture(tex0, _5709);
        }
        else
        {
            _5481 = vec4(1.0);
        }
    }
    else
    {
        _5481 = vec4(1.0);
    }
    bool _5516 = STAGES > 1;
    vec4 _5482;
    vec2 _5483;
    if (_5516)
    {
        if (S1_TEX != 0)
        {
            vec2 _5729;
            if (S1_UV == 1)
            {
                _5729 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5729 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5729 = vUv3;
                    }
                    else
                    {
                        _5729 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5749;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5768 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5771 = cos(_5768) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5773 = sin(_5768) * SceneMaterial_1.gStageBump.data[0].x;
                        _5749 = vec4(_5771, _5773, -_5773, _5771);
                    }
                    else
                    {
                        _5749 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5785 = ((_5481.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5787 = _5785.x;
                    float _5790 = _5785.y;
                    _5483 = _5729 + vec2((_5749.x * _5787) + (_5749.z * _5790), (_5749.y * _5787) + (_5749.w * _5790));
                }
                else
                {
                    _5483 = _5729;
                }
            }
            else
            {
                _5483 = _5729;
            }
            _5482 = texture(tex1, _5483);
        }
        else
        {
            _5482 = vec4(1.0);
        }
    }
    else
    {
        _5482 = vec4(1.0);
    }
    bool _5541 = STAGES > 2;
    vec4 _5484;
    if (_5541)
    {
        if (S2_TEX != 0)
        {
            vec2 _5799;
            if (S2_UV == 1)
            {
                _5799 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5799 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5799 = vUv3;
                    }
                    else
                    {
                        _5799 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5819;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5838 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5841 = cos(_5838) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5843 = sin(_5838) * SceneMaterial_1.gStageBump.data[1].x;
                        _5819 = vec4(_5841, _5843, -_5843, _5841);
                    }
                    else
                    {
                        _5819 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5855 = ((_5482.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5857 = _5855.x;
                    float _5860 = _5855.y;
                    _5483 = _5799 + vec2((_5819.x * _5857) + (_5819.z * _5860), (_5819.y * _5857) + (_5819.w * _5860));
                }
                else
                {
                    _5483 = _5799;
                }
            }
            else
            {
                _5483 = _5799;
            }
            _5484 = texture(tex2, _5483);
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
    bool _5566 = STAGES > 3;
    vec4 _5485;
    if (_5566)
    {
        if (S3_TEX != 0)
        {
            vec2 _5869;
            if (S3_UV == 1)
            {
                _5869 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5869 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5869 = vUv3;
                    }
                    else
                    {
                        _5869 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5889;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5908 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5911 = cos(_5908) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5913 = sin(_5908) * SceneMaterial_1.gStageBump.data[2].x;
                        _5889 = vec4(_5911, _5913, -_5913, _5911);
                    }
                    else
                    {
                        _5889 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5925 = ((_5484.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5927 = _5925.x;
                    float _5930 = _5925.y;
                    _5483 = _5869 + vec2((_5889.x * _5927) + (_5889.z * _5930), (_5889.y * _5927) + (_5889.w * _5930));
                }
                else
                {
                    _5483 = _5869;
                }
            }
            else
            {
                _5483 = _5869;
            }
            _5485 = texture(tex3, _5483);
        }
        else
        {
            _5485 = vec4(1.0);
        }
    }
    else
    {
        _5485 = vec4(1.0);
    }
    if (_5504)
    {
        if (S0_TEX == 2)
        {
            if (_5481.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5516)
    {
        if (S1_TEX == 2)
        {
            if (_5482.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5541)
    {
        if (S2_TEX == 2)
        {
            if (_5484.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5566)
    {
        if (S3_TEX == 2)
        {
            if (_5485.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5486;
    if (_5498)
    {
        _5486 = S0_COLOR_OP != 22;
    }
    else
    {
        _5486 = false;
    }
    vec4 _5939;
    if (_5486)
    {
        vec3 _5988 = clamp(_5481.xyz, vec3(0.0), vec3(1.0));
        vec3 _5956 = _5988 * 12.9200000762939453125;
        vec3 _5960 = (pow(_5988, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5950;
        if (_5988.x <= 0.003130800090730190277099609375)
        {
            _5950 = _5956.x;
        }
        else
        {
            _5950 = _5960.x;
        }
        float _5951;
        if (_5988.y <= 0.003130800090730190277099609375)
        {
            _5951 = _5956.y;
        }
        else
        {
            _5951 = _5960.y;
        }
        float _5952;
        if (_5988.z <= 0.003130800090730190277099609375)
        {
            _5952 = _5956.z;
        }
        else
        {
            _5952 = _5960.z;
        }
        _5939 = vec4(vec3(_5950, _5951, _5952), _5481.w);
    }
    else
    {
        _5939 = _5481;
    }
    bool _5989;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5989 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5989 = false;
    }
    vec4 _5990;
    if (_5989)
    {
        _5990 = vec4(0.0, 0.0, 0.0, _5939.w);
    }
    else
    {
        _5990 = _5939;
    }
    if (_5498)
    {
        _5486 = S1_COLOR_OP != 22;
    }
    else
    {
        _5486 = false;
    }
    vec4 _6017;
    if (_5486)
    {
        vec3 _6066 = clamp(_5482.xyz, vec3(0.0), vec3(1.0));
        vec3 _6034 = _6066 * 12.9200000762939453125;
        vec3 _6038 = (pow(_6066, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6028;
        if (_6066.x <= 0.003130800090730190277099609375)
        {
            _6028 = _6034.x;
        }
        else
        {
            _6028 = _6038.x;
        }
        float _6029;
        if (_6066.y <= 0.003130800090730190277099609375)
        {
            _6029 = _6034.y;
        }
        else
        {
            _6029 = _6038.y;
        }
        float _6030;
        if (_6066.z <= 0.003130800090730190277099609375)
        {
            _6030 = _6034.z;
        }
        else
        {
            _6030 = _6038.z;
        }
        _6017 = vec4(vec3(_6028, _6029, _6030), _5482.w);
    }
    else
    {
        _6017 = _5482;
    }
    bool _6067;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6067 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6067 = false;
    }
    vec4 _6068;
    if (_6067)
    {
        _6068 = vec4(0.0, 0.0, 0.0, _6017.w);
    }
    else
    {
        _6068 = _6017;
    }
    vec4 _5487 = _6068;
    if (_5498)
    {
        _5486 = S2_COLOR_OP != 22;
    }
    else
    {
        _5486 = false;
    }
    vec4 _6095;
    if (_5486)
    {
        vec3 _6144 = clamp(_5484.xyz, vec3(0.0), vec3(1.0));
        vec3 _6112 = _6144 * 12.9200000762939453125;
        vec3 _6116 = (pow(_6144, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6106;
        if (_6144.x <= 0.003130800090730190277099609375)
        {
            _6106 = _6112.x;
        }
        else
        {
            _6106 = _6116.x;
        }
        float _6107;
        if (_6144.y <= 0.003130800090730190277099609375)
        {
            _6107 = _6112.y;
        }
        else
        {
            _6107 = _6116.y;
        }
        float _6108;
        if (_6144.z <= 0.003130800090730190277099609375)
        {
            _6108 = _6112.z;
        }
        else
        {
            _6108 = _6116.z;
        }
        _6095 = vec4(vec3(_6106, _6107, _6108), _5484.w);
    }
    else
    {
        _6095 = _5484;
    }
    bool _6145;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6145 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6145 = false;
    }
    vec4 _6146;
    if (_6145)
    {
        _6146 = vec4(0.0, 0.0, 0.0, _6095.w);
    }
    else
    {
        _6146 = _6095;
    }
    vec4 _5488 = _6146;
    vec4 _6173;
    if (_5498)
    {
        vec3 _6222 = clamp(_5485.xyz, vec3(0.0), vec3(1.0));
        vec3 _6190 = _6222 * 12.9200000762939453125;
        vec3 _6194 = (pow(_6222, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6184;
        if (_6222.x <= 0.003130800090730190277099609375)
        {
            _6184 = _6190.x;
        }
        else
        {
            _6184 = _6194.x;
        }
        float _6185;
        if (_6222.y <= 0.003130800090730190277099609375)
        {
            _6185 = _6190.y;
        }
        else
        {
            _6185 = _6194.y;
        }
        float _6186;
        if (_6222.z <= 0.003130800090730190277099609375)
        {
            _6186 = _6190.z;
        }
        else
        {
            _6186 = _6194.z;
        }
        _6173 = vec4(vec3(_6184, _6185, _6186), _5485.w);
    }
    else
    {
        _6173 = _5485;
    }
    bool _6223;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6223 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6223 = false;
    }
    vec4 _6224;
    if (_6223)
    {
        _6224 = vec4(0.0, 0.0, 0.0, _6173.w);
    }
    else
    {
        _6224 = _6173;
    }
    vec4 _5489 = _6224;
    vec3 _5490 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6267 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6252;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6335;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6354 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6357 = cos(_6354) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6359 = sin(_6354) * SceneMaterial_1.gStageBump.data[0].x;
                    _6335 = vec4(_6357, _6359, -_6359, _6357);
                }
                else
                {
                    _6335 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6371 = ((_5481.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6373 = _6371.x;
                float _6376 = _6371.y;
                _6252 = vec2((_6335.x * _6373) + (_6335.z * _6376), (_6335.y * _6373) + (_6335.w * _6376));
            }
            else
            {
                _6252 = vec2(0.0);
            }
        }
        else
        {
            _6252 = vec2(0.0);
        }
        vec2 _6253;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6385;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6404 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6407 = cos(_6404) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6409 = sin(_6404) * SceneMaterial_1.gStageBump.data[1].x;
                    _6385 = vec4(_6407, _6409, -_6409, _6407);
                }
                else
                {
                    _6385 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6421 = ((_5482.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6423 = _6421.x;
                float _6426 = _6421.y;
                _6253 = vec2((_6385.x * _6423) + (_6385.z * _6426), (_6385.y * _6423) + (_6385.w * _6426));
            }
            else
            {
                _6253 = vec2(0.0);
            }
        }
        else
        {
            _6253 = vec2(0.0);
        }
        vec2 _6254;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6435;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6454 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6457 = cos(_6454) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6459 = sin(_6454) * SceneMaterial_1.gStageBump.data[2].x;
                    _6435 = vec4(_6457, _6459, -_6459, _6457);
                }
                else
                {
                    _6435 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6471 = ((_5484.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6473 = _6471.x;
                float _6476 = _6471.y;
                _6254 = vec2((_6435.x * _6473) + (_6435.z * _6476), (_6435.y * _6473) + (_6435.w * _6476));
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
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6267 == 1)
                {
                    vec3 _6485;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6485 = vNormal.xyz;
                    }
                    else
                    {
                        _6485 = _5503;
                    }
                    if (dot(_6485, vView.xyz) > 0.0)
                    {
                        _6485 = -_6485;
                    }
                    vec3 _6689 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6726 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6730 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6734 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6735 = cross(_6730, _6734);
                    vec3 _6744 = vec3(dot(_6689, _6735), dot(_6689, cross(_6734, _6726)), dot(_6689, cross(_6726, _6730))) / vec3(dot(_6726, _6735));
                    vec3 _6510 = -vView.xyz;
                    vec3 _6835 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6839 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6843 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6844 = cross(_6839, _6843);
                    vec3 _6512 = normalize(vec3(dot(_6510, _6844), dot(_6510, cross(_6843, _6835)), dot(_6510, cross(_6835, _6839))) / vec3(dot(_6835, _6844)));
                    vec3 _6944 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6948 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6952 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6953 = cross(_6948, _6952);
                    vec3 _6515 = normalize(vec3(dot(_6485, _6953), dot(_6485, cross(_6952, _6944)), dot(_6485, cross(_6944, _6948))) / vec3(dot(_6944, _6953)));
                    vec3 _6520 = normalize(vec3(_6515.xy * 0.00999999977648258209228515625, _6515.z));
                    vec3 _6486;
                    if (abs(_6520.z) < 0.89999997615814208984375)
                    {
                        _6486 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6486 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6529 = normalize(cross(_6486, _6520));
                    vec2 _6533 = _6252 * SceneWater_1.gWaterParams.x;
                    vec3 _6541 = normalize((_6520 + (_6529 * _6533.x)) + (cross(_6520, _6529) * _6533.y));
                    vec3 _6543 = reflect(-_6512, _6541);
                    float _6544 = dot(_6543, _6520);
                    vec3 _6487;
                    if (_6544 < 0.0)
                    {
                        _6487 = normalize(_6543 - (_6520 * (2.0 * _6544)));
                    }
                    else
                    {
                        _6487 = _6543;
                    }
                    float _7052 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7074 = vec4(_6744, 1.0);
                    vec3 _7082 = vec3(dot(_7074, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7074, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7074, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7121 = _7082 + (vec3(dot(_6520, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6520, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6520, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7082.z))));
                    vec3 _6568 = normalize(vec3(dot(_6487, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6487, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6487, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7159 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20101;
                    float _20102;
                    float _20103;
                    float _20104;
                    float _20105;
                    do
                    {
                        vec2 _20137 = vec2(0.0);
                        float _20138 = 0.0;
                        float _20139 = 0.0;
                        float _20140 = 0.0;
                        float _20141 = 0.0;
                        bool _7181;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7181 = true;
                        }
                        else
                        {
                            _7181 = _7052 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7181)
                        {
                            _7181 = true;
                        }
                        else
                        {
                            _7181 = _7121.z <= 0.0500000007450580596923828125;
                        }
                        if (_7181)
                        {
                            _20101 = _20137;
                            _20102 = _20138;
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            break;
                        }
                        float _7236 = _6568.z;
                        float _7182;
                        if (_7236 < 0.0)
                        {
                            _7182 = min(SceneWater_1.gWaterSsr.params.z, (_7121.z - 0.0500000007450580596923828125) / (-_7236));
                        }
                        else
                        {
                            _7182 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7182 <= 0.0)
                        {
                            _20101 = _20137;
                            _20102 = _20138;
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            break;
                        }
                        vec3 _7253 = _7121 + (_6568 * _7182);
                        float _7542 = _7121.z;
                        vec3 _7563 = vec3((((vec2(((_7121.x * SceneWater_1.gWaterSsr.projection.x) / _7542) + SceneWater_1.gWaterSsr.projection.z, -(((_7121.y * SceneWater_1.gWaterSsr.projection.y) / _7542) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7542);
                        float _7570 = _7253.z;
                        vec3 _7591 = vec3((((vec2(((_7253.x * SceneWater_1.gWaterSsr.projection.x) / _7570) + SceneWater_1.gWaterSsr.projection.z, -(((_7253.y * SceneWater_1.gWaterSsr.projection.y) / _7570) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7570);
                        vec2 _7263 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7265 = _7563.xy;
                        vec2 _7266 = _7591.xy - _7265;
                        float _7267 = length(_7266);
                        float _7595 = _7266.x;
                        float _7592;
                        if (_7595 > 0.0)
                        {
                            _7592 = min(1.0, (_7263.x - _7563.x) / _7595);
                        }
                        else
                        {
                            if (_7595 < 0.0)
                            {
                                _7592 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7563.x) / _7595);
                            }
                            else
                            {
                                _7592 = 1.0;
                            }
                        }
                        float _7614 = _7266.y;
                        if (_7614 > 0.0)
                        {
                            _7592 = min(_7592, (_7263.y - _7563.y) / _7614);
                        }
                        else
                        {
                            if (_7614 < 0.0)
                            {
                                _7592 = min(_7592, (SceneWater_1.gWaterSsr.viewport.y - _7563.y) / _7614);
                            }
                        }
                        float _7635 = max(_7592, 0.0);
                        if ((_7267 * _7635) < 1.5)
                        {
                            _20101 = _20137;
                            _20102 = _20138;
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            break;
                        }
                        int _7276 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7185 = -1.0;
                        _7181 = true;
                        bool _7183 = false;
                        float _7186 = _7121.z;
                        float _7187 = 0.0;
                        bool _7184 = true;
                        float _7188 = 0.0;
                        int _7189 = 0;
                        int _7190 = 0;
                        float _7278 = _7563.z;
                        float _7283 = float(_7276);
                        float _7287 = _7591.z - _7278;
                        float _7191;
                        float _7192;
                        bool _7193;
                        bool _7194;
                        bool _7195;
                        bool _7196;
                        bool _7197;
                        bool _7198;
                        bool _7199;
                        bool _7203;
                        float _7204;
                        float _7205;
                        for (;;)
                        {
                            if (!(_7189 < 128))
                            {
                                _7191 = -1.0;
                                break;
                            }
                            if (_7190 >= _7276)
                            {
                                _7191 = -1.0;
                                break;
                            }
                            float _7306 = (((float(_7190) + 1.0) - _7159) / _7283) * _7635;
                            float _7308 = 1.0 / mix(_7278, _7591.z, _7306);
                            float _7311 = (_7185 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7181)
                            {
                                _7193 = !_7183;
                            }
                            else
                            {
                                _7193 = false;
                            }
                            if (_7193)
                            {
                                _7194 = _7185 > 0.0;
                            }
                            else
                            {
                                _7194 = false;
                            }
                            if (_7194)
                            {
                                _7195 = _7186 < _7311;
                            }
                            else
                            {
                                _7195 = false;
                            }
                            if (_7195)
                            {
                                _7196 = _7311 < _7308;
                            }
                            else
                            {
                                _7196 = false;
                            }
                            if (_7196)
                            {
                                float _7341 = ((1.0 / _7311) - _7278) / _7287;
                                if (_7341 > _7187)
                                {
                                    _7197 = _7341 < _7306;
                                }
                                else
                                {
                                    _7197 = false;
                                }
                                if (_7197)
                                {
                                    _7191 = _7341;
                                    _7192 = _7311;
                                }
                                else
                                {
                                    _7191 = _7306;
                                    _7192 = _7308;
                                }
                            }
                            else
                            {
                                _7197 = _7196;
                                _7191 = _7306;
                                _7192 = _7308;
                            }
                            if (!_7197)
                            {
                                _7190++;
                            }
                            if ((_7191 * _7267) >= 1.5)
                            {
                                float _7363 = _7191;
                                vec2 _7365 = mix(_7265, _7591.xy, vec2(_7363));
                                vec4 _7645 = texelFetch(tex11, ivec2(int(_7365.x), int(_7365.y)), 0);
                                float _7647 = _7645.w;
                                float _7368 = _7192 - _7647;
                                if (_7368 > 0.0)
                                {
                                    _7198 = _7181;
                                }
                                else
                                {
                                    _7198 = false;
                                }
                                if (_7198)
                                {
                                    _7199 = _7368 < (SceneWater_1.gWaterSsr.params.y + abs(_7192 - _7186));
                                }
                                else
                                {
                                    _7199 = false;
                                }
                                if (_7199)
                                {
                                    float _7200 = _7187;
                                    float _7201 = _7191;
                                    int _7202 = 0;
                                    for (;;)
                                    {
                                        if (!(_7202 < 5))
                                        {
                                            break;
                                        }
                                        float _7399 = (_7200 + _7201) * 0.5;
                                        vec2 _7403 = mix(_7265, _7591.xy, vec2(_7399));
                                        if ((1.0 / mix(_7278, _7591.z, _7399)) > texelFetch(tex11, ivec2(int(_7403.x), int(_7403.y)), 0).w)
                                        {
                                            _7204 = _7200;
                                            _7205 = _7399;
                                        }
                                        else
                                        {
                                            _7204 = _7399;
                                            _7205 = _7201;
                                        }
                                        _7200 = _7204;
                                        _7201 = _7205;
                                        _7202++;
                                        continue;
                                    }
                                    float _7421 = 1.0 / mix(_7278, _7591.z, _7200);
                                    float _7424 = 1.0 / mix(_7278, _7591.z, _7201);
                                    vec2 _7429 = mix(_7265, _7591.xy, vec2(_7201));
                                    if ((_7424 - texelFetch(tex11, ivec2(int(_7429.x), int(_7429.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7424 - _7421)))
                                    {
                                        vec2 _7675 = mix(_7265, _7591.xy, vec2(_7200)) - vec2(0.5);
                                        vec2 _7676 = floor(_7675);
                                        vec2 _7677 = _7675 - _7676;
                                        vec2 _7679 = _7676 + vec2(0.5);
                                        vec2 _7681 = _7676 + vec2(1.5, 0.5);
                                        float _7683 = _7677.x;
                                        vec2 _7685 = _7676 + vec2(0.5, 1.5);
                                        vec2 _7687 = _7676 + vec2(1.5);
                                        float _7439 = _7421 - mix(mix(texelFetch(tex11, ivec2(int(_7679.x), int(_7679.y)), 0).w, texelFetch(tex11, ivec2(int(_7681.x), int(_7681.y)), 0).w, _7683), mix(texelFetch(tex11, ivec2(int(_7685.x), int(_7685.y)), 0).w, texelFetch(tex11, ivec2(int(_7687.x), int(_7687.y)), 0).w, _7683), _7677.y);
                                        vec2 _7743 = mix(_7265, _7591.xy, vec2(_7201)) - vec2(0.5);
                                        vec2 _7744 = floor(_7743);
                                        vec2 _7745 = _7743 - _7744;
                                        vec2 _7747 = _7744 + vec2(0.5);
                                        vec2 _7749 = _7744 + vec2(1.5, 0.5);
                                        float _7751 = _7745.x;
                                        vec2 _7753 = _7744 + vec2(0.5, 1.5);
                                        vec2 _7755 = _7744 + vec2(1.5);
                                        float _7444 = _7424 - mix(mix(texelFetch(tex11, ivec2(int(_7747.x), int(_7747.y)), 0).w, texelFetch(tex11, ivec2(int(_7749.x), int(_7749.y)), 0).w, _7751), mix(texelFetch(tex11, ivec2(int(_7753.x), int(_7753.y)), 0).w, texelFetch(tex11, ivec2(int(_7755.x), int(_7755.y)), 0).w, _7751), _7745.y);
                                        if (_7444 > _7439)
                                        {
                                            _7185 = max(_7200 + ((_7201 - _7200) * clamp((-_7439) / (_7444 - _7439), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7185 = _7201;
                                        }
                                        _7191 = _7185;
                                        break;
                                    }
                                }
                                bool _7464 = _7368 <= 0.0;
                                if (_7184)
                                {
                                    _7203 = _7464;
                                }
                                else
                                {
                                    _7203 = false;
                                }
                                _7184 = _7203;
                                _7185 = _7647;
                                _7181 = _7464;
                            }
                            if (_7184)
                            {
                                _7188 = _7191;
                            }
                            _7183 = _7197;
                            _7186 = _7192;
                            _7187 = _7191;
                            _7189++;
                            continue;
                        }
                        if (_7191 < 0.0)
                        {
                            float _7814 = _7121.z;
                            float _7815 = _7253.z - _7814;
                            float _7808;
                            if (abs(_7815) > 9.9999997473787516355514526367188e-05)
                            {
                                _7808 = clamp(((1.0 / mix(_7278, _7591.z, _7188)) - _7814) / _7815, 0.0, 1.0);
                            }
                            else
                            {
                                _7808 = _7188;
                            }
                            float _7825 = _7808 * _7182;
                            _20141 = _7825;
                            _20101 = _20137;
                            _20102 = _20138;
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _7825;
                            break;
                        }
                        vec2 _20166 = mix(_7265, _7591.xy, vec2(_7191));
                        float _20167 = 1.0 / mix(_7278, _7591.z, _7191);
                        float _7832 = _7121.z;
                        float _7833 = _7253.z - _7832;
                        float _7826;
                        if (abs(_7833) > 9.9999997473787516355514526367188e-05)
                        {
                            _7826 = clamp(((1.0 / mix(_7278, _7591.z, _7191)) - _7832) / _7833, 0.0, 1.0);
                        }
                        else
                        {
                            _7826 = _7191;
                        }
                        float _7843 = _7826 * _7182;
                        float _20168 = _7843;
                        float _20170 = _7843;
                        vec2 _7510 = min(_20166 - SceneWater_1.gWaterSsr.viewport.xy, _7263 - _20166) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7192 = clamp(min(_7510.x, _7510.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7192 = 1.0;
                        }
                        _20101 = _20166;
                        _20102 = _20167;
                        _20103 = _20168;
                        _20104 = ((_7192 * clamp((_7236 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20168 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7052));
                        _20105 = _20170;
                        break;
                    } while(false);
                    vec3 _20067;
                    bool _20068;
                    do
                    {
                        vec3 _20080 = _6487;
                        bool _20081 = false;
                        if (_20103 > 0.0)
                        {
                            vec3 _7857 = (_6744 + (_6487 * _20103)) - SceneWater_1.gWaterProbe.xyz;
                            float _7858 = length(_7857);
                            if (_7858 > 0.5)
                            {
                                vec3 _7862 = _7857 / vec3(_7858);
                                _20080 = _7862;
                                _20067 = _7862;
                                _20068 = _20081;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7890;
                            do
                            {
                                vec3 _7891 = _6744;
                                int _7900 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7900 == 1)
                                {
                                    vec3 _7910 = _7891;
                                    vec2 _7916 = abs(_7910.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7921 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7916.x, _7916.y));
                                    if (_7921 <= 0.0)
                                    {
                                        _7890 = _6487;
                                        break;
                                    }
                                    vec3 _7926 = _7891;
                                    _7926.z = clamp(_7926.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7891 = _7926;
                                    float _7892;
                                    if (abs(_6487.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7892 = _6487.x;
                                    }
                                    else
                                    {
                                        _7892 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7893;
                                    if (abs(_6487.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7893 = _6487.y;
                                    }
                                    else
                                    {
                                        _7893 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7894;
                                    if (abs(_6487.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7894 = _6487.z;
                                    }
                                    else
                                    {
                                        _7894 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7951 = _7892;
                                    vec3 _7954 = vec3(_7951, _7893, _7894);
                                    vec3 _7961 = max((SceneWater_1.gWaterBoxMax.xyz - _7891) / _7954, (SceneWater_1.gWaterBoxMin.xyz - _7891) / _7954);
                                    float _7966 = min(_7961.x, min(_7961.y, _7961.z));
                                    if (_7966 <= 0.0)
                                    {
                                        _7890 = _6487;
                                        break;
                                    }
                                    vec3 _7974 = normalize((_7891 + (_6487 * _7966)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6487.z > 0.0)
                                    {
                                        _7892 = _7921 * clamp((_7974.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7892 = _7921;
                                    }
                                    _7890 = normalize(mix(_6487, _7974, vec3(_7892)));
                                    break;
                                }
                                if (_7900 == 2)
                                {
                                    vec3 _7998;
                                    do
                                    {
                                        vec3 _8002 = _7891 - SceneWater_1.gWaterProbe.xyz;
                                        float _8003 = dot(_8002, _6487);
                                        float _8006 = dot(_8002, _8002) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8006 >= 0.0)
                                        {
                                            _7998 = _6487;
                                            break;
                                        }
                                        _7998 = normalize(_8002 + (_6487 * ((-_8003) + sqrt(max((_8003 * _8003) - _8006, 0.0)))));
                                        break;
                                    } while(false);
                                    _7890 = _7998;
                                    break;
                                }
                                _7890 = _6487;
                                break;
                            } while(false);
                            _20080 = _7890;
                            _20067 = _7890;
                            _20068 = _20081;
                            break;
                        }
                        _8021 = false;
                        vec3 _7847;
                        bool _8022;
                        do
                        {
                            _7847 = _6487;
                            float _8172 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8036 = _6744 - SceneWater_1.gWaterProbe.xyz;
                            float _8038 = max(length(_8036), 0.5);
                            float _8023;
                            if (length(_8036) > 0.5)
                            {
                                _8023 = length(_8036) - textureLod(tex10, vec3(_8036.xzy), 0.0).w;
                            }
                            else
                            {
                                _8023 = -1.0;
                            }
                            float _8024;
                            if (_20105 > 0.0)
                            {
                                vec3 _8050 = _8036 + (_6487 * _20105);
                                vec3 _8203 = vec3(_8050.xzy);
                                vec3 _8205;
                                do
                                {
                                    vec3 _8209 = abs(_8203);
                                    float _8210 = _8209.x;
                                    float _8211 = _8209.y;
                                    float _8214 = max(_8210, max(_8211, _8209.z));
                                    vec3 _8216 = _8203 / vec3(_8214);
                                    vec3 _8231 = (((min(floor(((_8216 * 0.5) + vec3(0.5)) * _8172), vec3(_8172 - 1.0)) + vec3(0.5)) / vec3(_8172)) * 2.0) - vec3(1.0);
                                    if (_8210 >= _8214)
                                    {
                                        _8205 = vec3(_8216.x, _8231.yz);
                                        break;
                                    }
                                    if (_8211 >= _8214)
                                    {
                                        _8205 = vec3(_8231.x, _8216.y, _8231.z);
                                        break;
                                    }
                                    _8205 = vec3(_8231.xy, _8216.z);
                                    break;
                                } while(false);
                                _8023 = _20105;
                                _8024 = length(_8050) - textureLod(tex10, _8205, 0.0).w;
                            }
                            else
                            {
                                float _8047 = _8023;
                                _8023 = 0.0;
                                _8024 = _8047;
                            }
                            int _8025 = 1;
                            bool _8026;
                            float _8031;
                            vec3 _8269;
                            vec3 _8333;
                            for (;;)
                            {
                                bool _8055_ladder_break = false;
                                do
                                {
                                    if (!(_8025 <= 12))
                                    {
                                        _8055_ladder_break = true;
                                        break;
                                    }
                                    float _8064 = float(_8025) * 0.07916666567325592041015625;
                                    float _8067 = (_8038 * _8064) / (1.0 - _8064);
                                    if (_8067 <= _8023)
                                    {
                                        break;
                                    }
                                    vec3 _8073 = _8036 + (_6487 * _8067);
                                    vec3 _8267 = vec3(_8073.xzy);
                                    do
                                    {
                                        vec3 _8273 = abs(_8267);
                                        float _8274 = _8273.x;
                                        float _8275 = _8273.y;
                                        float _8278 = max(_8274, max(_8275, _8273.z));
                                        vec3 _8280 = _8267 / vec3(_8278);
                                        vec3 _8295 = (((min(floor(((_8280 * 0.5) + vec3(0.5)) * _8172), vec3(_8172 - 1.0)) + vec3(0.5)) / vec3(_8172)) * 2.0) - vec3(1.0);
                                        if (_8274 >= _8278)
                                        {
                                            _8269 = vec3(_8280.x, _8295.yz);
                                            break;
                                        }
                                        if (_8275 >= _8278)
                                        {
                                            _8269 = vec3(_8295.x, _8280.y, _8295.z);
                                            break;
                                        }
                                        _8269 = vec3(_8295.xy, _8280.z);
                                        break;
                                    } while(false);
                                    float _8261 = length(_8073) - textureLod(tex10, _8269, 0.0).w;
                                    if (_8261 >= 0.0)
                                    {
                                        _8026 = _8024 < 0.0;
                                    }
                                    else
                                    {
                                        _8026 = false;
                                    }
                                    if (_8026)
                                    {
                                        float _8027 = _8023;
                                        float _8028 = _8067;
                                        float _8029 = _8261;
                                        int _8030 = 0;
                                        for (;;)
                                        {
                                            if (!(_8030 < 5))
                                            {
                                                break;
                                            }
                                            float _8093 = _8028;
                                            float _8095 = (_8027 + _8093) * 0.5;
                                            vec3 _8097 = _8036 + (_6487 * _8095);
                                            vec3 _8331 = vec3(_8097.xzy);
                                            do
                                            {
                                                vec3 _8337 = abs(_8331);
                                                float _8338 = _8337.x;
                                                float _8339 = _8337.y;
                                                float _8342 = max(_8338, max(_8339, _8337.z));
                                                vec3 _8344 = _8331 / vec3(_8342);
                                                vec3 _8359 = (((min(floor(((_8344 * 0.5) + vec3(0.5)) * _8172), vec3(_8172 - 1.0)) + vec3(0.5)) / vec3(_8172)) * 2.0) - vec3(1.0);
                                                if (_8338 >= _8342)
                                                {
                                                    _8333 = vec3(_8344.x, _8359.yz);
                                                    break;
                                                }
                                                if (_8339 >= _8342)
                                                {
                                                    _8333 = vec3(_8359.x, _8344.y, _8359.z);
                                                    break;
                                                }
                                                _8333 = vec3(_8359.xy, _8344.z);
                                                break;
                                            } while(false);
                                            float _8325 = length(_8097) - textureLod(tex10, _8333, 0.0).w;
                                            if (_8325 >= 0.0)
                                            {
                                                _8028 = _8095;
                                                _8029 = _8325;
                                            }
                                            else
                                            {
                                                _8027 = _8095;
                                            }
                                            _8030++;
                                            continue;
                                        }
                                        vec3 _8111 = _8036 + (_6487 * _8028);
                                        if (_8029 <= ((0.5 + ((length(_8111) * 12.0) / _8172)) + (_8028 - _8027)))
                                        {
                                            vec3 _8126 = _8036 + (_6487 * _8027);
                                            float _8388 = length(_8126) - textureLod(tex10, vec3(_8126.xzy), 0.0).w;
                                            float _8403 = length(_8111) - textureLod(tex10, vec3(_8111.xzy), 0.0).w;
                                            if (_8403 > _8388)
                                            {
                                                _8031 = max(_8027 + ((_8028 - _8027) * clamp((-_8388) / (_8403 - _8388), -1.0, 2.0)), 0.5 * _8028);
                                            }
                                            else
                                            {
                                                _8031 = _8028;
                                            }
                                            _7847 = _8036 + (_6487 * _8031);
                                            _8021 = true;
                                            _8022 = true;
                                            _8055_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8023 = _8067;
                                    _8024 = _8261;
                                    break;
                                } while(false);
                                if (_8055_ladder_break)
                                {
                                    break;
                                }
                                _8025++;
                                continue;
                            }
                            if (_8021)
                            {
                                break;
                            }
                            _8021 = true;
                            _8022 = false;
                            break;
                        } while(false);
                        if (_8022)
                        {
                            vec3 _7877 = normalize(_7847);
                            _20080 = _7877;
                            _20067 = _7877;
                            _20068 = _20081;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20081 = true;
                            vec3 _8411;
                            do
                            {
                                vec3 _8415 = _6744 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8416 = dot(_8415, _6487);
                                float _8419 = dot(_8415, _8415) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8419 >= 0.0)
                                {
                                    _8411 = _6487;
                                    break;
                                }
                                _8411 = normalize(_8415 + (_6487 * ((-_8416) + sqrt(max((_8416 * _8416) - _8419, 0.0)))));
                                break;
                            } while(false);
                            _20080 = _8411;
                        }
                        _20067 = _20080;
                        _20068 = _20081;
                        break;
                    } while(false);
                    vec3 _8439 = vec3(_20067.xzy);
                    float _8454 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8456;
                    do
                    {
                        if (_20068)
                        {
                            _8456 = textureLod(tex14, _8439, _8454);
                            break;
                        }
                        _8456 = textureLod(tex10, _8439, _8454);
                        break;
                    } while(false);
                    vec3 _6488;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8476 = vec2(max(_7052, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20040 = _6487;
                        vec3 _20041 = _6520;
                        vec2 _20044 = _8476 * _8476;
                        vec3 _8483 = _6520 - (_6487 * dot(_6520, _6487));
                        float _8484 = length(_8483);
                        vec3 _8471;
                        if (_8484 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6487.z) < 0.89999997615814208984375)
                            {
                                _8471 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8471 = vec3(1.0, 0.0, 0.0);
                            }
                            _8471 = normalize(cross(cross(_6487, _8471), _6487));
                        }
                        else
                        {
                            _8471 = _8483 / vec3(_8484);
                        }
                        vec3 _8505 = cross(_6487, _8471);
                        int _6489 = 0;
                        _6488 = _8456.xyz;
                        vec3 _8515;
                        bool _8516;
                        vec3 _8517;
                        for (;;)
                        {
                            if (!(_6489 < 32))
                            {
                                break;
                            }
                            if (_6489 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8522 = SceneWater_1.gWaterLights.data[_6489].xyz - _6744;
                                float _8523 = length(_8522);
                                if (_8523 < 0.00999999977648258209228515625)
                                {
                                    _8515 = vec3(0.0);
                                    break;
                                }
                                vec3 _8528 = _8522 / vec3(_8523);
                                float _8530 = dot(_8528, _20040);
                                float _8534 = clamp(dot(_8528, _20041) * 20.0, 0.0, 1.0);
                                if (_8530 < 0.001000000047497451305389404296875)
                                {
                                    _8516 = true;
                                }
                                else
                                {
                                    _8516 = _8534 <= 0.0;
                                }
                                if (_8516)
                                {
                                    _8515 = vec3(0.0);
                                    break;
                                }
                                float _8546 = atan(SceneWater_1.gWaterLights.data[_6489].w / max(_8523, 5.0));
                                float _8547 = _8546 * _8546;
                                vec2 _8550 = _20044 + vec2(_8547);
                                vec2 _8557 = vec2(dot(_8528, _8505), dot(_8528, _8471)) / vec2(_8530);
                                float _8558 = _8557.x;
                                float _8560 = _8550.x;
                                float _8563 = _8557.y;
                                float _8565 = _8550.y;
                                float _8567 = (1.0 + ((_8558 * _8558) / _8560)) + ((_8563 * _8563) / _8565);
                                vec3 _8578 = SceneWater_1.gWaterLightColors.data[_6489].xyz * ((_8547 * _8534) / (((((sqrt(_8560 * _8565) * _8567) * _8567) * _8530) * _8530) * _8530));
                                if (max(_8578.x, max(_8578.y, _8578.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8515 = vec3(0.0);
                                    break;
                                }
                                vec3 _8587 = SceneWater_1.gWaterLights.data[_6489].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8588 = length(_8587);
                                if (_8588 > 0.00999999977648258209228515625)
                                {
                                    _8517 = _8578 * clamp(((textureLod(tex10, vec3((_8587 / vec3(_8588)).xzy), 0.0).w - _8588) / max(SceneWater_1.gWaterLightColors.data[_6489].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8517 = _8578;
                                }
                                _8515 = _8517;
                                break;
                            } while(false);
                            _6489++;
                            _6488 += _8515;
                            continue;
                        }
                    }
                    else
                    {
                        _6488 = _8456.xyz;
                    }
                    vec4 _8635;
                    do
                    {
                        if (_20104 <= 0.0)
                        {
                            _8635 = vec4(0.0);
                            break;
                        }
                        float _8652 = ((_7052 * SceneWater_1.gWaterSsr.fade.y) * _20103) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20102, 0.0500000007450580596923828125)));
                        vec3 _8636;
                        if (false)
                        {
                            float _8668 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8677 = clamp(log2(max(max(_8652, _8652 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8637 = 0;
                            _8636 = vec3(0.0);
                            vec3 _8934;
                            float _9089;
                            float _9106;
                            float _9123;
                            for (;;)
                            {
                                if (!(_8637 < 4))
                                {
                                    break;
                                }
                                vec2 _8698 = vec2(_20101.x, clamp(_20101.y + ((((float(_8637) + _7159) * 0.5) - 1.0) * _8652), SceneWater_1.gWaterSsr.viewport.y, _8668));
                                _8933 = false;
                                do
                                {
                                    float _8947 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20102, 0.0500000007450580596923828125)));
                                    vec2 _8950 = _8698 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8935 = 0;
                                    float _8936 = _8677;
                                    float _8937 = 1.0;
                                    vec3 _8938 = vec3(0.0);
                                    vec2 _8952 = _8698 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8935 < 8))
                                        {
                                            break;
                                        }
                                        if (_8936 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8966 = _8936;
                                        vec4 _8967 = textureLod(tex11, _8950, _8966);
                                        float _9094 = (0.25 + (0.0500000007450580596923828125 * _20102)) + (exp2(_8966) * _8947);
                                        float _9096 = abs(_8967.w - _20102);
                                        if (_9096 < (2.0 * _9094))
                                        {
                                            _9089 = clamp(2.0 - (_9096 / _9094), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9089 = 0.0;
                                        }
                                        float _8974 = _8937;
                                        float _8975 = _9089 * _8974;
                                        vec3 _8979 = _8938 + (_8967.xyz * _8975);
                                        float _8981 = _8974 - _8975;
                                        if (_8981 <= 0.001000000047497451305389404296875)
                                        {
                                            _8933 = true;
                                            _8934 = _8979;
                                            break;
                                        }
                                        _8935++;
                                        _8936 -= 1.0;
                                        _8937 = _8981;
                                        _8938 = _8979;
                                        continue;
                                    }
                                    if (_8933)
                                    {
                                        break;
                                    }
                                    vec4 _8996 = textureLod(tex11, _8950, 0.0);
                                    vec4 _8939 = _8996;
                                    float _9111 = (0.25 + (0.0500000007450580596923828125 * _20102)) + _8947;
                                    float _9113 = abs(_8996.w - _20102);
                                    if (_9113 < (2.0 * _9111))
                                    {
                                        _9106 = clamp(2.0 - (_9113 / _9111), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9106 = 0.0;
                                    }
                                    if (_9106 < 1.0)
                                    {
                                        vec2 _9002 = floor(_8952);
                                        vec2 _9003 = _8952 - _9002;
                                        int _8940 = 0;
                                        vec3 _8942 = vec3(0.0);
                                        float _8941 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8940 < 4))
                                            {
                                                break;
                                            }
                                            int _9012 = _8940;
                                            vec2 _9018 = vec2(float(_9012 & 1), float(_9012 >> 1));
                                            vec2 _9021 = (_9002 + _9018) + vec2(0.5);
                                            vec4 _9029 = texelFetch(tex11, ivec2(int(_9021.x), int(_9021.y)), 0);
                                            vec2 _9033 = mix(vec2(1.0) - _9003, _9003, _9018);
                                            float _9128 = (0.25 + (0.0500000007450580596923828125 * _20102)) + _8947;
                                            float _9130 = abs(_9029.w - _20102);
                                            if (_9130 < (2.0 * _9128))
                                            {
                                                _9123 = clamp(2.0 - (_9130 / _9128), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9123 = 0.0;
                                            }
                                            float _9039 = (_9033.x * _9033.y) * _9123;
                                            _8940++;
                                            _8942 += (_9029.xyz * _9039);
                                            _8941 += _9039;
                                            continue;
                                        }
                                        if (_8941 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9059 = _8939;
                                            vec3 _9062 = mix(_8942 / vec3(_8941), _9059.xyz, vec3(_9106));
                                            vec4 _20446 = _9059;
                                            _20446.x = _9062.x;
                                            _20446.y = _9062.y;
                                            _20446.z = _9062.z;
                                            _8939 = _20446;
                                        }
                                    }
                                    _8933 = true;
                                    _8934 = _8938 + (_8939.xyz * _8937);
                                    break;
                                } while(false);
                                _8637++;
                                _8636 += _8934;
                                continue;
                            }
                            _8636 *= vec3(0.25);
                        }
                        else
                        {
                            _8726 = false;
                            vec3 _8727;
                            do
                            {
                                float _8740 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20102, 0.0500000007450580596923828125)));
                                vec2 _8743 = _20101 / SceneWater_1.gWaterSsr.target.xy;
                                int _8728 = 0;
                                float _8729 = clamp(log2(max(_8652, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8730 = 1.0;
                                vec3 _8731 = vec3(0.0);
                                vec2 _8745 = _20101 - vec2(0.5);
                                float _8882;
                                for (;;)
                                {
                                    if (!(_8728 < 8))
                                    {
                                        break;
                                    }
                                    if (_8729 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8759 = _8729;
                                    vec4 _8760 = textureLod(tex11, _8743, _8759);
                                    float _8887 = (0.25 + (0.0500000007450580596923828125 * _20102)) + (exp2(_8759) * _8740);
                                    float _8889 = abs(_8760.w - _20102);
                                    if (_8889 < (2.0 * _8887))
                                    {
                                        _8882 = clamp(2.0 - (_8889 / _8887), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8882 = 0.0;
                                    }
                                    float _8767 = _8730;
                                    float _8768 = _8882 * _8767;
                                    vec3 _8772 = _8731 + (_8760.xyz * _8768);
                                    float _8774 = _8767 - _8768;
                                    if (_8774 <= 0.001000000047497451305389404296875)
                                    {
                                        _8726 = true;
                                        _8727 = _8772;
                                        break;
                                    }
                                    _8728++;
                                    _8729 -= 1.0;
                                    _8730 = _8774;
                                    _8731 = _8772;
                                    continue;
                                }
                                if (_8726)
                                {
                                    break;
                                }
                                vec4 _8789 = textureLod(tex11, _8743, 0.0);
                                vec4 _8732 = _8789;
                                float _8904 = (0.25 + (0.0500000007450580596923828125 * _20102)) + _8740;
                                float _8906 = abs(_8789.w - _20102);
                                float _8899;
                                if (_8906 < (2.0 * _8904))
                                {
                                    _8899 = clamp(2.0 - (_8906 / _8904), 0.0, 1.0);
                                }
                                else
                                {
                                    _8899 = 0.0;
                                }
                                if (_8899 < 1.0)
                                {
                                    vec2 _8795 = floor(_8745);
                                    vec2 _8796 = _8745 - _8795;
                                    int _8733 = 0;
                                    vec3 _8735 = vec3(0.0);
                                    float _8734 = 0.0;
                                    float _8916;
                                    for (;;)
                                    {
                                        if (!(_8733 < 4))
                                        {
                                            break;
                                        }
                                        int _8805 = _8733;
                                        vec2 _8811 = vec2(float(_8805 & 1), float(_8805 >> 1));
                                        vec2 _8814 = (_8795 + _8811) + vec2(0.5);
                                        vec4 _8822 = texelFetch(tex11, ivec2(int(_8814.x), int(_8814.y)), 0);
                                        vec2 _8826 = mix(vec2(1.0) - _8796, _8796, _8811);
                                        float _8921 = (0.25 + (0.0500000007450580596923828125 * _20102)) + _8740;
                                        float _8923 = abs(_8822.w - _20102);
                                        if (_8923 < (2.0 * _8921))
                                        {
                                            _8916 = clamp(2.0 - (_8923 / _8921), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8916 = 0.0;
                                        }
                                        float _8832 = (_8826.x * _8826.y) * _8916;
                                        _8733++;
                                        _8735 += (_8822.xyz * _8832);
                                        _8734 += _8832;
                                        continue;
                                    }
                                    if (_8734 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8852 = _8732;
                                        vec3 _8855 = mix(_8735 / vec3(_8734), _8852.xyz, vec3(_8899));
                                        vec4 _20440 = _8852;
                                        _20440.x = _8855.x;
                                        _20440.y = _8855.y;
                                        _20440.z = _8855.z;
                                        _8732 = _20440;
                                    }
                                }
                                _8726 = true;
                                _8727 = _8731 + (_8732.xyz * _8730);
                                break;
                            } while(false);
                            _8636 = _8727;
                        }
                        _8635 = vec4(_8636, _20104);
                        break;
                    } while(false);
                    vec3 _9159;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9159 = _8635.xyz * _8635.w;
                            break;
                        }
                        _9159 = mix(_6488, _8635.xyz, vec3(_8635.w));
                        break;
                    } while(false);
                    float _6651 = 1.0 - clamp(dot(_6541, _6512), 0.0, 1.0);
                    float _6652 = _6651 * _6651;
                    float _6490;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6490 = 1.0;
                    }
                    else
                    {
                        _6490 = _5487.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6652) * _6652) * _6651), SceneWater_1.gWaterParams.y);
                    }
                    _5490 = max(_9159 - vec3(1.0), vec3(0.0)) * _6490;
                    vec3 _9215 = clamp(_9159, vec3(0.0), vec3(1.0));
                    vec3 _9183 = _9215 * 12.9200000762939453125;
                    vec3 _9187 = (pow(_9215, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9177;
                    if (_9215.x <= 0.003130800090730190277099609375)
                    {
                        _9177 = _9183.x;
                    }
                    else
                    {
                        _9177 = _9187.x;
                    }
                    float _9178;
                    if (_9215.y <= 0.003130800090730190277099609375)
                    {
                        _9178 = _9183.y;
                    }
                    else
                    {
                        _9178 = _9187.y;
                    }
                    float _9179;
                    if (_9215.z <= 0.003130800090730190277099609375)
                    {
                        _9179 = _9183.z;
                    }
                    else
                    {
                        _9179 = _9187.z;
                    }
                    _5487 = vec4(vec3(_9177, _9178, _9179), _6490);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6267 == 2)
                {
                    vec3 _9216;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9216 = vNormal.xyz;
                    }
                    else
                    {
                        _9216 = _5503;
                    }
                    if (dot(_9216, vView.xyz) > 0.0)
                    {
                        _9216 = -_9216;
                    }
                    vec3 _9420 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9456 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9460 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9464 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9465 = cross(_9460, _9464);
                    vec3 _9474 = vec3(dot(_9420, _9465), dot(_9420, cross(_9464, _9456)), dot(_9420, cross(_9456, _9460))) / vec3(dot(_9456, _9465));
                    vec3 _9241 = -vView.xyz;
                    vec3 _9565 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9569 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9573 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9574 = cross(_9569, _9573);
                    vec3 _9243 = normalize(vec3(dot(_9241, _9574), dot(_9241, cross(_9573, _9565)), dot(_9241, cross(_9565, _9569))) / vec3(dot(_9565, _9574)));
                    vec3 _9674 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9678 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9682 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9683 = cross(_9678, _9682);
                    vec3 _9246 = normalize(vec3(dot(_9216, _9683), dot(_9216, cross(_9682, _9674)), dot(_9216, cross(_9674, _9678))) / vec3(dot(_9674, _9683)));
                    vec3 _9251 = normalize(vec3(_9246.xy * 0.00999999977648258209228515625, _9246.z));
                    vec3 _9217;
                    if (abs(_9251.z) < 0.89999997615814208984375)
                    {
                        _9217 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9217 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9260 = normalize(cross(_9217, _9251));
                    vec2 _9264 = _6253 * SceneWater_1.gWaterParams.x;
                    vec3 _9272 = normalize((_9251 + (_9260 * _9264.x)) + (cross(_9251, _9260) * _9264.y));
                    vec3 _9274 = reflect(-_9243, _9272);
                    float _9275 = dot(_9274, _9251);
                    vec3 _9218;
                    if (_9275 < 0.0)
                    {
                        _9218 = normalize(_9274 - (_9251 * (2.0 * _9275)));
                    }
                    else
                    {
                        _9218 = _9274;
                    }
                    float _9782 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9803 = vec4(_9474, 1.0);
                    vec3 _9811 = vec3(dot(_9803, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9803, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9803, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9850 = _9811 + (vec3(dot(_9251, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9251, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9251, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9811.z))));
                    vec3 _9299 = normalize(vec3(dot(_9218, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9218, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9218, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9888 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19843;
                    float _19844;
                    float _19845;
                    float _19846;
                    float _19847;
                    do
                    {
                        vec2 _19879 = vec2(0.0);
                        float _19880 = 0.0;
                        float _19881 = 0.0;
                        float _19882 = 0.0;
                        float _19883 = 0.0;
                        bool _9910;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9910 = true;
                        }
                        else
                        {
                            _9910 = _9782 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9910)
                        {
                            _9910 = true;
                        }
                        else
                        {
                            _9910 = _9850.z <= 0.0500000007450580596923828125;
                        }
                        if (_9910)
                        {
                            _19843 = _19879;
                            _19844 = _19880;
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            break;
                        }
                        float _9965 = _9299.z;
                        float _9911;
                        if (_9965 < 0.0)
                        {
                            _9911 = min(SceneWater_1.gWaterSsr.params.z, (_9850.z - 0.0500000007450580596923828125) / (-_9965));
                        }
                        else
                        {
                            _9911 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9911 <= 0.0)
                        {
                            _19843 = _19879;
                            _19844 = _19880;
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            break;
                        }
                        vec3 _9982 = _9850 + (_9299 * _9911);
                        float _10271 = _9850.z;
                        vec3 _10292 = vec3((((vec2(((_9850.x * SceneWater_1.gWaterSsr.projection.x) / _10271) + SceneWater_1.gWaterSsr.projection.z, -(((_9850.y * SceneWater_1.gWaterSsr.projection.y) / _10271) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10271);
                        float _10299 = _9982.z;
                        vec3 _10320 = vec3((((vec2(((_9982.x * SceneWater_1.gWaterSsr.projection.x) / _10299) + SceneWater_1.gWaterSsr.projection.z, -(((_9982.y * SceneWater_1.gWaterSsr.projection.y) / _10299) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10299);
                        vec2 _9992 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9994 = _10292.xy;
                        vec2 _9995 = _10320.xy - _9994;
                        float _9996 = length(_9995);
                        float _10324 = _9995.x;
                        float _10321;
                        if (_10324 > 0.0)
                        {
                            _10321 = min(1.0, (_9992.x - _10292.x) / _10324);
                        }
                        else
                        {
                            if (_10324 < 0.0)
                            {
                                _10321 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10292.x) / _10324);
                            }
                            else
                            {
                                _10321 = 1.0;
                            }
                        }
                        float _10343 = _9995.y;
                        if (_10343 > 0.0)
                        {
                            _10321 = min(_10321, (_9992.y - _10292.y) / _10343);
                        }
                        else
                        {
                            if (_10343 < 0.0)
                            {
                                _10321 = min(_10321, (SceneWater_1.gWaterSsr.viewport.y - _10292.y) / _10343);
                            }
                        }
                        float _10364 = max(_10321, 0.0);
                        if ((_9996 * _10364) < 1.5)
                        {
                            _19843 = _19879;
                            _19844 = _19880;
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            break;
                        }
                        int _10005 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9914 = -1.0;
                        _9910 = true;
                        bool _9912 = false;
                        float _9915 = _9850.z;
                        float _9916 = 0.0;
                        bool _9913 = true;
                        float _9917 = 0.0;
                        int _9918 = 0;
                        int _9919 = 0;
                        float _10007 = _10292.z;
                        float _10012 = float(_10005);
                        float _10016 = _10320.z - _10007;
                        float _9920;
                        float _9921;
                        bool _9922;
                        bool _9923;
                        bool _9924;
                        bool _9925;
                        bool _9926;
                        bool _9927;
                        bool _9928;
                        bool _9932;
                        float _9933;
                        float _9934;
                        for (;;)
                        {
                            if (!(_9918 < 128))
                            {
                                _9920 = -1.0;
                                break;
                            }
                            if (_9919 >= _10005)
                            {
                                _9920 = -1.0;
                                break;
                            }
                            float _10035 = (((float(_9919) + 1.0) - _9888) / _10012) * _10364;
                            float _10037 = 1.0 / mix(_10007, _10320.z, _10035);
                            float _10040 = (_9914 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9910)
                            {
                                _9922 = !_9912;
                            }
                            else
                            {
                                _9922 = false;
                            }
                            if (_9922)
                            {
                                _9923 = _9914 > 0.0;
                            }
                            else
                            {
                                _9923 = false;
                            }
                            if (_9923)
                            {
                                _9924 = _9915 < _10040;
                            }
                            else
                            {
                                _9924 = false;
                            }
                            if (_9924)
                            {
                                _9925 = _10040 < _10037;
                            }
                            else
                            {
                                _9925 = false;
                            }
                            if (_9925)
                            {
                                float _10070 = ((1.0 / _10040) - _10007) / _10016;
                                if (_10070 > _9916)
                                {
                                    _9926 = _10070 < _10035;
                                }
                                else
                                {
                                    _9926 = false;
                                }
                                if (_9926)
                                {
                                    _9920 = _10070;
                                    _9921 = _10040;
                                }
                                else
                                {
                                    _9920 = _10035;
                                    _9921 = _10037;
                                }
                            }
                            else
                            {
                                _9926 = _9925;
                                _9920 = _10035;
                                _9921 = _10037;
                            }
                            if (!_9926)
                            {
                                _9919++;
                            }
                            if ((_9920 * _9996) >= 1.5)
                            {
                                float _10092 = _9920;
                                vec2 _10094 = mix(_9994, _10320.xy, vec2(_10092));
                                vec4 _10374 = texelFetch(tex11, ivec2(int(_10094.x), int(_10094.y)), 0);
                                float _10376 = _10374.w;
                                float _10097 = _9921 - _10376;
                                if (_10097 > 0.0)
                                {
                                    _9927 = _9910;
                                }
                                else
                                {
                                    _9927 = false;
                                }
                                if (_9927)
                                {
                                    _9928 = _10097 < (SceneWater_1.gWaterSsr.params.y + abs(_9921 - _9915));
                                }
                                else
                                {
                                    _9928 = false;
                                }
                                if (_9928)
                                {
                                    float _9929 = _9916;
                                    float _9930 = _9920;
                                    int _9931 = 0;
                                    for (;;)
                                    {
                                        if (!(_9931 < 5))
                                        {
                                            break;
                                        }
                                        float _10128 = (_9929 + _9930) * 0.5;
                                        vec2 _10132 = mix(_9994, _10320.xy, vec2(_10128));
                                        if ((1.0 / mix(_10007, _10320.z, _10128)) > texelFetch(tex11, ivec2(int(_10132.x), int(_10132.y)), 0).w)
                                        {
                                            _9933 = _9929;
                                            _9934 = _10128;
                                        }
                                        else
                                        {
                                            _9933 = _10128;
                                            _9934 = _9930;
                                        }
                                        _9929 = _9933;
                                        _9930 = _9934;
                                        _9931++;
                                        continue;
                                    }
                                    float _10150 = 1.0 / mix(_10007, _10320.z, _9929);
                                    float _10153 = 1.0 / mix(_10007, _10320.z, _9930);
                                    vec2 _10158 = mix(_9994, _10320.xy, vec2(_9930));
                                    if ((_10153 - texelFetch(tex11, ivec2(int(_10158.x), int(_10158.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10153 - _10150)))
                                    {
                                        vec2 _10404 = mix(_9994, _10320.xy, vec2(_9929)) - vec2(0.5);
                                        vec2 _10405 = floor(_10404);
                                        vec2 _10406 = _10404 - _10405;
                                        vec2 _10408 = _10405 + vec2(0.5);
                                        vec2 _10410 = _10405 + vec2(1.5, 0.5);
                                        float _10412 = _10406.x;
                                        vec2 _10414 = _10405 + vec2(0.5, 1.5);
                                        vec2 _10416 = _10405 + vec2(1.5);
                                        float _10168 = _10150 - mix(mix(texelFetch(tex11, ivec2(int(_10408.x), int(_10408.y)), 0).w, texelFetch(tex11, ivec2(int(_10410.x), int(_10410.y)), 0).w, _10412), mix(texelFetch(tex11, ivec2(int(_10414.x), int(_10414.y)), 0).w, texelFetch(tex11, ivec2(int(_10416.x), int(_10416.y)), 0).w, _10412), _10406.y);
                                        vec2 _10472 = mix(_9994, _10320.xy, vec2(_9930)) - vec2(0.5);
                                        vec2 _10473 = floor(_10472);
                                        vec2 _10474 = _10472 - _10473;
                                        vec2 _10476 = _10473 + vec2(0.5);
                                        vec2 _10478 = _10473 + vec2(1.5, 0.5);
                                        float _10480 = _10474.x;
                                        vec2 _10482 = _10473 + vec2(0.5, 1.5);
                                        vec2 _10484 = _10473 + vec2(1.5);
                                        float _10173 = _10153 - mix(mix(texelFetch(tex11, ivec2(int(_10476.x), int(_10476.y)), 0).w, texelFetch(tex11, ivec2(int(_10478.x), int(_10478.y)), 0).w, _10480), mix(texelFetch(tex11, ivec2(int(_10482.x), int(_10482.y)), 0).w, texelFetch(tex11, ivec2(int(_10484.x), int(_10484.y)), 0).w, _10480), _10474.y);
                                        if (_10173 > _10168)
                                        {
                                            _9914 = max(_9929 + ((_9930 - _9929) * clamp((-_10168) / (_10173 - _10168), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9914 = _9930;
                                        }
                                        _9920 = _9914;
                                        break;
                                    }
                                }
                                bool _10193 = _10097 <= 0.0;
                                if (_9913)
                                {
                                    _9932 = _10193;
                                }
                                else
                                {
                                    _9932 = false;
                                }
                                _9913 = _9932;
                                _9914 = _10376;
                                _9910 = _10193;
                            }
                            if (_9913)
                            {
                                _9917 = _9920;
                            }
                            _9912 = _9926;
                            _9915 = _9921;
                            _9916 = _9920;
                            _9918++;
                            continue;
                        }
                        if (_9920 < 0.0)
                        {
                            float _10543 = _9850.z;
                            float _10544 = _9982.z - _10543;
                            float _10537;
                            if (abs(_10544) > 9.9999997473787516355514526367188e-05)
                            {
                                _10537 = clamp(((1.0 / mix(_10007, _10320.z, _9917)) - _10543) / _10544, 0.0, 1.0);
                            }
                            else
                            {
                                _10537 = _9917;
                            }
                            float _10554 = _10537 * _9911;
                            _19883 = _10554;
                            _19843 = _19879;
                            _19844 = _19880;
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _10554;
                            break;
                        }
                        vec2 _19908 = mix(_9994, _10320.xy, vec2(_9920));
                        float _19909 = 1.0 / mix(_10007, _10320.z, _9920);
                        float _10561 = _9850.z;
                        float _10562 = _9982.z - _10561;
                        float _10555;
                        if (abs(_10562) > 9.9999997473787516355514526367188e-05)
                        {
                            _10555 = clamp(((1.0 / mix(_10007, _10320.z, _9920)) - _10561) / _10562, 0.0, 1.0);
                        }
                        else
                        {
                            _10555 = _9920;
                        }
                        float _10572 = _10555 * _9911;
                        float _19910 = _10572;
                        float _19912 = _10572;
                        vec2 _10239 = min(_19908 - SceneWater_1.gWaterSsr.viewport.xy, _9992 - _19908) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9921 = clamp(min(_10239.x, _10239.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9921 = 1.0;
                        }
                        _19843 = _19908;
                        _19844 = _19909;
                        _19845 = _19910;
                        _19846 = ((_9921 * clamp((_9965 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19910 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9782));
                        _19847 = _19912;
                        break;
                    } while(false);
                    vec3 _19809;
                    bool _19810;
                    do
                    {
                        vec3 _19822 = _9218;
                        bool _19823 = false;
                        if (_19845 > 0.0)
                        {
                            vec3 _10586 = (_9474 + (_9218 * _19845)) - SceneWater_1.gWaterProbe.xyz;
                            float _10587 = length(_10586);
                            if (_10587 > 0.5)
                            {
                                vec3 _10591 = _10586 / vec3(_10587);
                                _19822 = _10591;
                                _19809 = _10591;
                                _19810 = _19823;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10619;
                            do
                            {
                                vec3 _10620 = _9474;
                                int _10629 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10629 == 1)
                                {
                                    vec3 _10639 = _10620;
                                    vec2 _10645 = abs(_10639.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10650 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10645.x, _10645.y));
                                    if (_10650 <= 0.0)
                                    {
                                        _10619 = _9218;
                                        break;
                                    }
                                    vec3 _10655 = _10620;
                                    _10655.z = clamp(_10655.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10620 = _10655;
                                    float _10621;
                                    if (abs(_9218.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10621 = _9218.x;
                                    }
                                    else
                                    {
                                        _10621 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10622;
                                    if (abs(_9218.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10622 = _9218.y;
                                    }
                                    else
                                    {
                                        _10622 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10623;
                                    if (abs(_9218.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10623 = _9218.z;
                                    }
                                    else
                                    {
                                        _10623 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10680 = _10621;
                                    vec3 _10683 = vec3(_10680, _10622, _10623);
                                    vec3 _10690 = max((SceneWater_1.gWaterBoxMax.xyz - _10620) / _10683, (SceneWater_1.gWaterBoxMin.xyz - _10620) / _10683);
                                    float _10695 = min(_10690.x, min(_10690.y, _10690.z));
                                    if (_10695 <= 0.0)
                                    {
                                        _10619 = _9218;
                                        break;
                                    }
                                    vec3 _10703 = normalize((_10620 + (_9218 * _10695)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9218.z > 0.0)
                                    {
                                        _10621 = _10650 * clamp((_10703.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10621 = _10650;
                                    }
                                    _10619 = normalize(mix(_9218, _10703, vec3(_10621)));
                                    break;
                                }
                                if (_10629 == 2)
                                {
                                    vec3 _10727;
                                    do
                                    {
                                        vec3 _10731 = _10620 - SceneWater_1.gWaterProbe.xyz;
                                        float _10732 = dot(_10731, _9218);
                                        float _10735 = dot(_10731, _10731) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10735 >= 0.0)
                                        {
                                            _10727 = _9218;
                                            break;
                                        }
                                        _10727 = normalize(_10731 + (_9218 * ((-_10732) + sqrt(max((_10732 * _10732) - _10735, 0.0)))));
                                        break;
                                    } while(false);
                                    _10619 = _10727;
                                    break;
                                }
                                _10619 = _9218;
                                break;
                            } while(false);
                            _19822 = _10619;
                            _19809 = _10619;
                            _19810 = _19823;
                            break;
                        }
                        _10750 = false;
                        vec3 _10576;
                        bool _10751;
                        do
                        {
                            _10576 = _9218;
                            float _10901 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10765 = _9474 - SceneWater_1.gWaterProbe.xyz;
                            float _10767 = max(length(_10765), 0.5);
                            float _10752;
                            if (length(_10765) > 0.5)
                            {
                                _10752 = length(_10765) - textureLod(tex10, vec3(_10765.xzy), 0.0).w;
                            }
                            else
                            {
                                _10752 = -1.0;
                            }
                            float _10753;
                            if (_19847 > 0.0)
                            {
                                vec3 _10779 = _10765 + (_9218 * _19847);
                                vec3 _10932 = vec3(_10779.xzy);
                                vec3 _10934;
                                do
                                {
                                    vec3 _10938 = abs(_10932);
                                    float _10939 = _10938.x;
                                    float _10940 = _10938.y;
                                    float _10943 = max(_10939, max(_10940, _10938.z));
                                    vec3 _10945 = _10932 / vec3(_10943);
                                    vec3 _10960 = (((min(floor(((_10945 * 0.5) + vec3(0.5)) * _10901), vec3(_10901 - 1.0)) + vec3(0.5)) / vec3(_10901)) * 2.0) - vec3(1.0);
                                    if (_10939 >= _10943)
                                    {
                                        _10934 = vec3(_10945.x, _10960.yz);
                                        break;
                                    }
                                    if (_10940 >= _10943)
                                    {
                                        _10934 = vec3(_10960.x, _10945.y, _10960.z);
                                        break;
                                    }
                                    _10934 = vec3(_10960.xy, _10945.z);
                                    break;
                                } while(false);
                                _10752 = _19847;
                                _10753 = length(_10779) - textureLod(tex10, _10934, 0.0).w;
                            }
                            else
                            {
                                float _10776 = _10752;
                                _10752 = 0.0;
                                _10753 = _10776;
                            }
                            int _10754 = 1;
                            bool _10755;
                            float _10760;
                            vec3 _10998;
                            vec3 _11062;
                            for (;;)
                            {
                                bool _10784_ladder_break = false;
                                do
                                {
                                    if (!(_10754 <= 12))
                                    {
                                        _10784_ladder_break = true;
                                        break;
                                    }
                                    float _10793 = float(_10754) * 0.07916666567325592041015625;
                                    float _10796 = (_10767 * _10793) / (1.0 - _10793);
                                    if (_10796 <= _10752)
                                    {
                                        break;
                                    }
                                    vec3 _10802 = _10765 + (_9218 * _10796);
                                    vec3 _10996 = vec3(_10802.xzy);
                                    do
                                    {
                                        vec3 _11002 = abs(_10996);
                                        float _11003 = _11002.x;
                                        float _11004 = _11002.y;
                                        float _11007 = max(_11003, max(_11004, _11002.z));
                                        vec3 _11009 = _10996 / vec3(_11007);
                                        vec3 _11024 = (((min(floor(((_11009 * 0.5) + vec3(0.5)) * _10901), vec3(_10901 - 1.0)) + vec3(0.5)) / vec3(_10901)) * 2.0) - vec3(1.0);
                                        if (_11003 >= _11007)
                                        {
                                            _10998 = vec3(_11009.x, _11024.yz);
                                            break;
                                        }
                                        if (_11004 >= _11007)
                                        {
                                            _10998 = vec3(_11024.x, _11009.y, _11024.z);
                                            break;
                                        }
                                        _10998 = vec3(_11024.xy, _11009.z);
                                        break;
                                    } while(false);
                                    float _10990 = length(_10802) - textureLod(tex10, _10998, 0.0).w;
                                    if (_10990 >= 0.0)
                                    {
                                        _10755 = _10753 < 0.0;
                                    }
                                    else
                                    {
                                        _10755 = false;
                                    }
                                    if (_10755)
                                    {
                                        float _10756 = _10752;
                                        float _10757 = _10796;
                                        float _10758 = _10990;
                                        int _10759 = 0;
                                        for (;;)
                                        {
                                            if (!(_10759 < 5))
                                            {
                                                break;
                                            }
                                            float _10822 = _10757;
                                            float _10824 = (_10756 + _10822) * 0.5;
                                            vec3 _10826 = _10765 + (_9218 * _10824);
                                            vec3 _11060 = vec3(_10826.xzy);
                                            do
                                            {
                                                vec3 _11066 = abs(_11060);
                                                float _11067 = _11066.x;
                                                float _11068 = _11066.y;
                                                float _11071 = max(_11067, max(_11068, _11066.z));
                                                vec3 _11073 = _11060 / vec3(_11071);
                                                vec3 _11088 = (((min(floor(((_11073 * 0.5) + vec3(0.5)) * _10901), vec3(_10901 - 1.0)) + vec3(0.5)) / vec3(_10901)) * 2.0) - vec3(1.0);
                                                if (_11067 >= _11071)
                                                {
                                                    _11062 = vec3(_11073.x, _11088.yz);
                                                    break;
                                                }
                                                if (_11068 >= _11071)
                                                {
                                                    _11062 = vec3(_11088.x, _11073.y, _11088.z);
                                                    break;
                                                }
                                                _11062 = vec3(_11088.xy, _11073.z);
                                                break;
                                            } while(false);
                                            float _11054 = length(_10826) - textureLod(tex10, _11062, 0.0).w;
                                            if (_11054 >= 0.0)
                                            {
                                                _10757 = _10824;
                                                _10758 = _11054;
                                            }
                                            else
                                            {
                                                _10756 = _10824;
                                            }
                                            _10759++;
                                            continue;
                                        }
                                        vec3 _10840 = _10765 + (_9218 * _10757);
                                        if (_10758 <= ((0.5 + ((length(_10840) * 12.0) / _10901)) + (_10757 - _10756)))
                                        {
                                            vec3 _10855 = _10765 + (_9218 * _10756);
                                            float _11117 = length(_10855) - textureLod(tex10, vec3(_10855.xzy), 0.0).w;
                                            float _11132 = length(_10840) - textureLod(tex10, vec3(_10840.xzy), 0.0).w;
                                            if (_11132 > _11117)
                                            {
                                                _10760 = max(_10756 + ((_10757 - _10756) * clamp((-_11117) / (_11132 - _11117), -1.0, 2.0)), 0.5 * _10757);
                                            }
                                            else
                                            {
                                                _10760 = _10757;
                                            }
                                            _10576 = _10765 + (_9218 * _10760);
                                            _10750 = true;
                                            _10751 = true;
                                            _10784_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10752 = _10796;
                                    _10753 = _10990;
                                    break;
                                } while(false);
                                if (_10784_ladder_break)
                                {
                                    break;
                                }
                                _10754++;
                                continue;
                            }
                            if (_10750)
                            {
                                break;
                            }
                            _10750 = true;
                            _10751 = false;
                            break;
                        } while(false);
                        if (_10751)
                        {
                            vec3 _10606 = normalize(_10576);
                            _19822 = _10606;
                            _19809 = _10606;
                            _19810 = _19823;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19823 = true;
                            vec3 _11140;
                            do
                            {
                                vec3 _11144 = _9474 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11145 = dot(_11144, _9218);
                                float _11148 = dot(_11144, _11144) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11148 >= 0.0)
                                {
                                    _11140 = _9218;
                                    break;
                                }
                                _11140 = normalize(_11144 + (_9218 * ((-_11145) + sqrt(max((_11145 * _11145) - _11148, 0.0)))));
                                break;
                            } while(false);
                            _19822 = _11140;
                        }
                        _19809 = _19822;
                        _19810 = _19823;
                        break;
                    } while(false);
                    vec3 _11168 = vec3(_19809.xzy);
                    float _11183 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11185;
                    do
                    {
                        if (_19810)
                        {
                            _11185 = textureLod(tex14, _11168, _11183);
                            break;
                        }
                        _11185 = textureLod(tex10, _11168, _11183);
                        break;
                    } while(false);
                    vec3 _9219;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11205 = vec2(max(_9782, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19782 = _9218;
                        vec3 _19783 = _9251;
                        vec2 _19786 = _11205 * _11205;
                        vec3 _11212 = _9251 - (_9218 * dot(_9251, _9218));
                        float _11213 = length(_11212);
                        vec3 _11200;
                        if (_11213 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9218.z) < 0.89999997615814208984375)
                            {
                                _11200 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11200 = vec3(1.0, 0.0, 0.0);
                            }
                            _11200 = normalize(cross(cross(_9218, _11200), _9218));
                        }
                        else
                        {
                            _11200 = _11212 / vec3(_11213);
                        }
                        vec3 _11234 = cross(_9218, _11200);
                        int _9220 = 0;
                        _9219 = _11185.xyz;
                        vec3 _11244;
                        bool _11245;
                        vec3 _11246;
                        for (;;)
                        {
                            if (!(_9220 < 32))
                            {
                                break;
                            }
                            if (_9220 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11251 = SceneWater_1.gWaterLights.data[_9220].xyz - _9474;
                                float _11252 = length(_11251);
                                if (_11252 < 0.00999999977648258209228515625)
                                {
                                    _11244 = vec3(0.0);
                                    break;
                                }
                                vec3 _11257 = _11251 / vec3(_11252);
                                float _11259 = dot(_11257, _19782);
                                float _11263 = clamp(dot(_11257, _19783) * 20.0, 0.0, 1.0);
                                if (_11259 < 0.001000000047497451305389404296875)
                                {
                                    _11245 = true;
                                }
                                else
                                {
                                    _11245 = _11263 <= 0.0;
                                }
                                if (_11245)
                                {
                                    _11244 = vec3(0.0);
                                    break;
                                }
                                float _11275 = atan(SceneWater_1.gWaterLights.data[_9220].w / max(_11252, 5.0));
                                float _11276 = _11275 * _11275;
                                vec2 _11279 = _19786 + vec2(_11276);
                                vec2 _11286 = vec2(dot(_11257, _11234), dot(_11257, _11200)) / vec2(_11259);
                                float _11287 = _11286.x;
                                float _11289 = _11279.x;
                                float _11292 = _11286.y;
                                float _11294 = _11279.y;
                                float _11296 = (1.0 + ((_11287 * _11287) / _11289)) + ((_11292 * _11292) / _11294);
                                vec3 _11307 = SceneWater_1.gWaterLightColors.data[_9220].xyz * ((_11276 * _11263) / (((((sqrt(_11289 * _11294) * _11296) * _11296) * _11259) * _11259) * _11259));
                                if (max(_11307.x, max(_11307.y, _11307.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11244 = vec3(0.0);
                                    break;
                                }
                                vec3 _11316 = SceneWater_1.gWaterLights.data[_9220].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11317 = length(_11316);
                                if (_11317 > 0.00999999977648258209228515625)
                                {
                                    _11246 = _11307 * clamp(((textureLod(tex10, vec3((_11316 / vec3(_11317)).xzy), 0.0).w - _11317) / max(SceneWater_1.gWaterLightColors.data[_9220].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11246 = _11307;
                                }
                                _11244 = _11246;
                                break;
                            } while(false);
                            _9220++;
                            _9219 += _11244;
                            continue;
                        }
                    }
                    else
                    {
                        _9219 = _11185.xyz;
                    }
                    vec4 _11364;
                    do
                    {
                        if (_19846 <= 0.0)
                        {
                            _11364 = vec4(0.0);
                            break;
                        }
                        float _11381 = ((_9782 * SceneWater_1.gWaterSsr.fade.y) * _19845) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19844, 0.0500000007450580596923828125)));
                        vec3 _11365;
                        if (false)
                        {
                            float _11397 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11406 = clamp(log2(max(max(_11381, _11381 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11366 = 0;
                            _11365 = vec3(0.0);
                            vec3 _11663;
                            float _11818;
                            float _11835;
                            float _11852;
                            for (;;)
                            {
                                if (!(_11366 < 4))
                                {
                                    break;
                                }
                                vec2 _11427 = vec2(_19843.x, clamp(_19843.y + ((((float(_11366) + _9888) * 0.5) - 1.0) * _11381), SceneWater_1.gWaterSsr.viewport.y, _11397));
                                _11662 = false;
                                do
                                {
                                    float _11676 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19844, 0.0500000007450580596923828125)));
                                    vec2 _11679 = _11427 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11664 = 0;
                                    float _11665 = _11406;
                                    float _11666 = 1.0;
                                    vec3 _11667 = vec3(0.0);
                                    vec2 _11681 = _11427 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11664 < 8))
                                        {
                                            break;
                                        }
                                        if (_11665 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11695 = _11665;
                                        vec4 _11696 = textureLod(tex11, _11679, _11695);
                                        float _11823 = (0.25 + (0.0500000007450580596923828125 * _19844)) + (exp2(_11695) * _11676);
                                        float _11825 = abs(_11696.w - _19844);
                                        if (_11825 < (2.0 * _11823))
                                        {
                                            _11818 = clamp(2.0 - (_11825 / _11823), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11818 = 0.0;
                                        }
                                        float _11703 = _11666;
                                        float _11704 = _11818 * _11703;
                                        vec3 _11708 = _11667 + (_11696.xyz * _11704);
                                        float _11710 = _11703 - _11704;
                                        if (_11710 <= 0.001000000047497451305389404296875)
                                        {
                                            _11662 = true;
                                            _11663 = _11708;
                                            break;
                                        }
                                        _11664++;
                                        _11665 -= 1.0;
                                        _11666 = _11710;
                                        _11667 = _11708;
                                        continue;
                                    }
                                    if (_11662)
                                    {
                                        break;
                                    }
                                    vec4 _11725 = textureLod(tex11, _11679, 0.0);
                                    vec4 _11668 = _11725;
                                    float _11840 = (0.25 + (0.0500000007450580596923828125 * _19844)) + _11676;
                                    float _11842 = abs(_11725.w - _19844);
                                    if (_11842 < (2.0 * _11840))
                                    {
                                        _11835 = clamp(2.0 - (_11842 / _11840), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11835 = 0.0;
                                    }
                                    if (_11835 < 1.0)
                                    {
                                        vec2 _11731 = floor(_11681);
                                        vec2 _11732 = _11681 - _11731;
                                        int _11669 = 0;
                                        vec3 _11671 = vec3(0.0);
                                        float _11670 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11669 < 4))
                                            {
                                                break;
                                            }
                                            int _11741 = _11669;
                                            vec2 _11747 = vec2(float(_11741 & 1), float(_11741 >> 1));
                                            vec2 _11750 = (_11731 + _11747) + vec2(0.5);
                                            vec4 _11758 = texelFetch(tex11, ivec2(int(_11750.x), int(_11750.y)), 0);
                                            vec2 _11762 = mix(vec2(1.0) - _11732, _11732, _11747);
                                            float _11857 = (0.25 + (0.0500000007450580596923828125 * _19844)) + _11676;
                                            float _11859 = abs(_11758.w - _19844);
                                            if (_11859 < (2.0 * _11857))
                                            {
                                                _11852 = clamp(2.0 - (_11859 / _11857), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11852 = 0.0;
                                            }
                                            float _11768 = (_11762.x * _11762.y) * _11852;
                                            _11669++;
                                            _11671 += (_11758.xyz * _11768);
                                            _11670 += _11768;
                                            continue;
                                        }
                                        if (_11670 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11788 = _11668;
                                            vec3 _11791 = mix(_11671 / vec3(_11670), _11788.xyz, vec3(_11835));
                                            vec4 _20460 = _11788;
                                            _20460.x = _11791.x;
                                            _20460.y = _11791.y;
                                            _20460.z = _11791.z;
                                            _11668 = _20460;
                                        }
                                    }
                                    _11662 = true;
                                    _11663 = _11667 + (_11668.xyz * _11666);
                                    break;
                                } while(false);
                                _11366++;
                                _11365 += _11663;
                                continue;
                            }
                            _11365 *= vec3(0.25);
                        }
                        else
                        {
                            _11455 = false;
                            vec3 _11456;
                            do
                            {
                                float _11469 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19844, 0.0500000007450580596923828125)));
                                vec2 _11472 = _19843 / SceneWater_1.gWaterSsr.target.xy;
                                int _11457 = 0;
                                float _11458 = clamp(log2(max(_11381, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11459 = 1.0;
                                vec3 _11460 = vec3(0.0);
                                vec2 _11474 = _19843 - vec2(0.5);
                                float _11611;
                                for (;;)
                                {
                                    if (!(_11457 < 8))
                                    {
                                        break;
                                    }
                                    if (_11458 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11488 = _11458;
                                    vec4 _11489 = textureLod(tex11, _11472, _11488);
                                    float _11616 = (0.25 + (0.0500000007450580596923828125 * _19844)) + (exp2(_11488) * _11469);
                                    float _11618 = abs(_11489.w - _19844);
                                    if (_11618 < (2.0 * _11616))
                                    {
                                        _11611 = clamp(2.0 - (_11618 / _11616), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11611 = 0.0;
                                    }
                                    float _11496 = _11459;
                                    float _11497 = _11611 * _11496;
                                    vec3 _11501 = _11460 + (_11489.xyz * _11497);
                                    float _11503 = _11496 - _11497;
                                    if (_11503 <= 0.001000000047497451305389404296875)
                                    {
                                        _11455 = true;
                                        _11456 = _11501;
                                        break;
                                    }
                                    _11457++;
                                    _11458 -= 1.0;
                                    _11459 = _11503;
                                    _11460 = _11501;
                                    continue;
                                }
                                if (_11455)
                                {
                                    break;
                                }
                                vec4 _11518 = textureLod(tex11, _11472, 0.0);
                                vec4 _11461 = _11518;
                                float _11633 = (0.25 + (0.0500000007450580596923828125 * _19844)) + _11469;
                                float _11635 = abs(_11518.w - _19844);
                                float _11628;
                                if (_11635 < (2.0 * _11633))
                                {
                                    _11628 = clamp(2.0 - (_11635 / _11633), 0.0, 1.0);
                                }
                                else
                                {
                                    _11628 = 0.0;
                                }
                                if (_11628 < 1.0)
                                {
                                    vec2 _11524 = floor(_11474);
                                    vec2 _11525 = _11474 - _11524;
                                    int _11462 = 0;
                                    vec3 _11464 = vec3(0.0);
                                    float _11463 = 0.0;
                                    float _11645;
                                    for (;;)
                                    {
                                        if (!(_11462 < 4))
                                        {
                                            break;
                                        }
                                        int _11534 = _11462;
                                        vec2 _11540 = vec2(float(_11534 & 1), float(_11534 >> 1));
                                        vec2 _11543 = (_11524 + _11540) + vec2(0.5);
                                        vec4 _11551 = texelFetch(tex11, ivec2(int(_11543.x), int(_11543.y)), 0);
                                        vec2 _11555 = mix(vec2(1.0) - _11525, _11525, _11540);
                                        float _11650 = (0.25 + (0.0500000007450580596923828125 * _19844)) + _11469;
                                        float _11652 = abs(_11551.w - _19844);
                                        if (_11652 < (2.0 * _11650))
                                        {
                                            _11645 = clamp(2.0 - (_11652 / _11650), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11645 = 0.0;
                                        }
                                        float _11561 = (_11555.x * _11555.y) * _11645;
                                        _11462++;
                                        _11464 += (_11551.xyz * _11561);
                                        _11463 += _11561;
                                        continue;
                                    }
                                    if (_11463 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11581 = _11461;
                                        vec3 _11584 = mix(_11464 / vec3(_11463), _11581.xyz, vec3(_11628));
                                        vec4 _20454 = _11581;
                                        _20454.x = _11584.x;
                                        _20454.y = _11584.y;
                                        _20454.z = _11584.z;
                                        _11461 = _20454;
                                    }
                                }
                                _11455 = true;
                                _11456 = _11460 + (_11461.xyz * _11459);
                                break;
                            } while(false);
                            _11365 = _11456;
                        }
                        _11364 = vec4(_11365, _19846);
                        break;
                    } while(false);
                    vec3 _11888;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11888 = _11364.xyz * _11364.w;
                            break;
                        }
                        _11888 = mix(_9219, _11364.xyz, vec3(_11364.w));
                        break;
                    } while(false);
                    float _9382 = 1.0 - clamp(dot(_9272, _9243), 0.0, 1.0);
                    float _9383 = _9382 * _9382;
                    float _9221;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9221 = 1.0;
                    }
                    else
                    {
                        _9221 = _5488.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9383) * _9383) * _9382), SceneWater_1.gWaterParams.y);
                    }
                    _5490 = max(_11888 - vec3(1.0), vec3(0.0)) * _9221;
                    vec3 _11944 = clamp(_11888, vec3(0.0), vec3(1.0));
                    vec3 _11912 = _11944 * 12.9200000762939453125;
                    vec3 _11916 = (pow(_11944, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11906;
                    if (_11944.x <= 0.003130800090730190277099609375)
                    {
                        _11906 = _11912.x;
                    }
                    else
                    {
                        _11906 = _11916.x;
                    }
                    float _11907;
                    if (_11944.y <= 0.003130800090730190277099609375)
                    {
                        _11907 = _11912.y;
                    }
                    else
                    {
                        _11907 = _11916.y;
                    }
                    float _11908;
                    if (_11944.z <= 0.003130800090730190277099609375)
                    {
                        _11908 = _11912.z;
                    }
                    else
                    {
                        _11908 = _11916.z;
                    }
                    _5488 = vec4(vec3(_11906, _11907, _11908), _9221);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6267 == 3)
                {
                    vec3 _11945;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11945 = vNormal.xyz;
                    }
                    else
                    {
                        _11945 = _5503;
                    }
                    if (dot(_11945, vView.xyz) > 0.0)
                    {
                        _11945 = -_11945;
                    }
                    vec3 _12149 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12185 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12189 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12193 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12194 = cross(_12189, _12193);
                    vec3 _12203 = vec3(dot(_12149, _12194), dot(_12149, cross(_12193, _12185)), dot(_12149, cross(_12185, _12189))) / vec3(dot(_12185, _12194));
                    vec3 _11970 = -vView.xyz;
                    vec3 _12294 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12298 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12302 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12303 = cross(_12298, _12302);
                    vec3 _11972 = normalize(vec3(dot(_11970, _12303), dot(_11970, cross(_12302, _12294)), dot(_11970, cross(_12294, _12298))) / vec3(dot(_12294, _12303)));
                    vec3 _12403 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12407 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12411 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12412 = cross(_12407, _12411);
                    vec3 _11975 = normalize(vec3(dot(_11945, _12412), dot(_11945, cross(_12411, _12403)), dot(_11945, cross(_12403, _12407))) / vec3(dot(_12403, _12412)));
                    vec3 _11980 = normalize(vec3(_11975.xy * 0.00999999977648258209228515625, _11975.z));
                    vec3 _11946;
                    if (abs(_11980.z) < 0.89999997615814208984375)
                    {
                        _11946 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11946 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11989 = normalize(cross(_11946, _11980));
                    vec2 _11993 = _6254 * SceneWater_1.gWaterParams.x;
                    vec3 _12001 = normalize((_11980 + (_11989 * _11993.x)) + (cross(_11980, _11989) * _11993.y));
                    vec3 _12003 = reflect(-_11972, _12001);
                    float _12004 = dot(_12003, _11980);
                    vec3 _11947;
                    if (_12004 < 0.0)
                    {
                        _11947 = normalize(_12003 - (_11980 * (2.0 * _12004)));
                    }
                    else
                    {
                        _11947 = _12003;
                    }
                    float _12511 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12532 = vec4(_12203, 1.0);
                    vec3 _12540 = vec3(dot(_12532, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12532, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12532, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12579 = _12540 + (vec3(dot(_11980, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11980, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11980, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12540.z))));
                    vec3 _12028 = normalize(vec3(dot(_11947, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11947, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11947, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12617 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19585;
                    float _19586;
                    float _19587;
                    float _19588;
                    float _19589;
                    do
                    {
                        vec2 _19621 = vec2(0.0);
                        float _19622 = 0.0;
                        float _19623 = 0.0;
                        float _19624 = 0.0;
                        float _19625 = 0.0;
                        bool _12639;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12639 = true;
                        }
                        else
                        {
                            _12639 = _12511 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12639)
                        {
                            _12639 = true;
                        }
                        else
                        {
                            _12639 = _12579.z <= 0.0500000007450580596923828125;
                        }
                        if (_12639)
                        {
                            _19585 = _19621;
                            _19586 = _19622;
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            break;
                        }
                        float _12694 = _12028.z;
                        float _12640;
                        if (_12694 < 0.0)
                        {
                            _12640 = min(SceneWater_1.gWaterSsr.params.z, (_12579.z - 0.0500000007450580596923828125) / (-_12694));
                        }
                        else
                        {
                            _12640 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12640 <= 0.0)
                        {
                            _19585 = _19621;
                            _19586 = _19622;
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            break;
                        }
                        vec3 _12711 = _12579 + (_12028 * _12640);
                        float _13000 = _12579.z;
                        vec3 _13021 = vec3((((vec2(((_12579.x * SceneWater_1.gWaterSsr.projection.x) / _13000) + SceneWater_1.gWaterSsr.projection.z, -(((_12579.y * SceneWater_1.gWaterSsr.projection.y) / _13000) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13000);
                        float _13028 = _12711.z;
                        vec3 _13049 = vec3((((vec2(((_12711.x * SceneWater_1.gWaterSsr.projection.x) / _13028) + SceneWater_1.gWaterSsr.projection.z, -(((_12711.y * SceneWater_1.gWaterSsr.projection.y) / _13028) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13028);
                        vec2 _12721 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12723 = _13021.xy;
                        vec2 _12724 = _13049.xy - _12723;
                        float _12725 = length(_12724);
                        float _13053 = _12724.x;
                        float _13050;
                        if (_13053 > 0.0)
                        {
                            _13050 = min(1.0, (_12721.x - _13021.x) / _13053);
                        }
                        else
                        {
                            if (_13053 < 0.0)
                            {
                                _13050 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13021.x) / _13053);
                            }
                            else
                            {
                                _13050 = 1.0;
                            }
                        }
                        float _13072 = _12724.y;
                        if (_13072 > 0.0)
                        {
                            _13050 = min(_13050, (_12721.y - _13021.y) / _13072);
                        }
                        else
                        {
                            if (_13072 < 0.0)
                            {
                                _13050 = min(_13050, (SceneWater_1.gWaterSsr.viewport.y - _13021.y) / _13072);
                            }
                        }
                        float _13093 = max(_13050, 0.0);
                        if ((_12725 * _13093) < 1.5)
                        {
                            _19585 = _19621;
                            _19586 = _19622;
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            break;
                        }
                        int _12734 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12643 = -1.0;
                        _12639 = true;
                        bool _12641 = false;
                        float _12644 = _12579.z;
                        float _12645 = 0.0;
                        bool _12642 = true;
                        float _12646 = 0.0;
                        int _12647 = 0;
                        int _12648 = 0;
                        float _12736 = _13021.z;
                        float _12741 = float(_12734);
                        float _12745 = _13049.z - _12736;
                        float _12649;
                        float _12650;
                        bool _12651;
                        bool _12652;
                        bool _12653;
                        bool _12654;
                        bool _12655;
                        bool _12656;
                        bool _12657;
                        bool _12661;
                        float _12662;
                        float _12663;
                        for (;;)
                        {
                            if (!(_12647 < 128))
                            {
                                _12649 = -1.0;
                                break;
                            }
                            if (_12648 >= _12734)
                            {
                                _12649 = -1.0;
                                break;
                            }
                            float _12764 = (((float(_12648) + 1.0) - _12617) / _12741) * _13093;
                            float _12766 = 1.0 / mix(_12736, _13049.z, _12764);
                            float _12769 = (_12643 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12639)
                            {
                                _12651 = !_12641;
                            }
                            else
                            {
                                _12651 = false;
                            }
                            if (_12651)
                            {
                                _12652 = _12643 > 0.0;
                            }
                            else
                            {
                                _12652 = false;
                            }
                            if (_12652)
                            {
                                _12653 = _12644 < _12769;
                            }
                            else
                            {
                                _12653 = false;
                            }
                            if (_12653)
                            {
                                _12654 = _12769 < _12766;
                            }
                            else
                            {
                                _12654 = false;
                            }
                            if (_12654)
                            {
                                float _12799 = ((1.0 / _12769) - _12736) / _12745;
                                if (_12799 > _12645)
                                {
                                    _12655 = _12799 < _12764;
                                }
                                else
                                {
                                    _12655 = false;
                                }
                                if (_12655)
                                {
                                    _12649 = _12799;
                                    _12650 = _12769;
                                }
                                else
                                {
                                    _12649 = _12764;
                                    _12650 = _12766;
                                }
                            }
                            else
                            {
                                _12655 = _12654;
                                _12649 = _12764;
                                _12650 = _12766;
                            }
                            if (!_12655)
                            {
                                _12648++;
                            }
                            if ((_12649 * _12725) >= 1.5)
                            {
                                float _12821 = _12649;
                                vec2 _12823 = mix(_12723, _13049.xy, vec2(_12821));
                                vec4 _13103 = texelFetch(tex11, ivec2(int(_12823.x), int(_12823.y)), 0);
                                float _13105 = _13103.w;
                                float _12826 = _12650 - _13105;
                                if (_12826 > 0.0)
                                {
                                    _12656 = _12639;
                                }
                                else
                                {
                                    _12656 = false;
                                }
                                if (_12656)
                                {
                                    _12657 = _12826 < (SceneWater_1.gWaterSsr.params.y + abs(_12650 - _12644));
                                }
                                else
                                {
                                    _12657 = false;
                                }
                                if (_12657)
                                {
                                    float _12658 = _12645;
                                    float _12659 = _12649;
                                    int _12660 = 0;
                                    for (;;)
                                    {
                                        if (!(_12660 < 5))
                                        {
                                            break;
                                        }
                                        float _12857 = (_12658 + _12659) * 0.5;
                                        vec2 _12861 = mix(_12723, _13049.xy, vec2(_12857));
                                        if ((1.0 / mix(_12736, _13049.z, _12857)) > texelFetch(tex11, ivec2(int(_12861.x), int(_12861.y)), 0).w)
                                        {
                                            _12662 = _12658;
                                            _12663 = _12857;
                                        }
                                        else
                                        {
                                            _12662 = _12857;
                                            _12663 = _12659;
                                        }
                                        _12658 = _12662;
                                        _12659 = _12663;
                                        _12660++;
                                        continue;
                                    }
                                    float _12879 = 1.0 / mix(_12736, _13049.z, _12658);
                                    float _12882 = 1.0 / mix(_12736, _13049.z, _12659);
                                    vec2 _12887 = mix(_12723, _13049.xy, vec2(_12659));
                                    if ((_12882 - texelFetch(tex11, ivec2(int(_12887.x), int(_12887.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12882 - _12879)))
                                    {
                                        vec2 _13133 = mix(_12723, _13049.xy, vec2(_12658)) - vec2(0.5);
                                        vec2 _13134 = floor(_13133);
                                        vec2 _13135 = _13133 - _13134;
                                        vec2 _13137 = _13134 + vec2(0.5);
                                        vec2 _13139 = _13134 + vec2(1.5, 0.5);
                                        float _13141 = _13135.x;
                                        vec2 _13143 = _13134 + vec2(0.5, 1.5);
                                        vec2 _13145 = _13134 + vec2(1.5);
                                        float _12897 = _12879 - mix(mix(texelFetch(tex11, ivec2(int(_13137.x), int(_13137.y)), 0).w, texelFetch(tex11, ivec2(int(_13139.x), int(_13139.y)), 0).w, _13141), mix(texelFetch(tex11, ivec2(int(_13143.x), int(_13143.y)), 0).w, texelFetch(tex11, ivec2(int(_13145.x), int(_13145.y)), 0).w, _13141), _13135.y);
                                        vec2 _13201 = mix(_12723, _13049.xy, vec2(_12659)) - vec2(0.5);
                                        vec2 _13202 = floor(_13201);
                                        vec2 _13203 = _13201 - _13202;
                                        vec2 _13205 = _13202 + vec2(0.5);
                                        vec2 _13207 = _13202 + vec2(1.5, 0.5);
                                        float _13209 = _13203.x;
                                        vec2 _13211 = _13202 + vec2(0.5, 1.5);
                                        vec2 _13213 = _13202 + vec2(1.5);
                                        float _12902 = _12882 - mix(mix(texelFetch(tex11, ivec2(int(_13205.x), int(_13205.y)), 0).w, texelFetch(tex11, ivec2(int(_13207.x), int(_13207.y)), 0).w, _13209), mix(texelFetch(tex11, ivec2(int(_13211.x), int(_13211.y)), 0).w, texelFetch(tex11, ivec2(int(_13213.x), int(_13213.y)), 0).w, _13209), _13203.y);
                                        if (_12902 > _12897)
                                        {
                                            _12643 = max(_12658 + ((_12659 - _12658) * clamp((-_12897) / (_12902 - _12897), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12643 = _12659;
                                        }
                                        _12649 = _12643;
                                        break;
                                    }
                                }
                                bool _12922 = _12826 <= 0.0;
                                if (_12642)
                                {
                                    _12661 = _12922;
                                }
                                else
                                {
                                    _12661 = false;
                                }
                                _12642 = _12661;
                                _12643 = _13105;
                                _12639 = _12922;
                            }
                            if (_12642)
                            {
                                _12646 = _12649;
                            }
                            _12641 = _12655;
                            _12644 = _12650;
                            _12645 = _12649;
                            _12647++;
                            continue;
                        }
                        if (_12649 < 0.0)
                        {
                            float _13272 = _12579.z;
                            float _13273 = _12711.z - _13272;
                            float _13266;
                            if (abs(_13273) > 9.9999997473787516355514526367188e-05)
                            {
                                _13266 = clamp(((1.0 / mix(_12736, _13049.z, _12646)) - _13272) / _13273, 0.0, 1.0);
                            }
                            else
                            {
                                _13266 = _12646;
                            }
                            float _13283 = _13266 * _12640;
                            _19625 = _13283;
                            _19585 = _19621;
                            _19586 = _19622;
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _13283;
                            break;
                        }
                        vec2 _19650 = mix(_12723, _13049.xy, vec2(_12649));
                        float _19651 = 1.0 / mix(_12736, _13049.z, _12649);
                        float _13290 = _12579.z;
                        float _13291 = _12711.z - _13290;
                        float _13284;
                        if (abs(_13291) > 9.9999997473787516355514526367188e-05)
                        {
                            _13284 = clamp(((1.0 / mix(_12736, _13049.z, _12649)) - _13290) / _13291, 0.0, 1.0);
                        }
                        else
                        {
                            _13284 = _12649;
                        }
                        float _13301 = _13284 * _12640;
                        float _19652 = _13301;
                        float _19654 = _13301;
                        vec2 _12968 = min(_19650 - SceneWater_1.gWaterSsr.viewport.xy, _12721 - _19650) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12650 = clamp(min(_12968.x, _12968.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12650 = 1.0;
                        }
                        _19585 = _19650;
                        _19586 = _19651;
                        _19587 = _19652;
                        _19588 = ((_12650 * clamp((_12694 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19652 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12511));
                        _19589 = _19654;
                        break;
                    } while(false);
                    vec3 _19551;
                    bool _19552;
                    do
                    {
                        vec3 _19564 = _11947;
                        bool _19565 = false;
                        if (_19587 > 0.0)
                        {
                            vec3 _13315 = (_12203 + (_11947 * _19587)) - SceneWater_1.gWaterProbe.xyz;
                            float _13316 = length(_13315);
                            if (_13316 > 0.5)
                            {
                                vec3 _13320 = _13315 / vec3(_13316);
                                _19564 = _13320;
                                _19551 = _13320;
                                _19552 = _19565;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13348;
                            do
                            {
                                vec3 _13349 = _12203;
                                int _13358 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13358 == 1)
                                {
                                    vec3 _13368 = _13349;
                                    vec2 _13374 = abs(_13368.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13379 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13374.x, _13374.y));
                                    if (_13379 <= 0.0)
                                    {
                                        _13348 = _11947;
                                        break;
                                    }
                                    vec3 _13384 = _13349;
                                    _13384.z = clamp(_13384.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13349 = _13384;
                                    float _13350;
                                    if (abs(_11947.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13350 = _11947.x;
                                    }
                                    else
                                    {
                                        _13350 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13351;
                                    if (abs(_11947.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13351 = _11947.y;
                                    }
                                    else
                                    {
                                        _13351 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13352;
                                    if (abs(_11947.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13352 = _11947.z;
                                    }
                                    else
                                    {
                                        _13352 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13409 = _13350;
                                    vec3 _13412 = vec3(_13409, _13351, _13352);
                                    vec3 _13419 = max((SceneWater_1.gWaterBoxMax.xyz - _13349) / _13412, (SceneWater_1.gWaterBoxMin.xyz - _13349) / _13412);
                                    float _13424 = min(_13419.x, min(_13419.y, _13419.z));
                                    if (_13424 <= 0.0)
                                    {
                                        _13348 = _11947;
                                        break;
                                    }
                                    vec3 _13432 = normalize((_13349 + (_11947 * _13424)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11947.z > 0.0)
                                    {
                                        _13350 = _13379 * clamp((_13432.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13350 = _13379;
                                    }
                                    _13348 = normalize(mix(_11947, _13432, vec3(_13350)));
                                    break;
                                }
                                if (_13358 == 2)
                                {
                                    vec3 _13456;
                                    do
                                    {
                                        vec3 _13460 = _13349 - SceneWater_1.gWaterProbe.xyz;
                                        float _13461 = dot(_13460, _11947);
                                        float _13464 = dot(_13460, _13460) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13464 >= 0.0)
                                        {
                                            _13456 = _11947;
                                            break;
                                        }
                                        _13456 = normalize(_13460 + (_11947 * ((-_13461) + sqrt(max((_13461 * _13461) - _13464, 0.0)))));
                                        break;
                                    } while(false);
                                    _13348 = _13456;
                                    break;
                                }
                                _13348 = _11947;
                                break;
                            } while(false);
                            _19564 = _13348;
                            _19551 = _13348;
                            _19552 = _19565;
                            break;
                        }
                        _13479 = false;
                        vec3 _13305;
                        bool _13480;
                        do
                        {
                            _13305 = _11947;
                            float _13630 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13494 = _12203 - SceneWater_1.gWaterProbe.xyz;
                            float _13496 = max(length(_13494), 0.5);
                            float _13481;
                            if (length(_13494) > 0.5)
                            {
                                _13481 = length(_13494) - textureLod(tex10, vec3(_13494.xzy), 0.0).w;
                            }
                            else
                            {
                                _13481 = -1.0;
                            }
                            float _13482;
                            if (_19589 > 0.0)
                            {
                                vec3 _13508 = _13494 + (_11947 * _19589);
                                vec3 _13661 = vec3(_13508.xzy);
                                vec3 _13663;
                                do
                                {
                                    vec3 _13667 = abs(_13661);
                                    float _13668 = _13667.x;
                                    float _13669 = _13667.y;
                                    float _13672 = max(_13668, max(_13669, _13667.z));
                                    vec3 _13674 = _13661 / vec3(_13672);
                                    vec3 _13689 = (((min(floor(((_13674 * 0.5) + vec3(0.5)) * _13630), vec3(_13630 - 1.0)) + vec3(0.5)) / vec3(_13630)) * 2.0) - vec3(1.0);
                                    if (_13668 >= _13672)
                                    {
                                        _13663 = vec3(_13674.x, _13689.yz);
                                        break;
                                    }
                                    if (_13669 >= _13672)
                                    {
                                        _13663 = vec3(_13689.x, _13674.y, _13689.z);
                                        break;
                                    }
                                    _13663 = vec3(_13689.xy, _13674.z);
                                    break;
                                } while(false);
                                _13481 = _19589;
                                _13482 = length(_13508) - textureLod(tex10, _13663, 0.0).w;
                            }
                            else
                            {
                                float _13505 = _13481;
                                _13481 = 0.0;
                                _13482 = _13505;
                            }
                            int _13483 = 1;
                            bool _13484;
                            float _13489;
                            vec3 _13727;
                            vec3 _13791;
                            for (;;)
                            {
                                bool _13513_ladder_break = false;
                                do
                                {
                                    if (!(_13483 <= 12))
                                    {
                                        _13513_ladder_break = true;
                                        break;
                                    }
                                    float _13522 = float(_13483) * 0.07916666567325592041015625;
                                    float _13525 = (_13496 * _13522) / (1.0 - _13522);
                                    if (_13525 <= _13481)
                                    {
                                        break;
                                    }
                                    vec3 _13531 = _13494 + (_11947 * _13525);
                                    vec3 _13725 = vec3(_13531.xzy);
                                    do
                                    {
                                        vec3 _13731 = abs(_13725);
                                        float _13732 = _13731.x;
                                        float _13733 = _13731.y;
                                        float _13736 = max(_13732, max(_13733, _13731.z));
                                        vec3 _13738 = _13725 / vec3(_13736);
                                        vec3 _13753 = (((min(floor(((_13738 * 0.5) + vec3(0.5)) * _13630), vec3(_13630 - 1.0)) + vec3(0.5)) / vec3(_13630)) * 2.0) - vec3(1.0);
                                        if (_13732 >= _13736)
                                        {
                                            _13727 = vec3(_13738.x, _13753.yz);
                                            break;
                                        }
                                        if (_13733 >= _13736)
                                        {
                                            _13727 = vec3(_13753.x, _13738.y, _13753.z);
                                            break;
                                        }
                                        _13727 = vec3(_13753.xy, _13738.z);
                                        break;
                                    } while(false);
                                    float _13719 = length(_13531) - textureLod(tex10, _13727, 0.0).w;
                                    if (_13719 >= 0.0)
                                    {
                                        _13484 = _13482 < 0.0;
                                    }
                                    else
                                    {
                                        _13484 = false;
                                    }
                                    if (_13484)
                                    {
                                        float _13485 = _13481;
                                        float _13486 = _13525;
                                        float _13487 = _13719;
                                        int _13488 = 0;
                                        for (;;)
                                        {
                                            if (!(_13488 < 5))
                                            {
                                                break;
                                            }
                                            float _13551 = _13486;
                                            float _13553 = (_13485 + _13551) * 0.5;
                                            vec3 _13555 = _13494 + (_11947 * _13553);
                                            vec3 _13789 = vec3(_13555.xzy);
                                            do
                                            {
                                                vec3 _13795 = abs(_13789);
                                                float _13796 = _13795.x;
                                                float _13797 = _13795.y;
                                                float _13800 = max(_13796, max(_13797, _13795.z));
                                                vec3 _13802 = _13789 / vec3(_13800);
                                                vec3 _13817 = (((min(floor(((_13802 * 0.5) + vec3(0.5)) * _13630), vec3(_13630 - 1.0)) + vec3(0.5)) / vec3(_13630)) * 2.0) - vec3(1.0);
                                                if (_13796 >= _13800)
                                                {
                                                    _13791 = vec3(_13802.x, _13817.yz);
                                                    break;
                                                }
                                                if (_13797 >= _13800)
                                                {
                                                    _13791 = vec3(_13817.x, _13802.y, _13817.z);
                                                    break;
                                                }
                                                _13791 = vec3(_13817.xy, _13802.z);
                                                break;
                                            } while(false);
                                            float _13783 = length(_13555) - textureLod(tex10, _13791, 0.0).w;
                                            if (_13783 >= 0.0)
                                            {
                                                _13486 = _13553;
                                                _13487 = _13783;
                                            }
                                            else
                                            {
                                                _13485 = _13553;
                                            }
                                            _13488++;
                                            continue;
                                        }
                                        vec3 _13569 = _13494 + (_11947 * _13486);
                                        if (_13487 <= ((0.5 + ((length(_13569) * 12.0) / _13630)) + (_13486 - _13485)))
                                        {
                                            vec3 _13584 = _13494 + (_11947 * _13485);
                                            float _13846 = length(_13584) - textureLod(tex10, vec3(_13584.xzy), 0.0).w;
                                            float _13861 = length(_13569) - textureLod(tex10, vec3(_13569.xzy), 0.0).w;
                                            if (_13861 > _13846)
                                            {
                                                _13489 = max(_13485 + ((_13486 - _13485) * clamp((-_13846) / (_13861 - _13846), -1.0, 2.0)), 0.5 * _13486);
                                            }
                                            else
                                            {
                                                _13489 = _13486;
                                            }
                                            _13305 = _13494 + (_11947 * _13489);
                                            _13479 = true;
                                            _13480 = true;
                                            _13513_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13481 = _13525;
                                    _13482 = _13719;
                                    break;
                                } while(false);
                                if (_13513_ladder_break)
                                {
                                    break;
                                }
                                _13483++;
                                continue;
                            }
                            if (_13479)
                            {
                                break;
                            }
                            _13479 = true;
                            _13480 = false;
                            break;
                        } while(false);
                        if (_13480)
                        {
                            vec3 _13335 = normalize(_13305);
                            _19564 = _13335;
                            _19551 = _13335;
                            _19552 = _19565;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19565 = true;
                            vec3 _13869;
                            do
                            {
                                vec3 _13873 = _12203 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13874 = dot(_13873, _11947);
                                float _13877 = dot(_13873, _13873) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13877 >= 0.0)
                                {
                                    _13869 = _11947;
                                    break;
                                }
                                _13869 = normalize(_13873 + (_11947 * ((-_13874) + sqrt(max((_13874 * _13874) - _13877, 0.0)))));
                                break;
                            } while(false);
                            _19564 = _13869;
                        }
                        _19551 = _19564;
                        _19552 = _19565;
                        break;
                    } while(false);
                    vec3 _13897 = vec3(_19551.xzy);
                    float _13912 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13914;
                    do
                    {
                        if (_19552)
                        {
                            _13914 = textureLod(tex14, _13897, _13912);
                            break;
                        }
                        _13914 = textureLod(tex10, _13897, _13912);
                        break;
                    } while(false);
                    vec3 _11948;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13934 = vec2(max(_12511, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19524 = _11947;
                        vec3 _19525 = _11980;
                        vec2 _19528 = _13934 * _13934;
                        vec3 _13941 = _11980 - (_11947 * dot(_11980, _11947));
                        float _13942 = length(_13941);
                        vec3 _13929;
                        if (_13942 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11947.z) < 0.89999997615814208984375)
                            {
                                _13929 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13929 = vec3(1.0, 0.0, 0.0);
                            }
                            _13929 = normalize(cross(cross(_11947, _13929), _11947));
                        }
                        else
                        {
                            _13929 = _13941 / vec3(_13942);
                        }
                        vec3 _13963 = cross(_11947, _13929);
                        int _11949 = 0;
                        _11948 = _13914.xyz;
                        vec3 _13973;
                        bool _13974;
                        vec3 _13975;
                        for (;;)
                        {
                            if (!(_11949 < 32))
                            {
                                break;
                            }
                            if (_11949 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13980 = SceneWater_1.gWaterLights.data[_11949].xyz - _12203;
                                float _13981 = length(_13980);
                                if (_13981 < 0.00999999977648258209228515625)
                                {
                                    _13973 = vec3(0.0);
                                    break;
                                }
                                vec3 _13986 = _13980 / vec3(_13981);
                                float _13988 = dot(_13986, _19524);
                                float _13992 = clamp(dot(_13986, _19525) * 20.0, 0.0, 1.0);
                                if (_13988 < 0.001000000047497451305389404296875)
                                {
                                    _13974 = true;
                                }
                                else
                                {
                                    _13974 = _13992 <= 0.0;
                                }
                                if (_13974)
                                {
                                    _13973 = vec3(0.0);
                                    break;
                                }
                                float _14004 = atan(SceneWater_1.gWaterLights.data[_11949].w / max(_13981, 5.0));
                                float _14005 = _14004 * _14004;
                                vec2 _14008 = _19528 + vec2(_14005);
                                vec2 _14015 = vec2(dot(_13986, _13963), dot(_13986, _13929)) / vec2(_13988);
                                float _14016 = _14015.x;
                                float _14018 = _14008.x;
                                float _14021 = _14015.y;
                                float _14023 = _14008.y;
                                float _14025 = (1.0 + ((_14016 * _14016) / _14018)) + ((_14021 * _14021) / _14023);
                                vec3 _14036 = SceneWater_1.gWaterLightColors.data[_11949].xyz * ((_14005 * _13992) / (((((sqrt(_14018 * _14023) * _14025) * _14025) * _13988) * _13988) * _13988));
                                if (max(_14036.x, max(_14036.y, _14036.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13973 = vec3(0.0);
                                    break;
                                }
                                vec3 _14045 = SceneWater_1.gWaterLights.data[_11949].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14046 = length(_14045);
                                if (_14046 > 0.00999999977648258209228515625)
                                {
                                    _13975 = _14036 * clamp(((textureLod(tex10, vec3((_14045 / vec3(_14046)).xzy), 0.0).w - _14046) / max(SceneWater_1.gWaterLightColors.data[_11949].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13975 = _14036;
                                }
                                _13973 = _13975;
                                break;
                            } while(false);
                            _11949++;
                            _11948 += _13973;
                            continue;
                        }
                    }
                    else
                    {
                        _11948 = _13914.xyz;
                    }
                    vec4 _14093;
                    do
                    {
                        if (_19588 <= 0.0)
                        {
                            _14093 = vec4(0.0);
                            break;
                        }
                        float _14110 = ((_12511 * SceneWater_1.gWaterSsr.fade.y) * _19587) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19586, 0.0500000007450580596923828125)));
                        vec3 _14094;
                        if (false)
                        {
                            float _14126 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14135 = clamp(log2(max(max(_14110, _14110 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14095 = 0;
                            _14094 = vec3(0.0);
                            vec3 _14392;
                            float _14547;
                            float _14564;
                            float _14581;
                            for (;;)
                            {
                                if (!(_14095 < 4))
                                {
                                    break;
                                }
                                vec2 _14156 = vec2(_19585.x, clamp(_19585.y + ((((float(_14095) + _12617) * 0.5) - 1.0) * _14110), SceneWater_1.gWaterSsr.viewport.y, _14126));
                                _14391 = false;
                                do
                                {
                                    float _14405 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19586, 0.0500000007450580596923828125)));
                                    vec2 _14408 = _14156 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14393 = 0;
                                    float _14394 = _14135;
                                    float _14395 = 1.0;
                                    vec3 _14396 = vec3(0.0);
                                    vec2 _14410 = _14156 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14393 < 8))
                                        {
                                            break;
                                        }
                                        if (_14394 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14424 = _14394;
                                        vec4 _14425 = textureLod(tex11, _14408, _14424);
                                        float _14552 = (0.25 + (0.0500000007450580596923828125 * _19586)) + (exp2(_14424) * _14405);
                                        float _14554 = abs(_14425.w - _19586);
                                        if (_14554 < (2.0 * _14552))
                                        {
                                            _14547 = clamp(2.0 - (_14554 / _14552), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14547 = 0.0;
                                        }
                                        float _14432 = _14395;
                                        float _14433 = _14547 * _14432;
                                        vec3 _14437 = _14396 + (_14425.xyz * _14433);
                                        float _14439 = _14432 - _14433;
                                        if (_14439 <= 0.001000000047497451305389404296875)
                                        {
                                            _14391 = true;
                                            _14392 = _14437;
                                            break;
                                        }
                                        _14393++;
                                        _14394 -= 1.0;
                                        _14395 = _14439;
                                        _14396 = _14437;
                                        continue;
                                    }
                                    if (_14391)
                                    {
                                        break;
                                    }
                                    vec4 _14454 = textureLod(tex11, _14408, 0.0);
                                    vec4 _14397 = _14454;
                                    float _14569 = (0.25 + (0.0500000007450580596923828125 * _19586)) + _14405;
                                    float _14571 = abs(_14454.w - _19586);
                                    if (_14571 < (2.0 * _14569))
                                    {
                                        _14564 = clamp(2.0 - (_14571 / _14569), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14564 = 0.0;
                                    }
                                    if (_14564 < 1.0)
                                    {
                                        vec2 _14460 = floor(_14410);
                                        vec2 _14461 = _14410 - _14460;
                                        int _14398 = 0;
                                        vec3 _14400 = vec3(0.0);
                                        float _14399 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14398 < 4))
                                            {
                                                break;
                                            }
                                            int _14470 = _14398;
                                            vec2 _14476 = vec2(float(_14470 & 1), float(_14470 >> 1));
                                            vec2 _14479 = (_14460 + _14476) + vec2(0.5);
                                            vec4 _14487 = texelFetch(tex11, ivec2(int(_14479.x), int(_14479.y)), 0);
                                            vec2 _14491 = mix(vec2(1.0) - _14461, _14461, _14476);
                                            float _14586 = (0.25 + (0.0500000007450580596923828125 * _19586)) + _14405;
                                            float _14588 = abs(_14487.w - _19586);
                                            if (_14588 < (2.0 * _14586))
                                            {
                                                _14581 = clamp(2.0 - (_14588 / _14586), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14581 = 0.0;
                                            }
                                            float _14497 = (_14491.x * _14491.y) * _14581;
                                            _14398++;
                                            _14400 += (_14487.xyz * _14497);
                                            _14399 += _14497;
                                            continue;
                                        }
                                        if (_14399 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14517 = _14397;
                                            vec3 _14520 = mix(_14400 / vec3(_14399), _14517.xyz, vec3(_14564));
                                            vec4 _20474 = _14517;
                                            _20474.x = _14520.x;
                                            _20474.y = _14520.y;
                                            _20474.z = _14520.z;
                                            _14397 = _20474;
                                        }
                                    }
                                    _14391 = true;
                                    _14392 = _14396 + (_14397.xyz * _14395);
                                    break;
                                } while(false);
                                _14095++;
                                _14094 += _14392;
                                continue;
                            }
                            _14094 *= vec3(0.25);
                        }
                        else
                        {
                            _14184 = false;
                            vec3 _14185;
                            do
                            {
                                float _14198 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19586, 0.0500000007450580596923828125)));
                                vec2 _14201 = _19585 / SceneWater_1.gWaterSsr.target.xy;
                                int _14186 = 0;
                                float _14187 = clamp(log2(max(_14110, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14188 = 1.0;
                                vec3 _14189 = vec3(0.0);
                                vec2 _14203 = _19585 - vec2(0.5);
                                float _14340;
                                for (;;)
                                {
                                    if (!(_14186 < 8))
                                    {
                                        break;
                                    }
                                    if (_14187 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14217 = _14187;
                                    vec4 _14218 = textureLod(tex11, _14201, _14217);
                                    float _14345 = (0.25 + (0.0500000007450580596923828125 * _19586)) + (exp2(_14217) * _14198);
                                    float _14347 = abs(_14218.w - _19586);
                                    if (_14347 < (2.0 * _14345))
                                    {
                                        _14340 = clamp(2.0 - (_14347 / _14345), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14340 = 0.0;
                                    }
                                    float _14225 = _14188;
                                    float _14226 = _14340 * _14225;
                                    vec3 _14230 = _14189 + (_14218.xyz * _14226);
                                    float _14232 = _14225 - _14226;
                                    if (_14232 <= 0.001000000047497451305389404296875)
                                    {
                                        _14184 = true;
                                        _14185 = _14230;
                                        break;
                                    }
                                    _14186++;
                                    _14187 -= 1.0;
                                    _14188 = _14232;
                                    _14189 = _14230;
                                    continue;
                                }
                                if (_14184)
                                {
                                    break;
                                }
                                vec4 _14247 = textureLod(tex11, _14201, 0.0);
                                vec4 _14190 = _14247;
                                float _14362 = (0.25 + (0.0500000007450580596923828125 * _19586)) + _14198;
                                float _14364 = abs(_14247.w - _19586);
                                float _14357;
                                if (_14364 < (2.0 * _14362))
                                {
                                    _14357 = clamp(2.0 - (_14364 / _14362), 0.0, 1.0);
                                }
                                else
                                {
                                    _14357 = 0.0;
                                }
                                if (_14357 < 1.0)
                                {
                                    vec2 _14253 = floor(_14203);
                                    vec2 _14254 = _14203 - _14253;
                                    int _14191 = 0;
                                    vec3 _14193 = vec3(0.0);
                                    float _14192 = 0.0;
                                    float _14374;
                                    for (;;)
                                    {
                                        if (!(_14191 < 4))
                                        {
                                            break;
                                        }
                                        int _14263 = _14191;
                                        vec2 _14269 = vec2(float(_14263 & 1), float(_14263 >> 1));
                                        vec2 _14272 = (_14253 + _14269) + vec2(0.5);
                                        vec4 _14280 = texelFetch(tex11, ivec2(int(_14272.x), int(_14272.y)), 0);
                                        vec2 _14284 = mix(vec2(1.0) - _14254, _14254, _14269);
                                        float _14379 = (0.25 + (0.0500000007450580596923828125 * _19586)) + _14198;
                                        float _14381 = abs(_14280.w - _19586);
                                        if (_14381 < (2.0 * _14379))
                                        {
                                            _14374 = clamp(2.0 - (_14381 / _14379), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14374 = 0.0;
                                        }
                                        float _14290 = (_14284.x * _14284.y) * _14374;
                                        _14191++;
                                        _14193 += (_14280.xyz * _14290);
                                        _14192 += _14290;
                                        continue;
                                    }
                                    if (_14192 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14310 = _14190;
                                        vec3 _14313 = mix(_14193 / vec3(_14192), _14310.xyz, vec3(_14357));
                                        vec4 _20468 = _14310;
                                        _20468.x = _14313.x;
                                        _20468.y = _14313.y;
                                        _20468.z = _14313.z;
                                        _14190 = _20468;
                                    }
                                }
                                _14184 = true;
                                _14185 = _14189 + (_14190.xyz * _14188);
                                break;
                            } while(false);
                            _14094 = _14185;
                        }
                        _14093 = vec4(_14094, _19588);
                        break;
                    } while(false);
                    vec3 _14617;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14617 = _14093.xyz * _14093.w;
                            break;
                        }
                        _14617 = mix(_11948, _14093.xyz, vec3(_14093.w));
                        break;
                    } while(false);
                    float _12111 = 1.0 - clamp(dot(_12001, _11972), 0.0, 1.0);
                    float _12112 = _12111 * _12111;
                    float _11950;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11950 = 1.0;
                    }
                    else
                    {
                        _11950 = _5489.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12112) * _12112) * _12111), SceneWater_1.gWaterParams.y);
                    }
                    _5490 = max(_14617 - vec3(1.0), vec3(0.0)) * _11950;
                    vec3 _14673 = clamp(_14617, vec3(0.0), vec3(1.0));
                    vec3 _14641 = _14673 * 12.9200000762939453125;
                    vec3 _14645 = (pow(_14673, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14635;
                    if (_14673.x <= 0.003130800090730190277099609375)
                    {
                        _14635 = _14641.x;
                    }
                    else
                    {
                        _14635 = _14645.x;
                    }
                    float _14636;
                    if (_14673.y <= 0.003130800090730190277099609375)
                    {
                        _14636 = _14641.y;
                    }
                    else
                    {
                        _14636 = _14645.y;
                    }
                    float _14637;
                    if (_14673.z <= 0.003130800090730190277099609375)
                    {
                        _14637 = _14641.z;
                    }
                    else
                    {
                        _14637 = _14645.z;
                    }
                    _5489 = vec4(vec3(_14635, _14636, _14637), _11950);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5481 = _203;
    }
    else
    {
        _5481 = vDiffuse;
    }
    vec4 _14674;
    if (STAGES > 0)
    {
        int _14714 = S0_COLOR_ARG1 & 15;
        vec4 _14711;
        if (_14714 == 0)
        {
            _14711 = _5481;
        }
        else
        {
            if (_14714 == 2)
            {
                _14711 = _5990;
            }
            else
            {
                if (_14714 == 3)
                {
                    _14711 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14711 = _5481;
                }
            }
        }
        int _14731 = S0_COLOR_ARG2 & 15;
        vec4 _14728;
        if (_14731 == 0)
        {
            _14728 = _5481;
        }
        else
        {
            if (_14731 == 2)
            {
                _14728 = _5990;
            }
            else
            {
                if (_14731 == 3)
                {
                    _14728 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14728 = _5481;
                }
            }
        }
        vec4 _14745;
        if (S0_COLOR_OP == 2)
        {
            _14745 = _14711;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14745 = _14728;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14745 = _14711 * _14728;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14745 = (_14711 * _14728) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14745 = _14711 + _14728;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14745 = mix(_14728, _14711, vec4(_5990.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14745 = mix(_14728, _14711, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14745 = mix(_14728, _14711, vec4(_5481.w));
                                    }
                                    else
                                    {
                                        _14745 = _5481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14797 = S0_ALPHA_ARG1 & 15;
        vec4 _14794;
        if (_14797 == 0)
        {
            _14794 = _5481;
        }
        else
        {
            if (_14797 == 2)
            {
                _14794 = _5990;
            }
            else
            {
                if (_14797 == 3)
                {
                    _14794 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14794 = _5481;
                }
            }
        }
        int _14814 = S0_ALPHA_ARG2 & 15;
        vec4 _14811;
        if (_14814 == 0)
        {
            _14811 = _5481;
        }
        else
        {
            if (_14814 == 2)
            {
                _14811 = _5990;
            }
            else
            {
                if (_14814 == 3)
                {
                    _14811 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14811 = _5481;
                }
            }
        }
        vec4 _14828;
        if (S0_ALPHA_OP == 2)
        {
            _14828 = _14794;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14828 = _14811;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14828 = _14794 * _14811;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14828 = (_14794 * _14811) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14828 = _14794 + _14811;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14828 = mix(_14811, _14794, vec4(_5990.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14828 = mix(_14811, _14794, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14828 = mix(_14811, _14794, vec4(_5481.w));
                                    }
                                    else
                                    {
                                        _14828 = _5481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14674 = vec4(_14745.xyz, _14828.w);
    }
    else
    {
        _14674 = _5481;
    }
    if (STAGES > 1)
    {
        int _14891 = S1_COLOR_ARG1 & 15;
        vec4 _14888;
        if (_14891 == 0)
        {
            _14888 = _5481;
        }
        else
        {
            if (_14891 == 2)
            {
                _14888 = _5487;
            }
            else
            {
                if (_14891 == 3)
                {
                    _14888 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14888 = _14674;
                }
            }
        }
        int _14908 = S1_COLOR_ARG2 & 15;
        vec4 _14905;
        if (_14908 == 0)
        {
            _14905 = _5481;
        }
        else
        {
            if (_14908 == 2)
            {
                _14905 = _5487;
            }
            else
            {
                if (_14908 == 3)
                {
                    _14905 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14905 = _14674;
                }
            }
        }
        vec4 _14922;
        if (S1_COLOR_OP == 2)
        {
            _14922 = _14888;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14922 = _14905;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14922 = _14888 * _14905;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14922 = (_14888 * _14905) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14922 = _14888 + _14905;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14922 = mix(_14905, _14888, vec4(_5487.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14922 = mix(_14905, _14888, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14922 = mix(_14905, _14888, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _14922 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14974 = S1_ALPHA_ARG1 & 15;
        vec4 _14971;
        if (_14974 == 0)
        {
            _14971 = _5481;
        }
        else
        {
            if (_14974 == 2)
            {
                _14971 = _5487;
            }
            else
            {
                if (_14974 == 3)
                {
                    _14971 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14971 = _14674;
                }
            }
        }
        int _14991 = S1_ALPHA_ARG2 & 15;
        vec4 _14988;
        if (_14991 == 0)
        {
            _14988 = _5481;
        }
        else
        {
            if (_14991 == 2)
            {
                _14988 = _5487;
            }
            else
            {
                if (_14991 == 3)
                {
                    _14988 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14988 = _14674;
                }
            }
        }
        vec4 _15005;
        if (S1_ALPHA_OP == 2)
        {
            _15005 = _14971;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15005 = _14988;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15005 = _14971 * _14988;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15005 = (_14971 * _14988) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15005 = _14971 + _14988;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15005 = mix(_14988, _14971, vec4(_5487.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15005 = mix(_14988, _14971, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15005 = mix(_14988, _14971, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _15005 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14674 = vec4(_14922.xyz, _15005.w);
    }
    if (STAGES > 2)
    {
        int _15068 = S2_COLOR_ARG1 & 15;
        vec4 _15065;
        if (_15068 == 0)
        {
            _15065 = _5481;
        }
        else
        {
            if (_15068 == 2)
            {
                _15065 = _5488;
            }
            else
            {
                if (_15068 == 3)
                {
                    _15065 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15065 = _14674;
                }
            }
        }
        int _15085 = S2_COLOR_ARG2 & 15;
        vec4 _15082;
        if (_15085 == 0)
        {
            _15082 = _5481;
        }
        else
        {
            if (_15085 == 2)
            {
                _15082 = _5488;
            }
            else
            {
                if (_15085 == 3)
                {
                    _15082 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15082 = _14674;
                }
            }
        }
        vec4 _15099;
        if (S2_COLOR_OP == 2)
        {
            _15099 = _15065;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15099 = _15082;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15099 = _15065 * _15082;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15099 = (_15065 * _15082) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15099 = _15065 + _15082;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15099 = mix(_15082, _15065, vec4(_5488.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15099 = mix(_15082, _15065, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15099 = mix(_15082, _15065, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _15099 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15151 = S2_ALPHA_ARG1 & 15;
        vec4 _15148;
        if (_15151 == 0)
        {
            _15148 = _5481;
        }
        else
        {
            if (_15151 == 2)
            {
                _15148 = _5488;
            }
            else
            {
                if (_15151 == 3)
                {
                    _15148 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15148 = _14674;
                }
            }
        }
        int _15168 = S2_ALPHA_ARG2 & 15;
        vec4 _15165;
        if (_15168 == 0)
        {
            _15165 = _5481;
        }
        else
        {
            if (_15168 == 2)
            {
                _15165 = _5488;
            }
            else
            {
                if (_15168 == 3)
                {
                    _15165 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15165 = _14674;
                }
            }
        }
        vec4 _15182;
        if (S2_ALPHA_OP == 2)
        {
            _15182 = _15148;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15182 = _15165;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15182 = _15148 * _15165;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15182 = (_15148 * _15165) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15182 = _15148 + _15165;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15182 = mix(_15165, _15148, vec4(_5488.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15182 = mix(_15165, _15148, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15182 = mix(_15165, _15148, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _15182 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14674 = vec4(_15099.xyz, _15182.w);
    }
    if (STAGES > 3)
    {
        int _15245 = S3_COLOR_ARG1 & 15;
        vec4 _15242;
        if (_15245 == 0)
        {
            _15242 = _5481;
        }
        else
        {
            if (_15245 == 2)
            {
                _15242 = _5489;
            }
            else
            {
                if (_15245 == 3)
                {
                    _15242 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15242 = _14674;
                }
            }
        }
        int _15262 = S3_COLOR_ARG2 & 15;
        vec4 _15259;
        if (_15262 == 0)
        {
            _15259 = _5481;
        }
        else
        {
            if (_15262 == 2)
            {
                _15259 = _5489;
            }
            else
            {
                if (_15262 == 3)
                {
                    _15259 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15259 = _14674;
                }
            }
        }
        vec4 _15276;
        if (S3_COLOR_OP == 2)
        {
            _15276 = _15242;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15276 = _15259;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15276 = _15242 * _15259;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15276 = (_15242 * _15259) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15276 = _15242 + _15259;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15276 = mix(_15259, _15242, vec4(_5489.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15276 = mix(_15259, _15242, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15276 = mix(_15259, _15242, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _15276 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15328 = S3_ALPHA_ARG1 & 15;
        vec4 _15325;
        if (_15328 == 0)
        {
            _15325 = _5481;
        }
        else
        {
            if (_15328 == 2)
            {
                _15325 = _5489;
            }
            else
            {
                if (_15328 == 3)
                {
                    _15325 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15325 = _14674;
                }
            }
        }
        int _15345 = S3_ALPHA_ARG2 & 15;
        vec4 _15342;
        if (_15345 == 0)
        {
            _15342 = _5481;
        }
        else
        {
            if (_15345 == 2)
            {
                _15342 = _5489;
            }
            else
            {
                if (_15345 == 3)
                {
                    _15342 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15342 = _14674;
                }
            }
        }
        vec4 _15359;
        if (S3_ALPHA_OP == 2)
        {
            _15359 = _15325;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15359 = _15342;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15359 = _15325 * _15342;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15359 = (_15325 * _15342) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15359 = _15325 + _15342;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15359 = mix(_15342, _15325, vec4(_5489.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15359 = mix(_15342, _15325, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15359 = mix(_15342, _15325, vec4(_14674.w));
                                    }
                                    else
                                    {
                                        _15359 = _14674;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14674 = vec4(_15276.xyz, _15359.w);
    }
    vec4 _20261 = _14674;
    vec4 _20262 = _14674;
    vec4 _20263 = _14674;
    vec3 _20264 = _5490;
    if (lit)
    {
        vec4 _5679 = vec4(0.0, 0.0, 0.0, _5433);
        vec4 _15408;
        if (STAGES > 0)
        {
            int _15448 = S0_COLOR_ARG1 & 15;
            vec4 _15445;
            if (_15448 == 0)
            {
                _15445 = _5679;
            }
            else
            {
                if (_15448 == 2)
                {
                    _15445 = _5990;
                }
                else
                {
                    if (_15448 == 3)
                    {
                        _15445 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15445 = _5679;
                    }
                }
            }
            int _15465 = S0_COLOR_ARG2 & 15;
            vec4 _15462;
            if (_15465 == 0)
            {
                _15462 = _5679;
            }
            else
            {
                if (_15465 == 2)
                {
                    _15462 = _5990;
                }
                else
                {
                    if (_15465 == 3)
                    {
                        _15462 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15462 = _5679;
                    }
                }
            }
            vec4 _15479;
            if (S0_COLOR_OP == 2)
            {
                _15479 = _15445;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15479 = _15462;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15479 = _15445 * _15462;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15479 = (_15445 * _15462) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15479 = _15445 + _15462;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15479 = mix(_15462, _15445, vec4(_5990.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15479 = mix(_15462, _15445, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15479 = mix(_15462, _15445, vec4(_5433));
                                        }
                                        else
                                        {
                                            _15479 = _5679;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15531 = S0_ALPHA_ARG1 & 15;
            vec4 _15528;
            if (_15531 == 0)
            {
                _15528 = _5679;
            }
            else
            {
                if (_15531 == 2)
                {
                    _15528 = _5990;
                }
                else
                {
                    if (_15531 == 3)
                    {
                        _15528 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15528 = _5679;
                    }
                }
            }
            int _15548 = S0_ALPHA_ARG2 & 15;
            vec4 _15545;
            if (_15548 == 0)
            {
                _15545 = _5679;
            }
            else
            {
                if (_15548 == 2)
                {
                    _15545 = _5990;
                }
                else
                {
                    if (_15548 == 3)
                    {
                        _15545 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15545 = _5679;
                    }
                }
            }
            vec4 _15562;
            if (S0_ALPHA_OP == 2)
            {
                _15562 = _15528;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15562 = _15545;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15562 = _15528 * _15545;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15562 = (_15528 * _15545) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15562 = _15528 + _15545;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15562 = mix(_15545, _15528, vec4(_5990.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15562 = mix(_15545, _15528, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15562 = mix(_15545, _15528, vec4(_5433));
                                        }
                                        else
                                        {
                                            _15562 = _5679;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15408 = vec4(_15479.xyz, _15562.w);
        }
        else
        {
            _15408 = _5679;
        }
        if (STAGES > 1)
        {
            int _15625 = S1_COLOR_ARG1 & 15;
            vec4 _15622;
            if (_15625 == 0)
            {
                _15622 = _5679;
            }
            else
            {
                if (_15625 == 2)
                {
                    _15622 = _5487;
                }
                else
                {
                    if (_15625 == 3)
                    {
                        _15622 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15622 = _15408;
                    }
                }
            }
            int _15642 = S1_COLOR_ARG2 & 15;
            vec4 _15639;
            if (_15642 == 0)
            {
                _15639 = _5679;
            }
            else
            {
                if (_15642 == 2)
                {
                    _15639 = _5487;
                }
                else
                {
                    if (_15642 == 3)
                    {
                        _15639 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15639 = _15408;
                    }
                }
            }
            vec4 _15656;
            if (S1_COLOR_OP == 2)
            {
                _15656 = _15622;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15656 = _15639;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15656 = _15622 * _15639;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15656 = (_15622 * _15639) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15656 = _15622 + _15639;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15656 = mix(_15639, _15622, vec4(_5487.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15656 = mix(_15639, _15622, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15656 = mix(_15639, _15622, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _15656 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15708 = S1_ALPHA_ARG1 & 15;
            vec4 _15705;
            if (_15708 == 0)
            {
                _15705 = _5679;
            }
            else
            {
                if (_15708 == 2)
                {
                    _15705 = _5487;
                }
                else
                {
                    if (_15708 == 3)
                    {
                        _15705 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15705 = _15408;
                    }
                }
            }
            int _15725 = S1_ALPHA_ARG2 & 15;
            vec4 _15722;
            if (_15725 == 0)
            {
                _15722 = _5679;
            }
            else
            {
                if (_15725 == 2)
                {
                    _15722 = _5487;
                }
                else
                {
                    if (_15725 == 3)
                    {
                        _15722 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15722 = _15408;
                    }
                }
            }
            vec4 _15739;
            if (S1_ALPHA_OP == 2)
            {
                _15739 = _15705;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15739 = _15722;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15739 = _15705 * _15722;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15739 = (_15705 * _15722) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15739 = _15705 + _15722;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15739 = mix(_15722, _15705, vec4(_5487.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15739 = mix(_15722, _15705, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15739 = mix(_15722, _15705, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _15739 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15408 = vec4(_15656.xyz, _15739.w);
        }
        if (STAGES > 2)
        {
            int _15802 = S2_COLOR_ARG1 & 15;
            vec4 _15799;
            if (_15802 == 0)
            {
                _15799 = _5679;
            }
            else
            {
                if (_15802 == 2)
                {
                    _15799 = _5488;
                }
                else
                {
                    if (_15802 == 3)
                    {
                        _15799 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15799 = _15408;
                    }
                }
            }
            int _15819 = S2_COLOR_ARG2 & 15;
            vec4 _15816;
            if (_15819 == 0)
            {
                _15816 = _5679;
            }
            else
            {
                if (_15819 == 2)
                {
                    _15816 = _5488;
                }
                else
                {
                    if (_15819 == 3)
                    {
                        _15816 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15816 = _15408;
                    }
                }
            }
            vec4 _15833;
            if (S2_COLOR_OP == 2)
            {
                _15833 = _15799;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15833 = _15816;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15833 = _15799 * _15816;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15833 = (_15799 * _15816) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15833 = _15799 + _15816;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15833 = mix(_15816, _15799, vec4(_5488.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15833 = mix(_15816, _15799, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15833 = mix(_15816, _15799, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _15833 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15885 = S2_ALPHA_ARG1 & 15;
            vec4 _15882;
            if (_15885 == 0)
            {
                _15882 = _5679;
            }
            else
            {
                if (_15885 == 2)
                {
                    _15882 = _5488;
                }
                else
                {
                    if (_15885 == 3)
                    {
                        _15882 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15882 = _15408;
                    }
                }
            }
            int _15902 = S2_ALPHA_ARG2 & 15;
            vec4 _15899;
            if (_15902 == 0)
            {
                _15899 = _5679;
            }
            else
            {
                if (_15902 == 2)
                {
                    _15899 = _5488;
                }
                else
                {
                    if (_15902 == 3)
                    {
                        _15899 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15899 = _15408;
                    }
                }
            }
            vec4 _15916;
            if (S2_ALPHA_OP == 2)
            {
                _15916 = _15882;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15916 = _15899;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15916 = _15882 * _15899;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15916 = (_15882 * _15899) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15916 = _15882 + _15899;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15916 = mix(_15899, _15882, vec4(_5488.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15916 = mix(_15899, _15882, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15916 = mix(_15899, _15882, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _15916 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15408 = vec4(_15833.xyz, _15916.w);
        }
        if (STAGES > 3)
        {
            int _15979 = S3_COLOR_ARG1 & 15;
            vec4 _15976;
            if (_15979 == 0)
            {
                _15976 = _5679;
            }
            else
            {
                if (_15979 == 2)
                {
                    _15976 = _5489;
                }
                else
                {
                    if (_15979 == 3)
                    {
                        _15976 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15976 = _15408;
                    }
                }
            }
            int _15996 = S3_COLOR_ARG2 & 15;
            vec4 _15993;
            if (_15996 == 0)
            {
                _15993 = _5679;
            }
            else
            {
                if (_15996 == 2)
                {
                    _15993 = _5489;
                }
                else
                {
                    if (_15996 == 3)
                    {
                        _15993 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15993 = _15408;
                    }
                }
            }
            vec4 _16010;
            if (S3_COLOR_OP == 2)
            {
                _16010 = _15976;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16010 = _15993;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16010 = _15976 * _15993;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16010 = (_15976 * _15993) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16010 = _15976 + _15993;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16010 = mix(_15993, _15976, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16010 = mix(_15993, _15976, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16010 = mix(_15993, _15976, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _16010 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16062 = S3_ALPHA_ARG1 & 15;
            vec4 _16059;
            if (_16062 == 0)
            {
                _16059 = _5679;
            }
            else
            {
                if (_16062 == 2)
                {
                    _16059 = _5489;
                }
                else
                {
                    if (_16062 == 3)
                    {
                        _16059 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16059 = _15408;
                    }
                }
            }
            int _16079 = S3_ALPHA_ARG2 & 15;
            vec4 _16076;
            if (_16079 == 0)
            {
                _16076 = _5679;
            }
            else
            {
                if (_16079 == 2)
                {
                    _16076 = _5489;
                }
                else
                {
                    if (_16079 == 3)
                    {
                        _16076 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16076 = _15408;
                    }
                }
            }
            vec4 _16093;
            if (S3_ALPHA_OP == 2)
            {
                _16093 = _16059;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16093 = _16076;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16093 = _16059 * _16076;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16093 = (_16059 * _16076) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16093 = _16059 + _16076;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16093 = mix(_16076, _16059, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16093 = mix(_16076, _16059, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16093 = mix(_16076, _16059, vec4(_15408.w));
                                        }
                                        else
                                        {
                                            _16093 = _15408;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15408 = vec4(_16010.xyz, _16093.w);
        }
        _20262 = _15408;
        vec4 _16143;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16143 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5433);
                break;
            }
            _16143 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5433);
            break;
        } while(false);
        vec4 _16187;
        if (STAGES > 0)
        {
            int _16227 = S0_COLOR_ARG1 & 15;
            vec4 _16224;
            if (_16227 == 0)
            {
                _16224 = _16143;
            }
            else
            {
                if (_16227 == 2)
                {
                    _16224 = _5990;
                }
                else
                {
                    if (_16227 == 3)
                    {
                        _16224 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16224 = _16143;
                    }
                }
            }
            int _16244 = S0_COLOR_ARG2 & 15;
            vec4 _16241;
            if (_16244 == 0)
            {
                _16241 = _16143;
            }
            else
            {
                if (_16244 == 2)
                {
                    _16241 = _5990;
                }
                else
                {
                    if (_16244 == 3)
                    {
                        _16241 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16241 = _16143;
                    }
                }
            }
            vec4 _16258;
            if (S0_COLOR_OP == 2)
            {
                _16258 = _16224;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16258 = _16241;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16258 = _16224 * _16241;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16258 = (_16224 * _16241) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16258 = _16224 + _16241;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16258 = mix(_16241, _16224, vec4(_5990.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16258 = mix(_16241, _16224, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16258 = mix(_16241, _16224, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16258 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16310 = S0_ALPHA_ARG1 & 15;
            vec4 _16307;
            if (_16310 == 0)
            {
                _16307 = _16143;
            }
            else
            {
                if (_16310 == 2)
                {
                    _16307 = _5990;
                }
                else
                {
                    if (_16310 == 3)
                    {
                        _16307 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16307 = _16143;
                    }
                }
            }
            int _16327 = S0_ALPHA_ARG2 & 15;
            vec4 _16324;
            if (_16327 == 0)
            {
                _16324 = _16143;
            }
            else
            {
                if (_16327 == 2)
                {
                    _16324 = _5990;
                }
                else
                {
                    if (_16327 == 3)
                    {
                        _16324 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16324 = _16143;
                    }
                }
            }
            vec4 _16341;
            if (S0_ALPHA_OP == 2)
            {
                _16341 = _16307;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16341 = _16324;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16341 = _16307 * _16324;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16341 = (_16307 * _16324) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16341 = _16307 + _16324;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16341 = mix(_16324, _16307, vec4(_5990.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16341 = mix(_16324, _16307, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16341 = mix(_16324, _16307, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16341 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16187 = vec4(_16258.xyz, _16341.w);
        }
        else
        {
            _16187 = _16143;
        }
        if (STAGES > 1)
        {
            int _16404 = S1_COLOR_ARG1 & 15;
            vec4 _16401;
            if (_16404 == 0)
            {
                _16401 = _16143;
            }
            else
            {
                if (_16404 == 2)
                {
                    _16401 = _5487;
                }
                else
                {
                    if (_16404 == 3)
                    {
                        _16401 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16401 = _16187;
                    }
                }
            }
            int _16421 = S1_COLOR_ARG2 & 15;
            vec4 _16418;
            if (_16421 == 0)
            {
                _16418 = _16143;
            }
            else
            {
                if (_16421 == 2)
                {
                    _16418 = _5487;
                }
                else
                {
                    if (_16421 == 3)
                    {
                        _16418 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16418 = _16187;
                    }
                }
            }
            vec4 _16435;
            if (S1_COLOR_OP == 2)
            {
                _16435 = _16401;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16435 = _16418;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16435 = _16401 * _16418;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16435 = (_16401 * _16418) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16435 = _16401 + _16418;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16435 = mix(_16418, _16401, vec4(_5487.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16435 = mix(_16418, _16401, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16435 = mix(_16418, _16401, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16435 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16487 = S1_ALPHA_ARG1 & 15;
            vec4 _16484;
            if (_16487 == 0)
            {
                _16484 = _16143;
            }
            else
            {
                if (_16487 == 2)
                {
                    _16484 = _5487;
                }
                else
                {
                    if (_16487 == 3)
                    {
                        _16484 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16484 = _16187;
                    }
                }
            }
            int _16504 = S1_ALPHA_ARG2 & 15;
            vec4 _16501;
            if (_16504 == 0)
            {
                _16501 = _16143;
            }
            else
            {
                if (_16504 == 2)
                {
                    _16501 = _5487;
                }
                else
                {
                    if (_16504 == 3)
                    {
                        _16501 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16501 = _16187;
                    }
                }
            }
            vec4 _16518;
            if (S1_ALPHA_OP == 2)
            {
                _16518 = _16484;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16518 = _16501;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16518 = _16484 * _16501;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16518 = (_16484 * _16501) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16518 = _16484 + _16501;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16518 = mix(_16501, _16484, vec4(_5487.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16518 = mix(_16501, _16484, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16518 = mix(_16501, _16484, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16518 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16187 = vec4(_16435.xyz, _16518.w);
        }
        if (STAGES > 2)
        {
            int _16581 = S2_COLOR_ARG1 & 15;
            vec4 _16578;
            if (_16581 == 0)
            {
                _16578 = _16143;
            }
            else
            {
                if (_16581 == 2)
                {
                    _16578 = _5488;
                }
                else
                {
                    if (_16581 == 3)
                    {
                        _16578 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16578 = _16187;
                    }
                }
            }
            int _16598 = S2_COLOR_ARG2 & 15;
            vec4 _16595;
            if (_16598 == 0)
            {
                _16595 = _16143;
            }
            else
            {
                if (_16598 == 2)
                {
                    _16595 = _5488;
                }
                else
                {
                    if (_16598 == 3)
                    {
                        _16595 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16595 = _16187;
                    }
                }
            }
            vec4 _16612;
            if (S2_COLOR_OP == 2)
            {
                _16612 = _16578;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16612 = _16595;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16612 = _16578 * _16595;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16612 = (_16578 * _16595) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16612 = _16578 + _16595;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16612 = mix(_16595, _16578, vec4(_5488.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16612 = mix(_16595, _16578, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16612 = mix(_16595, _16578, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16612 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16664 = S2_ALPHA_ARG1 & 15;
            vec4 _16661;
            if (_16664 == 0)
            {
                _16661 = _16143;
            }
            else
            {
                if (_16664 == 2)
                {
                    _16661 = _5488;
                }
                else
                {
                    if (_16664 == 3)
                    {
                        _16661 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16661 = _16187;
                    }
                }
            }
            int _16681 = S2_ALPHA_ARG2 & 15;
            vec4 _16678;
            if (_16681 == 0)
            {
                _16678 = _16143;
            }
            else
            {
                if (_16681 == 2)
                {
                    _16678 = _5488;
                }
                else
                {
                    if (_16681 == 3)
                    {
                        _16678 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16678 = _16187;
                    }
                }
            }
            vec4 _16695;
            if (S2_ALPHA_OP == 2)
            {
                _16695 = _16661;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16695 = _16678;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16695 = _16661 * _16678;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16695 = (_16661 * _16678) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16695 = _16661 + _16678;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16695 = mix(_16678, _16661, vec4(_5488.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16695 = mix(_16678, _16661, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16695 = mix(_16678, _16661, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16695 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16187 = vec4(_16612.xyz, _16695.w);
        }
        if (STAGES > 3)
        {
            int _16758 = S3_COLOR_ARG1 & 15;
            vec4 _16755;
            if (_16758 == 0)
            {
                _16755 = _16143;
            }
            else
            {
                if (_16758 == 2)
                {
                    _16755 = _5489;
                }
                else
                {
                    if (_16758 == 3)
                    {
                        _16755 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16755 = _16187;
                    }
                }
            }
            int _16775 = S3_COLOR_ARG2 & 15;
            vec4 _16772;
            if (_16775 == 0)
            {
                _16772 = _16143;
            }
            else
            {
                if (_16775 == 2)
                {
                    _16772 = _5489;
                }
                else
                {
                    if (_16775 == 3)
                    {
                        _16772 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16772 = _16187;
                    }
                }
            }
            vec4 _16789;
            if (S3_COLOR_OP == 2)
            {
                _16789 = _16755;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16789 = _16772;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16789 = _16755 * _16772;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16789 = (_16755 * _16772) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16789 = _16755 + _16772;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16789 = mix(_16772, _16755, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16789 = mix(_16772, _16755, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16789 = mix(_16772, _16755, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16789 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16841 = S3_ALPHA_ARG1 & 15;
            vec4 _16838;
            if (_16841 == 0)
            {
                _16838 = _16143;
            }
            else
            {
                if (_16841 == 2)
                {
                    _16838 = _5489;
                }
                else
                {
                    if (_16841 == 3)
                    {
                        _16838 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16838 = _16187;
                    }
                }
            }
            int _16858 = S3_ALPHA_ARG2 & 15;
            vec4 _16855;
            if (_16858 == 0)
            {
                _16855 = _16143;
            }
            else
            {
                if (_16858 == 2)
                {
                    _16855 = _5489;
                }
                else
                {
                    if (_16858 == 3)
                    {
                        _16855 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16855 = _16187;
                    }
                }
            }
            vec4 _16872;
            if (S3_ALPHA_OP == 2)
            {
                _16872 = _16838;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16872 = _16855;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16872 = _16838 * _16855;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16872 = (_16838 * _16855) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16872 = _16838 + _16855;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16872 = mix(_16855, _16838, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16872 = mix(_16855, _16838, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16872 = mix(_16855, _16838, vec4(_16187.w));
                                        }
                                        else
                                        {
                                            _16872 = _16187;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16187 = vec4(_16789.xyz, _16872.w);
        }
        _20263 = _16187;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20261.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20270 = _20261;
    vec4 _20271 = _20262;
    vec4 _20272 = _20263;
    vec3 _20273 = _20264;
    vec4 _16922;
    do
    {
        float _17082;
        if (vView.w != 0.0)
        {
            _17082 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17082 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17107 = clamp(_20270.xyz, vec3(0.0), vec3(1.0));
            vec3 _16945 = _17107 * clamp(_20270.w, 0.0, 1.0);
            vec3 _17113 = abs(_16945);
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
            vec3 _17155 = abs(_17107);
            vec3 _17157 = _17155 * vec3(0.077399380505084991455078125);
            vec3 _17162 = pow((_17155 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17150;
            if (_17155.x <= 0.040449999272823333740234375)
            {
                _17150 = _17157.x;
            }
            else
            {
                _17150 = _17162.x;
            }
            float _17151;
            if (_17155.y <= 0.040449999272823333740234375)
            {
                _17151 = _17157.y;
            }
            else
            {
                _17151 = _17162.y;
            }
            float _17152;
            if (_17155.z <= 0.040449999272823333740234375)
            {
                _17152 = _17157.z;
            }
            else
            {
                _17152 = _17162.z;
            }
            _16922 = vec4(min((vec3(ivec3(sign(_16945))) * vec3(_17108, _17109, _17110)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17107))) * vec3(_17150, _17151, _17152)) * _17082, 1.0);
            break;
        }
        vec3 _17194 = clamp(_20270.xyz, vec3(0.0), vec3(1.0));
        vec3 _17200 = abs(_17194);
        vec3 _17202 = _17200 * vec3(0.077399380505084991455078125);
        vec3 _17207 = pow((_17200 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17195;
        if (_17200.x <= 0.040449999272823333740234375)
        {
            _17195 = _17202.x;
        }
        else
        {
            _17195 = _17207.x;
        }
        float _17196;
        if (_17200.y <= 0.040449999272823333740234375)
        {
            _17196 = _17202.y;
        }
        else
        {
            _17196 = _17207.y;
        }
        float _17197;
        if (_17200.z <= 0.040449999272823333740234375)
        {
            _17197 = _17202.z;
        }
        else
        {
            _17197 = _17207.z;
        }
        vec3 _17236 = vec3(ivec3(sign(_17194))) * vec3(_17195, _17196, _17197);
        vec3 _16923;
        vec3 _16924;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17239 = clamp(_20271.xyz, vec3(0.0), vec3(1.0));
            vec3 _17245 = abs(_17239);
            vec3 _17247 = _17245 * vec3(0.077399380505084991455078125);
            vec3 _17252 = pow((_17245 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17240;
            if (_17245.x <= 0.040449999272823333740234375)
            {
                _17240 = _17247.x;
            }
            else
            {
                _17240 = _17252.x;
            }
            float _17241;
            if (_17245.y <= 0.040449999272823333740234375)
            {
                _17241 = _17247.y;
            }
            else
            {
                _17241 = _17252.y;
            }
            float _17242;
            if (_17245.z <= 0.040449999272823333740234375)
            {
                _17242 = _17247.z;
            }
            else
            {
                _17242 = _17252.z;
            }
            vec3 _17281 = vec3(ivec3(sign(_17239))) * vec3(_17240, _17241, _17242);
            vec3 _16974 = normalize(-vView.xyz);
            float _16978 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16925 = vec3(0.0);
            vec3 _16926 = vec3(0.0);
            float _16927 = 1.0;
            int _16928 = 0;
            vec3 _17284 = clamp(_20272.xyz, vec3(0.0), vec3(1.0));
            vec3 _17290 = abs(_17284);
            vec3 _17292 = _17290 * vec3(0.077399380505084991455078125);
            vec3 _17297 = pow((_17290 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17285;
            if (_17290.x <= 0.040449999272823333740234375)
            {
                _17285 = _17292.x;
            }
            else
            {
                _17285 = _17297.x;
            }
            float _17286;
            if (_17290.y <= 0.040449999272823333740234375)
            {
                _17286 = _17292.y;
            }
            else
            {
                _17286 = _17297.y;
            }
            float _17287;
            if (_17290.z <= 0.040449999272823333740234375)
            {
                _17287 = _17292.z;
            }
            else
            {
                _17287 = _17297.z;
            }
            vec3 _17326 = vec3(ivec3(sign(_17284))) * vec3(_17285, _17286, _17287);
            float _16929;
            float _17341;
            bool _17345;
            float _17346;
            float _17496;
            bool _17497;
            float _17526;
            bool _17539;
            bool _17541;
            float _17542;
            float _17634;
            bool _17653;
            int _17654;
            float _17655;
            float _17740;
            bool _17741;
            float _17785;
            bool _17786;
            float _17815;
            bool _17856;
            int _17857;
            float _17858;
            float _17943;
            bool _17944;
            float _17988;
            bool _17989;
            float _18018;
            float _18060;
            float _18077;
            bool _18078;
            float _18178;
            float _18200;
            float _18222;
            float _18244;
            float _18266;
            vec4 _18287;
            vec4 _18288;
            vec4 _18289;
            vec4 _18290;
            float _18489;
            float _18563;
            float _18585;
            float _18607;
            float _18624;
            bool _18625;
            float _18725;
            float _18747;
            float _18769;
            float _18791;
            float _18813;
            vec4 _18834;
            vec4 _18835;
            vec4 _18836;
            vec4 _18837;
            float _19036;
            float _19110;
            float _19132;
            float _19154;
            float _19155;
            float _19156;
            vec3 _19157;
            vec2 _19406;
            float _19407;
            int _19408;
            float _19409;
            float _19410;
            vec2 _19433;
            float _19434;
            int _19435;
            float _19436;
            float _19437;
            vec4 _20283;
            float _20284;
            float _20285;
            vec4 _20304;
            float _20305;
            float _20306;
            for (;;)
            {
                if (!(_16928 < 10))
                {
                    break;
                }
                if (_16928 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16928].shadow.x > 0.5)
                {
                    do
                    {
                        int _17354 = int(SceneLights_1.gObjectLights.data[_16928].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16928].shadow.y <= 0.0)
                        {
                            _17341 = 1.0;
                            break;
                        }
                        float _17344 = 0.0;
                        if (_17354 == 16)
                        {
                            _17538 = false;
                            do
                            {
                                int _17550 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17344 = 0.0;
                                int _17540 = 0;
                                for (;;)
                                {
                                    bool _17558_ladder_break = false;
                                    do
                                    {
                                        if (!(_17540 < 4))
                                        {
                                            _17558_ladder_break = true;
                                            break;
                                        }
                                        if (_17540 >= _17550)
                                        {
                                            _17558_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17634 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17540].xyz);
                                        }
                                        else
                                        {
                                            _17634 = vView.z;
                                        }
                                        if (_17634 > DeferredShadows_1.gCascadeSplit[_17540])
                                        {
                                            _17541 = true;
                                        }
                                        else
                                        {
                                            int _17662 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17741 = true;
                                                }
                                                else
                                                {
                                                    _17741 = DeferredShadows_1.gCascadeTexel[_17540] <= 0.0;
                                                }
                                                if (_17741)
                                                {
                                                    _17740 = 1.0;
                                                    break;
                                                }
                                                _17740 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17540]);
                                                break;
                                            } while(false);
                                            if (_17662 >= 3)
                                            {
                                                _17653 = _17662 <= 5;
                                            }
                                            else
                                            {
                                                _17653 = false;
                                            }
                                            if (_17653)
                                            {
                                                _17654 = clamp(int(floor((((float(3 + (2 * (_17662 - 3))) * _17740) - 1.0) * 0.5) + 0.5)), 1, _17662 + (-2)) + 2;
                                                _17655 = 1.0;
                                            }
                                            else
                                            {
                                                _17654 = _17662;
                                                _17655 = _17740;
                                            }
                                            do
                                            {
                                                if (_17654 == 1)
                                                {
                                                    _17785 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17654 == 2)
                                                {
                                                    _17786 = true;
                                                }
                                                else
                                                {
                                                    _17786 = _17654 == 6;
                                                }
                                                if (_17786)
                                                {
                                                    _17785 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17654 >= 3)
                                                {
                                                    _17786 = _17654 <= 5;
                                                }
                                                else
                                                {
                                                    _17786 = false;
                                                }
                                                if (_17786)
                                                {
                                                    _17785 = float(_17654 - 3) + 1.5;
                                                    break;
                                                }
                                                _17785 = 0.0;
                                                break;
                                            } while(false);
                                            float _17678 = _17655;
                                            float _17679 = _17785 * _17678;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17815 = max(1.0, _17679);
                                            }
                                            else
                                            {
                                                _17815 = 1.0;
                                            }
                                            vec3 _17687 = vView.xyz + (_5397 * ((SceneLights_1.gObjectLights.data[_16928].shadow.z * _17815) * DeferredShadows_1.gCascadeTexel[_17540]));
                                            int _17829 = _17540 * 4;
                                            vec3 _17855 = (((DeferredShadows_1.gCascadeMatrix.data[_17829].xyz * _17687.x) + (DeferredShadows_1.gCascadeMatrix.data[_17829 + 1].xyz * _17687.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17829 + 2].xyz * _17687.z)) + DeferredShadows_1.gCascadeMatrix.data[_17829 + 3].xyz;
                                            float _17693 = (_17679 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17694 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17696 = 1.0 - _17694;
                                            float _17699 = _17855.z;
                                            _20283 = vec4(_17694, _17694, _17696, _17696);
                                            _20284 = float(_17540);
                                            _20285 = _17699;
                                            _19406 = _17855.xy;
                                            _19407 = DeferredShadows_1.gCascadeParams.z * _17655;
                                            _19408 = _17654;
                                            _19409 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17699 >= 1.0)
                                            {
                                                _17655 = 1.0;
                                            }
                                            else
                                            {
                                                _17655 = -1.0;
                                            }
                                            _19410 = _17655;
                                            float _17717 = _17855.x;
                                            if (_17717 < _17693)
                                            {
                                                _17653 = true;
                                            }
                                            else
                                            {
                                                _17653 = _17855.y < _17693;
                                            }
                                            if (_17653)
                                            {
                                                _17653 = true;
                                            }
                                            else
                                            {
                                                _17653 = _17717 > (1.0 - _17693);
                                            }
                                            if (_17653)
                                            {
                                                _17653 = true;
                                            }
                                            else
                                            {
                                                _17653 = _17855.y > (1.0 - _17693);
                                            }
                                            _17541 = !(!_17653);
                                        }
                                        if (_17541)
                                        {
                                            break;
                                        }
                                        _20304 = _20283;
                                        _20305 = _20284;
                                        _20306 = _20285;
                                        _19433 = _19406;
                                        _19434 = _19407;
                                        _19435 = _19408;
                                        _19436 = _19409;
                                        _19437 = _19410;
                                        if (_17540 > 0)
                                        {
                                            _17542 = DeferredShadows_1.gCascadeSplit[_17540 - 1];
                                        }
                                        else
                                        {
                                            _17542 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17599 = (DeferredShadows_1.gCascadeSplit[_17540] - _17542) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17599 > 0.0)
                                        {
                                            _17542 = clamp((_17634 - (DeferredShadows_1.gCascadeSplit[_17540] - _17599)) / _17599, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17542 = 0.0;
                                        }
                                        _17344 = _17542;
                                        if (_17542 > 0.0)
                                        {
                                            if ((_17540 + 1) >= _17550)
                                            {
                                                _19437 = 1.0;
                                            }
                                            else
                                            {
                                                int _17616 = _17540 + 1;
                                                int _17865 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17944 = true;
                                                    }
                                                    else
                                                    {
                                                        _17944 = DeferredShadows_1.gCascadeTexel[_17616] <= 0.0;
                                                    }
                                                    if (_17944)
                                                    {
                                                        _17943 = 1.0;
                                                        break;
                                                    }
                                                    _17943 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17616]);
                                                    break;
                                                } while(false);
                                                if (_17865 >= 3)
                                                {
                                                    _17856 = _17865 <= 5;
                                                }
                                                else
                                                {
                                                    _17856 = false;
                                                }
                                                if (_17856)
                                                {
                                                    _17857 = clamp(int(floor((((float(3 + (2 * (_17865 - 3))) * _17943) - 1.0) * 0.5) + 0.5)), 1, _17865 + (-2)) + 2;
                                                    _17858 = 1.0;
                                                }
                                                else
                                                {
                                                    _17857 = _17865;
                                                    _17858 = _17943;
                                                }
                                                do
                                                {
                                                    if (_17857 == 1)
                                                    {
                                                        _17988 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17857 == 2)
                                                    {
                                                        _17989 = true;
                                                    }
                                                    else
                                                    {
                                                        _17989 = _17857 == 6;
                                                    }
                                                    if (_17989)
                                                    {
                                                        _17988 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17857 >= 3)
                                                    {
                                                        _17989 = _17857 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17989 = false;
                                                    }
                                                    if (_17989)
                                                    {
                                                        _17988 = float(_17857 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17988 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17881 = _17858;
                                                float _17882 = _17988 * _17881;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18018 = max(1.0, _17882);
                                                }
                                                else
                                                {
                                                    _18018 = 1.0;
                                                }
                                                vec3 _17890 = vView.xyz + (_5397 * ((SceneLights_1.gObjectLights.data[_16928].shadow.z * _18018) * DeferredShadows_1.gCascadeTexel[_17616]));
                                                int _18032 = _17616 * 4;
                                                vec3 _18058 = (((DeferredShadows_1.gCascadeMatrix.data[_18032].xyz * _17890.x) + (DeferredShadows_1.gCascadeMatrix.data[_18032 + 1].xyz * _17890.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18032 + 2].xyz * _17890.z)) + DeferredShadows_1.gCascadeMatrix.data[_18032 + 3].xyz;
                                                float _17896 = (_17882 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17897 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17899 = 1.0 - _17897;
                                                float _17902 = _18058.z;
                                                _20304 = vec4(_17897, _17897, _17899, _17899);
                                                _20305 = float(_17616);
                                                _20306 = _17902;
                                                _19433 = _18058.xy;
                                                _19434 = DeferredShadows_1.gCascadeParams.z * _17858;
                                                _19435 = _17857;
                                                _19436 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17902 >= 1.0)
                                                {
                                                    _17858 = 1.0;
                                                }
                                                else
                                                {
                                                    _17858 = -1.0;
                                                }
                                                _19437 = _17858;
                                                float _17920 = _18058.x;
                                                if (_17920 < _17896)
                                                {
                                                    _17856 = true;
                                                }
                                                else
                                                {
                                                    _17856 = _18058.y < _17896;
                                                }
                                                if (_17856)
                                                {
                                                    _17856 = true;
                                                }
                                                else
                                                {
                                                    _17856 = _17920 > (1.0 - _17896);
                                                }
                                                if (_17856)
                                                {
                                                    _17856 = true;
                                                }
                                                else
                                                {
                                                    _17856 = _18058.y > (1.0 - _17896);
                                                }
                                                if (!(!_17856))
                                                {
                                                    _17344 = 0.0;
                                                }
                                            }
                                        }
                                        _17538 = true;
                                        _17539 = true;
                                        _17558_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17558_ladder_break)
                                    {
                                        break;
                                    }
                                    _17540++;
                                    continue;
                                }
                                if (_17538)
                                {
                                    break;
                                }
                                _17538 = true;
                                _17539 = false;
                                break;
                            } while(false);
                            if (!_17539)
                            {
                                _17341 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17354 < 0)
                            {
                                _17345 = true;
                            }
                            else
                            {
                                _17345 = _17354 >= 16;
                            }
                            if (_17345)
                            {
                                _17341 = 1.0;
                                break;
                            }
                            int _17373 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17373 == 1)
                                {
                                    _17496 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17373 == 2)
                                {
                                    _17497 = true;
                                }
                                else
                                {
                                    _17497 = _17373 == 6;
                                }
                                if (_17497)
                                {
                                    _17496 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17373 >= 3)
                                {
                                    _17497 = _17373 <= 5;
                                }
                                else
                                {
                                    _17497 = false;
                                }
                                if (_17497)
                                {
                                    _17496 = float(_17373 - 3) + 1.5;
                                    break;
                                }
                                _17496 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17526 = max(1.0, _17496);
                            }
                            else
                            {
                                _17526 = 1.0;
                            }
                            vec3 _17386 = vView.xyz + (_5397 * ((SceneLights_1.gObjectLights.data[_16928].shadow.z * _17526) * length(SceneLights_1.gObjectLights.data[_16928].position.xyz - vView.xyz)));
                            int _17387 = _17354 * 4;
                            vec4 _17409 = (((DeferredShadows_1.gShadowMatrix.data[_17387] * _17386.x) + (DeferredShadows_1.gShadowMatrix.data[_17387 + 1] * _17386.y)) + (DeferredShadows_1.gShadowMatrix.data[_17387 + 2] * _17386.z)) + DeferredShadows_1.gShadowMatrix.data[_17387 + 3];
                            float _17410 = _17409.w;
                            if (_17410 <= 0.0)
                            {
                                _17341 = 1.0;
                                break;
                            }
                            vec3 _17416 = _17409.xyz / vec3(_17410);
                            float _17421 = _17416.z;
                            if (_17421 >= 1.0)
                            {
                                _17345 = true;
                            }
                            else
                            {
                                _17345 = _17416.x < DeferredShadows_1.gShadowRect.data[_17354].x;
                            }
                            if (_17345)
                            {
                                _17345 = true;
                            }
                            else
                            {
                                _17345 = _17416.y < DeferredShadows_1.gShadowRect.data[_17354].y;
                            }
                            if (_17345)
                            {
                                _17345 = true;
                            }
                            else
                            {
                                _17345 = _17416.x > DeferredShadows_1.gShadowRect.data[_17354].z;
                            }
                            if (_17345)
                            {
                                _17345 = true;
                            }
                            else
                            {
                                _17345 = _17416.y > DeferredShadows_1.gShadowRect.data[_17354].w;
                            }
                            if (_17345)
                            {
                                _17341 = 1.0;
                                break;
                            }
                            float _17455 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17463 = vec4(DeferredShadows_1.gShadowRect.data[_17354].xy + vec2(_17455), DeferredShadows_1.gShadowRect.data[_17354].zw - vec2(_17455));
                            _20283 = _17463;
                            _20284 = -1.0;
                            _20285 = _17421;
                            vec2 _17466 = _17416.xy;
                            _19406 = _17466;
                            _19407 = DeferredShadows_1.gShadowParams.x;
                            _19408 = _17373;
                            _19409 = DeferredShadows_1.gShadowParams.z;
                            _19410 = -1.0;
                            _20304 = _17463;
                            _20305 = -1.0;
                            _20306 = _17421;
                            _19433 = _17466;
                            _19434 = DeferredShadows_1.gShadowParams.x;
                            _19435 = _17373;
                            _19436 = DeferredShadows_1.gShadowParams.z;
                            _19437 = -1.0;
                        }
                        do
                        {
                            if (_19410 >= 0.0)
                            {
                                _18060 = _19410;
                                break;
                            }
                            do
                            {
                                if (_19408 == 1)
                                {
                                    float _18087 = _19409 * _19407;
                                    float _18088 = _18087 * 0.5;
                                    float _18089 = _18087 * (-0.5);
                                    do
                                    {
                                        vec2 _18185 = clamp(_19406 + vec2(_18089), _20283.xy, _20283.zw);
                                        if (_20284 < 0.0)
                                        {
                                            _18178 = texture(tex8, vec3(_18185, _20285));
                                            break;
                                        }
                                        _18178 = texture(tex9, vec4(vec3(_18185, _20284), _20285));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18207 = clamp(_19406 + vec2(_18088, _18089), _20283.xy, _20283.zw);
                                        if (_20284 < 0.0)
                                        {
                                            _18200 = texture(tex8, vec3(_18207, _20285));
                                            break;
                                        }
                                        _18200 = texture(tex9, vec4(vec3(_18207, _20284), _20285));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18229 = clamp(_19406 + vec2(_18089, _18088), _20283.xy, _20283.zw);
                                        if (_20284 < 0.0)
                                        {
                                            _18222 = texture(tex8, vec3(_18229, _20285));
                                            break;
                                        }
                                        _18222 = texture(tex9, vec4(vec3(_18229, _20284), _20285));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18251 = clamp(_19406 + vec2(_18088), _20283.xy, _20283.zw);
                                        if (_20284 < 0.0)
                                        {
                                            _18244 = texture(tex8, vec3(_18251, _20285));
                                            break;
                                        }
                                        _18244 = texture(tex9, vec4(vec3(_18251, _20284), _20285));
                                        break;
                                    } while(false);
                                    _18077 = (((_18178 + _18200) + _18222) + _18244) * 0.25;
                                    break;
                                }
                                if (_19408 == 2)
                                {
                                    int _18079 = -1;
                                    float _18080 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18079 <= 1))
                                        {
                                            break;
                                        }
                                        int _18081 = -1;
                                        for (;;)
                                        {
                                            if (!(_18081 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18273 = clamp(_19406 + (vec2(float(_18081), float(_18079)) * (_19409 * _19407)), _20283.xy, _20283.zw);
                                                if (_20284 < 0.0)
                                                {
                                                    _18266 = texture(tex8, vec3(_18273, _20285));
                                                    break;
                                                }
                                                _18266 = texture(tex9, vec4(vec3(_18273, _20284), _20285));
                                                break;
                                            } while(false);
                                            _18081++;
                                            _18080 += _18266;
                                            continue;
                                        }
                                        _18079++;
                                        continue;
                                    }
                                    _18077 = _18080 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19408 >= 3)
                                {
                                    _18078 = _19408 <= 5;
                                }
                                else
                                {
                                    _18078 = false;
                                }
                                if (_18078)
                                {
                                    int _18160 = 3 + (2 * (_19408 - 3));
                                    vec2 _18299 = (_19406 / vec2(_19407)) + vec2(0.5);
                                    vec2 _18300 = floor(_18299);
                                    vec2 _18301 = _18299 - _18300;
                                    vec2 _18304 = (_18300 - vec2(0.5)) * _19407;
                                    float _18305 = _18301.x;
                                    if (_18160 == 3)
                                    {
                                        float _18420 = 2.0 * _18305;
                                        float _18421 = 3.0 - _18420;
                                        float _18422 = 1.0 + _18420;
                                        _18287 = vec4(_18421, _18422, 0.0, 0.0);
                                        _18288 = vec4(((2.0 - _18305) / _18421) - 1.0, (_18305 / _18422) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18160 == 5)
                                        {
                                            float _18405 = 3.0 * _18305;
                                            float _18406 = 4.0 - _18405;
                                            float _18407 = 1.0 + _18405;
                                            _18287 = vec4(_18406, 7.0, _18407, 0.0);
                                            _18288 = vec4(((3.0 - (2.0 * _18305)) / _18406) - 2.0, (3.0 + _18305) * 0.14285714924335479736328125, (_18305 / _18407) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18379 = 5.0 * _18305;
                                            float _18380 = _18379 - 6.0;
                                            float _18381 = 11.0 * _18305;
                                            float _18382 = _18381 - 28.0;
                                            float _18384 = (-17.0) - _18381;
                                            float _18386 = (-1.0) - _18379;
                                            _18287 = vec4(_18380, _18382, _18384, _18386);
                                            float _18388 = 4.0 * _18305;
                                            _18288 = vec4(((_18388 - 5.0) / _18380) - 3.0, ((_18388 - 16.0) / _18382) - 1.0, (((-5.0) - (7.0 * _18305)) / _18384) + 1.0, ((-_18305) / _18386) + 3.0);
                                        }
                                    }
                                    float _18307 = _18301.y;
                                    if (_18160 == 3)
                                    {
                                        float _18477 = 2.0 * _18307;
                                        float _18478 = 3.0 - _18477;
                                        float _18479 = 1.0 + _18477;
                                        _18289 = vec4(_18478, _18479, 0.0, 0.0);
                                        _18290 = vec4(((2.0 - _18307) / _18478) - 1.0, (_18307 / _18479) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18160 == 5)
                                        {
                                            float _18462 = 3.0 * _18307;
                                            float _18463 = 4.0 - _18462;
                                            float _18464 = 1.0 + _18462;
                                            _18289 = vec4(_18463, 7.0, _18464, 0.0);
                                            _18290 = vec4(((3.0 - (2.0 * _18307)) / _18463) - 2.0, (3.0 + _18307) * 0.14285714924335479736328125, (_18307 / _18464) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18436 = 5.0 * _18307;
                                            float _18437 = _18436 - 6.0;
                                            float _18438 = 11.0 * _18307;
                                            float _18439 = _18438 - 28.0;
                                            float _18441 = (-17.0) - _18438;
                                            float _18443 = (-1.0) - _18436;
                                            _18289 = vec4(_18437, _18439, _18441, _18443);
                                            float _18445 = 4.0 * _18307;
                                            _18290 = vec4(((_18445 - 5.0) / _18437) - 3.0, ((_18445 - 16.0) / _18439) - 1.0, (((-5.0) - (7.0 * _18307)) / _18441) + 1.0, ((-_18307) / _18443) + 3.0);
                                        }
                                    }
                                    int _18310 = (_18160 / 2) + 1;
                                    int _18291 = 0;
                                    float _18292 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18291 < 4))
                                        {
                                            break;
                                        }
                                        if (_18291 >= _18310)
                                        {
                                            break;
                                        }
                                        int _18293 = 0;
                                        for (;;)
                                        {
                                            if (!(_18293 < 4))
                                            {
                                                break;
                                            }
                                            if (_18293 >= _18310)
                                            {
                                                break;
                                            }
                                            int _18335 = _18293;
                                            do
                                            {
                                                vec2 _18496 = clamp(_18304 + (vec2(_18288[_18335], _18290[_18291]) * _19407), _20283.xy, _20283.zw);
                                                if (_20284 < 0.0)
                                                {
                                                    _18489 = texture(tex8, vec3(_18496, _20285));
                                                    break;
                                                }
                                                _18489 = texture(tex9, vec4(vec3(_18496, _20284), _20285));
                                                break;
                                            } while(false);
                                            _18293++;
                                            _18292 += ((_18287[_18335] * _18289[_18291]) * _18489);
                                            continue;
                                        }
                                        _18291++;
                                        continue;
                                    }
                                    _18077 = _18292 / (dot(_18287, vec4(1.0)) * dot(_18289, vec4(1.0)));
                                    break;
                                }
                                if (_19408 == 6)
                                {
                                    int _18170 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18171 = _19409 * _19407;
                                    float _18515 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18510 = 0;
                                    float _18511 = 0.0;
                                    float _18516 = float(_18170);
                                    for (;;)
                                    {
                                        if (!(_18510 < 32))
                                        {
                                            break;
                                        }
                                        if (_18510 >= _18170)
                                        {
                                            break;
                                        }
                                        float _18537 = (float(_18510) * 2.3999631404876708984375) + _18515;
                                        do
                                        {
                                            vec2 _18570 = clamp(_19406 + (vec2(cos(_18537), sin(_18537)) * (sqrt((float(_18510) + 0.5) / _18516) * _18171)), _20283.xy, _20283.zw);
                                            if (_20284 < 0.0)
                                            {
                                                _18563 = texture(tex8, vec3(_18570, _20285));
                                                break;
                                            }
                                            _18563 = texture(tex9, vec4(vec3(_18570, _20284), _20285));
                                            break;
                                        } while(false);
                                        _18510++;
                                        _18511 += _18563;
                                        continue;
                                    }
                                    _18077 = _18511 / _18516;
                                    break;
                                }
                                do
                                {
                                    vec2 _18592 = clamp(_19406, _20283.xy, _20283.zw);
                                    if (_20284 < 0.0)
                                    {
                                        _18585 = texture(tex8, vec3(_18592, _20285));
                                        break;
                                    }
                                    _18585 = texture(tex9, vec4(vec3(_18592, _20284), _20285));
                                    break;
                                } while(false);
                                _18077 = _18585;
                                break;
                            } while(false);
                            _18060 = _18077;
                            break;
                        } while(false);
                        if (_17344 > 0.0)
                        {
                            do
                            {
                                if (_19437 >= 0.0)
                                {
                                    _18607 = _19437;
                                    break;
                                }
                                do
                                {
                                    if (_19435 == 1)
                                    {
                                        float _18634 = _19436 * _19434;
                                        float _18635 = _18634 * 0.5;
                                        float _18636 = _18634 * (-0.5);
                                        do
                                        {
                                            vec2 _18732 = clamp(_19433 + vec2(_18636), _20304.xy, _20304.zw);
                                            if (_20305 < 0.0)
                                            {
                                                _18725 = texture(tex8, vec3(_18732, _20306));
                                                break;
                                            }
                                            _18725 = texture(tex9, vec4(vec3(_18732, _20305), _20306));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18754 = clamp(_19433 + vec2(_18635, _18636), _20304.xy, _20304.zw);
                                            if (_20305 < 0.0)
                                            {
                                                _18747 = texture(tex8, vec3(_18754, _20306));
                                                break;
                                            }
                                            _18747 = texture(tex9, vec4(vec3(_18754, _20305), _20306));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18776 = clamp(_19433 + vec2(_18636, _18635), _20304.xy, _20304.zw);
                                            if (_20305 < 0.0)
                                            {
                                                _18769 = texture(tex8, vec3(_18776, _20306));
                                                break;
                                            }
                                            _18769 = texture(tex9, vec4(vec3(_18776, _20305), _20306));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18798 = clamp(_19433 + vec2(_18635), _20304.xy, _20304.zw);
                                            if (_20305 < 0.0)
                                            {
                                                _18791 = texture(tex8, vec3(_18798, _20306));
                                                break;
                                            }
                                            _18791 = texture(tex9, vec4(vec3(_18798, _20305), _20306));
                                            break;
                                        } while(false);
                                        _18624 = (((_18725 + _18747) + _18769) + _18791) * 0.25;
                                        break;
                                    }
                                    if (_19435 == 2)
                                    {
                                        int _18626 = -1;
                                        float _18627 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18626 <= 1))
                                            {
                                                break;
                                            }
                                            int _18628 = -1;
                                            for (;;)
                                            {
                                                if (!(_18628 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18820 = clamp(_19433 + (vec2(float(_18628), float(_18626)) * (_19436 * _19434)), _20304.xy, _20304.zw);
                                                    if (_20305 < 0.0)
                                                    {
                                                        _18813 = texture(tex8, vec3(_18820, _20306));
                                                        break;
                                                    }
                                                    _18813 = texture(tex9, vec4(vec3(_18820, _20305), _20306));
                                                    break;
                                                } while(false);
                                                _18628++;
                                                _18627 += _18813;
                                                continue;
                                            }
                                            _18626++;
                                            continue;
                                        }
                                        _18624 = _18627 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19435 >= 3)
                                    {
                                        _18625 = _19435 <= 5;
                                    }
                                    else
                                    {
                                        _18625 = false;
                                    }
                                    if (_18625)
                                    {
                                        int _18707 = 3 + (2 * (_19435 - 3));
                                        vec2 _18846 = (_19433 / vec2(_19434)) + vec2(0.5);
                                        vec2 _18847 = floor(_18846);
                                        vec2 _18848 = _18846 - _18847;
                                        vec2 _18851 = (_18847 - vec2(0.5)) * _19434;
                                        float _18852 = _18848.x;
                                        if (_18707 == 3)
                                        {
                                            float _18967 = 2.0 * _18852;
                                            float _18968 = 3.0 - _18967;
                                            float _18969 = 1.0 + _18967;
                                            _18834 = vec4(_18968, _18969, 0.0, 0.0);
                                            _18835 = vec4(((2.0 - _18852) / _18968) - 1.0, (_18852 / _18969) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18707 == 5)
                                            {
                                                float _18952 = 3.0 * _18852;
                                                float _18953 = 4.0 - _18952;
                                                float _18954 = 1.0 + _18952;
                                                _18834 = vec4(_18953, 7.0, _18954, 0.0);
                                                _18835 = vec4(((3.0 - (2.0 * _18852)) / _18953) - 2.0, (3.0 + _18852) * 0.14285714924335479736328125, (_18852 / _18954) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18926 = 5.0 * _18852;
                                                float _18927 = _18926 - 6.0;
                                                float _18928 = 11.0 * _18852;
                                                float _18929 = _18928 - 28.0;
                                                float _18931 = (-17.0) - _18928;
                                                float _18933 = (-1.0) - _18926;
                                                _18834 = vec4(_18927, _18929, _18931, _18933);
                                                float _18935 = 4.0 * _18852;
                                                _18835 = vec4(((_18935 - 5.0) / _18927) - 3.0, ((_18935 - 16.0) / _18929) - 1.0, (((-5.0) - (7.0 * _18852)) / _18931) + 1.0, ((-_18852) / _18933) + 3.0);
                                            }
                                        }
                                        float _18854 = _18848.y;
                                        if (_18707 == 3)
                                        {
                                            float _19024 = 2.0 * _18854;
                                            float _19025 = 3.0 - _19024;
                                            float _19026 = 1.0 + _19024;
                                            _18836 = vec4(_19025, _19026, 0.0, 0.0);
                                            _18837 = vec4(((2.0 - _18854) / _19025) - 1.0, (_18854 / _19026) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18707 == 5)
                                            {
                                                float _19009 = 3.0 * _18854;
                                                float _19010 = 4.0 - _19009;
                                                float _19011 = 1.0 + _19009;
                                                _18836 = vec4(_19010, 7.0, _19011, 0.0);
                                                _18837 = vec4(((3.0 - (2.0 * _18854)) / _19010) - 2.0, (3.0 + _18854) * 0.14285714924335479736328125, (_18854 / _19011) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18983 = 5.0 * _18854;
                                                float _18984 = _18983 - 6.0;
                                                float _18985 = 11.0 * _18854;
                                                float _18986 = _18985 - 28.0;
                                                float _18988 = (-17.0) - _18985;
                                                float _18990 = (-1.0) - _18983;
                                                _18836 = vec4(_18984, _18986, _18988, _18990);
                                                float _18992 = 4.0 * _18854;
                                                _18837 = vec4(((_18992 - 5.0) / _18984) - 3.0, ((_18992 - 16.0) / _18986) - 1.0, (((-5.0) - (7.0 * _18854)) / _18988) + 1.0, ((-_18854) / _18990) + 3.0);
                                            }
                                        }
                                        int _18857 = (_18707 / 2) + 1;
                                        int _18838 = 0;
                                        float _18839 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18838 < 4))
                                            {
                                                break;
                                            }
                                            if (_18838 >= _18857)
                                            {
                                                break;
                                            }
                                            int _18840 = 0;
                                            for (;;)
                                            {
                                                if (!(_18840 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18840 >= _18857)
                                                {
                                                    break;
                                                }
                                                int _18882 = _18840;
                                                do
                                                {
                                                    vec2 _19043 = clamp(_18851 + (vec2(_18835[_18882], _18837[_18838]) * _19434), _20304.xy, _20304.zw);
                                                    if (_20305 < 0.0)
                                                    {
                                                        _19036 = texture(tex8, vec3(_19043, _20306));
                                                        break;
                                                    }
                                                    _19036 = texture(tex9, vec4(vec3(_19043, _20305), _20306));
                                                    break;
                                                } while(false);
                                                _18840++;
                                                _18839 += ((_18834[_18882] * _18836[_18838]) * _19036);
                                                continue;
                                            }
                                            _18838++;
                                            continue;
                                        }
                                        _18624 = _18839 / (dot(_18834, vec4(1.0)) * dot(_18836, vec4(1.0)));
                                        break;
                                    }
                                    if (_19435 == 6)
                                    {
                                        int _18717 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18718 = _19436 * _19434;
                                        float _19062 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19057 = 0;
                                        float _19058 = 0.0;
                                        float _19063 = float(_18717);
                                        for (;;)
                                        {
                                            if (!(_19057 < 32))
                                            {
                                                break;
                                            }
                                            if (_19057 >= _18717)
                                            {
                                                break;
                                            }
                                            float _19084 = (float(_19057) * 2.3999631404876708984375) + _19062;
                                            do
                                            {
                                                vec2 _19117 = clamp(_19433 + (vec2(cos(_19084), sin(_19084)) * (sqrt((float(_19057) + 0.5) / _19063) * _18718)), _20304.xy, _20304.zw);
                                                if (_20305 < 0.0)
                                                {
                                                    _19110 = texture(tex8, vec3(_19117, _20306));
                                                    break;
                                                }
                                                _19110 = texture(tex9, vec4(vec3(_19117, _20305), _20306));
                                                break;
                                            } while(false);
                                            _19057++;
                                            _19058 += _19110;
                                            continue;
                                        }
                                        _18624 = _19058 / _19063;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19139 = clamp(_19433, _20304.xy, _20304.zw);
                                        if (_20305 < 0.0)
                                        {
                                            _19132 = texture(tex8, vec3(_19139, _20306));
                                            break;
                                        }
                                        _19132 = texture(tex9, vec4(vec3(_19139, _20305), _20306));
                                        break;
                                    } while(false);
                                    _18624 = _19132;
                                    break;
                                } while(false);
                                _18607 = _18624;
                                break;
                            } while(false);
                            _17346 = mix(_18060, _18607, _17344);
                        }
                        else
                        {
                            _17346 = _18060;
                        }
                        _17341 = mix(1.0, _17346, SceneLights_1.gObjectLights.data[_16928].shadow.y);
                        break;
                    } while(false);
                    _16929 = _17341;
                }
                else
                {
                    _16929 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16928].shadow.x + 0.5) - 1) == 16)
                {
                    _16927 = _16929;
                }
                do
                {
                    int _19162 = int(SceneLights_1.gObjectLights.data[_16928].color.w);
                    if (_19162 == 3)
                    {
                        _19157 = -SceneLights_1.gObjectLights.data[_16928].direction.xyz;
                        _19154 = 0.0;
                        _19155 = 1.0;
                        _19156 = 1.0;
                    }
                    else
                    {
                        vec3 _19167 = SceneLights_1.gObjectLights.data[_16928].position.xyz - vView.xyz;
                        float _19169 = max(length(_19167), 9.9999999747524270787835121154785e-07);
                        if (_19169 >= SceneLights_1.gObjectLights.data[_16928].position.w)
                        {
                            break;
                        }
                        vec3 _19175 = _19167 / vec3(_19169);
                        float _19176 = _19169 / SceneLights_1.gObjectLights.data[_16928].position.w;
                        float _19181 = clamp(1.0 - (((_19176 * _19176) * _19176) * _19176), 0.0, 1.0);
                        float _19193 = (_19181 * _19181) / max((SceneLights_1.gObjectLights.data[_16928].attenuation.x + (SceneLights_1.gObjectLights.data[_16928].attenuation.y * _19169)) + ((SceneLights_1.gObjectLights.data[_16928].attenuation.z * _19169) * _19169), 9.9999999747524270787835121154785e-07);
                        if (_19162 == 2)
                        {
                            float _19266 = dot(-_19175, SceneLights_1.gObjectLights.data[_16928].direction.xyz);
                            if (_19266 <= SceneLights_1.gObjectLights.data[_16928].spot.y)
                            {
                                break;
                            }
                            if (_19266 < SceneLights_1.gObjectLights.data[_16928].spot.x)
                            {
                                _19156 = _19193 * pow(max((_19266 - SceneLights_1.gObjectLights.data[_16928].spot.y) / max(SceneLights_1.gObjectLights.data[_16928].spot.x - SceneLights_1.gObjectLights.data[_16928].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16928].direction.w);
                            }
                            else
                            {
                                _19156 = _19193;
                            }
                            _19154 = 0.0;
                            _19155 = 1.0;
                        }
                        else
                        {
                            if (_19162 == 4)
                            {
                                vec3 _19231 = -_19167;
                                float _19234 = dot(_19231, SceneLights_1.gObjectLights.data[_16928].direction.xyz);
                                if (_19234 <= SceneLights_1.gObjectLights.data[_16928].attenuation.w)
                                {
                                    break;
                                }
                                float _19246 = sqrt(SceneLights_1.gObjectLights.data[_16928].attenuation.w * 0.5);
                                if (_19246 > 0.0)
                                {
                                    _19154 = smoothstep(SceneLights_1.gObjectLights.data[_16928].attenuation.w, SceneLights_1.gObjectLights.data[_16928].attenuation.w + _19246, _19234);
                                }
                                else
                                {
                                    _19154 = 1.0;
                                }
                                float _19254 = dot(_19231, cross(SceneLights_1.gObjectLights.data[_16928].direction.xyz, SceneLights_1.gObjectLights.data[_16928].up.xyz) * SceneLights_1.gObjectLights.data[_16928].up.w) / _19234;
                                float _19256 = dot(_19231, SceneLights_1.gObjectLights.data[_16928].up.xyz) / _19234;
                                float _19339 = SceneLights_1.gObjectLights.data[_16928].beam.y + (SceneLights_1.gObjectLights.data[_16928].beam.w * clamp(_19254 / SceneLights_1.gObjectLights.data[_16928].shape.z, 0.0, 1.0));
                                float _19356 = SceneLights_1.gObjectLights.data[_16928].spot.y / max(abs(_19256 - SceneLights_1.gObjectLights.data[_16928].spot.x), SceneLights_1.gObjectLights.data[_16928].spot.y);
                                float _19258 = _19154;
                                _19154 = max(0.0, SceneLights_1.gObjectLights.data[_16928].direction.w);
                                _19155 = 1.0;
                                _19156 = _19193 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16928].shape.x, SceneLights_1.gObjectLights.data[_16928].beam.x, abs(_19254))) * (1.0 - smoothstep(_19339 - SceneLights_1.gObjectLights.data[_16928].spot.w, _19339 + SceneLights_1.gObjectLights.data[_16928].spot.w, _19256))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16928].shape.y, SceneLights_1.gObjectLights.data[_16928].beam.z, -_19256))) * mix(SceneLights_1.gObjectLights.data[_16928].shape.w, 1.0, _19356 * _19356)) * _19258);
                            }
                            else
                            {
                                if (_19162 == 5)
                                {
                                    float _19205 = dot(-_19167, SceneLights_1.gObjectLights.data[_16928].direction.xyz);
                                    if (_19205 <= SceneLights_1.gObjectLights.data[_16928].attenuation.w)
                                    {
                                        break;
                                    }
                                    float _19214 = sqrt(SceneLights_1.gObjectLights.data[_16928].attenuation.w * 0.5);
                                    if (_19214 > 0.0)
                                    {
                                        _19154 = smoothstep(SceneLights_1.gObjectLights.data[_16928].attenuation.w, SceneLights_1.gObjectLights.data[_16928].attenuation.w + _19214, _19205);
                                    }
                                    else
                                    {
                                        _19154 = 1.0;
                                    }
                                    float _19225 = _19154;
                                    _19154 = max(0.0, SceneLights_1.gObjectLights.data[_16928].direction.w);
                                    _19155 = SceneLights_1.gObjectLights.data[_16928].spot.w;
                                    _19156 = _19193 * (smoothstep(SceneLights_1.gObjectLights.data[_16928].spot.y, SceneLights_1.gObjectLights.data[_16928].spot.x, _19205 / _19169) * _19225);
                                }
                                else
                                {
                                    _19154 = 0.0;
                                    _19155 = 1.0;
                                    _19156 = _19193;
                                }
                            }
                        }
                        _19157 = _19175;
                    }
                    float _19292 = _19156 * _16929;
                    float _19294 = dot(_5397, _19157);
                    float _19299 = (_19294 + _19154) / (1.0 + _19154);
                    if (_19299 <= 0.0)
                    {
                        break;
                    }
                    _16925 += ((SceneLights_1.gObjectLights.data[_16928].color.xyz * _19299) * _19292);
                    if (_19294 <= 0.0)
                    {
                        break;
                    }
                    _16926 += (((SceneLights_1.gObjectLights.data[_16928].color.xyz * pow(max(dot(_5397, normalize(_19157 + _16974)), 0.0), _16978)) * _19292) * _19155);
                    break;
                } while(false);
                _16928++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16929 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16929 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16923 = max(_17326 - (_17281 * ((1.0 - _16927) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16924 = _20273 * (1.0 - ((1.0 - _16927) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16923 = _17326;
                _16924 = _20273;
            }
            _16923 = (_16923 + (max(_17236 - _17281, vec3(0.0)) * min(_16925, vec3(1.0)))) + min(_16926 * _16929, vec3(1.0));
        }
        else
        {
            _16924 = _20273;
            _16923 = _17236;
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
        _16922 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19363, _19364, _19365), _16923 + _16924, vec3(_17082)), _20270.w);
        break;
    } while(false);
    rhi_FragColor = _16922;
}

