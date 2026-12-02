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
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _17728 = false;
    bool _14581 = false;
    bool _14374 = false;
    bool _13669 = false;
    bool _11852 = false;
    bool _11645 = false;
    bool _10940 = false;
    bool _9123 = false;
    bool _8916 = false;
    bool _8211 = false;
    vec3 _5521 = dFdx(vView.xyz);
    vec3 _5524 = dFdy(vView.xyz);
    vec3 _5496 = normalize(cross(_5521, _5524));
    vec3 _5490;
    if (dot(_5496, vView.xyz) > 0.0)
    {
        _5490 = -_5496;
    }
    else
    {
        _5490 = _5496;
    }
    float _5503 = length(vNormal.xyz);
    if (_5503 > 9.9999999747524270787835121154785e-07)
    {
        _5490 = vNormal.xyz / vec3(_5503);
    }
    else
    {
        _5490 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5490, _5490) < (-0.89999997615814208984375))
    {
        _5490 = -_5490;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5526;
    do
    {
        int _5527;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5527 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5527 = -1;
        }
        bool _5528;
        if (_5527 >= 0)
        {
            _5528 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5528 = false;
        }
        if (_5528)
        {
            float _5562 = (SceneMaterial_1.gMatParams.z * float(_5527)) * 0.0039215688593685626983642578125;
            float _5529;
            if (_5562 > 0.9900000095367431640625)
            {
                _5529 = 1.0;
            }
            else
            {
                _5529 = _5562;
            }
            _5526 = _5529;
            break;
        }
        _5526 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5526);
    bool _5591 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5821 = dFdx(vView.xyz);
    vec3 _5824 = dFdy(vView.xyz);
    vec3 _5596 = cross(_5821, _5824);
    bool _5597 = STAGES > 0;
    vec4 _5574;
    if (_5597)
    {
        if (S0_TEX != 0)
        {
            vec2 _5825;
            if (S0_UV == 1)
            {
                _5825 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5825 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5825 = vUv3;
                    }
                    else
                    {
                        _5825 = vUv0;
                    }
                }
            }
            _5574 = texture(tex0, _5825);
        }
        else
        {
            _5574 = vec4(1.0);
        }
    }
    else
    {
        _5574 = vec4(1.0);
    }
    bool _5609 = STAGES > 1;
    vec4 _5575;
    vec2 _5576;
    if (_5609)
    {
        if (S1_TEX != 0)
        {
            vec2 _5845;
            if (S1_UV == 1)
            {
                _5845 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5845 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5845 = vUv3;
                    }
                    else
                    {
                        _5845 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5865;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5884 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5887 = cos(_5884) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5889 = sin(_5884) * SceneMaterial_1.gStageBump.data[0].x;
                        _5865 = vec4(_5887, _5889, -_5889, _5887);
                    }
                    else
                    {
                        _5865 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5901 = ((_5574.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5903 = _5901.x;
                    float _5906 = _5901.y;
                    _5576 = _5845 + vec2((_5865.x * _5903) + (_5865.z * _5906), (_5865.y * _5903) + (_5865.w * _5906));
                }
                else
                {
                    _5576 = _5845;
                }
            }
            else
            {
                _5576 = _5845;
            }
            _5575 = texture(tex1, _5576);
        }
        else
        {
            _5575 = vec4(1.0);
        }
    }
    else
    {
        _5575 = vec4(1.0);
    }
    bool _5634 = STAGES > 2;
    vec4 _5577;
    if (_5634)
    {
        if (S2_TEX != 0)
        {
            vec2 _5915;
            if (S2_UV == 1)
            {
                _5915 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5915 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5915 = vUv3;
                    }
                    else
                    {
                        _5915 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5935;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5954 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5957 = cos(_5954) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5959 = sin(_5954) * SceneMaterial_1.gStageBump.data[1].x;
                        _5935 = vec4(_5957, _5959, -_5959, _5957);
                    }
                    else
                    {
                        _5935 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5971 = ((_5575.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5973 = _5971.x;
                    float _5976 = _5971.y;
                    _5576 = _5915 + vec2((_5935.x * _5973) + (_5935.z * _5976), (_5935.y * _5973) + (_5935.w * _5976));
                }
                else
                {
                    _5576 = _5915;
                }
            }
            else
            {
                _5576 = _5915;
            }
            _5577 = texture(tex2, _5576);
        }
        else
        {
            _5577 = vec4(1.0);
        }
    }
    else
    {
        _5577 = vec4(1.0);
    }
    bool _5659 = STAGES > 3;
    vec4 _5578;
    if (_5659)
    {
        if (S3_TEX != 0)
        {
            vec2 _5985;
            if (S3_UV == 1)
            {
                _5985 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5985 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5985 = vUv3;
                    }
                    else
                    {
                        _5985 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _6005;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _6024 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _6027 = cos(_6024) * SceneMaterial_1.gStageBump.data[2].x;
                        float _6029 = sin(_6024) * SceneMaterial_1.gStageBump.data[2].x;
                        _6005 = vec4(_6027, _6029, -_6029, _6027);
                    }
                    else
                    {
                        _6005 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _6041 = ((_5577.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _6043 = _6041.x;
                    float _6046 = _6041.y;
                    _5576 = _5985 + vec2((_6005.x * _6043) + (_6005.z * _6046), (_6005.y * _6043) + (_6005.w * _6046));
                }
                else
                {
                    _5576 = _5985;
                }
            }
            else
            {
                _5576 = _5985;
            }
            _5578 = texture(tex3, _5576);
        }
        else
        {
            _5578 = vec4(1.0);
        }
    }
    else
    {
        _5578 = vec4(1.0);
    }
    if (_5597)
    {
        if (S0_TEX == 2)
        {
            if (_5574.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5609)
    {
        if (S1_TEX == 2)
        {
            if (_5575.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5634)
    {
        if (S2_TEX == 2)
        {
            if (_5577.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5659)
    {
        if (S3_TEX == 2)
        {
            if (_5578.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5579;
    if (_5591)
    {
        _5579 = S0_COLOR_OP != 22;
    }
    else
    {
        _5579 = false;
    }
    vec4 _6055;
    if (_5579)
    {
        vec3 _6104 = clamp(_5574.xyz, vec3(0.0), vec3(1.0));
        vec3 _6072 = _6104 * 12.9200000762939453125;
        vec3 _6076 = (pow(_6104, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6066;
        if (_6104.x <= 0.003130800090730190277099609375)
        {
            _6066 = _6072.x;
        }
        else
        {
            _6066 = _6076.x;
        }
        float _6067;
        if (_6104.y <= 0.003130800090730190277099609375)
        {
            _6067 = _6072.y;
        }
        else
        {
            _6067 = _6076.y;
        }
        float _6068;
        if (_6104.z <= 0.003130800090730190277099609375)
        {
            _6068 = _6072.z;
        }
        else
        {
            _6068 = _6076.z;
        }
        _6055 = vec4(vec3(_6066, _6067, _6068), _5574.w);
    }
    else
    {
        _6055 = _5574;
    }
    bool _6105;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6105 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _6105 = false;
    }
    vec4 _6106;
    if (_6105)
    {
        _6106 = vec4(0.0, 0.0, 0.0, _6055.w);
    }
    else
    {
        _6106 = _6055;
    }
    if (_5591)
    {
        _5579 = S1_COLOR_OP != 22;
    }
    else
    {
        _5579 = false;
    }
    vec4 _6133;
    if (_5579)
    {
        vec3 _6182 = clamp(_5575.xyz, vec3(0.0), vec3(1.0));
        vec3 _6150 = _6182 * 12.9200000762939453125;
        vec3 _6154 = (pow(_6182, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6144;
        if (_6182.x <= 0.003130800090730190277099609375)
        {
            _6144 = _6150.x;
        }
        else
        {
            _6144 = _6154.x;
        }
        float _6145;
        if (_6182.y <= 0.003130800090730190277099609375)
        {
            _6145 = _6150.y;
        }
        else
        {
            _6145 = _6154.y;
        }
        float _6146;
        if (_6182.z <= 0.003130800090730190277099609375)
        {
            _6146 = _6150.z;
        }
        else
        {
            _6146 = _6154.z;
        }
        _6133 = vec4(vec3(_6144, _6145, _6146), _5575.w);
    }
    else
    {
        _6133 = _5575;
    }
    bool _6183;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6183 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6183 = false;
    }
    vec4 _6184;
    if (_6183)
    {
        _6184 = vec4(0.0, 0.0, 0.0, _6133.w);
    }
    else
    {
        _6184 = _6133;
    }
    vec4 _5580 = _6184;
    if (_5591)
    {
        _5579 = S2_COLOR_OP != 22;
    }
    else
    {
        _5579 = false;
    }
    vec4 _6211;
    if (_5579)
    {
        vec3 _6260 = clamp(_5577.xyz, vec3(0.0), vec3(1.0));
        vec3 _6228 = _6260 * 12.9200000762939453125;
        vec3 _6232 = (pow(_6260, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6222;
        if (_6260.x <= 0.003130800090730190277099609375)
        {
            _6222 = _6228.x;
        }
        else
        {
            _6222 = _6232.x;
        }
        float _6223;
        if (_6260.y <= 0.003130800090730190277099609375)
        {
            _6223 = _6228.y;
        }
        else
        {
            _6223 = _6232.y;
        }
        float _6224;
        if (_6260.z <= 0.003130800090730190277099609375)
        {
            _6224 = _6228.z;
        }
        else
        {
            _6224 = _6232.z;
        }
        _6211 = vec4(vec3(_6222, _6223, _6224), _5577.w);
    }
    else
    {
        _6211 = _5577;
    }
    bool _6261;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6261 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6261 = false;
    }
    vec4 _6262;
    if (_6261)
    {
        _6262 = vec4(0.0, 0.0, 0.0, _6211.w);
    }
    else
    {
        _6262 = _6211;
    }
    vec4 _5581 = _6262;
    vec4 _6289;
    if (_5591)
    {
        vec3 _6338 = clamp(_5578.xyz, vec3(0.0), vec3(1.0));
        vec3 _6306 = _6338 * 12.9200000762939453125;
        vec3 _6310 = (pow(_6338, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6300;
        if (_6338.x <= 0.003130800090730190277099609375)
        {
            _6300 = _6306.x;
        }
        else
        {
            _6300 = _6310.x;
        }
        float _6301;
        if (_6338.y <= 0.003130800090730190277099609375)
        {
            _6301 = _6306.y;
        }
        else
        {
            _6301 = _6310.y;
        }
        float _6302;
        if (_6338.z <= 0.003130800090730190277099609375)
        {
            _6302 = _6306.z;
        }
        else
        {
            _6302 = _6310.z;
        }
        _6289 = vec4(vec3(_6300, _6301, _6302), _5578.w);
    }
    else
    {
        _6289 = _5578;
    }
    bool _6339;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6339 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6339 = false;
    }
    vec4 _6340;
    if (_6339)
    {
        _6340 = vec4(0.0, 0.0, 0.0, _6289.w);
    }
    else
    {
        _6340 = _6289;
    }
    vec4 _5582 = _6340;
    if (_5609)
    {
        _5579 = S1_TEX != 0;
    }
    else
    {
        _5579 = false;
    }
    if (_5579)
    {
        _5579 = S1_COLOR_OP != 22;
    }
    else
    {
        _5579 = false;
    }
    if (_5579)
    {
        _5579 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _5579 = false;
    }
    if (_5579)
    {
        vec4 _6368;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _6368 = _5575;
                break;
            }
            bool _6381 = _5575.w > 0.5;
            vec3 _6369;
            if (_6381)
            {
                _6369 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _6369 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _6401 = _6369;
            vec3 _6402 = _5575.xyz * _6401;
            float _6408 = max(max(_6402.x, _6402.y), max(_6402.z, 0.001000000047497451305389404296875));
            vec3 _6415 = _6402 * ((0.800000011920928955078125 * (1.0 - exp(_6408 * (-1.25)))) / _6408);
            if (!_6381)
            {
                _6369 = _6415 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _5575.w) * (1.0 - dot(_6106.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _6369 = _6415;
            }
            _6368 = vec4(_6369 * SceneEnvironment_1.gDialTint.w, _5575.w);
            break;
        } while(false);
        _5580 = _6368;
    }
    vec3 _5583 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6457 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6442;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6525;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6544 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6547 = cos(_6544) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6549 = sin(_6544) * SceneMaterial_1.gStageBump.data[0].x;
                    _6525 = vec4(_6547, _6549, -_6549, _6547);
                }
                else
                {
                    _6525 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6561 = ((_5574.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6563 = _6561.x;
                float _6566 = _6561.y;
                _6442 = vec2((_6525.x * _6563) + (_6525.z * _6566), (_6525.y * _6563) + (_6525.w * _6566));
            }
            else
            {
                _6442 = vec2(0.0);
            }
        }
        else
        {
            _6442 = vec2(0.0);
        }
        vec2 _6443;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6575;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6594 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6597 = cos(_6594) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6599 = sin(_6594) * SceneMaterial_1.gStageBump.data[1].x;
                    _6575 = vec4(_6597, _6599, -_6599, _6597);
                }
                else
                {
                    _6575 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6611 = ((_5575.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6613 = _6611.x;
                float _6616 = _6611.y;
                _6443 = vec2((_6575.x * _6613) + (_6575.z * _6616), (_6575.y * _6613) + (_6575.w * _6616));
            }
            else
            {
                _6443 = vec2(0.0);
            }
        }
        else
        {
            _6443 = vec2(0.0);
        }
        vec2 _6444;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6625;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6644 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6647 = cos(_6644) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6649 = sin(_6644) * SceneMaterial_1.gStageBump.data[2].x;
                    _6625 = vec4(_6647, _6649, -_6649, _6647);
                }
                else
                {
                    _6625 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6661 = ((_5577.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6663 = _6661.x;
                float _6666 = _6661.y;
                _6444 = vec2((_6625.x * _6663) + (_6625.z * _6666), (_6625.y * _6663) + (_6625.w * _6666));
            }
            else
            {
                _6444 = vec2(0.0);
            }
        }
        else
        {
            _6444 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6457 == 1)
                {
                    vec3 _6675;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6675 = vNormal.xyz;
                    }
                    else
                    {
                        _6675 = _5596;
                    }
                    if (dot(_6675, vView.xyz) > 0.0)
                    {
                        _6675 = -_6675;
                    }
                    vec3 _6879 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6916 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6920 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6924 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6925 = cross(_6920, _6924);
                    vec3 _6934 = vec3(dot(_6879, _6925), dot(_6879, cross(_6924, _6916)), dot(_6879, cross(_6916, _6920))) / vec3(dot(_6916, _6925));
                    vec3 _6700 = -vView.xyz;
                    vec3 _7025 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7029 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7033 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7034 = cross(_7029, _7033);
                    vec3 _6702 = normalize(vec3(dot(_6700, _7034), dot(_6700, cross(_7033, _7025)), dot(_6700, cross(_7025, _7029))) / vec3(dot(_7025, _7034)));
                    vec3 _7134 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7138 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7142 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7143 = cross(_7138, _7142);
                    vec3 _6705 = normalize(vec3(dot(_6675, _7143), dot(_6675, cross(_7142, _7134)), dot(_6675, cross(_7134, _7138))) / vec3(dot(_7134, _7143)));
                    vec3 _6710 = normalize(vec3(_6705.xy * 0.00999999977648258209228515625, _6705.z));
                    vec3 _6676;
                    if (abs(_6710.z) < 0.89999997615814208984375)
                    {
                        _6676 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6676 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6719 = normalize(cross(_6676, _6710));
                    vec2 _6723 = _6442 * SceneWater_1.gWaterParams.x;
                    vec3 _6731 = normalize((_6710 + (_6719 * _6723.x)) + (cross(_6710, _6719) * _6723.y));
                    vec3 _6733 = reflect(-_6702, _6731);
                    float _6734 = dot(_6733, _6710);
                    vec3 _6677;
                    if (_6734 < 0.0)
                    {
                        _6677 = normalize(_6733 - (_6710 * (2.0 * _6734)));
                    }
                    else
                    {
                        _6677 = _6733;
                    }
                    float _7242 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7264 = vec4(_6934, 1.0);
                    vec3 _7272 = vec3(dot(_7264, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7264, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7264, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7311 = _7272 + (vec3(dot(_6710, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6710, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6710, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7272.z))));
                    vec3 _6758 = normalize(vec3(dot(_6677, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6677, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6677, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7349 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20259;
                    float _20260;
                    float _20261;
                    float _20262;
                    float _20263;
                    do
                    {
                        vec2 _20295 = vec2(0.0);
                        float _20296 = 0.0;
                        float _20297 = 0.0;
                        float _20298 = 0.0;
                        float _20299 = 0.0;
                        bool _7371;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7371 = true;
                        }
                        else
                        {
                            _7371 = _7242 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7371)
                        {
                            _7371 = true;
                        }
                        else
                        {
                            _7371 = _7311.z <= 0.0500000007450580596923828125;
                        }
                        if (_7371)
                        {
                            _20259 = _20295;
                            _20260 = _20296;
                            _20261 = _20297;
                            _20262 = _20298;
                            _20263 = _20299;
                            break;
                        }
                        float _7426 = _6758.z;
                        float _7372;
                        if (_7426 < 0.0)
                        {
                            _7372 = min(SceneWater_1.gWaterSsr.params.z, (_7311.z - 0.0500000007450580596923828125) / (-_7426));
                        }
                        else
                        {
                            _7372 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7372 <= 0.0)
                        {
                            _20259 = _20295;
                            _20260 = _20296;
                            _20261 = _20297;
                            _20262 = _20298;
                            _20263 = _20299;
                            break;
                        }
                        vec3 _7443 = _7311 + (_6758 * _7372);
                        float _7732 = _7311.z;
                        vec3 _7753 = vec3((((vec2(((_7311.x * SceneWater_1.gWaterSsr.projection.x) / _7732) + SceneWater_1.gWaterSsr.projection.z, -(((_7311.y * SceneWater_1.gWaterSsr.projection.y) / _7732) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7732);
                        float _7760 = _7443.z;
                        vec3 _7781 = vec3((((vec2(((_7443.x * SceneWater_1.gWaterSsr.projection.x) / _7760) + SceneWater_1.gWaterSsr.projection.z, -(((_7443.y * SceneWater_1.gWaterSsr.projection.y) / _7760) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7760);
                        vec2 _7453 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7455 = _7753.xy;
                        vec2 _7456 = _7781.xy - _7455;
                        float _7457 = length(_7456);
                        float _7785 = _7456.x;
                        float _7782;
                        if (_7785 > 0.0)
                        {
                            _7782 = min(1.0, (_7453.x - _7753.x) / _7785);
                        }
                        else
                        {
                            if (_7785 < 0.0)
                            {
                                _7782 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7753.x) / _7785);
                            }
                            else
                            {
                                _7782 = 1.0;
                            }
                        }
                        float _7804 = _7456.y;
                        if (_7804 > 0.0)
                        {
                            _7782 = min(_7782, (_7453.y - _7753.y) / _7804);
                        }
                        else
                        {
                            if (_7804 < 0.0)
                            {
                                _7782 = min(_7782, (SceneWater_1.gWaterSsr.viewport.y - _7753.y) / _7804);
                            }
                        }
                        float _7825 = max(_7782, 0.0);
                        if ((_7457 * _7825) < 1.5)
                        {
                            _20259 = _20295;
                            _20260 = _20296;
                            _20261 = _20297;
                            _20262 = _20298;
                            _20263 = _20299;
                            break;
                        }
                        int _7466 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7375 = -1.0;
                        _7371 = true;
                        bool _7373 = false;
                        float _7376 = _7311.z;
                        float _7377 = 0.0;
                        bool _7374 = true;
                        float _7378 = 0.0;
                        int _7379 = 0;
                        int _7380 = 0;
                        float _7468 = _7753.z;
                        float _7473 = float(_7466);
                        float _7477 = _7781.z - _7468;
                        float _7381;
                        float _7382;
                        bool _7383;
                        bool _7384;
                        bool _7385;
                        bool _7386;
                        bool _7387;
                        bool _7388;
                        bool _7389;
                        bool _7393;
                        float _7394;
                        float _7395;
                        for (;;)
                        {
                            if (!(_7379 < 128))
                            {
                                _7381 = -1.0;
                                break;
                            }
                            if (_7380 >= _7466)
                            {
                                _7381 = -1.0;
                                break;
                            }
                            float _7496 = (((float(_7380) + 1.0) - _7349) / _7473) * _7825;
                            float _7498 = 1.0 / mix(_7468, _7781.z, _7496);
                            float _7501 = (_7375 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7371)
                            {
                                _7383 = !_7373;
                            }
                            else
                            {
                                _7383 = false;
                            }
                            if (_7383)
                            {
                                _7384 = _7375 > 0.0;
                            }
                            else
                            {
                                _7384 = false;
                            }
                            if (_7384)
                            {
                                _7385 = _7376 < _7501;
                            }
                            else
                            {
                                _7385 = false;
                            }
                            if (_7385)
                            {
                                _7386 = _7501 < _7498;
                            }
                            else
                            {
                                _7386 = false;
                            }
                            if (_7386)
                            {
                                float _7531 = ((1.0 / _7501) - _7468) / _7477;
                                if (_7531 > _7377)
                                {
                                    _7387 = _7531 < _7496;
                                }
                                else
                                {
                                    _7387 = false;
                                }
                                if (_7387)
                                {
                                    _7381 = _7531;
                                    _7382 = _7501;
                                }
                                else
                                {
                                    _7381 = _7496;
                                    _7382 = _7498;
                                }
                            }
                            else
                            {
                                _7387 = _7386;
                                _7381 = _7496;
                                _7382 = _7498;
                            }
                            if (!_7387)
                            {
                                _7380++;
                            }
                            if ((_7381 * _7457) >= 1.5)
                            {
                                float _7553 = _7381;
                                vec2 _7555 = mix(_7455, _7781.xy, vec2(_7553));
                                vec4 _7835 = texelFetch(tex11, ivec2(int(_7555.x), int(_7555.y)), 0);
                                float _7837 = _7835.w;
                                float _7558 = _7382 - _7837;
                                if (_7558 > 0.0)
                                {
                                    _7388 = _7371;
                                }
                                else
                                {
                                    _7388 = false;
                                }
                                if (_7388)
                                {
                                    _7389 = _7558 < (SceneWater_1.gWaterSsr.params.y + abs(_7382 - _7376));
                                }
                                else
                                {
                                    _7389 = false;
                                }
                                if (_7389)
                                {
                                    float _7390 = _7377;
                                    float _7391 = _7381;
                                    int _7392 = 0;
                                    for (;;)
                                    {
                                        if (!(_7392 < 5))
                                        {
                                            break;
                                        }
                                        float _7589 = (_7390 + _7391) * 0.5;
                                        vec2 _7593 = mix(_7455, _7781.xy, vec2(_7589));
                                        if ((1.0 / mix(_7468, _7781.z, _7589)) > texelFetch(tex11, ivec2(int(_7593.x), int(_7593.y)), 0).w)
                                        {
                                            _7394 = _7390;
                                            _7395 = _7589;
                                        }
                                        else
                                        {
                                            _7394 = _7589;
                                            _7395 = _7391;
                                        }
                                        _7390 = _7394;
                                        _7391 = _7395;
                                        _7392++;
                                        continue;
                                    }
                                    float _7611 = 1.0 / mix(_7468, _7781.z, _7390);
                                    float _7614 = 1.0 / mix(_7468, _7781.z, _7391);
                                    vec2 _7619 = mix(_7455, _7781.xy, vec2(_7391));
                                    if ((_7614 - texelFetch(tex11, ivec2(int(_7619.x), int(_7619.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7614 - _7611)))
                                    {
                                        vec2 _7865 = mix(_7455, _7781.xy, vec2(_7390)) - vec2(0.5);
                                        vec2 _7866 = floor(_7865);
                                        vec2 _7867 = _7865 - _7866;
                                        vec2 _7869 = _7866 + vec2(0.5);
                                        vec2 _7871 = _7866 + vec2(1.5, 0.5);
                                        float _7873 = _7867.x;
                                        vec2 _7875 = _7866 + vec2(0.5, 1.5);
                                        vec2 _7877 = _7866 + vec2(1.5);
                                        float _7629 = _7611 - mix(mix(texelFetch(tex11, ivec2(int(_7869.x), int(_7869.y)), 0).w, texelFetch(tex11, ivec2(int(_7871.x), int(_7871.y)), 0).w, _7873), mix(texelFetch(tex11, ivec2(int(_7875.x), int(_7875.y)), 0).w, texelFetch(tex11, ivec2(int(_7877.x), int(_7877.y)), 0).w, _7873), _7867.y);
                                        vec2 _7933 = mix(_7455, _7781.xy, vec2(_7391)) - vec2(0.5);
                                        vec2 _7934 = floor(_7933);
                                        vec2 _7935 = _7933 - _7934;
                                        vec2 _7937 = _7934 + vec2(0.5);
                                        vec2 _7939 = _7934 + vec2(1.5, 0.5);
                                        float _7941 = _7935.x;
                                        vec2 _7943 = _7934 + vec2(0.5, 1.5);
                                        vec2 _7945 = _7934 + vec2(1.5);
                                        float _7634 = _7614 - mix(mix(texelFetch(tex11, ivec2(int(_7937.x), int(_7937.y)), 0).w, texelFetch(tex11, ivec2(int(_7939.x), int(_7939.y)), 0).w, _7941), mix(texelFetch(tex11, ivec2(int(_7943.x), int(_7943.y)), 0).w, texelFetch(tex11, ivec2(int(_7945.x), int(_7945.y)), 0).w, _7941), _7935.y);
                                        if (_7634 > _7629)
                                        {
                                            _7375 = max(_7390 + ((_7391 - _7390) * clamp((-_7629) / (_7634 - _7629), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7375 = _7391;
                                        }
                                        _7381 = _7375;
                                        break;
                                    }
                                }
                                bool _7654 = _7558 <= 0.0;
                                if (_7374)
                                {
                                    _7393 = _7654;
                                }
                                else
                                {
                                    _7393 = false;
                                }
                                _7374 = _7393;
                                _7375 = _7837;
                                _7371 = _7654;
                            }
                            if (_7374)
                            {
                                _7378 = _7381;
                            }
                            _7373 = _7387;
                            _7376 = _7382;
                            _7377 = _7381;
                            _7379++;
                            continue;
                        }
                        if (_7381 < 0.0)
                        {
                            float _8004 = _7311.z;
                            float _8005 = _7443.z - _8004;
                            float _7998;
                            if (abs(_8005) > 9.9999997473787516355514526367188e-05)
                            {
                                _7998 = clamp(((1.0 / mix(_7468, _7781.z, _7378)) - _8004) / _8005, 0.0, 1.0);
                            }
                            else
                            {
                                _7998 = _7378;
                            }
                            float _8015 = _7998 * _7372;
                            _20299 = _8015;
                            _20259 = _20295;
                            _20260 = _20296;
                            _20261 = _20297;
                            _20262 = _20298;
                            _20263 = _8015;
                            break;
                        }
                        vec2 _20324 = mix(_7455, _7781.xy, vec2(_7381));
                        float _20325 = 1.0 / mix(_7468, _7781.z, _7381);
                        float _8022 = _7311.z;
                        float _8023 = _7443.z - _8022;
                        float _8016;
                        if (abs(_8023) > 9.9999997473787516355514526367188e-05)
                        {
                            _8016 = clamp(((1.0 / mix(_7468, _7781.z, _7381)) - _8022) / _8023, 0.0, 1.0);
                        }
                        else
                        {
                            _8016 = _7381;
                        }
                        float _8033 = _8016 * _7372;
                        float _20326 = _8033;
                        float _20328 = _8033;
                        vec2 _7700 = min(_20324 - SceneWater_1.gWaterSsr.viewport.xy, _7453 - _20324) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7382 = clamp(min(_7700.x, _7700.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7382 = 1.0;
                        }
                        _20259 = _20324;
                        _20260 = _20325;
                        _20261 = _20326;
                        _20262 = ((_7382 * clamp((_7426 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20326 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7242));
                        _20263 = _20328;
                        break;
                    } while(false);
                    vec3 _20225;
                    bool _20226;
                    do
                    {
                        vec3 _20238 = _6677;
                        bool _20239 = false;
                        if (_20261 > 0.0)
                        {
                            vec3 _8047 = (_6934 + (_6677 * _20261)) - SceneWater_1.gWaterProbe.xyz;
                            float _8048 = length(_8047);
                            if (_8048 > 0.5)
                            {
                                vec3 _8052 = _8047 / vec3(_8048);
                                _20238 = _8052;
                                _20225 = _8052;
                                _20226 = _20239;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _8080;
                            do
                            {
                                vec3 _8081 = _6934;
                                int _8090 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_8090 == 1)
                                {
                                    vec3 _8100 = _8081;
                                    vec2 _8106 = abs(_8100.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _8111 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_8106.x, _8106.y));
                                    if (_8111 <= 0.0)
                                    {
                                        _8080 = _6677;
                                        break;
                                    }
                                    vec3 _8116 = _8081;
                                    _8116.z = clamp(_8116.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _8081 = _8116;
                                    float _8082;
                                    if (abs(_6677.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8082 = _6677.x;
                                    }
                                    else
                                    {
                                        _8082 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8083;
                                    if (abs(_6677.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8083 = _6677.y;
                                    }
                                    else
                                    {
                                        _8083 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8084;
                                    if (abs(_6677.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8084 = _6677.z;
                                    }
                                    else
                                    {
                                        _8084 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8141 = _8082;
                                    vec3 _8144 = vec3(_8141, _8083, _8084);
                                    vec3 _8151 = max((SceneWater_1.gWaterBoxMax.xyz - _8081) / _8144, (SceneWater_1.gWaterBoxMin.xyz - _8081) / _8144);
                                    float _8156 = min(_8151.x, min(_8151.y, _8151.z));
                                    if (_8156 <= 0.0)
                                    {
                                        _8080 = _6677;
                                        break;
                                    }
                                    vec3 _8164 = normalize((_8081 + (_6677 * _8156)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6677.z > 0.0)
                                    {
                                        _8082 = _8111 * clamp((_8164.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8082 = _8111;
                                    }
                                    _8080 = normalize(mix(_6677, _8164, vec3(_8082)));
                                    break;
                                }
                                if (_8090 == 2)
                                {
                                    vec3 _8188;
                                    do
                                    {
                                        vec3 _8192 = _8081 - SceneWater_1.gWaterProbe.xyz;
                                        float _8193 = dot(_8192, _6677);
                                        float _8196 = dot(_8192, _8192) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8196 >= 0.0)
                                        {
                                            _8188 = _6677;
                                            break;
                                        }
                                        _8188 = normalize(_8192 + (_6677 * ((-_8193) + sqrt(max((_8193 * _8193) - _8196, 0.0)))));
                                        break;
                                    } while(false);
                                    _8080 = _8188;
                                    break;
                                }
                                _8080 = _6677;
                                break;
                            } while(false);
                            _20238 = _8080;
                            _20225 = _8080;
                            _20226 = _20239;
                            break;
                        }
                        _8211 = false;
                        vec3 _8037;
                        bool _8212;
                        do
                        {
                            _8037 = _6677;
                            float _8362 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8226 = _6934 - SceneWater_1.gWaterProbe.xyz;
                            float _8228 = max(length(_8226), 0.5);
                            float _8213;
                            if (length(_8226) > 0.5)
                            {
                                _8213 = length(_8226) - textureLod(tex10, vec3(_8226.xzy), 0.0).w;
                            }
                            else
                            {
                                _8213 = -1.0;
                            }
                            float _8214;
                            if (_20263 > 0.0)
                            {
                                vec3 _8240 = _8226 + (_6677 * _20263);
                                vec3 _8393 = vec3(_8240.xzy);
                                vec3 _8395;
                                do
                                {
                                    vec3 _8399 = abs(_8393);
                                    float _8400 = _8399.x;
                                    float _8401 = _8399.y;
                                    float _8404 = max(_8400, max(_8401, _8399.z));
                                    vec3 _8406 = _8393 / vec3(_8404);
                                    vec3 _8421 = (((min(floor(((_8406 * 0.5) + vec3(0.5)) * _8362), vec3(_8362 - 1.0)) + vec3(0.5)) / vec3(_8362)) * 2.0) - vec3(1.0);
                                    if (_8400 >= _8404)
                                    {
                                        _8395 = vec3(_8406.x, _8421.yz);
                                        break;
                                    }
                                    if (_8401 >= _8404)
                                    {
                                        _8395 = vec3(_8421.x, _8406.y, _8421.z);
                                        break;
                                    }
                                    _8395 = vec3(_8421.xy, _8406.z);
                                    break;
                                } while(false);
                                _8213 = _20263;
                                _8214 = length(_8240) - textureLod(tex10, _8395, 0.0).w;
                            }
                            else
                            {
                                float _8237 = _8213;
                                _8213 = 0.0;
                                _8214 = _8237;
                            }
                            int _8215 = 1;
                            bool _8216;
                            float _8221;
                            vec3 _8459;
                            vec3 _8523;
                            for (;;)
                            {
                                bool _8245_ladder_break = false;
                                do
                                {
                                    if (!(_8215 <= 12))
                                    {
                                        _8245_ladder_break = true;
                                        break;
                                    }
                                    float _8254 = float(_8215) * 0.07916666567325592041015625;
                                    float _8257 = (_8228 * _8254) / (1.0 - _8254);
                                    if (_8257 <= _8213)
                                    {
                                        break;
                                    }
                                    vec3 _8263 = _8226 + (_6677 * _8257);
                                    vec3 _8457 = vec3(_8263.xzy);
                                    do
                                    {
                                        vec3 _8463 = abs(_8457);
                                        float _8464 = _8463.x;
                                        float _8465 = _8463.y;
                                        float _8468 = max(_8464, max(_8465, _8463.z));
                                        vec3 _8470 = _8457 / vec3(_8468);
                                        vec3 _8485 = (((min(floor(((_8470 * 0.5) + vec3(0.5)) * _8362), vec3(_8362 - 1.0)) + vec3(0.5)) / vec3(_8362)) * 2.0) - vec3(1.0);
                                        if (_8464 >= _8468)
                                        {
                                            _8459 = vec3(_8470.x, _8485.yz);
                                            break;
                                        }
                                        if (_8465 >= _8468)
                                        {
                                            _8459 = vec3(_8485.x, _8470.y, _8485.z);
                                            break;
                                        }
                                        _8459 = vec3(_8485.xy, _8470.z);
                                        break;
                                    } while(false);
                                    float _8451 = length(_8263) - textureLod(tex10, _8459, 0.0).w;
                                    if (_8451 >= 0.0)
                                    {
                                        _8216 = _8214 < 0.0;
                                    }
                                    else
                                    {
                                        _8216 = false;
                                    }
                                    if (_8216)
                                    {
                                        float _8217 = _8213;
                                        float _8218 = _8257;
                                        float _8219 = _8451;
                                        int _8220 = 0;
                                        for (;;)
                                        {
                                            if (!(_8220 < 5))
                                            {
                                                break;
                                            }
                                            float _8283 = _8218;
                                            float _8285 = (_8217 + _8283) * 0.5;
                                            vec3 _8287 = _8226 + (_6677 * _8285);
                                            vec3 _8521 = vec3(_8287.xzy);
                                            do
                                            {
                                                vec3 _8527 = abs(_8521);
                                                float _8528 = _8527.x;
                                                float _8529 = _8527.y;
                                                float _8532 = max(_8528, max(_8529, _8527.z));
                                                vec3 _8534 = _8521 / vec3(_8532);
                                                vec3 _8549 = (((min(floor(((_8534 * 0.5) + vec3(0.5)) * _8362), vec3(_8362 - 1.0)) + vec3(0.5)) / vec3(_8362)) * 2.0) - vec3(1.0);
                                                if (_8528 >= _8532)
                                                {
                                                    _8523 = vec3(_8534.x, _8549.yz);
                                                    break;
                                                }
                                                if (_8529 >= _8532)
                                                {
                                                    _8523 = vec3(_8549.x, _8534.y, _8549.z);
                                                    break;
                                                }
                                                _8523 = vec3(_8549.xy, _8534.z);
                                                break;
                                            } while(false);
                                            float _8515 = length(_8287) - textureLod(tex10, _8523, 0.0).w;
                                            if (_8515 >= 0.0)
                                            {
                                                _8218 = _8285;
                                                _8219 = _8515;
                                            }
                                            else
                                            {
                                                _8217 = _8285;
                                            }
                                            _8220++;
                                            continue;
                                        }
                                        vec3 _8301 = _8226 + (_6677 * _8218);
                                        if (_8219 <= ((0.5 + ((length(_8301) * 12.0) / _8362)) + (_8218 - _8217)))
                                        {
                                            vec3 _8316 = _8226 + (_6677 * _8217);
                                            float _8578 = length(_8316) - textureLod(tex10, vec3(_8316.xzy), 0.0).w;
                                            float _8593 = length(_8301) - textureLod(tex10, vec3(_8301.xzy), 0.0).w;
                                            if (_8593 > _8578)
                                            {
                                                _8221 = max(_8217 + ((_8218 - _8217) * clamp((-_8578) / (_8593 - _8578), -1.0, 2.0)), 0.5 * _8218);
                                            }
                                            else
                                            {
                                                _8221 = _8218;
                                            }
                                            _8037 = _8226 + (_6677 * _8221);
                                            _8211 = true;
                                            _8212 = true;
                                            _8245_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8213 = _8257;
                                    _8214 = _8451;
                                    break;
                                } while(false);
                                if (_8245_ladder_break)
                                {
                                    break;
                                }
                                _8215++;
                                continue;
                            }
                            if (_8211)
                            {
                                break;
                            }
                            _8211 = true;
                            _8212 = false;
                            break;
                        } while(false);
                        if (_8212)
                        {
                            vec3 _8067 = normalize(_8037);
                            _20238 = _8067;
                            _20225 = _8067;
                            _20226 = _20239;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20239 = true;
                            vec3 _8601;
                            do
                            {
                                vec3 _8605 = _6934 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8606 = dot(_8605, _6677);
                                float _8609 = dot(_8605, _8605) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8609 >= 0.0)
                                {
                                    _8601 = _6677;
                                    break;
                                }
                                _8601 = normalize(_8605 + (_6677 * ((-_8606) + sqrt(max((_8606 * _8606) - _8609, 0.0)))));
                                break;
                            } while(false);
                            _20238 = _8601;
                        }
                        _20225 = _20238;
                        _20226 = _20239;
                        break;
                    } while(false);
                    vec3 _8629 = vec3(_20225.xzy);
                    float _8644 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8646;
                    do
                    {
                        if (_20226)
                        {
                            _8646 = textureLod(tex14, _8629, _8644);
                            break;
                        }
                        _8646 = textureLod(tex10, _8629, _8644);
                        break;
                    } while(false);
                    vec3 _6678;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8666 = vec2(max(_7242, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20198 = _6677;
                        vec3 _20199 = _6710;
                        vec2 _20202 = _8666 * _8666;
                        vec3 _8673 = _6710 - (_6677 * dot(_6710, _6677));
                        float _8674 = length(_8673);
                        vec3 _8661;
                        if (_8674 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6677.z) < 0.89999997615814208984375)
                            {
                                _8661 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8661 = vec3(1.0, 0.0, 0.0);
                            }
                            _8661 = normalize(cross(cross(_6677, _8661), _6677));
                        }
                        else
                        {
                            _8661 = _8673 / vec3(_8674);
                        }
                        vec3 _8695 = cross(_6677, _8661);
                        int _6679 = 0;
                        _6678 = _8646.xyz;
                        vec3 _8705;
                        bool _8706;
                        vec3 _8707;
                        for (;;)
                        {
                            if (!(_6679 < 32))
                            {
                                break;
                            }
                            if (_6679 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8712 = SceneWater_1.gWaterLights.data[_6679].xyz - _6934;
                                float _8713 = length(_8712);
                                if (_8713 < 0.00999999977648258209228515625)
                                {
                                    _8705 = vec3(0.0);
                                    break;
                                }
                                vec3 _8718 = _8712 / vec3(_8713);
                                float _8720 = dot(_8718, _20198);
                                float _8724 = clamp(dot(_8718, _20199) * 20.0, 0.0, 1.0);
                                if (_8720 < 0.001000000047497451305389404296875)
                                {
                                    _8706 = true;
                                }
                                else
                                {
                                    _8706 = _8724 <= 0.0;
                                }
                                if (_8706)
                                {
                                    _8705 = vec3(0.0);
                                    break;
                                }
                                float _8736 = atan(SceneWater_1.gWaterLights.data[_6679].w / max(_8713, 5.0));
                                float _8737 = _8736 * _8736;
                                vec2 _8740 = _20202 + vec2(_8737);
                                vec2 _8747 = vec2(dot(_8718, _8695), dot(_8718, _8661)) / vec2(_8720);
                                float _8748 = _8747.x;
                                float _8750 = _8740.x;
                                float _8753 = _8747.y;
                                float _8755 = _8740.y;
                                float _8757 = (1.0 + ((_8748 * _8748) / _8750)) + ((_8753 * _8753) / _8755);
                                vec3 _8768 = SceneWater_1.gWaterLightColors.data[_6679].xyz * ((_8737 * _8724) / (((((sqrt(_8750 * _8755) * _8757) * _8757) * _8720) * _8720) * _8720));
                                if (max(_8768.x, max(_8768.y, _8768.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8705 = vec3(0.0);
                                    break;
                                }
                                vec3 _8777 = SceneWater_1.gWaterLights.data[_6679].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8778 = length(_8777);
                                if (_8778 > 0.00999999977648258209228515625)
                                {
                                    _8707 = _8768 * clamp(((textureLod(tex10, vec3((_8777 / vec3(_8778)).xzy), 0.0).w - _8778) / max(SceneWater_1.gWaterLightColors.data[_6679].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8707 = _8768;
                                }
                                _8705 = _8707;
                                break;
                            } while(false);
                            _6679++;
                            _6678 += _8705;
                            continue;
                        }
                    }
                    else
                    {
                        _6678 = _8646.xyz;
                    }
                    vec4 _8825;
                    do
                    {
                        if (_20262 <= 0.0)
                        {
                            _8825 = vec4(0.0);
                            break;
                        }
                        float _8842 = ((_7242 * SceneWater_1.gWaterSsr.fade.y) * _20261) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20260, 0.0500000007450580596923828125)));
                        vec3 _8826;
                        if (false)
                        {
                            float _8858 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8867 = clamp(log2(max(max(_8842, _8842 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8827 = 0;
                            _8826 = vec3(0.0);
                            vec3 _9124;
                            float _9279;
                            float _9296;
                            float _9313;
                            for (;;)
                            {
                                if (!(_8827 < 4))
                                {
                                    break;
                                }
                                vec2 _8888 = vec2(_20259.x, clamp(_20259.y + ((((float(_8827) + _7349) * 0.5) - 1.0) * _8842), SceneWater_1.gWaterSsr.viewport.y, _8858));
                                _9123 = false;
                                do
                                {
                                    float _9137 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20260, 0.0500000007450580596923828125)));
                                    vec2 _9140 = _8888 / SceneWater_1.gWaterSsr.target.xy;
                                    int _9125 = 0;
                                    float _9126 = _8867;
                                    float _9127 = 1.0;
                                    vec3 _9128 = vec3(0.0);
                                    vec2 _9142 = _8888 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_9125 < 8))
                                        {
                                            break;
                                        }
                                        if (_9126 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _9156 = _9126;
                                        vec4 _9157 = textureLod(tex11, _9140, _9156);
                                        float _9284 = (0.25 + (0.0500000007450580596923828125 * _20260)) + (exp2(_9156) * _9137);
                                        float _9286 = abs(_9157.w - _20260);
                                        if (_9286 < (2.0 * _9284))
                                        {
                                            _9279 = clamp(2.0 - (_9286 / _9284), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9279 = 0.0;
                                        }
                                        float _9164 = _9127;
                                        float _9165 = _9279 * _9164;
                                        vec3 _9169 = _9128 + (_9157.xyz * _9165);
                                        float _9171 = _9164 - _9165;
                                        if (_9171 <= 0.001000000047497451305389404296875)
                                        {
                                            _9123 = true;
                                            _9124 = _9169;
                                            break;
                                        }
                                        _9125++;
                                        _9126 -= 1.0;
                                        _9127 = _9171;
                                        _9128 = _9169;
                                        continue;
                                    }
                                    if (_9123)
                                    {
                                        break;
                                    }
                                    vec4 _9186 = textureLod(tex11, _9140, 0.0);
                                    vec4 _9129 = _9186;
                                    float _9301 = (0.25 + (0.0500000007450580596923828125 * _20260)) + _9137;
                                    float _9303 = abs(_9186.w - _20260);
                                    if (_9303 < (2.0 * _9301))
                                    {
                                        _9296 = clamp(2.0 - (_9303 / _9301), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9296 = 0.0;
                                    }
                                    if (_9296 < 1.0)
                                    {
                                        vec2 _9192 = floor(_9142);
                                        vec2 _9193 = _9142 - _9192;
                                        int _9130 = 0;
                                        vec3 _9132 = vec3(0.0);
                                        float _9131 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_9130 < 4))
                                            {
                                                break;
                                            }
                                            int _9202 = _9130;
                                            vec2 _9208 = vec2(float(_9202 & 1), float(_9202 >> 1));
                                            vec2 _9211 = (_9192 + _9208) + vec2(0.5);
                                            vec4 _9219 = texelFetch(tex11, ivec2(int(_9211.x), int(_9211.y)), 0);
                                            vec2 _9223 = mix(vec2(1.0) - _9193, _9193, _9208);
                                            float _9318 = (0.25 + (0.0500000007450580596923828125 * _20260)) + _9137;
                                            float _9320 = abs(_9219.w - _20260);
                                            if (_9320 < (2.0 * _9318))
                                            {
                                                _9313 = clamp(2.0 - (_9320 / _9318), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9313 = 0.0;
                                            }
                                            float _9229 = (_9223.x * _9223.y) * _9313;
                                            _9130++;
                                            _9132 += (_9219.xyz * _9229);
                                            _9131 += _9229;
                                            continue;
                                        }
                                        if (_9131 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9249 = _9129;
                                            vec3 _9252 = mix(_9132 / vec3(_9131), _9249.xyz, vec3(_9296));
                                            vec4 _20606 = _9249;
                                            _20606.x = _9252.x;
                                            _20606.y = _9252.y;
                                            _20606.z = _9252.z;
                                            _9129 = _20606;
                                        }
                                    }
                                    _9123 = true;
                                    _9124 = _9128 + (_9129.xyz * _9127);
                                    break;
                                } while(false);
                                _8827++;
                                _8826 += _9124;
                                continue;
                            }
                            _8826 *= vec3(0.25);
                        }
                        else
                        {
                            _8916 = false;
                            vec3 _8917;
                            do
                            {
                                float _8930 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20260, 0.0500000007450580596923828125)));
                                vec2 _8933 = _20259 / SceneWater_1.gWaterSsr.target.xy;
                                int _8918 = 0;
                                float _8919 = clamp(log2(max(_8842, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8920 = 1.0;
                                vec3 _8921 = vec3(0.0);
                                vec2 _8935 = _20259 - vec2(0.5);
                                float _9072;
                                for (;;)
                                {
                                    if (!(_8918 < 8))
                                    {
                                        break;
                                    }
                                    if (_8919 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8949 = _8919;
                                    vec4 _8950 = textureLod(tex11, _8933, _8949);
                                    float _9077 = (0.25 + (0.0500000007450580596923828125 * _20260)) + (exp2(_8949) * _8930);
                                    float _9079 = abs(_8950.w - _20260);
                                    if (_9079 < (2.0 * _9077))
                                    {
                                        _9072 = clamp(2.0 - (_9079 / _9077), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9072 = 0.0;
                                    }
                                    float _8957 = _8920;
                                    float _8958 = _9072 * _8957;
                                    vec3 _8962 = _8921 + (_8950.xyz * _8958);
                                    float _8964 = _8957 - _8958;
                                    if (_8964 <= 0.001000000047497451305389404296875)
                                    {
                                        _8916 = true;
                                        _8917 = _8962;
                                        break;
                                    }
                                    _8918++;
                                    _8919 -= 1.0;
                                    _8920 = _8964;
                                    _8921 = _8962;
                                    continue;
                                }
                                if (_8916)
                                {
                                    break;
                                }
                                vec4 _8979 = textureLod(tex11, _8933, 0.0);
                                vec4 _8922 = _8979;
                                float _9094 = (0.25 + (0.0500000007450580596923828125 * _20260)) + _8930;
                                float _9096 = abs(_8979.w - _20260);
                                float _9089;
                                if (_9096 < (2.0 * _9094))
                                {
                                    _9089 = clamp(2.0 - (_9096 / _9094), 0.0, 1.0);
                                }
                                else
                                {
                                    _9089 = 0.0;
                                }
                                if (_9089 < 1.0)
                                {
                                    vec2 _8985 = floor(_8935);
                                    vec2 _8986 = _8935 - _8985;
                                    int _8923 = 0;
                                    vec3 _8925 = vec3(0.0);
                                    float _8924 = 0.0;
                                    float _9106;
                                    for (;;)
                                    {
                                        if (!(_8923 < 4))
                                        {
                                            break;
                                        }
                                        int _8995 = _8923;
                                        vec2 _9001 = vec2(float(_8995 & 1), float(_8995 >> 1));
                                        vec2 _9004 = (_8985 + _9001) + vec2(0.5);
                                        vec4 _9012 = texelFetch(tex11, ivec2(int(_9004.x), int(_9004.y)), 0);
                                        vec2 _9016 = mix(vec2(1.0) - _8986, _8986, _9001);
                                        float _9111 = (0.25 + (0.0500000007450580596923828125 * _20260)) + _8930;
                                        float _9113 = abs(_9012.w - _20260);
                                        if (_9113 < (2.0 * _9111))
                                        {
                                            _9106 = clamp(2.0 - (_9113 / _9111), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9106 = 0.0;
                                        }
                                        float _9022 = (_9016.x * _9016.y) * _9106;
                                        _8923++;
                                        _8925 += (_9012.xyz * _9022);
                                        _8924 += _9022;
                                        continue;
                                    }
                                    if (_8924 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _9042 = _8922;
                                        vec3 _9045 = mix(_8925 / vec3(_8924), _9042.xyz, vec3(_9089));
                                        vec4 _20600 = _9042;
                                        _20600.x = _9045.x;
                                        _20600.y = _9045.y;
                                        _20600.z = _9045.z;
                                        _8922 = _20600;
                                    }
                                }
                                _8916 = true;
                                _8917 = _8921 + (_8922.xyz * _8920);
                                break;
                            } while(false);
                            _8826 = _8917;
                        }
                        _8825 = vec4(_8826, _20262);
                        break;
                    } while(false);
                    vec3 _9349;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9349 = _8825.xyz * _8825.w;
                            break;
                        }
                        _9349 = mix(_6678, _8825.xyz, vec3(_8825.w));
                        break;
                    } while(false);
                    float _6841 = 1.0 - clamp(dot(_6731, _6702), 0.0, 1.0);
                    float _6842 = _6841 * _6841;
                    float _6680;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6680 = 1.0;
                    }
                    else
                    {
                        _6680 = _5580.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6842) * _6842) * _6841), SceneWater_1.gWaterParams.y);
                    }
                    _5583 = max(_9349 - vec3(1.0), vec3(0.0)) * _6680;
                    vec3 _9405 = clamp(_9349, vec3(0.0), vec3(1.0));
                    vec3 _9373 = _9405 * 12.9200000762939453125;
                    vec3 _9377 = (pow(_9405, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9367;
                    if (_9405.x <= 0.003130800090730190277099609375)
                    {
                        _9367 = _9373.x;
                    }
                    else
                    {
                        _9367 = _9377.x;
                    }
                    float _9368;
                    if (_9405.y <= 0.003130800090730190277099609375)
                    {
                        _9368 = _9373.y;
                    }
                    else
                    {
                        _9368 = _9377.y;
                    }
                    float _9369;
                    if (_9405.z <= 0.003130800090730190277099609375)
                    {
                        _9369 = _9373.z;
                    }
                    else
                    {
                        _9369 = _9377.z;
                    }
                    _5580 = vec4(vec3(_9367, _9368, _9369), _6680);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6457 == 2)
                {
                    vec3 _9406;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9406 = vNormal.xyz;
                    }
                    else
                    {
                        _9406 = _5596;
                    }
                    if (dot(_9406, vView.xyz) > 0.0)
                    {
                        _9406 = -_9406;
                    }
                    vec3 _9610 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9646 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9650 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9654 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9655 = cross(_9650, _9654);
                    vec3 _9664 = vec3(dot(_9610, _9655), dot(_9610, cross(_9654, _9646)), dot(_9610, cross(_9646, _9650))) / vec3(dot(_9646, _9655));
                    vec3 _9431 = -vView.xyz;
                    vec3 _9755 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9759 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9763 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9764 = cross(_9759, _9763);
                    vec3 _9433 = normalize(vec3(dot(_9431, _9764), dot(_9431, cross(_9763, _9755)), dot(_9431, cross(_9755, _9759))) / vec3(dot(_9755, _9764)));
                    vec3 _9864 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9868 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9872 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9873 = cross(_9868, _9872);
                    vec3 _9436 = normalize(vec3(dot(_9406, _9873), dot(_9406, cross(_9872, _9864)), dot(_9406, cross(_9864, _9868))) / vec3(dot(_9864, _9873)));
                    vec3 _9441 = normalize(vec3(_9436.xy * 0.00999999977648258209228515625, _9436.z));
                    vec3 _9407;
                    if (abs(_9441.z) < 0.89999997615814208984375)
                    {
                        _9407 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9407 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9450 = normalize(cross(_9407, _9441));
                    vec2 _9454 = _6443 * SceneWater_1.gWaterParams.x;
                    vec3 _9462 = normalize((_9441 + (_9450 * _9454.x)) + (cross(_9441, _9450) * _9454.y));
                    vec3 _9464 = reflect(-_9433, _9462);
                    float _9465 = dot(_9464, _9441);
                    vec3 _9408;
                    if (_9465 < 0.0)
                    {
                        _9408 = normalize(_9464 - (_9441 * (2.0 * _9465)));
                    }
                    else
                    {
                        _9408 = _9464;
                    }
                    float _9972 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9993 = vec4(_9664, 1.0);
                    vec3 _10001 = vec3(dot(_9993, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9993, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9993, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _10040 = _10001 + (vec3(dot(_9441, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9441, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9441, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_10001.z))));
                    vec3 _9489 = normalize(vec3(dot(_9408, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9408, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9408, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _10078 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20001;
                    float _20002;
                    float _20003;
                    float _20004;
                    float _20005;
                    do
                    {
                        vec2 _20037 = vec2(0.0);
                        float _20038 = 0.0;
                        float _20039 = 0.0;
                        float _20040 = 0.0;
                        float _20041 = 0.0;
                        bool _10100;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _10100 = true;
                        }
                        else
                        {
                            _10100 = _9972 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_10100)
                        {
                            _10100 = true;
                        }
                        else
                        {
                            _10100 = _10040.z <= 0.0500000007450580596923828125;
                        }
                        if (_10100)
                        {
                            _20001 = _20037;
                            _20002 = _20038;
                            _20003 = _20039;
                            _20004 = _20040;
                            _20005 = _20041;
                            break;
                        }
                        float _10155 = _9489.z;
                        float _10101;
                        if (_10155 < 0.0)
                        {
                            _10101 = min(SceneWater_1.gWaterSsr.params.z, (_10040.z - 0.0500000007450580596923828125) / (-_10155));
                        }
                        else
                        {
                            _10101 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_10101 <= 0.0)
                        {
                            _20001 = _20037;
                            _20002 = _20038;
                            _20003 = _20039;
                            _20004 = _20040;
                            _20005 = _20041;
                            break;
                        }
                        vec3 _10172 = _10040 + (_9489 * _10101);
                        float _10461 = _10040.z;
                        vec3 _10482 = vec3((((vec2(((_10040.x * SceneWater_1.gWaterSsr.projection.x) / _10461) + SceneWater_1.gWaterSsr.projection.z, -(((_10040.y * SceneWater_1.gWaterSsr.projection.y) / _10461) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10461);
                        float _10489 = _10172.z;
                        vec3 _10510 = vec3((((vec2(((_10172.x * SceneWater_1.gWaterSsr.projection.x) / _10489) + SceneWater_1.gWaterSsr.projection.z, -(((_10172.y * SceneWater_1.gWaterSsr.projection.y) / _10489) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10489);
                        vec2 _10182 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10184 = _10482.xy;
                        vec2 _10185 = _10510.xy - _10184;
                        float _10186 = length(_10185);
                        float _10514 = _10185.x;
                        float _10511;
                        if (_10514 > 0.0)
                        {
                            _10511 = min(1.0, (_10182.x - _10482.x) / _10514);
                        }
                        else
                        {
                            if (_10514 < 0.0)
                            {
                                _10511 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10482.x) / _10514);
                            }
                            else
                            {
                                _10511 = 1.0;
                            }
                        }
                        float _10533 = _10185.y;
                        if (_10533 > 0.0)
                        {
                            _10511 = min(_10511, (_10182.y - _10482.y) / _10533);
                        }
                        else
                        {
                            if (_10533 < 0.0)
                            {
                                _10511 = min(_10511, (SceneWater_1.gWaterSsr.viewport.y - _10482.y) / _10533);
                            }
                        }
                        float _10554 = max(_10511, 0.0);
                        if ((_10186 * _10554) < 1.5)
                        {
                            _20001 = _20037;
                            _20002 = _20038;
                            _20003 = _20039;
                            _20004 = _20040;
                            _20005 = _20041;
                            break;
                        }
                        int _10195 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _10104 = -1.0;
                        _10100 = true;
                        bool _10102 = false;
                        float _10105 = _10040.z;
                        float _10106 = 0.0;
                        bool _10103 = true;
                        float _10107 = 0.0;
                        int _10108 = 0;
                        int _10109 = 0;
                        float _10197 = _10482.z;
                        float _10202 = float(_10195);
                        float _10206 = _10510.z - _10197;
                        float _10110;
                        float _10111;
                        bool _10112;
                        bool _10113;
                        bool _10114;
                        bool _10115;
                        bool _10116;
                        bool _10117;
                        bool _10118;
                        bool _10122;
                        float _10123;
                        float _10124;
                        for (;;)
                        {
                            if (!(_10108 < 128))
                            {
                                _10110 = -1.0;
                                break;
                            }
                            if (_10109 >= _10195)
                            {
                                _10110 = -1.0;
                                break;
                            }
                            float _10225 = (((float(_10109) + 1.0) - _10078) / _10202) * _10554;
                            float _10227 = 1.0 / mix(_10197, _10510.z, _10225);
                            float _10230 = (_10104 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_10100)
                            {
                                _10112 = !_10102;
                            }
                            else
                            {
                                _10112 = false;
                            }
                            if (_10112)
                            {
                                _10113 = _10104 > 0.0;
                            }
                            else
                            {
                                _10113 = false;
                            }
                            if (_10113)
                            {
                                _10114 = _10105 < _10230;
                            }
                            else
                            {
                                _10114 = false;
                            }
                            if (_10114)
                            {
                                _10115 = _10230 < _10227;
                            }
                            else
                            {
                                _10115 = false;
                            }
                            if (_10115)
                            {
                                float _10260 = ((1.0 / _10230) - _10197) / _10206;
                                if (_10260 > _10106)
                                {
                                    _10116 = _10260 < _10225;
                                }
                                else
                                {
                                    _10116 = false;
                                }
                                if (_10116)
                                {
                                    _10110 = _10260;
                                    _10111 = _10230;
                                }
                                else
                                {
                                    _10110 = _10225;
                                    _10111 = _10227;
                                }
                            }
                            else
                            {
                                _10116 = _10115;
                                _10110 = _10225;
                                _10111 = _10227;
                            }
                            if (!_10116)
                            {
                                _10109++;
                            }
                            if ((_10110 * _10186) >= 1.5)
                            {
                                float _10282 = _10110;
                                vec2 _10284 = mix(_10184, _10510.xy, vec2(_10282));
                                vec4 _10564 = texelFetch(tex11, ivec2(int(_10284.x), int(_10284.y)), 0);
                                float _10566 = _10564.w;
                                float _10287 = _10111 - _10566;
                                if (_10287 > 0.0)
                                {
                                    _10117 = _10100;
                                }
                                else
                                {
                                    _10117 = false;
                                }
                                if (_10117)
                                {
                                    _10118 = _10287 < (SceneWater_1.gWaterSsr.params.y + abs(_10111 - _10105));
                                }
                                else
                                {
                                    _10118 = false;
                                }
                                if (_10118)
                                {
                                    float _10119 = _10106;
                                    float _10120 = _10110;
                                    int _10121 = 0;
                                    for (;;)
                                    {
                                        if (!(_10121 < 5))
                                        {
                                            break;
                                        }
                                        float _10318 = (_10119 + _10120) * 0.5;
                                        vec2 _10322 = mix(_10184, _10510.xy, vec2(_10318));
                                        if ((1.0 / mix(_10197, _10510.z, _10318)) > texelFetch(tex11, ivec2(int(_10322.x), int(_10322.y)), 0).w)
                                        {
                                            _10123 = _10119;
                                            _10124 = _10318;
                                        }
                                        else
                                        {
                                            _10123 = _10318;
                                            _10124 = _10120;
                                        }
                                        _10119 = _10123;
                                        _10120 = _10124;
                                        _10121++;
                                        continue;
                                    }
                                    float _10340 = 1.0 / mix(_10197, _10510.z, _10119);
                                    float _10343 = 1.0 / mix(_10197, _10510.z, _10120);
                                    vec2 _10348 = mix(_10184, _10510.xy, vec2(_10120));
                                    if ((_10343 - texelFetch(tex11, ivec2(int(_10348.x), int(_10348.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10343 - _10340)))
                                    {
                                        vec2 _10594 = mix(_10184, _10510.xy, vec2(_10119)) - vec2(0.5);
                                        vec2 _10595 = floor(_10594);
                                        vec2 _10596 = _10594 - _10595;
                                        vec2 _10598 = _10595 + vec2(0.5);
                                        vec2 _10600 = _10595 + vec2(1.5, 0.5);
                                        float _10602 = _10596.x;
                                        vec2 _10604 = _10595 + vec2(0.5, 1.5);
                                        vec2 _10606 = _10595 + vec2(1.5);
                                        float _10358 = _10340 - mix(mix(texelFetch(tex11, ivec2(int(_10598.x), int(_10598.y)), 0).w, texelFetch(tex11, ivec2(int(_10600.x), int(_10600.y)), 0).w, _10602), mix(texelFetch(tex11, ivec2(int(_10604.x), int(_10604.y)), 0).w, texelFetch(tex11, ivec2(int(_10606.x), int(_10606.y)), 0).w, _10602), _10596.y);
                                        vec2 _10662 = mix(_10184, _10510.xy, vec2(_10120)) - vec2(0.5);
                                        vec2 _10663 = floor(_10662);
                                        vec2 _10664 = _10662 - _10663;
                                        vec2 _10666 = _10663 + vec2(0.5);
                                        vec2 _10668 = _10663 + vec2(1.5, 0.5);
                                        float _10670 = _10664.x;
                                        vec2 _10672 = _10663 + vec2(0.5, 1.5);
                                        vec2 _10674 = _10663 + vec2(1.5);
                                        float _10363 = _10343 - mix(mix(texelFetch(tex11, ivec2(int(_10666.x), int(_10666.y)), 0).w, texelFetch(tex11, ivec2(int(_10668.x), int(_10668.y)), 0).w, _10670), mix(texelFetch(tex11, ivec2(int(_10672.x), int(_10672.y)), 0).w, texelFetch(tex11, ivec2(int(_10674.x), int(_10674.y)), 0).w, _10670), _10664.y);
                                        if (_10363 > _10358)
                                        {
                                            _10104 = max(_10119 + ((_10120 - _10119) * clamp((-_10358) / (_10363 - _10358), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _10104 = _10120;
                                        }
                                        _10110 = _10104;
                                        break;
                                    }
                                }
                                bool _10383 = _10287 <= 0.0;
                                if (_10103)
                                {
                                    _10122 = _10383;
                                }
                                else
                                {
                                    _10122 = false;
                                }
                                _10103 = _10122;
                                _10104 = _10566;
                                _10100 = _10383;
                            }
                            if (_10103)
                            {
                                _10107 = _10110;
                            }
                            _10102 = _10116;
                            _10105 = _10111;
                            _10106 = _10110;
                            _10108++;
                            continue;
                        }
                        if (_10110 < 0.0)
                        {
                            float _10733 = _10040.z;
                            float _10734 = _10172.z - _10733;
                            float _10727;
                            if (abs(_10734) > 9.9999997473787516355514526367188e-05)
                            {
                                _10727 = clamp(((1.0 / mix(_10197, _10510.z, _10107)) - _10733) / _10734, 0.0, 1.0);
                            }
                            else
                            {
                                _10727 = _10107;
                            }
                            float _10744 = _10727 * _10101;
                            _20041 = _10744;
                            _20001 = _20037;
                            _20002 = _20038;
                            _20003 = _20039;
                            _20004 = _20040;
                            _20005 = _10744;
                            break;
                        }
                        vec2 _20066 = mix(_10184, _10510.xy, vec2(_10110));
                        float _20067 = 1.0 / mix(_10197, _10510.z, _10110);
                        float _10751 = _10040.z;
                        float _10752 = _10172.z - _10751;
                        float _10745;
                        if (abs(_10752) > 9.9999997473787516355514526367188e-05)
                        {
                            _10745 = clamp(((1.0 / mix(_10197, _10510.z, _10110)) - _10751) / _10752, 0.0, 1.0);
                        }
                        else
                        {
                            _10745 = _10110;
                        }
                        float _10762 = _10745 * _10101;
                        float _20068 = _10762;
                        float _20070 = _10762;
                        vec2 _10429 = min(_20066 - SceneWater_1.gWaterSsr.viewport.xy, _10182 - _20066) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _10111 = clamp(min(_10429.x, _10429.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _10111 = 1.0;
                        }
                        _20001 = _20066;
                        _20002 = _20067;
                        _20003 = _20068;
                        _20004 = ((_10111 * clamp((_10155 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20068 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9972));
                        _20005 = _20070;
                        break;
                    } while(false);
                    vec3 _19967;
                    bool _19968;
                    do
                    {
                        vec3 _19980 = _9408;
                        bool _19981 = false;
                        if (_20003 > 0.0)
                        {
                            vec3 _10776 = (_9664 + (_9408 * _20003)) - SceneWater_1.gWaterProbe.xyz;
                            float _10777 = length(_10776);
                            if (_10777 > 0.5)
                            {
                                vec3 _10781 = _10776 / vec3(_10777);
                                _19980 = _10781;
                                _19967 = _10781;
                                _19968 = _19981;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10809;
                            do
                            {
                                vec3 _10810 = _9664;
                                int _10819 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10819 == 1)
                                {
                                    vec3 _10829 = _10810;
                                    vec2 _10835 = abs(_10829.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10840 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10835.x, _10835.y));
                                    if (_10840 <= 0.0)
                                    {
                                        _10809 = _9408;
                                        break;
                                    }
                                    vec3 _10845 = _10810;
                                    _10845.z = clamp(_10845.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10810 = _10845;
                                    float _10811;
                                    if (abs(_9408.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10811 = _9408.x;
                                    }
                                    else
                                    {
                                        _10811 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10812;
                                    if (abs(_9408.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10812 = _9408.y;
                                    }
                                    else
                                    {
                                        _10812 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10813;
                                    if (abs(_9408.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10813 = _9408.z;
                                    }
                                    else
                                    {
                                        _10813 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10870 = _10811;
                                    vec3 _10873 = vec3(_10870, _10812, _10813);
                                    vec3 _10880 = max((SceneWater_1.gWaterBoxMax.xyz - _10810) / _10873, (SceneWater_1.gWaterBoxMin.xyz - _10810) / _10873);
                                    float _10885 = min(_10880.x, min(_10880.y, _10880.z));
                                    if (_10885 <= 0.0)
                                    {
                                        _10809 = _9408;
                                        break;
                                    }
                                    vec3 _10893 = normalize((_10810 + (_9408 * _10885)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9408.z > 0.0)
                                    {
                                        _10811 = _10840 * clamp((_10893.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10811 = _10840;
                                    }
                                    _10809 = normalize(mix(_9408, _10893, vec3(_10811)));
                                    break;
                                }
                                if (_10819 == 2)
                                {
                                    vec3 _10917;
                                    do
                                    {
                                        vec3 _10921 = _10810 - SceneWater_1.gWaterProbe.xyz;
                                        float _10922 = dot(_10921, _9408);
                                        float _10925 = dot(_10921, _10921) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10925 >= 0.0)
                                        {
                                            _10917 = _9408;
                                            break;
                                        }
                                        _10917 = normalize(_10921 + (_9408 * ((-_10922) + sqrt(max((_10922 * _10922) - _10925, 0.0)))));
                                        break;
                                    } while(false);
                                    _10809 = _10917;
                                    break;
                                }
                                _10809 = _9408;
                                break;
                            } while(false);
                            _19980 = _10809;
                            _19967 = _10809;
                            _19968 = _19981;
                            break;
                        }
                        _10940 = false;
                        vec3 _10766;
                        bool _10941;
                        do
                        {
                            _10766 = _9408;
                            float _11091 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10955 = _9664 - SceneWater_1.gWaterProbe.xyz;
                            float _10957 = max(length(_10955), 0.5);
                            float _10942;
                            if (length(_10955) > 0.5)
                            {
                                _10942 = length(_10955) - textureLod(tex10, vec3(_10955.xzy), 0.0).w;
                            }
                            else
                            {
                                _10942 = -1.0;
                            }
                            float _10943;
                            if (_20005 > 0.0)
                            {
                                vec3 _10969 = _10955 + (_9408 * _20005);
                                vec3 _11122 = vec3(_10969.xzy);
                                vec3 _11124;
                                do
                                {
                                    vec3 _11128 = abs(_11122);
                                    float _11129 = _11128.x;
                                    float _11130 = _11128.y;
                                    float _11133 = max(_11129, max(_11130, _11128.z));
                                    vec3 _11135 = _11122 / vec3(_11133);
                                    vec3 _11150 = (((min(floor(((_11135 * 0.5) + vec3(0.5)) * _11091), vec3(_11091 - 1.0)) + vec3(0.5)) / vec3(_11091)) * 2.0) - vec3(1.0);
                                    if (_11129 >= _11133)
                                    {
                                        _11124 = vec3(_11135.x, _11150.yz);
                                        break;
                                    }
                                    if (_11130 >= _11133)
                                    {
                                        _11124 = vec3(_11150.x, _11135.y, _11150.z);
                                        break;
                                    }
                                    _11124 = vec3(_11150.xy, _11135.z);
                                    break;
                                } while(false);
                                _10942 = _20005;
                                _10943 = length(_10969) - textureLod(tex10, _11124, 0.0).w;
                            }
                            else
                            {
                                float _10966 = _10942;
                                _10942 = 0.0;
                                _10943 = _10966;
                            }
                            int _10944 = 1;
                            bool _10945;
                            float _10950;
                            vec3 _11188;
                            vec3 _11252;
                            for (;;)
                            {
                                bool _10974_ladder_break = false;
                                do
                                {
                                    if (!(_10944 <= 12))
                                    {
                                        _10974_ladder_break = true;
                                        break;
                                    }
                                    float _10983 = float(_10944) * 0.07916666567325592041015625;
                                    float _10986 = (_10957 * _10983) / (1.0 - _10983);
                                    if (_10986 <= _10942)
                                    {
                                        break;
                                    }
                                    vec3 _10992 = _10955 + (_9408 * _10986);
                                    vec3 _11186 = vec3(_10992.xzy);
                                    do
                                    {
                                        vec3 _11192 = abs(_11186);
                                        float _11193 = _11192.x;
                                        float _11194 = _11192.y;
                                        float _11197 = max(_11193, max(_11194, _11192.z));
                                        vec3 _11199 = _11186 / vec3(_11197);
                                        vec3 _11214 = (((min(floor(((_11199 * 0.5) + vec3(0.5)) * _11091), vec3(_11091 - 1.0)) + vec3(0.5)) / vec3(_11091)) * 2.0) - vec3(1.0);
                                        if (_11193 >= _11197)
                                        {
                                            _11188 = vec3(_11199.x, _11214.yz);
                                            break;
                                        }
                                        if (_11194 >= _11197)
                                        {
                                            _11188 = vec3(_11214.x, _11199.y, _11214.z);
                                            break;
                                        }
                                        _11188 = vec3(_11214.xy, _11199.z);
                                        break;
                                    } while(false);
                                    float _11180 = length(_10992) - textureLod(tex10, _11188, 0.0).w;
                                    if (_11180 >= 0.0)
                                    {
                                        _10945 = _10943 < 0.0;
                                    }
                                    else
                                    {
                                        _10945 = false;
                                    }
                                    if (_10945)
                                    {
                                        float _10946 = _10942;
                                        float _10947 = _10986;
                                        float _10948 = _11180;
                                        int _10949 = 0;
                                        for (;;)
                                        {
                                            if (!(_10949 < 5))
                                            {
                                                break;
                                            }
                                            float _11012 = _10947;
                                            float _11014 = (_10946 + _11012) * 0.5;
                                            vec3 _11016 = _10955 + (_9408 * _11014);
                                            vec3 _11250 = vec3(_11016.xzy);
                                            do
                                            {
                                                vec3 _11256 = abs(_11250);
                                                float _11257 = _11256.x;
                                                float _11258 = _11256.y;
                                                float _11261 = max(_11257, max(_11258, _11256.z));
                                                vec3 _11263 = _11250 / vec3(_11261);
                                                vec3 _11278 = (((min(floor(((_11263 * 0.5) + vec3(0.5)) * _11091), vec3(_11091 - 1.0)) + vec3(0.5)) / vec3(_11091)) * 2.0) - vec3(1.0);
                                                if (_11257 >= _11261)
                                                {
                                                    _11252 = vec3(_11263.x, _11278.yz);
                                                    break;
                                                }
                                                if (_11258 >= _11261)
                                                {
                                                    _11252 = vec3(_11278.x, _11263.y, _11278.z);
                                                    break;
                                                }
                                                _11252 = vec3(_11278.xy, _11263.z);
                                                break;
                                            } while(false);
                                            float _11244 = length(_11016) - textureLod(tex10, _11252, 0.0).w;
                                            if (_11244 >= 0.0)
                                            {
                                                _10947 = _11014;
                                                _10948 = _11244;
                                            }
                                            else
                                            {
                                                _10946 = _11014;
                                            }
                                            _10949++;
                                            continue;
                                        }
                                        vec3 _11030 = _10955 + (_9408 * _10947);
                                        if (_10948 <= ((0.5 + ((length(_11030) * 12.0) / _11091)) + (_10947 - _10946)))
                                        {
                                            vec3 _11045 = _10955 + (_9408 * _10946);
                                            float _11307 = length(_11045) - textureLod(tex10, vec3(_11045.xzy), 0.0).w;
                                            float _11322 = length(_11030) - textureLod(tex10, vec3(_11030.xzy), 0.0).w;
                                            if (_11322 > _11307)
                                            {
                                                _10950 = max(_10946 + ((_10947 - _10946) * clamp((-_11307) / (_11322 - _11307), -1.0, 2.0)), 0.5 * _10947);
                                            }
                                            else
                                            {
                                                _10950 = _10947;
                                            }
                                            _10766 = _10955 + (_9408 * _10950);
                                            _10940 = true;
                                            _10941 = true;
                                            _10974_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10942 = _10986;
                                    _10943 = _11180;
                                    break;
                                } while(false);
                                if (_10974_ladder_break)
                                {
                                    break;
                                }
                                _10944++;
                                continue;
                            }
                            if (_10940)
                            {
                                break;
                            }
                            _10940 = true;
                            _10941 = false;
                            break;
                        } while(false);
                        if (_10941)
                        {
                            vec3 _10796 = normalize(_10766);
                            _19980 = _10796;
                            _19967 = _10796;
                            _19968 = _19981;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19981 = true;
                            vec3 _11330;
                            do
                            {
                                vec3 _11334 = _9664 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11335 = dot(_11334, _9408);
                                float _11338 = dot(_11334, _11334) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11338 >= 0.0)
                                {
                                    _11330 = _9408;
                                    break;
                                }
                                _11330 = normalize(_11334 + (_9408 * ((-_11335) + sqrt(max((_11335 * _11335) - _11338, 0.0)))));
                                break;
                            } while(false);
                            _19980 = _11330;
                        }
                        _19967 = _19980;
                        _19968 = _19981;
                        break;
                    } while(false);
                    vec3 _11358 = vec3(_19967.xzy);
                    float _11373 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11375;
                    do
                    {
                        if (_19968)
                        {
                            _11375 = textureLod(tex14, _11358, _11373);
                            break;
                        }
                        _11375 = textureLod(tex10, _11358, _11373);
                        break;
                    } while(false);
                    vec3 _9409;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11395 = vec2(max(_9972, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19940 = _9408;
                        vec3 _19941 = _9441;
                        vec2 _19944 = _11395 * _11395;
                        vec3 _11402 = _9441 - (_9408 * dot(_9441, _9408));
                        float _11403 = length(_11402);
                        vec3 _11390;
                        if (_11403 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9408.z) < 0.89999997615814208984375)
                            {
                                _11390 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11390 = vec3(1.0, 0.0, 0.0);
                            }
                            _11390 = normalize(cross(cross(_9408, _11390), _9408));
                        }
                        else
                        {
                            _11390 = _11402 / vec3(_11403);
                        }
                        vec3 _11424 = cross(_9408, _11390);
                        int _9410 = 0;
                        _9409 = _11375.xyz;
                        vec3 _11434;
                        bool _11435;
                        vec3 _11436;
                        for (;;)
                        {
                            if (!(_9410 < 32))
                            {
                                break;
                            }
                            if (_9410 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11441 = SceneWater_1.gWaterLights.data[_9410].xyz - _9664;
                                float _11442 = length(_11441);
                                if (_11442 < 0.00999999977648258209228515625)
                                {
                                    _11434 = vec3(0.0);
                                    break;
                                }
                                vec3 _11447 = _11441 / vec3(_11442);
                                float _11449 = dot(_11447, _19940);
                                float _11453 = clamp(dot(_11447, _19941) * 20.0, 0.0, 1.0);
                                if (_11449 < 0.001000000047497451305389404296875)
                                {
                                    _11435 = true;
                                }
                                else
                                {
                                    _11435 = _11453 <= 0.0;
                                }
                                if (_11435)
                                {
                                    _11434 = vec3(0.0);
                                    break;
                                }
                                float _11465 = atan(SceneWater_1.gWaterLights.data[_9410].w / max(_11442, 5.0));
                                float _11466 = _11465 * _11465;
                                vec2 _11469 = _19944 + vec2(_11466);
                                vec2 _11476 = vec2(dot(_11447, _11424), dot(_11447, _11390)) / vec2(_11449);
                                float _11477 = _11476.x;
                                float _11479 = _11469.x;
                                float _11482 = _11476.y;
                                float _11484 = _11469.y;
                                float _11486 = (1.0 + ((_11477 * _11477) / _11479)) + ((_11482 * _11482) / _11484);
                                vec3 _11497 = SceneWater_1.gWaterLightColors.data[_9410].xyz * ((_11466 * _11453) / (((((sqrt(_11479 * _11484) * _11486) * _11486) * _11449) * _11449) * _11449));
                                if (max(_11497.x, max(_11497.y, _11497.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11434 = vec3(0.0);
                                    break;
                                }
                                vec3 _11506 = SceneWater_1.gWaterLights.data[_9410].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11507 = length(_11506);
                                if (_11507 > 0.00999999977648258209228515625)
                                {
                                    _11436 = _11497 * clamp(((textureLod(tex10, vec3((_11506 / vec3(_11507)).xzy), 0.0).w - _11507) / max(SceneWater_1.gWaterLightColors.data[_9410].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11436 = _11497;
                                }
                                _11434 = _11436;
                                break;
                            } while(false);
                            _9410++;
                            _9409 += _11434;
                            continue;
                        }
                    }
                    else
                    {
                        _9409 = _11375.xyz;
                    }
                    vec4 _11554;
                    do
                    {
                        if (_20004 <= 0.0)
                        {
                            _11554 = vec4(0.0);
                            break;
                        }
                        float _11571 = ((_9972 * SceneWater_1.gWaterSsr.fade.y) * _20003) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20002, 0.0500000007450580596923828125)));
                        vec3 _11555;
                        if (false)
                        {
                            float _11587 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11596 = clamp(log2(max(max(_11571, _11571 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11556 = 0;
                            _11555 = vec3(0.0);
                            vec3 _11853;
                            float _12008;
                            float _12025;
                            float _12042;
                            for (;;)
                            {
                                if (!(_11556 < 4))
                                {
                                    break;
                                }
                                vec2 _11617 = vec2(_20001.x, clamp(_20001.y + ((((float(_11556) + _10078) * 0.5) - 1.0) * _11571), SceneWater_1.gWaterSsr.viewport.y, _11587));
                                _11852 = false;
                                do
                                {
                                    float _11866 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20002, 0.0500000007450580596923828125)));
                                    vec2 _11869 = _11617 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11854 = 0;
                                    float _11855 = _11596;
                                    float _11856 = 1.0;
                                    vec3 _11857 = vec3(0.0);
                                    vec2 _11871 = _11617 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11854 < 8))
                                        {
                                            break;
                                        }
                                        if (_11855 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11885 = _11855;
                                        vec4 _11886 = textureLod(tex11, _11869, _11885);
                                        float _12013 = (0.25 + (0.0500000007450580596923828125 * _20002)) + (exp2(_11885) * _11866);
                                        float _12015 = abs(_11886.w - _20002);
                                        if (_12015 < (2.0 * _12013))
                                        {
                                            _12008 = clamp(2.0 - (_12015 / _12013), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12008 = 0.0;
                                        }
                                        float _11893 = _11856;
                                        float _11894 = _12008 * _11893;
                                        vec3 _11898 = _11857 + (_11886.xyz * _11894);
                                        float _11900 = _11893 - _11894;
                                        if (_11900 <= 0.001000000047497451305389404296875)
                                        {
                                            _11852 = true;
                                            _11853 = _11898;
                                            break;
                                        }
                                        _11854++;
                                        _11855 -= 1.0;
                                        _11856 = _11900;
                                        _11857 = _11898;
                                        continue;
                                    }
                                    if (_11852)
                                    {
                                        break;
                                    }
                                    vec4 _11915 = textureLod(tex11, _11869, 0.0);
                                    vec4 _11858 = _11915;
                                    float _12030 = (0.25 + (0.0500000007450580596923828125 * _20002)) + _11866;
                                    float _12032 = abs(_11915.w - _20002);
                                    if (_12032 < (2.0 * _12030))
                                    {
                                        _12025 = clamp(2.0 - (_12032 / _12030), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12025 = 0.0;
                                    }
                                    if (_12025 < 1.0)
                                    {
                                        vec2 _11921 = floor(_11871);
                                        vec2 _11922 = _11871 - _11921;
                                        int _11859 = 0;
                                        vec3 _11861 = vec3(0.0);
                                        float _11860 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11859 < 4))
                                            {
                                                break;
                                            }
                                            int _11931 = _11859;
                                            vec2 _11937 = vec2(float(_11931 & 1), float(_11931 >> 1));
                                            vec2 _11940 = (_11921 + _11937) + vec2(0.5);
                                            vec4 _11948 = texelFetch(tex11, ivec2(int(_11940.x), int(_11940.y)), 0);
                                            vec2 _11952 = mix(vec2(1.0) - _11922, _11922, _11937);
                                            float _12047 = (0.25 + (0.0500000007450580596923828125 * _20002)) + _11866;
                                            float _12049 = abs(_11948.w - _20002);
                                            if (_12049 < (2.0 * _12047))
                                            {
                                                _12042 = clamp(2.0 - (_12049 / _12047), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _12042 = 0.0;
                                            }
                                            float _11958 = (_11952.x * _11952.y) * _12042;
                                            _11859++;
                                            _11861 += (_11948.xyz * _11958);
                                            _11860 += _11958;
                                            continue;
                                        }
                                        if (_11860 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11978 = _11858;
                                            vec3 _11981 = mix(_11861 / vec3(_11860), _11978.xyz, vec3(_12025));
                                            vec4 _20620 = _11978;
                                            _20620.x = _11981.x;
                                            _20620.y = _11981.y;
                                            _20620.z = _11981.z;
                                            _11858 = _20620;
                                        }
                                    }
                                    _11852 = true;
                                    _11853 = _11857 + (_11858.xyz * _11856);
                                    break;
                                } while(false);
                                _11556++;
                                _11555 += _11853;
                                continue;
                            }
                            _11555 *= vec3(0.25);
                        }
                        else
                        {
                            _11645 = false;
                            vec3 _11646;
                            do
                            {
                                float _11659 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20002, 0.0500000007450580596923828125)));
                                vec2 _11662 = _20001 / SceneWater_1.gWaterSsr.target.xy;
                                int _11647 = 0;
                                float _11648 = clamp(log2(max(_11571, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11649 = 1.0;
                                vec3 _11650 = vec3(0.0);
                                vec2 _11664 = _20001 - vec2(0.5);
                                float _11801;
                                for (;;)
                                {
                                    if (!(_11647 < 8))
                                    {
                                        break;
                                    }
                                    if (_11648 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11678 = _11648;
                                    vec4 _11679 = textureLod(tex11, _11662, _11678);
                                    float _11806 = (0.25 + (0.0500000007450580596923828125 * _20002)) + (exp2(_11678) * _11659);
                                    float _11808 = abs(_11679.w - _20002);
                                    if (_11808 < (2.0 * _11806))
                                    {
                                        _11801 = clamp(2.0 - (_11808 / _11806), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11801 = 0.0;
                                    }
                                    float _11686 = _11649;
                                    float _11687 = _11801 * _11686;
                                    vec3 _11691 = _11650 + (_11679.xyz * _11687);
                                    float _11693 = _11686 - _11687;
                                    if (_11693 <= 0.001000000047497451305389404296875)
                                    {
                                        _11645 = true;
                                        _11646 = _11691;
                                        break;
                                    }
                                    _11647++;
                                    _11648 -= 1.0;
                                    _11649 = _11693;
                                    _11650 = _11691;
                                    continue;
                                }
                                if (_11645)
                                {
                                    break;
                                }
                                vec4 _11708 = textureLod(tex11, _11662, 0.0);
                                vec4 _11651 = _11708;
                                float _11823 = (0.25 + (0.0500000007450580596923828125 * _20002)) + _11659;
                                float _11825 = abs(_11708.w - _20002);
                                float _11818;
                                if (_11825 < (2.0 * _11823))
                                {
                                    _11818 = clamp(2.0 - (_11825 / _11823), 0.0, 1.0);
                                }
                                else
                                {
                                    _11818 = 0.0;
                                }
                                if (_11818 < 1.0)
                                {
                                    vec2 _11714 = floor(_11664);
                                    vec2 _11715 = _11664 - _11714;
                                    int _11652 = 0;
                                    vec3 _11654 = vec3(0.0);
                                    float _11653 = 0.0;
                                    float _11835;
                                    for (;;)
                                    {
                                        if (!(_11652 < 4))
                                        {
                                            break;
                                        }
                                        int _11724 = _11652;
                                        vec2 _11730 = vec2(float(_11724 & 1), float(_11724 >> 1));
                                        vec2 _11733 = (_11714 + _11730) + vec2(0.5);
                                        vec4 _11741 = texelFetch(tex11, ivec2(int(_11733.x), int(_11733.y)), 0);
                                        vec2 _11745 = mix(vec2(1.0) - _11715, _11715, _11730);
                                        float _11840 = (0.25 + (0.0500000007450580596923828125 * _20002)) + _11659;
                                        float _11842 = abs(_11741.w - _20002);
                                        if (_11842 < (2.0 * _11840))
                                        {
                                            _11835 = clamp(2.0 - (_11842 / _11840), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11835 = 0.0;
                                        }
                                        float _11751 = (_11745.x * _11745.y) * _11835;
                                        _11652++;
                                        _11654 += (_11741.xyz * _11751);
                                        _11653 += _11751;
                                        continue;
                                    }
                                    if (_11653 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11771 = _11651;
                                        vec3 _11774 = mix(_11654 / vec3(_11653), _11771.xyz, vec3(_11818));
                                        vec4 _20614 = _11771;
                                        _20614.x = _11774.x;
                                        _20614.y = _11774.y;
                                        _20614.z = _11774.z;
                                        _11651 = _20614;
                                    }
                                }
                                _11645 = true;
                                _11646 = _11650 + (_11651.xyz * _11649);
                                break;
                            } while(false);
                            _11555 = _11646;
                        }
                        _11554 = vec4(_11555, _20004);
                        break;
                    } while(false);
                    vec3 _12078;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _12078 = _11554.xyz * _11554.w;
                            break;
                        }
                        _12078 = mix(_9409, _11554.xyz, vec3(_11554.w));
                        break;
                    } while(false);
                    float _9572 = 1.0 - clamp(dot(_9462, _9433), 0.0, 1.0);
                    float _9573 = _9572 * _9572;
                    float _9411;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9411 = 1.0;
                    }
                    else
                    {
                        _9411 = _5581.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9573) * _9573) * _9572), SceneWater_1.gWaterParams.y);
                    }
                    _5583 = max(_12078 - vec3(1.0), vec3(0.0)) * _9411;
                    vec3 _12134 = clamp(_12078, vec3(0.0), vec3(1.0));
                    vec3 _12102 = _12134 * 12.9200000762939453125;
                    vec3 _12106 = (pow(_12134, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _12096;
                    if (_12134.x <= 0.003130800090730190277099609375)
                    {
                        _12096 = _12102.x;
                    }
                    else
                    {
                        _12096 = _12106.x;
                    }
                    float _12097;
                    if (_12134.y <= 0.003130800090730190277099609375)
                    {
                        _12097 = _12102.y;
                    }
                    else
                    {
                        _12097 = _12106.y;
                    }
                    float _12098;
                    if (_12134.z <= 0.003130800090730190277099609375)
                    {
                        _12098 = _12102.z;
                    }
                    else
                    {
                        _12098 = _12106.z;
                    }
                    _5581 = vec4(vec3(_12096, _12097, _12098), _9411);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6457 == 3)
                {
                    vec3 _12135;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _12135 = vNormal.xyz;
                    }
                    else
                    {
                        _12135 = _5596;
                    }
                    if (dot(_12135, vView.xyz) > 0.0)
                    {
                        _12135 = -_12135;
                    }
                    vec3 _12339 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12375 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12379 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12383 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12384 = cross(_12379, _12383);
                    vec3 _12393 = vec3(dot(_12339, _12384), dot(_12339, cross(_12383, _12375)), dot(_12339, cross(_12375, _12379))) / vec3(dot(_12375, _12384));
                    vec3 _12160 = -vView.xyz;
                    vec3 _12484 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12488 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12492 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12493 = cross(_12488, _12492);
                    vec3 _12162 = normalize(vec3(dot(_12160, _12493), dot(_12160, cross(_12492, _12484)), dot(_12160, cross(_12484, _12488))) / vec3(dot(_12484, _12493)));
                    vec3 _12593 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12597 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12601 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12602 = cross(_12597, _12601);
                    vec3 _12165 = normalize(vec3(dot(_12135, _12602), dot(_12135, cross(_12601, _12593)), dot(_12135, cross(_12593, _12597))) / vec3(dot(_12593, _12602)));
                    vec3 _12170 = normalize(vec3(_12165.xy * 0.00999999977648258209228515625, _12165.z));
                    vec3 _12136;
                    if (abs(_12170.z) < 0.89999997615814208984375)
                    {
                        _12136 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _12136 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _12179 = normalize(cross(_12136, _12170));
                    vec2 _12183 = _6444 * SceneWater_1.gWaterParams.x;
                    vec3 _12191 = normalize((_12170 + (_12179 * _12183.x)) + (cross(_12170, _12179) * _12183.y));
                    vec3 _12193 = reflect(-_12162, _12191);
                    float _12194 = dot(_12193, _12170);
                    vec3 _12137;
                    if (_12194 < 0.0)
                    {
                        _12137 = normalize(_12193 - (_12170 * (2.0 * _12194)));
                    }
                    else
                    {
                        _12137 = _12193;
                    }
                    float _12701 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12722 = vec4(_12393, 1.0);
                    vec3 _12730 = vec3(dot(_12722, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12722, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12722, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12769 = _12730 + (vec3(dot(_12170, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12170, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12170, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12730.z))));
                    vec3 _12218 = normalize(vec3(dot(_12137, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12137, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12137, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12807 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19743;
                    float _19744;
                    float _19745;
                    float _19746;
                    float _19747;
                    do
                    {
                        vec2 _19779 = vec2(0.0);
                        float _19780 = 0.0;
                        float _19781 = 0.0;
                        float _19782 = 0.0;
                        float _19783 = 0.0;
                        bool _12829;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12829 = true;
                        }
                        else
                        {
                            _12829 = _12701 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12829)
                        {
                            _12829 = true;
                        }
                        else
                        {
                            _12829 = _12769.z <= 0.0500000007450580596923828125;
                        }
                        if (_12829)
                        {
                            _19743 = _19779;
                            _19744 = _19780;
                            _19745 = _19781;
                            _19746 = _19782;
                            _19747 = _19783;
                            break;
                        }
                        float _12884 = _12218.z;
                        float _12830;
                        if (_12884 < 0.0)
                        {
                            _12830 = min(SceneWater_1.gWaterSsr.params.z, (_12769.z - 0.0500000007450580596923828125) / (-_12884));
                        }
                        else
                        {
                            _12830 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12830 <= 0.0)
                        {
                            _19743 = _19779;
                            _19744 = _19780;
                            _19745 = _19781;
                            _19746 = _19782;
                            _19747 = _19783;
                            break;
                        }
                        vec3 _12901 = _12769 + (_12218 * _12830);
                        float _13190 = _12769.z;
                        vec3 _13211 = vec3((((vec2(((_12769.x * SceneWater_1.gWaterSsr.projection.x) / _13190) + SceneWater_1.gWaterSsr.projection.z, -(((_12769.y * SceneWater_1.gWaterSsr.projection.y) / _13190) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13190);
                        float _13218 = _12901.z;
                        vec3 _13239 = vec3((((vec2(((_12901.x * SceneWater_1.gWaterSsr.projection.x) / _13218) + SceneWater_1.gWaterSsr.projection.z, -(((_12901.y * SceneWater_1.gWaterSsr.projection.y) / _13218) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13218);
                        vec2 _12911 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12913 = _13211.xy;
                        vec2 _12914 = _13239.xy - _12913;
                        float _12915 = length(_12914);
                        float _13243 = _12914.x;
                        float _13240;
                        if (_13243 > 0.0)
                        {
                            _13240 = min(1.0, (_12911.x - _13211.x) / _13243);
                        }
                        else
                        {
                            if (_13243 < 0.0)
                            {
                                _13240 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13211.x) / _13243);
                            }
                            else
                            {
                                _13240 = 1.0;
                            }
                        }
                        float _13262 = _12914.y;
                        if (_13262 > 0.0)
                        {
                            _13240 = min(_13240, (_12911.y - _13211.y) / _13262);
                        }
                        else
                        {
                            if (_13262 < 0.0)
                            {
                                _13240 = min(_13240, (SceneWater_1.gWaterSsr.viewport.y - _13211.y) / _13262);
                            }
                        }
                        float _13283 = max(_13240, 0.0);
                        if ((_12915 * _13283) < 1.5)
                        {
                            _19743 = _19779;
                            _19744 = _19780;
                            _19745 = _19781;
                            _19746 = _19782;
                            _19747 = _19783;
                            break;
                        }
                        int _12924 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12833 = -1.0;
                        _12829 = true;
                        bool _12831 = false;
                        float _12834 = _12769.z;
                        float _12835 = 0.0;
                        bool _12832 = true;
                        float _12836 = 0.0;
                        int _12837 = 0;
                        int _12838 = 0;
                        float _12926 = _13211.z;
                        float _12931 = float(_12924);
                        float _12935 = _13239.z - _12926;
                        float _12839;
                        float _12840;
                        bool _12841;
                        bool _12842;
                        bool _12843;
                        bool _12844;
                        bool _12845;
                        bool _12846;
                        bool _12847;
                        bool _12851;
                        float _12852;
                        float _12853;
                        for (;;)
                        {
                            if (!(_12837 < 128))
                            {
                                _12839 = -1.0;
                                break;
                            }
                            if (_12838 >= _12924)
                            {
                                _12839 = -1.0;
                                break;
                            }
                            float _12954 = (((float(_12838) + 1.0) - _12807) / _12931) * _13283;
                            float _12956 = 1.0 / mix(_12926, _13239.z, _12954);
                            float _12959 = (_12833 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12829)
                            {
                                _12841 = !_12831;
                            }
                            else
                            {
                                _12841 = false;
                            }
                            if (_12841)
                            {
                                _12842 = _12833 > 0.0;
                            }
                            else
                            {
                                _12842 = false;
                            }
                            if (_12842)
                            {
                                _12843 = _12834 < _12959;
                            }
                            else
                            {
                                _12843 = false;
                            }
                            if (_12843)
                            {
                                _12844 = _12959 < _12956;
                            }
                            else
                            {
                                _12844 = false;
                            }
                            if (_12844)
                            {
                                float _12989 = ((1.0 / _12959) - _12926) / _12935;
                                if (_12989 > _12835)
                                {
                                    _12845 = _12989 < _12954;
                                }
                                else
                                {
                                    _12845 = false;
                                }
                                if (_12845)
                                {
                                    _12839 = _12989;
                                    _12840 = _12959;
                                }
                                else
                                {
                                    _12839 = _12954;
                                    _12840 = _12956;
                                }
                            }
                            else
                            {
                                _12845 = _12844;
                                _12839 = _12954;
                                _12840 = _12956;
                            }
                            if (!_12845)
                            {
                                _12838++;
                            }
                            if ((_12839 * _12915) >= 1.5)
                            {
                                float _13011 = _12839;
                                vec2 _13013 = mix(_12913, _13239.xy, vec2(_13011));
                                vec4 _13293 = texelFetch(tex11, ivec2(int(_13013.x), int(_13013.y)), 0);
                                float _13295 = _13293.w;
                                float _13016 = _12840 - _13295;
                                if (_13016 > 0.0)
                                {
                                    _12846 = _12829;
                                }
                                else
                                {
                                    _12846 = false;
                                }
                                if (_12846)
                                {
                                    _12847 = _13016 < (SceneWater_1.gWaterSsr.params.y + abs(_12840 - _12834));
                                }
                                else
                                {
                                    _12847 = false;
                                }
                                if (_12847)
                                {
                                    float _12848 = _12835;
                                    float _12849 = _12839;
                                    int _12850 = 0;
                                    for (;;)
                                    {
                                        if (!(_12850 < 5))
                                        {
                                            break;
                                        }
                                        float _13047 = (_12848 + _12849) * 0.5;
                                        vec2 _13051 = mix(_12913, _13239.xy, vec2(_13047));
                                        if ((1.0 / mix(_12926, _13239.z, _13047)) > texelFetch(tex11, ivec2(int(_13051.x), int(_13051.y)), 0).w)
                                        {
                                            _12852 = _12848;
                                            _12853 = _13047;
                                        }
                                        else
                                        {
                                            _12852 = _13047;
                                            _12853 = _12849;
                                        }
                                        _12848 = _12852;
                                        _12849 = _12853;
                                        _12850++;
                                        continue;
                                    }
                                    float _13069 = 1.0 / mix(_12926, _13239.z, _12848);
                                    float _13072 = 1.0 / mix(_12926, _13239.z, _12849);
                                    vec2 _13077 = mix(_12913, _13239.xy, vec2(_12849));
                                    if ((_13072 - texelFetch(tex11, ivec2(int(_13077.x), int(_13077.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_13072 - _13069)))
                                    {
                                        vec2 _13323 = mix(_12913, _13239.xy, vec2(_12848)) - vec2(0.5);
                                        vec2 _13324 = floor(_13323);
                                        vec2 _13325 = _13323 - _13324;
                                        vec2 _13327 = _13324 + vec2(0.5);
                                        vec2 _13329 = _13324 + vec2(1.5, 0.5);
                                        float _13331 = _13325.x;
                                        vec2 _13333 = _13324 + vec2(0.5, 1.5);
                                        vec2 _13335 = _13324 + vec2(1.5);
                                        float _13087 = _13069 - mix(mix(texelFetch(tex11, ivec2(int(_13327.x), int(_13327.y)), 0).w, texelFetch(tex11, ivec2(int(_13329.x), int(_13329.y)), 0).w, _13331), mix(texelFetch(tex11, ivec2(int(_13333.x), int(_13333.y)), 0).w, texelFetch(tex11, ivec2(int(_13335.x), int(_13335.y)), 0).w, _13331), _13325.y);
                                        vec2 _13391 = mix(_12913, _13239.xy, vec2(_12849)) - vec2(0.5);
                                        vec2 _13392 = floor(_13391);
                                        vec2 _13393 = _13391 - _13392;
                                        vec2 _13395 = _13392 + vec2(0.5);
                                        vec2 _13397 = _13392 + vec2(1.5, 0.5);
                                        float _13399 = _13393.x;
                                        vec2 _13401 = _13392 + vec2(0.5, 1.5);
                                        vec2 _13403 = _13392 + vec2(1.5);
                                        float _13092 = _13072 - mix(mix(texelFetch(tex11, ivec2(int(_13395.x), int(_13395.y)), 0).w, texelFetch(tex11, ivec2(int(_13397.x), int(_13397.y)), 0).w, _13399), mix(texelFetch(tex11, ivec2(int(_13401.x), int(_13401.y)), 0).w, texelFetch(tex11, ivec2(int(_13403.x), int(_13403.y)), 0).w, _13399), _13393.y);
                                        if (_13092 > _13087)
                                        {
                                            _12833 = max(_12848 + ((_12849 - _12848) * clamp((-_13087) / (_13092 - _13087), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12833 = _12849;
                                        }
                                        _12839 = _12833;
                                        break;
                                    }
                                }
                                bool _13112 = _13016 <= 0.0;
                                if (_12832)
                                {
                                    _12851 = _13112;
                                }
                                else
                                {
                                    _12851 = false;
                                }
                                _12832 = _12851;
                                _12833 = _13295;
                                _12829 = _13112;
                            }
                            if (_12832)
                            {
                                _12836 = _12839;
                            }
                            _12831 = _12845;
                            _12834 = _12840;
                            _12835 = _12839;
                            _12837++;
                            continue;
                        }
                        if (_12839 < 0.0)
                        {
                            float _13462 = _12769.z;
                            float _13463 = _12901.z - _13462;
                            float _13456;
                            if (abs(_13463) > 9.9999997473787516355514526367188e-05)
                            {
                                _13456 = clamp(((1.0 / mix(_12926, _13239.z, _12836)) - _13462) / _13463, 0.0, 1.0);
                            }
                            else
                            {
                                _13456 = _12836;
                            }
                            float _13473 = _13456 * _12830;
                            _19783 = _13473;
                            _19743 = _19779;
                            _19744 = _19780;
                            _19745 = _19781;
                            _19746 = _19782;
                            _19747 = _13473;
                            break;
                        }
                        vec2 _19808 = mix(_12913, _13239.xy, vec2(_12839));
                        float _19809 = 1.0 / mix(_12926, _13239.z, _12839);
                        float _13480 = _12769.z;
                        float _13481 = _12901.z - _13480;
                        float _13474;
                        if (abs(_13481) > 9.9999997473787516355514526367188e-05)
                        {
                            _13474 = clamp(((1.0 / mix(_12926, _13239.z, _12839)) - _13480) / _13481, 0.0, 1.0);
                        }
                        else
                        {
                            _13474 = _12839;
                        }
                        float _13491 = _13474 * _12830;
                        float _19810 = _13491;
                        float _19812 = _13491;
                        vec2 _13158 = min(_19808 - SceneWater_1.gWaterSsr.viewport.xy, _12911 - _19808) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12840 = clamp(min(_13158.x, _13158.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12840 = 1.0;
                        }
                        _19743 = _19808;
                        _19744 = _19809;
                        _19745 = _19810;
                        _19746 = ((_12840 * clamp((_12884 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19810 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12701));
                        _19747 = _19812;
                        break;
                    } while(false);
                    vec3 _19709;
                    bool _19710;
                    do
                    {
                        vec3 _19722 = _12137;
                        bool _19723 = false;
                        if (_19745 > 0.0)
                        {
                            vec3 _13505 = (_12393 + (_12137 * _19745)) - SceneWater_1.gWaterProbe.xyz;
                            float _13506 = length(_13505);
                            if (_13506 > 0.5)
                            {
                                vec3 _13510 = _13505 / vec3(_13506);
                                _19722 = _13510;
                                _19709 = _13510;
                                _19710 = _19723;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13538;
                            do
                            {
                                vec3 _13539 = _12393;
                                int _13548 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13548 == 1)
                                {
                                    vec3 _13558 = _13539;
                                    vec2 _13564 = abs(_13558.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13569 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13564.x, _13564.y));
                                    if (_13569 <= 0.0)
                                    {
                                        _13538 = _12137;
                                        break;
                                    }
                                    vec3 _13574 = _13539;
                                    _13574.z = clamp(_13574.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13539 = _13574;
                                    float _13540;
                                    if (abs(_12137.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13540 = _12137.x;
                                    }
                                    else
                                    {
                                        _13540 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13541;
                                    if (abs(_12137.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13541 = _12137.y;
                                    }
                                    else
                                    {
                                        _13541 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13542;
                                    if (abs(_12137.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13542 = _12137.z;
                                    }
                                    else
                                    {
                                        _13542 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13599 = _13540;
                                    vec3 _13602 = vec3(_13599, _13541, _13542);
                                    vec3 _13609 = max((SceneWater_1.gWaterBoxMax.xyz - _13539) / _13602, (SceneWater_1.gWaterBoxMin.xyz - _13539) / _13602);
                                    float _13614 = min(_13609.x, min(_13609.y, _13609.z));
                                    if (_13614 <= 0.0)
                                    {
                                        _13538 = _12137;
                                        break;
                                    }
                                    vec3 _13622 = normalize((_13539 + (_12137 * _13614)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_12137.z > 0.0)
                                    {
                                        _13540 = _13569 * clamp((_13622.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13540 = _13569;
                                    }
                                    _13538 = normalize(mix(_12137, _13622, vec3(_13540)));
                                    break;
                                }
                                if (_13548 == 2)
                                {
                                    vec3 _13646;
                                    do
                                    {
                                        vec3 _13650 = _13539 - SceneWater_1.gWaterProbe.xyz;
                                        float _13651 = dot(_13650, _12137);
                                        float _13654 = dot(_13650, _13650) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13654 >= 0.0)
                                        {
                                            _13646 = _12137;
                                            break;
                                        }
                                        _13646 = normalize(_13650 + (_12137 * ((-_13651) + sqrt(max((_13651 * _13651) - _13654, 0.0)))));
                                        break;
                                    } while(false);
                                    _13538 = _13646;
                                    break;
                                }
                                _13538 = _12137;
                                break;
                            } while(false);
                            _19722 = _13538;
                            _19709 = _13538;
                            _19710 = _19723;
                            break;
                        }
                        _13669 = false;
                        vec3 _13495;
                        bool _13670;
                        do
                        {
                            _13495 = _12137;
                            float _13820 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13684 = _12393 - SceneWater_1.gWaterProbe.xyz;
                            float _13686 = max(length(_13684), 0.5);
                            float _13671;
                            if (length(_13684) > 0.5)
                            {
                                _13671 = length(_13684) - textureLod(tex10, vec3(_13684.xzy), 0.0).w;
                            }
                            else
                            {
                                _13671 = -1.0;
                            }
                            float _13672;
                            if (_19747 > 0.0)
                            {
                                vec3 _13698 = _13684 + (_12137 * _19747);
                                vec3 _13851 = vec3(_13698.xzy);
                                vec3 _13853;
                                do
                                {
                                    vec3 _13857 = abs(_13851);
                                    float _13858 = _13857.x;
                                    float _13859 = _13857.y;
                                    float _13862 = max(_13858, max(_13859, _13857.z));
                                    vec3 _13864 = _13851 / vec3(_13862);
                                    vec3 _13879 = (((min(floor(((_13864 * 0.5) + vec3(0.5)) * _13820), vec3(_13820 - 1.0)) + vec3(0.5)) / vec3(_13820)) * 2.0) - vec3(1.0);
                                    if (_13858 >= _13862)
                                    {
                                        _13853 = vec3(_13864.x, _13879.yz);
                                        break;
                                    }
                                    if (_13859 >= _13862)
                                    {
                                        _13853 = vec3(_13879.x, _13864.y, _13879.z);
                                        break;
                                    }
                                    _13853 = vec3(_13879.xy, _13864.z);
                                    break;
                                } while(false);
                                _13671 = _19747;
                                _13672 = length(_13698) - textureLod(tex10, _13853, 0.0).w;
                            }
                            else
                            {
                                float _13695 = _13671;
                                _13671 = 0.0;
                                _13672 = _13695;
                            }
                            int _13673 = 1;
                            bool _13674;
                            float _13679;
                            vec3 _13917;
                            vec3 _13981;
                            for (;;)
                            {
                                bool _13703_ladder_break = false;
                                do
                                {
                                    if (!(_13673 <= 12))
                                    {
                                        _13703_ladder_break = true;
                                        break;
                                    }
                                    float _13712 = float(_13673) * 0.07916666567325592041015625;
                                    float _13715 = (_13686 * _13712) / (1.0 - _13712);
                                    if (_13715 <= _13671)
                                    {
                                        break;
                                    }
                                    vec3 _13721 = _13684 + (_12137 * _13715);
                                    vec3 _13915 = vec3(_13721.xzy);
                                    do
                                    {
                                        vec3 _13921 = abs(_13915);
                                        float _13922 = _13921.x;
                                        float _13923 = _13921.y;
                                        float _13926 = max(_13922, max(_13923, _13921.z));
                                        vec3 _13928 = _13915 / vec3(_13926);
                                        vec3 _13943 = (((min(floor(((_13928 * 0.5) + vec3(0.5)) * _13820), vec3(_13820 - 1.0)) + vec3(0.5)) / vec3(_13820)) * 2.0) - vec3(1.0);
                                        if (_13922 >= _13926)
                                        {
                                            _13917 = vec3(_13928.x, _13943.yz);
                                            break;
                                        }
                                        if (_13923 >= _13926)
                                        {
                                            _13917 = vec3(_13943.x, _13928.y, _13943.z);
                                            break;
                                        }
                                        _13917 = vec3(_13943.xy, _13928.z);
                                        break;
                                    } while(false);
                                    float _13909 = length(_13721) - textureLod(tex10, _13917, 0.0).w;
                                    if (_13909 >= 0.0)
                                    {
                                        _13674 = _13672 < 0.0;
                                    }
                                    else
                                    {
                                        _13674 = false;
                                    }
                                    if (_13674)
                                    {
                                        float _13675 = _13671;
                                        float _13676 = _13715;
                                        float _13677 = _13909;
                                        int _13678 = 0;
                                        for (;;)
                                        {
                                            if (!(_13678 < 5))
                                            {
                                                break;
                                            }
                                            float _13741 = _13676;
                                            float _13743 = (_13675 + _13741) * 0.5;
                                            vec3 _13745 = _13684 + (_12137 * _13743);
                                            vec3 _13979 = vec3(_13745.xzy);
                                            do
                                            {
                                                vec3 _13985 = abs(_13979);
                                                float _13986 = _13985.x;
                                                float _13987 = _13985.y;
                                                float _13990 = max(_13986, max(_13987, _13985.z));
                                                vec3 _13992 = _13979 / vec3(_13990);
                                                vec3 _14007 = (((min(floor(((_13992 * 0.5) + vec3(0.5)) * _13820), vec3(_13820 - 1.0)) + vec3(0.5)) / vec3(_13820)) * 2.0) - vec3(1.0);
                                                if (_13986 >= _13990)
                                                {
                                                    _13981 = vec3(_13992.x, _14007.yz);
                                                    break;
                                                }
                                                if (_13987 >= _13990)
                                                {
                                                    _13981 = vec3(_14007.x, _13992.y, _14007.z);
                                                    break;
                                                }
                                                _13981 = vec3(_14007.xy, _13992.z);
                                                break;
                                            } while(false);
                                            float _13973 = length(_13745) - textureLod(tex10, _13981, 0.0).w;
                                            if (_13973 >= 0.0)
                                            {
                                                _13676 = _13743;
                                                _13677 = _13973;
                                            }
                                            else
                                            {
                                                _13675 = _13743;
                                            }
                                            _13678++;
                                            continue;
                                        }
                                        vec3 _13759 = _13684 + (_12137 * _13676);
                                        if (_13677 <= ((0.5 + ((length(_13759) * 12.0) / _13820)) + (_13676 - _13675)))
                                        {
                                            vec3 _13774 = _13684 + (_12137 * _13675);
                                            float _14036 = length(_13774) - textureLod(tex10, vec3(_13774.xzy), 0.0).w;
                                            float _14051 = length(_13759) - textureLod(tex10, vec3(_13759.xzy), 0.0).w;
                                            if (_14051 > _14036)
                                            {
                                                _13679 = max(_13675 + ((_13676 - _13675) * clamp((-_14036) / (_14051 - _14036), -1.0, 2.0)), 0.5 * _13676);
                                            }
                                            else
                                            {
                                                _13679 = _13676;
                                            }
                                            _13495 = _13684 + (_12137 * _13679);
                                            _13669 = true;
                                            _13670 = true;
                                            _13703_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13671 = _13715;
                                    _13672 = _13909;
                                    break;
                                } while(false);
                                if (_13703_ladder_break)
                                {
                                    break;
                                }
                                _13673++;
                                continue;
                            }
                            if (_13669)
                            {
                                break;
                            }
                            _13669 = true;
                            _13670 = false;
                            break;
                        } while(false);
                        if (_13670)
                        {
                            vec3 _13525 = normalize(_13495);
                            _19722 = _13525;
                            _19709 = _13525;
                            _19710 = _19723;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19723 = true;
                            vec3 _14059;
                            do
                            {
                                vec3 _14063 = _12393 - SceneWater_1.gWaterFarProbe.xyz;
                                float _14064 = dot(_14063, _12137);
                                float _14067 = dot(_14063, _14063) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_14067 >= 0.0)
                                {
                                    _14059 = _12137;
                                    break;
                                }
                                _14059 = normalize(_14063 + (_12137 * ((-_14064) + sqrt(max((_14064 * _14064) - _14067, 0.0)))));
                                break;
                            } while(false);
                            _19722 = _14059;
                        }
                        _19709 = _19722;
                        _19710 = _19723;
                        break;
                    } while(false);
                    vec3 _14087 = vec3(_19709.xzy);
                    float _14102 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _14104;
                    do
                    {
                        if (_19710)
                        {
                            _14104 = textureLod(tex14, _14087, _14102);
                            break;
                        }
                        _14104 = textureLod(tex10, _14087, _14102);
                        break;
                    } while(false);
                    vec3 _12138;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _14124 = vec2(max(_12701, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19682 = _12137;
                        vec3 _19683 = _12170;
                        vec2 _19686 = _14124 * _14124;
                        vec3 _14131 = _12170 - (_12137 * dot(_12170, _12137));
                        float _14132 = length(_14131);
                        vec3 _14119;
                        if (_14132 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_12137.z) < 0.89999997615814208984375)
                            {
                                _14119 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _14119 = vec3(1.0, 0.0, 0.0);
                            }
                            _14119 = normalize(cross(cross(_12137, _14119), _12137));
                        }
                        else
                        {
                            _14119 = _14131 / vec3(_14132);
                        }
                        vec3 _14153 = cross(_12137, _14119);
                        int _12139 = 0;
                        _12138 = _14104.xyz;
                        vec3 _14163;
                        bool _14164;
                        vec3 _14165;
                        for (;;)
                        {
                            if (!(_12139 < 32))
                            {
                                break;
                            }
                            if (_12139 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _14170 = SceneWater_1.gWaterLights.data[_12139].xyz - _12393;
                                float _14171 = length(_14170);
                                if (_14171 < 0.00999999977648258209228515625)
                                {
                                    _14163 = vec3(0.0);
                                    break;
                                }
                                vec3 _14176 = _14170 / vec3(_14171);
                                float _14178 = dot(_14176, _19682);
                                float _14182 = clamp(dot(_14176, _19683) * 20.0, 0.0, 1.0);
                                if (_14178 < 0.001000000047497451305389404296875)
                                {
                                    _14164 = true;
                                }
                                else
                                {
                                    _14164 = _14182 <= 0.0;
                                }
                                if (_14164)
                                {
                                    _14163 = vec3(0.0);
                                    break;
                                }
                                float _14194 = atan(SceneWater_1.gWaterLights.data[_12139].w / max(_14171, 5.0));
                                float _14195 = _14194 * _14194;
                                vec2 _14198 = _19686 + vec2(_14195);
                                vec2 _14205 = vec2(dot(_14176, _14153), dot(_14176, _14119)) / vec2(_14178);
                                float _14206 = _14205.x;
                                float _14208 = _14198.x;
                                float _14211 = _14205.y;
                                float _14213 = _14198.y;
                                float _14215 = (1.0 + ((_14206 * _14206) / _14208)) + ((_14211 * _14211) / _14213);
                                vec3 _14226 = SceneWater_1.gWaterLightColors.data[_12139].xyz * ((_14195 * _14182) / (((((sqrt(_14208 * _14213) * _14215) * _14215) * _14178) * _14178) * _14178));
                                if (max(_14226.x, max(_14226.y, _14226.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _14163 = vec3(0.0);
                                    break;
                                }
                                vec3 _14235 = SceneWater_1.gWaterLights.data[_12139].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14236 = length(_14235);
                                if (_14236 > 0.00999999977648258209228515625)
                                {
                                    _14165 = _14226 * clamp(((textureLod(tex10, vec3((_14235 / vec3(_14236)).xzy), 0.0).w - _14236) / max(SceneWater_1.gWaterLightColors.data[_12139].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _14165 = _14226;
                                }
                                _14163 = _14165;
                                break;
                            } while(false);
                            _12139++;
                            _12138 += _14163;
                            continue;
                        }
                    }
                    else
                    {
                        _12138 = _14104.xyz;
                    }
                    vec4 _14283;
                    do
                    {
                        if (_19746 <= 0.0)
                        {
                            _14283 = vec4(0.0);
                            break;
                        }
                        float _14300 = ((_12701 * SceneWater_1.gWaterSsr.fade.y) * _19745) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19744, 0.0500000007450580596923828125)));
                        vec3 _14284;
                        if (false)
                        {
                            float _14316 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14325 = clamp(log2(max(max(_14300, _14300 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14285 = 0;
                            _14284 = vec3(0.0);
                            vec3 _14582;
                            float _14737;
                            float _14754;
                            float _14771;
                            for (;;)
                            {
                                if (!(_14285 < 4))
                                {
                                    break;
                                }
                                vec2 _14346 = vec2(_19743.x, clamp(_19743.y + ((((float(_14285) + _12807) * 0.5) - 1.0) * _14300), SceneWater_1.gWaterSsr.viewport.y, _14316));
                                _14581 = false;
                                do
                                {
                                    float _14595 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19744, 0.0500000007450580596923828125)));
                                    vec2 _14598 = _14346 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14583 = 0;
                                    float _14584 = _14325;
                                    float _14585 = 1.0;
                                    vec3 _14586 = vec3(0.0);
                                    vec2 _14600 = _14346 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14583 < 8))
                                        {
                                            break;
                                        }
                                        if (_14584 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14614 = _14584;
                                        vec4 _14615 = textureLod(tex11, _14598, _14614);
                                        float _14742 = (0.25 + (0.0500000007450580596923828125 * _19744)) + (exp2(_14614) * _14595);
                                        float _14744 = abs(_14615.w - _19744);
                                        if (_14744 < (2.0 * _14742))
                                        {
                                            _14737 = clamp(2.0 - (_14744 / _14742), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14737 = 0.0;
                                        }
                                        float _14622 = _14585;
                                        float _14623 = _14737 * _14622;
                                        vec3 _14627 = _14586 + (_14615.xyz * _14623);
                                        float _14629 = _14622 - _14623;
                                        if (_14629 <= 0.001000000047497451305389404296875)
                                        {
                                            _14581 = true;
                                            _14582 = _14627;
                                            break;
                                        }
                                        _14583++;
                                        _14584 -= 1.0;
                                        _14585 = _14629;
                                        _14586 = _14627;
                                        continue;
                                    }
                                    if (_14581)
                                    {
                                        break;
                                    }
                                    vec4 _14644 = textureLod(tex11, _14598, 0.0);
                                    vec4 _14587 = _14644;
                                    float _14759 = (0.25 + (0.0500000007450580596923828125 * _19744)) + _14595;
                                    float _14761 = abs(_14644.w - _19744);
                                    if (_14761 < (2.0 * _14759))
                                    {
                                        _14754 = clamp(2.0 - (_14761 / _14759), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14754 = 0.0;
                                    }
                                    if (_14754 < 1.0)
                                    {
                                        vec2 _14650 = floor(_14600);
                                        vec2 _14651 = _14600 - _14650;
                                        int _14588 = 0;
                                        vec3 _14590 = vec3(0.0);
                                        float _14589 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14588 < 4))
                                            {
                                                break;
                                            }
                                            int _14660 = _14588;
                                            vec2 _14666 = vec2(float(_14660 & 1), float(_14660 >> 1));
                                            vec2 _14669 = (_14650 + _14666) + vec2(0.5);
                                            vec4 _14677 = texelFetch(tex11, ivec2(int(_14669.x), int(_14669.y)), 0);
                                            vec2 _14681 = mix(vec2(1.0) - _14651, _14651, _14666);
                                            float _14776 = (0.25 + (0.0500000007450580596923828125 * _19744)) + _14595;
                                            float _14778 = abs(_14677.w - _19744);
                                            if (_14778 < (2.0 * _14776))
                                            {
                                                _14771 = clamp(2.0 - (_14778 / _14776), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14771 = 0.0;
                                            }
                                            float _14687 = (_14681.x * _14681.y) * _14771;
                                            _14588++;
                                            _14590 += (_14677.xyz * _14687);
                                            _14589 += _14687;
                                            continue;
                                        }
                                        if (_14589 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14707 = _14587;
                                            vec3 _14710 = mix(_14590 / vec3(_14589), _14707.xyz, vec3(_14754));
                                            vec4 _20634 = _14707;
                                            _20634.x = _14710.x;
                                            _20634.y = _14710.y;
                                            _20634.z = _14710.z;
                                            _14587 = _20634;
                                        }
                                    }
                                    _14581 = true;
                                    _14582 = _14586 + (_14587.xyz * _14585);
                                    break;
                                } while(false);
                                _14285++;
                                _14284 += _14582;
                                continue;
                            }
                            _14284 *= vec3(0.25);
                        }
                        else
                        {
                            _14374 = false;
                            vec3 _14375;
                            do
                            {
                                float _14388 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19744, 0.0500000007450580596923828125)));
                                vec2 _14391 = _19743 / SceneWater_1.gWaterSsr.target.xy;
                                int _14376 = 0;
                                float _14377 = clamp(log2(max(_14300, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14378 = 1.0;
                                vec3 _14379 = vec3(0.0);
                                vec2 _14393 = _19743 - vec2(0.5);
                                float _14530;
                                for (;;)
                                {
                                    if (!(_14376 < 8))
                                    {
                                        break;
                                    }
                                    if (_14377 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14407 = _14377;
                                    vec4 _14408 = textureLod(tex11, _14391, _14407);
                                    float _14535 = (0.25 + (0.0500000007450580596923828125 * _19744)) + (exp2(_14407) * _14388);
                                    float _14537 = abs(_14408.w - _19744);
                                    if (_14537 < (2.0 * _14535))
                                    {
                                        _14530 = clamp(2.0 - (_14537 / _14535), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14530 = 0.0;
                                    }
                                    float _14415 = _14378;
                                    float _14416 = _14530 * _14415;
                                    vec3 _14420 = _14379 + (_14408.xyz * _14416);
                                    float _14422 = _14415 - _14416;
                                    if (_14422 <= 0.001000000047497451305389404296875)
                                    {
                                        _14374 = true;
                                        _14375 = _14420;
                                        break;
                                    }
                                    _14376++;
                                    _14377 -= 1.0;
                                    _14378 = _14422;
                                    _14379 = _14420;
                                    continue;
                                }
                                if (_14374)
                                {
                                    break;
                                }
                                vec4 _14437 = textureLod(tex11, _14391, 0.0);
                                vec4 _14380 = _14437;
                                float _14552 = (0.25 + (0.0500000007450580596923828125 * _19744)) + _14388;
                                float _14554 = abs(_14437.w - _19744);
                                float _14547;
                                if (_14554 < (2.0 * _14552))
                                {
                                    _14547 = clamp(2.0 - (_14554 / _14552), 0.0, 1.0);
                                }
                                else
                                {
                                    _14547 = 0.0;
                                }
                                if (_14547 < 1.0)
                                {
                                    vec2 _14443 = floor(_14393);
                                    vec2 _14444 = _14393 - _14443;
                                    int _14381 = 0;
                                    vec3 _14383 = vec3(0.0);
                                    float _14382 = 0.0;
                                    float _14564;
                                    for (;;)
                                    {
                                        if (!(_14381 < 4))
                                        {
                                            break;
                                        }
                                        int _14453 = _14381;
                                        vec2 _14459 = vec2(float(_14453 & 1), float(_14453 >> 1));
                                        vec2 _14462 = (_14443 + _14459) + vec2(0.5);
                                        vec4 _14470 = texelFetch(tex11, ivec2(int(_14462.x), int(_14462.y)), 0);
                                        vec2 _14474 = mix(vec2(1.0) - _14444, _14444, _14459);
                                        float _14569 = (0.25 + (0.0500000007450580596923828125 * _19744)) + _14388;
                                        float _14571 = abs(_14470.w - _19744);
                                        if (_14571 < (2.0 * _14569))
                                        {
                                            _14564 = clamp(2.0 - (_14571 / _14569), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14564 = 0.0;
                                        }
                                        float _14480 = (_14474.x * _14474.y) * _14564;
                                        _14381++;
                                        _14383 += (_14470.xyz * _14480);
                                        _14382 += _14480;
                                        continue;
                                    }
                                    if (_14382 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14500 = _14380;
                                        vec3 _14503 = mix(_14383 / vec3(_14382), _14500.xyz, vec3(_14547));
                                        vec4 _20628 = _14500;
                                        _20628.x = _14503.x;
                                        _20628.y = _14503.y;
                                        _20628.z = _14503.z;
                                        _14380 = _20628;
                                    }
                                }
                                _14374 = true;
                                _14375 = _14379 + (_14380.xyz * _14378);
                                break;
                            } while(false);
                            _14284 = _14375;
                        }
                        _14283 = vec4(_14284, _19746);
                        break;
                    } while(false);
                    vec3 _14807;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14807 = _14283.xyz * _14283.w;
                            break;
                        }
                        _14807 = mix(_12138, _14283.xyz, vec3(_14283.w));
                        break;
                    } while(false);
                    float _12301 = 1.0 - clamp(dot(_12191, _12162), 0.0, 1.0);
                    float _12302 = _12301 * _12301;
                    float _12140;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _12140 = 1.0;
                    }
                    else
                    {
                        _12140 = _5582.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12302) * _12302) * _12301), SceneWater_1.gWaterParams.y);
                    }
                    _5583 = max(_14807 - vec3(1.0), vec3(0.0)) * _12140;
                    vec3 _14863 = clamp(_14807, vec3(0.0), vec3(1.0));
                    vec3 _14831 = _14863 * 12.9200000762939453125;
                    vec3 _14835 = (pow(_14863, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14825;
                    if (_14863.x <= 0.003130800090730190277099609375)
                    {
                        _14825 = _14831.x;
                    }
                    else
                    {
                        _14825 = _14835.x;
                    }
                    float _14826;
                    if (_14863.y <= 0.003130800090730190277099609375)
                    {
                        _14826 = _14831.y;
                    }
                    else
                    {
                        _14826 = _14835.y;
                    }
                    float _14827;
                    if (_14863.z <= 0.003130800090730190277099609375)
                    {
                        _14827 = _14831.z;
                    }
                    else
                    {
                        _14827 = _14835.z;
                    }
                    _5582 = vec4(vec3(_14825, _14826, _14827), _12140);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5574 = _203;
    }
    else
    {
        _5574 = vDiffuse;
    }
    vec4 _14864;
    if (STAGES > 0)
    {
        int _14904 = S0_COLOR_ARG1 & 15;
        vec4 _14901;
        if (_14904 == 0)
        {
            _14901 = _5574;
        }
        else
        {
            if (_14904 == 2)
            {
                _14901 = _6106;
            }
            else
            {
                if (_14904 == 3)
                {
                    _14901 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14901 = _5574;
                }
            }
        }
        int _14921 = S0_COLOR_ARG2 & 15;
        vec4 _14918;
        if (_14921 == 0)
        {
            _14918 = _5574;
        }
        else
        {
            if (_14921 == 2)
            {
                _14918 = _6106;
            }
            else
            {
                if (_14921 == 3)
                {
                    _14918 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14918 = _5574;
                }
            }
        }
        vec4 _14935;
        if (S0_COLOR_OP == 2)
        {
            _14935 = _14901;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14935 = _14918;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14935 = _14901 * _14918;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14935 = (_14901 * _14918) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14935 = _14901 + _14918;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14935 = mix(_14918, _14901, vec4(_6106.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14935 = mix(_14918, _14901, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14935 = mix(_14918, _14901, vec4(_5574.w));
                                    }
                                    else
                                    {
                                        _14935 = _5574;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14987 = S0_ALPHA_ARG1 & 15;
        vec4 _14984;
        if (_14987 == 0)
        {
            _14984 = _5574;
        }
        else
        {
            if (_14987 == 2)
            {
                _14984 = _6106;
            }
            else
            {
                if (_14987 == 3)
                {
                    _14984 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14984 = _5574;
                }
            }
        }
        int _15004 = S0_ALPHA_ARG2 & 15;
        vec4 _15001;
        if (_15004 == 0)
        {
            _15001 = _5574;
        }
        else
        {
            if (_15004 == 2)
            {
                _15001 = _6106;
            }
            else
            {
                if (_15004 == 3)
                {
                    _15001 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15001 = _5574;
                }
            }
        }
        vec4 _15018;
        if (S0_ALPHA_OP == 2)
        {
            _15018 = _14984;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _15018 = _15001;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _15018 = _14984 * _15001;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _15018 = (_14984 * _15001) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _15018 = _14984 + _15001;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _15018 = mix(_15001, _14984, vec4(_6106.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _15018 = mix(_15001, _14984, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _15018 = mix(_15001, _14984, vec4(_5574.w));
                                    }
                                    else
                                    {
                                        _15018 = _5574;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14864 = vec4(_14935.xyz, _15018.w);
    }
    else
    {
        _14864 = _5574;
    }
    if (STAGES > 1)
    {
        int _15081 = S1_COLOR_ARG1 & 15;
        vec4 _15078;
        if (_15081 == 0)
        {
            _15078 = _5574;
        }
        else
        {
            if (_15081 == 2)
            {
                _15078 = _5580;
            }
            else
            {
                if (_15081 == 3)
                {
                    _15078 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15078 = _14864;
                }
            }
        }
        int _15098 = S1_COLOR_ARG2 & 15;
        vec4 _15095;
        if (_15098 == 0)
        {
            _15095 = _5574;
        }
        else
        {
            if (_15098 == 2)
            {
                _15095 = _5580;
            }
            else
            {
                if (_15098 == 3)
                {
                    _15095 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15095 = _14864;
                }
            }
        }
        vec4 _15112;
        if (S1_COLOR_OP == 2)
        {
            _15112 = _15078;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _15112 = _15095;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _15112 = _15078 * _15095;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _15112 = (_15078 * _15095) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _15112 = _15078 + _15095;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _15112 = mix(_15095, _15078, vec4(_5580.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _15112 = mix(_15095, _15078, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _15112 = mix(_15095, _15078, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15112 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15164 = S1_ALPHA_ARG1 & 15;
        vec4 _15161;
        if (_15164 == 0)
        {
            _15161 = _5574;
        }
        else
        {
            if (_15164 == 2)
            {
                _15161 = _5580;
            }
            else
            {
                if (_15164 == 3)
                {
                    _15161 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15161 = _14864;
                }
            }
        }
        int _15181 = S1_ALPHA_ARG2 & 15;
        vec4 _15178;
        if (_15181 == 0)
        {
            _15178 = _5574;
        }
        else
        {
            if (_15181 == 2)
            {
                _15178 = _5580;
            }
            else
            {
                if (_15181 == 3)
                {
                    _15178 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15178 = _14864;
                }
            }
        }
        vec4 _15195;
        if (S1_ALPHA_OP == 2)
        {
            _15195 = _15161;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15195 = _15178;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15195 = _15161 * _15178;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15195 = (_15161 * _15178) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15195 = _15161 + _15178;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15195 = mix(_15178, _15161, vec4(_5580.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15195 = mix(_15178, _15161, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15195 = mix(_15178, _15161, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15195 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14864 = vec4(_15112.xyz, _15195.w);
    }
    if (STAGES > 2)
    {
        int _15258 = S2_COLOR_ARG1 & 15;
        vec4 _15255;
        if (_15258 == 0)
        {
            _15255 = _5574;
        }
        else
        {
            if (_15258 == 2)
            {
                _15255 = _5581;
            }
            else
            {
                if (_15258 == 3)
                {
                    _15255 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15255 = _14864;
                }
            }
        }
        int _15275 = S2_COLOR_ARG2 & 15;
        vec4 _15272;
        if (_15275 == 0)
        {
            _15272 = _5574;
        }
        else
        {
            if (_15275 == 2)
            {
                _15272 = _5581;
            }
            else
            {
                if (_15275 == 3)
                {
                    _15272 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15272 = _14864;
                }
            }
        }
        vec4 _15289;
        if (S2_COLOR_OP == 2)
        {
            _15289 = _15255;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15289 = _15272;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15289 = _15255 * _15272;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15289 = (_15255 * _15272) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15289 = _15255 + _15272;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15289 = mix(_15272, _15255, vec4(_5581.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15289 = mix(_15272, _15255, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15289 = mix(_15272, _15255, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15289 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15341 = S2_ALPHA_ARG1 & 15;
        vec4 _15338;
        if (_15341 == 0)
        {
            _15338 = _5574;
        }
        else
        {
            if (_15341 == 2)
            {
                _15338 = _5581;
            }
            else
            {
                if (_15341 == 3)
                {
                    _15338 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15338 = _14864;
                }
            }
        }
        int _15358 = S2_ALPHA_ARG2 & 15;
        vec4 _15355;
        if (_15358 == 0)
        {
            _15355 = _5574;
        }
        else
        {
            if (_15358 == 2)
            {
                _15355 = _5581;
            }
            else
            {
                if (_15358 == 3)
                {
                    _15355 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15355 = _14864;
                }
            }
        }
        vec4 _15372;
        if (S2_ALPHA_OP == 2)
        {
            _15372 = _15338;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15372 = _15355;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15372 = _15338 * _15355;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15372 = (_15338 * _15355) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15372 = _15338 + _15355;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15372 = mix(_15355, _15338, vec4(_5581.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15372 = mix(_15355, _15338, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15372 = mix(_15355, _15338, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15372 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14864 = vec4(_15289.xyz, _15372.w);
    }
    if (STAGES > 3)
    {
        int _15435 = S3_COLOR_ARG1 & 15;
        vec4 _15432;
        if (_15435 == 0)
        {
            _15432 = _5574;
        }
        else
        {
            if (_15435 == 2)
            {
                _15432 = _5582;
            }
            else
            {
                if (_15435 == 3)
                {
                    _15432 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15432 = _14864;
                }
            }
        }
        int _15452 = S3_COLOR_ARG2 & 15;
        vec4 _15449;
        if (_15452 == 0)
        {
            _15449 = _5574;
        }
        else
        {
            if (_15452 == 2)
            {
                _15449 = _5582;
            }
            else
            {
                if (_15452 == 3)
                {
                    _15449 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15449 = _14864;
                }
            }
        }
        vec4 _15466;
        if (S3_COLOR_OP == 2)
        {
            _15466 = _15432;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15466 = _15449;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15466 = _15432 * _15449;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15466 = (_15432 * _15449) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15466 = _15432 + _15449;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15466 = mix(_15449, _15432, vec4(_5582.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15466 = mix(_15449, _15432, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15466 = mix(_15449, _15432, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15466 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15518 = S3_ALPHA_ARG1 & 15;
        vec4 _15515;
        if (_15518 == 0)
        {
            _15515 = _5574;
        }
        else
        {
            if (_15518 == 2)
            {
                _15515 = _5582;
            }
            else
            {
                if (_15518 == 3)
                {
                    _15515 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15515 = _14864;
                }
            }
        }
        int _15535 = S3_ALPHA_ARG2 & 15;
        vec4 _15532;
        if (_15535 == 0)
        {
            _15532 = _5574;
        }
        else
        {
            if (_15535 == 2)
            {
                _15532 = _5582;
            }
            else
            {
                if (_15535 == 3)
                {
                    _15532 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15532 = _14864;
                }
            }
        }
        vec4 _15549;
        if (S3_ALPHA_OP == 2)
        {
            _15549 = _15515;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15549 = _15532;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15549 = _15515 * _15532;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15549 = (_15515 * _15532) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15549 = _15515 + _15532;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15549 = mix(_15532, _15515, vec4(_5582.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15549 = mix(_15532, _15515, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15549 = mix(_15532, _15515, vec4(_14864.w));
                                    }
                                    else
                                    {
                                        _15549 = _14864;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14864 = vec4(_15466.xyz, _15549.w);
    }
    vec4 _20419 = _14864;
    vec4 _20420 = _14864;
    vec4 _20421 = _14864;
    vec3 _20422 = _5583;
    if (lit)
    {
        vec4 _5795 = vec4(0.0, 0.0, 0.0, _5526);
        vec4 _15598;
        if (STAGES > 0)
        {
            int _15638 = S0_COLOR_ARG1 & 15;
            vec4 _15635;
            if (_15638 == 0)
            {
                _15635 = _5795;
            }
            else
            {
                if (_15638 == 2)
                {
                    _15635 = _6106;
                }
                else
                {
                    if (_15638 == 3)
                    {
                        _15635 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15635 = _5795;
                    }
                }
            }
            int _15655 = S0_COLOR_ARG2 & 15;
            vec4 _15652;
            if (_15655 == 0)
            {
                _15652 = _5795;
            }
            else
            {
                if (_15655 == 2)
                {
                    _15652 = _6106;
                }
                else
                {
                    if (_15655 == 3)
                    {
                        _15652 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15652 = _5795;
                    }
                }
            }
            vec4 _15669;
            if (S0_COLOR_OP == 2)
            {
                _15669 = _15635;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15669 = _15652;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15669 = _15635 * _15652;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15669 = (_15635 * _15652) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15669 = _15635 + _15652;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15669 = mix(_15652, _15635, vec4(_6106.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15669 = mix(_15652, _15635, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15669 = mix(_15652, _15635, vec4(_5526));
                                        }
                                        else
                                        {
                                            _15669 = _5795;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15721 = S0_ALPHA_ARG1 & 15;
            vec4 _15718;
            if (_15721 == 0)
            {
                _15718 = _5795;
            }
            else
            {
                if (_15721 == 2)
                {
                    _15718 = _6106;
                }
                else
                {
                    if (_15721 == 3)
                    {
                        _15718 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15718 = _5795;
                    }
                }
            }
            int _15738 = S0_ALPHA_ARG2 & 15;
            vec4 _15735;
            if (_15738 == 0)
            {
                _15735 = _5795;
            }
            else
            {
                if (_15738 == 2)
                {
                    _15735 = _6106;
                }
                else
                {
                    if (_15738 == 3)
                    {
                        _15735 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15735 = _5795;
                    }
                }
            }
            vec4 _15752;
            if (S0_ALPHA_OP == 2)
            {
                _15752 = _15718;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15752 = _15735;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15752 = _15718 * _15735;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15752 = (_15718 * _15735) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15752 = _15718 + _15735;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15752 = mix(_15735, _15718, vec4(_6106.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15752 = mix(_15735, _15718, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15752 = mix(_15735, _15718, vec4(_5526));
                                        }
                                        else
                                        {
                                            _15752 = _5795;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15598 = vec4(_15669.xyz, _15752.w);
        }
        else
        {
            _15598 = _5795;
        }
        if (STAGES > 1)
        {
            int _15815 = S1_COLOR_ARG1 & 15;
            vec4 _15812;
            if (_15815 == 0)
            {
                _15812 = _5795;
            }
            else
            {
                if (_15815 == 2)
                {
                    _15812 = _5580;
                }
                else
                {
                    if (_15815 == 3)
                    {
                        _15812 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15812 = _15598;
                    }
                }
            }
            int _15832 = S1_COLOR_ARG2 & 15;
            vec4 _15829;
            if (_15832 == 0)
            {
                _15829 = _5795;
            }
            else
            {
                if (_15832 == 2)
                {
                    _15829 = _5580;
                }
                else
                {
                    if (_15832 == 3)
                    {
                        _15829 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15829 = _15598;
                    }
                }
            }
            vec4 _15846;
            if (S1_COLOR_OP == 2)
            {
                _15846 = _15812;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15846 = _15829;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15846 = _15812 * _15829;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15846 = (_15812 * _15829) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15846 = _15812 + _15829;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15846 = mix(_15829, _15812, vec4(_5580.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15846 = mix(_15829, _15812, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15846 = mix(_15829, _15812, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _15846 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15898 = S1_ALPHA_ARG1 & 15;
            vec4 _15895;
            if (_15898 == 0)
            {
                _15895 = _5795;
            }
            else
            {
                if (_15898 == 2)
                {
                    _15895 = _5580;
                }
                else
                {
                    if (_15898 == 3)
                    {
                        _15895 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15895 = _15598;
                    }
                }
            }
            int _15915 = S1_ALPHA_ARG2 & 15;
            vec4 _15912;
            if (_15915 == 0)
            {
                _15912 = _5795;
            }
            else
            {
                if (_15915 == 2)
                {
                    _15912 = _5580;
                }
                else
                {
                    if (_15915 == 3)
                    {
                        _15912 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15912 = _15598;
                    }
                }
            }
            vec4 _15929;
            if (S1_ALPHA_OP == 2)
            {
                _15929 = _15895;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15929 = _15912;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15929 = _15895 * _15912;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15929 = (_15895 * _15912) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15929 = _15895 + _15912;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15929 = mix(_15912, _15895, vec4(_5580.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15929 = mix(_15912, _15895, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15929 = mix(_15912, _15895, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _15929 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15598 = vec4(_15846.xyz, _15929.w);
        }
        if (STAGES > 2)
        {
            int _15992 = S2_COLOR_ARG1 & 15;
            vec4 _15989;
            if (_15992 == 0)
            {
                _15989 = _5795;
            }
            else
            {
                if (_15992 == 2)
                {
                    _15989 = _5581;
                }
                else
                {
                    if (_15992 == 3)
                    {
                        _15989 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15989 = _15598;
                    }
                }
            }
            int _16009 = S2_COLOR_ARG2 & 15;
            vec4 _16006;
            if (_16009 == 0)
            {
                _16006 = _5795;
            }
            else
            {
                if (_16009 == 2)
                {
                    _16006 = _5581;
                }
                else
                {
                    if (_16009 == 3)
                    {
                        _16006 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16006 = _15598;
                    }
                }
            }
            vec4 _16023;
            if (S2_COLOR_OP == 2)
            {
                _16023 = _15989;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16023 = _16006;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16023 = _15989 * _16006;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16023 = (_15989 * _16006) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16023 = _15989 + _16006;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16023 = mix(_16006, _15989, vec4(_5581.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16023 = mix(_16006, _15989, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16023 = mix(_16006, _15989, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _16023 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16075 = S2_ALPHA_ARG1 & 15;
            vec4 _16072;
            if (_16075 == 0)
            {
                _16072 = _5795;
            }
            else
            {
                if (_16075 == 2)
                {
                    _16072 = _5581;
                }
                else
                {
                    if (_16075 == 3)
                    {
                        _16072 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16072 = _15598;
                    }
                }
            }
            int _16092 = S2_ALPHA_ARG2 & 15;
            vec4 _16089;
            if (_16092 == 0)
            {
                _16089 = _5795;
            }
            else
            {
                if (_16092 == 2)
                {
                    _16089 = _5581;
                }
                else
                {
                    if (_16092 == 3)
                    {
                        _16089 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16089 = _15598;
                    }
                }
            }
            vec4 _16106;
            if (S2_ALPHA_OP == 2)
            {
                _16106 = _16072;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16106 = _16089;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16106 = _16072 * _16089;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16106 = (_16072 * _16089) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16106 = _16072 + _16089;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16106 = mix(_16089, _16072, vec4(_5581.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16106 = mix(_16089, _16072, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16106 = mix(_16089, _16072, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _16106 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15598 = vec4(_16023.xyz, _16106.w);
        }
        if (STAGES > 3)
        {
            int _16169 = S3_COLOR_ARG1 & 15;
            vec4 _16166;
            if (_16169 == 0)
            {
                _16166 = _5795;
            }
            else
            {
                if (_16169 == 2)
                {
                    _16166 = _5582;
                }
                else
                {
                    if (_16169 == 3)
                    {
                        _16166 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16166 = _15598;
                    }
                }
            }
            int _16186 = S3_COLOR_ARG2 & 15;
            vec4 _16183;
            if (_16186 == 0)
            {
                _16183 = _5795;
            }
            else
            {
                if (_16186 == 2)
                {
                    _16183 = _5582;
                }
                else
                {
                    if (_16186 == 3)
                    {
                        _16183 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16183 = _15598;
                    }
                }
            }
            vec4 _16200;
            if (S3_COLOR_OP == 2)
            {
                _16200 = _16166;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16200 = _16183;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16200 = _16166 * _16183;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16200 = (_16166 * _16183) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16200 = _16166 + _16183;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16200 = mix(_16183, _16166, vec4(_5582.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16200 = mix(_16183, _16166, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16200 = mix(_16183, _16166, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _16200 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16252 = S3_ALPHA_ARG1 & 15;
            vec4 _16249;
            if (_16252 == 0)
            {
                _16249 = _5795;
            }
            else
            {
                if (_16252 == 2)
                {
                    _16249 = _5582;
                }
                else
                {
                    if (_16252 == 3)
                    {
                        _16249 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16249 = _15598;
                    }
                }
            }
            int _16269 = S3_ALPHA_ARG2 & 15;
            vec4 _16266;
            if (_16269 == 0)
            {
                _16266 = _5795;
            }
            else
            {
                if (_16269 == 2)
                {
                    _16266 = _5582;
                }
                else
                {
                    if (_16269 == 3)
                    {
                        _16266 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16266 = _15598;
                    }
                }
            }
            vec4 _16283;
            if (S3_ALPHA_OP == 2)
            {
                _16283 = _16249;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16283 = _16266;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16283 = _16249 * _16266;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16283 = (_16249 * _16266) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16283 = _16249 + _16266;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16283 = mix(_16266, _16249, vec4(_5582.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16283 = mix(_16266, _16249, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16283 = mix(_16266, _16249, vec4(_15598.w));
                                        }
                                        else
                                        {
                                            _16283 = _15598;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15598 = vec4(_16200.xyz, _16283.w);
        }
        _20420 = _15598;
        vec4 _16333;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16333 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5526);
                break;
            }
            _16333 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5526);
            break;
        } while(false);
        vec4 _16377;
        if (STAGES > 0)
        {
            int _16417 = S0_COLOR_ARG1 & 15;
            vec4 _16414;
            if (_16417 == 0)
            {
                _16414 = _16333;
            }
            else
            {
                if (_16417 == 2)
                {
                    _16414 = _6106;
                }
                else
                {
                    if (_16417 == 3)
                    {
                        _16414 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16414 = _16333;
                    }
                }
            }
            int _16434 = S0_COLOR_ARG2 & 15;
            vec4 _16431;
            if (_16434 == 0)
            {
                _16431 = _16333;
            }
            else
            {
                if (_16434 == 2)
                {
                    _16431 = _6106;
                }
                else
                {
                    if (_16434 == 3)
                    {
                        _16431 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16431 = _16333;
                    }
                }
            }
            vec4 _16448;
            if (S0_COLOR_OP == 2)
            {
                _16448 = _16414;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16448 = _16431;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16448 = _16414 * _16431;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16448 = (_16414 * _16431) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16448 = _16414 + _16431;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16448 = mix(_16431, _16414, vec4(_6106.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16448 = mix(_16431, _16414, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16448 = mix(_16431, _16414, vec4(_16333.w));
                                        }
                                        else
                                        {
                                            _16448 = _16333;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16500 = S0_ALPHA_ARG1 & 15;
            vec4 _16497;
            if (_16500 == 0)
            {
                _16497 = _16333;
            }
            else
            {
                if (_16500 == 2)
                {
                    _16497 = _6106;
                }
                else
                {
                    if (_16500 == 3)
                    {
                        _16497 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16497 = _16333;
                    }
                }
            }
            int _16517 = S0_ALPHA_ARG2 & 15;
            vec4 _16514;
            if (_16517 == 0)
            {
                _16514 = _16333;
            }
            else
            {
                if (_16517 == 2)
                {
                    _16514 = _6106;
                }
                else
                {
                    if (_16517 == 3)
                    {
                        _16514 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16514 = _16333;
                    }
                }
            }
            vec4 _16531;
            if (S0_ALPHA_OP == 2)
            {
                _16531 = _16497;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16531 = _16514;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16531 = _16497 * _16514;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16531 = (_16497 * _16514) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16531 = _16497 + _16514;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16531 = mix(_16514, _16497, vec4(_6106.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16531 = mix(_16514, _16497, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16531 = mix(_16514, _16497, vec4(_16333.w));
                                        }
                                        else
                                        {
                                            _16531 = _16333;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16377 = vec4(_16448.xyz, _16531.w);
        }
        else
        {
            _16377 = _16333;
        }
        if (STAGES > 1)
        {
            int _16594 = S1_COLOR_ARG1 & 15;
            vec4 _16591;
            if (_16594 == 0)
            {
                _16591 = _16333;
            }
            else
            {
                if (_16594 == 2)
                {
                    _16591 = _5580;
                }
                else
                {
                    if (_16594 == 3)
                    {
                        _16591 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16591 = _16377;
                    }
                }
            }
            int _16611 = S1_COLOR_ARG2 & 15;
            vec4 _16608;
            if (_16611 == 0)
            {
                _16608 = _16333;
            }
            else
            {
                if (_16611 == 2)
                {
                    _16608 = _5580;
                }
                else
                {
                    if (_16611 == 3)
                    {
                        _16608 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16608 = _16377;
                    }
                }
            }
            vec4 _16625;
            if (S1_COLOR_OP == 2)
            {
                _16625 = _16591;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16625 = _16608;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16625 = _16591 * _16608;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16625 = (_16591 * _16608) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16625 = _16591 + _16608;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16625 = mix(_16608, _16591, vec4(_5580.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16625 = mix(_16608, _16591, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16625 = mix(_16608, _16591, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _16625 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16677 = S1_ALPHA_ARG1 & 15;
            vec4 _16674;
            if (_16677 == 0)
            {
                _16674 = _16333;
            }
            else
            {
                if (_16677 == 2)
                {
                    _16674 = _5580;
                }
                else
                {
                    if (_16677 == 3)
                    {
                        _16674 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16674 = _16377;
                    }
                }
            }
            int _16694 = S1_ALPHA_ARG2 & 15;
            vec4 _16691;
            if (_16694 == 0)
            {
                _16691 = _16333;
            }
            else
            {
                if (_16694 == 2)
                {
                    _16691 = _5580;
                }
                else
                {
                    if (_16694 == 3)
                    {
                        _16691 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16691 = _16377;
                    }
                }
            }
            vec4 _16708;
            if (S1_ALPHA_OP == 2)
            {
                _16708 = _16674;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16708 = _16691;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16708 = _16674 * _16691;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16708 = (_16674 * _16691) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16708 = _16674 + _16691;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16708 = mix(_16691, _16674, vec4(_5580.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16708 = mix(_16691, _16674, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16708 = mix(_16691, _16674, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _16708 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16377 = vec4(_16625.xyz, _16708.w);
        }
        if (STAGES > 2)
        {
            int _16771 = S2_COLOR_ARG1 & 15;
            vec4 _16768;
            if (_16771 == 0)
            {
                _16768 = _16333;
            }
            else
            {
                if (_16771 == 2)
                {
                    _16768 = _5581;
                }
                else
                {
                    if (_16771 == 3)
                    {
                        _16768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16768 = _16377;
                    }
                }
            }
            int _16788 = S2_COLOR_ARG2 & 15;
            vec4 _16785;
            if (_16788 == 0)
            {
                _16785 = _16333;
            }
            else
            {
                if (_16788 == 2)
                {
                    _16785 = _5581;
                }
                else
                {
                    if (_16788 == 3)
                    {
                        _16785 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16785 = _16377;
                    }
                }
            }
            vec4 _16802;
            if (S2_COLOR_OP == 2)
            {
                _16802 = _16768;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16802 = _16785;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16802 = _16768 * _16785;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16802 = (_16768 * _16785) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16802 = _16768 + _16785;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16802 = mix(_16785, _16768, vec4(_5581.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16802 = mix(_16785, _16768, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16802 = mix(_16785, _16768, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _16802 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16854 = S2_ALPHA_ARG1 & 15;
            vec4 _16851;
            if (_16854 == 0)
            {
                _16851 = _16333;
            }
            else
            {
                if (_16854 == 2)
                {
                    _16851 = _5581;
                }
                else
                {
                    if (_16854 == 3)
                    {
                        _16851 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16851 = _16377;
                    }
                }
            }
            int _16871 = S2_ALPHA_ARG2 & 15;
            vec4 _16868;
            if (_16871 == 0)
            {
                _16868 = _16333;
            }
            else
            {
                if (_16871 == 2)
                {
                    _16868 = _5581;
                }
                else
                {
                    if (_16871 == 3)
                    {
                        _16868 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16868 = _16377;
                    }
                }
            }
            vec4 _16885;
            if (S2_ALPHA_OP == 2)
            {
                _16885 = _16851;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16885 = _16868;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16885 = _16851 * _16868;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16885 = (_16851 * _16868) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16885 = _16851 + _16868;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16885 = mix(_16868, _16851, vec4(_5581.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16885 = mix(_16868, _16851, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16885 = mix(_16868, _16851, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _16885 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16377 = vec4(_16802.xyz, _16885.w);
        }
        if (STAGES > 3)
        {
            int _16948 = S3_COLOR_ARG1 & 15;
            vec4 _16945;
            if (_16948 == 0)
            {
                _16945 = _16333;
            }
            else
            {
                if (_16948 == 2)
                {
                    _16945 = _5582;
                }
                else
                {
                    if (_16948 == 3)
                    {
                        _16945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16945 = _16377;
                    }
                }
            }
            int _16965 = S3_COLOR_ARG2 & 15;
            vec4 _16962;
            if (_16965 == 0)
            {
                _16962 = _16333;
            }
            else
            {
                if (_16965 == 2)
                {
                    _16962 = _5582;
                }
                else
                {
                    if (_16965 == 3)
                    {
                        _16962 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16962 = _16377;
                    }
                }
            }
            vec4 _16979;
            if (S3_COLOR_OP == 2)
            {
                _16979 = _16945;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16979 = _16962;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16979 = _16945 * _16962;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16979 = (_16945 * _16962) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16979 = _16945 + _16962;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16979 = mix(_16962, _16945, vec4(_5582.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16979 = mix(_16962, _16945, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16979 = mix(_16962, _16945, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _16979 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _17031 = S3_ALPHA_ARG1 & 15;
            vec4 _17028;
            if (_17031 == 0)
            {
                _17028 = _16333;
            }
            else
            {
                if (_17031 == 2)
                {
                    _17028 = _5582;
                }
                else
                {
                    if (_17031 == 3)
                    {
                        _17028 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17028 = _16377;
                    }
                }
            }
            int _17048 = S3_ALPHA_ARG2 & 15;
            vec4 _17045;
            if (_17048 == 0)
            {
                _17045 = _16333;
            }
            else
            {
                if (_17048 == 2)
                {
                    _17045 = _5582;
                }
                else
                {
                    if (_17048 == 3)
                    {
                        _17045 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17045 = _16377;
                    }
                }
            }
            vec4 _17062;
            if (S3_ALPHA_OP == 2)
            {
                _17062 = _17028;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _17062 = _17045;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _17062 = _17028 * _17045;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _17062 = (_17028 * _17045) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _17062 = _17028 + _17045;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _17062 = mix(_17045, _17028, vec4(_5582.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _17062 = mix(_17045, _17028, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _17062 = mix(_17045, _17028, vec4(_16377.w));
                                        }
                                        else
                                        {
                                            _17062 = _16377;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16377 = vec4(_16979.xyz, _17062.w);
        }
        _20421 = _16377;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20419.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20428 = _20419;
    vec4 _20429 = _20420;
    vec4 _20430 = _20421;
    vec3 _20431 = _20422;
    vec4 _17112;
    do
    {
        float _17272;
        if (vView.w != 0.0)
        {
            _17272 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17272 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17297 = clamp(_20428.xyz, vec3(0.0), vec3(1.0));
            vec3 _17135 = _17297 * clamp(_20428.w, 0.0, 1.0);
            vec3 _17303 = abs(_17135);
            vec3 _17305 = _17303 * vec3(0.077399380505084991455078125);
            vec3 _17310 = pow((_17303 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17298;
            if (_17303.x <= 0.040449999272823333740234375)
            {
                _17298 = _17305.x;
            }
            else
            {
                _17298 = _17310.x;
            }
            float _17299;
            if (_17303.y <= 0.040449999272823333740234375)
            {
                _17299 = _17305.y;
            }
            else
            {
                _17299 = _17310.y;
            }
            float _17300;
            if (_17303.z <= 0.040449999272823333740234375)
            {
                _17300 = _17305.z;
            }
            else
            {
                _17300 = _17310.z;
            }
            vec3 _17345 = abs(_17297);
            vec3 _17347 = _17345 * vec3(0.077399380505084991455078125);
            vec3 _17352 = pow((_17345 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17340;
            if (_17345.x <= 0.040449999272823333740234375)
            {
                _17340 = _17347.x;
            }
            else
            {
                _17340 = _17352.x;
            }
            float _17341;
            if (_17345.y <= 0.040449999272823333740234375)
            {
                _17341 = _17347.y;
            }
            else
            {
                _17341 = _17352.y;
            }
            float _17342;
            if (_17345.z <= 0.040449999272823333740234375)
            {
                _17342 = _17347.z;
            }
            else
            {
                _17342 = _17352.z;
            }
            _17112 = vec4(min((vec3(ivec3(sign(_17135))) * vec3(_17298, _17299, _17300)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17297))) * vec3(_17340, _17341, _17342)) * _17272, 1.0);
            break;
        }
        vec3 _17384 = clamp(_20428.xyz, vec3(0.0), vec3(1.0));
        vec3 _17390 = abs(_17384);
        vec3 _17392 = _17390 * vec3(0.077399380505084991455078125);
        vec3 _17397 = pow((_17390 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17385;
        if (_17390.x <= 0.040449999272823333740234375)
        {
            _17385 = _17392.x;
        }
        else
        {
            _17385 = _17397.x;
        }
        float _17386;
        if (_17390.y <= 0.040449999272823333740234375)
        {
            _17386 = _17392.y;
        }
        else
        {
            _17386 = _17397.y;
        }
        float _17387;
        if (_17390.z <= 0.040449999272823333740234375)
        {
            _17387 = _17392.z;
        }
        else
        {
            _17387 = _17397.z;
        }
        vec3 _17426 = vec3(ivec3(sign(_17384))) * vec3(_17385, _17386, _17387);
        vec3 _17113;
        vec3 _17114;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17429 = clamp(_20429.xyz, vec3(0.0), vec3(1.0));
            vec3 _17435 = abs(_17429);
            vec3 _17437 = _17435 * vec3(0.077399380505084991455078125);
            vec3 _17442 = pow((_17435 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17430;
            if (_17435.x <= 0.040449999272823333740234375)
            {
                _17430 = _17437.x;
            }
            else
            {
                _17430 = _17442.x;
            }
            float _17431;
            if (_17435.y <= 0.040449999272823333740234375)
            {
                _17431 = _17437.y;
            }
            else
            {
                _17431 = _17442.y;
            }
            float _17432;
            if (_17435.z <= 0.040449999272823333740234375)
            {
                _17432 = _17437.z;
            }
            else
            {
                _17432 = _17442.z;
            }
            vec3 _17471 = vec3(ivec3(sign(_17429))) * vec3(_17430, _17431, _17432);
            vec3 _17164 = normalize(-vView.xyz);
            float _17168 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _17115 = vec3(0.0);
            vec3 _17116 = vec3(0.0);
            float _17117 = 1.0;
            int _17118 = 0;
            vec3 _17474 = clamp(_20430.xyz, vec3(0.0), vec3(1.0));
            vec3 _17480 = abs(_17474);
            vec3 _17482 = _17480 * vec3(0.077399380505084991455078125);
            vec3 _17487 = pow((_17480 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17475;
            if (_17480.x <= 0.040449999272823333740234375)
            {
                _17475 = _17482.x;
            }
            else
            {
                _17475 = _17487.x;
            }
            float _17476;
            if (_17480.y <= 0.040449999272823333740234375)
            {
                _17476 = _17482.y;
            }
            else
            {
                _17476 = _17487.y;
            }
            float _17477;
            if (_17480.z <= 0.040449999272823333740234375)
            {
                _17477 = _17482.z;
            }
            else
            {
                _17477 = _17487.z;
            }
            vec3 _17516 = vec3(ivec3(sign(_17474))) * vec3(_17475, _17476, _17477);
            float _17119;
            float _17531;
            bool _17535;
            float _17536;
            float _17686;
            bool _17687;
            float _17716;
            bool _17729;
            bool _17731;
            float _17732;
            float _17824;
            bool _17843;
            int _17844;
            float _17845;
            float _17930;
            bool _17931;
            float _17975;
            bool _17976;
            float _18005;
            bool _18046;
            int _18047;
            float _18048;
            float _18133;
            bool _18134;
            float _18178;
            bool _18179;
            float _18208;
            float _18250;
            float _18267;
            bool _18268;
            float _18368;
            float _18390;
            float _18412;
            float _18434;
            float _18456;
            vec4 _18477;
            vec4 _18478;
            vec4 _18479;
            vec4 _18480;
            float _18679;
            float _18753;
            float _18775;
            float _18797;
            float _18814;
            bool _18815;
            float _18915;
            float _18937;
            float _18959;
            float _18981;
            float _19003;
            vec4 _19024;
            vec4 _19025;
            vec4 _19026;
            vec4 _19027;
            float _19226;
            float _19300;
            float _19322;
            float _19344;
            float _19345;
            vec3 _19346;
            vec2 _19564;
            float _19565;
            int _19566;
            float _19567;
            float _19568;
            vec2 _19591;
            float _19592;
            int _19593;
            float _19594;
            float _19595;
            vec4 _20441;
            float _20442;
            float _20443;
            vec4 _20462;
            float _20463;
            float _20464;
            for (;;)
            {
                if (!(_17118 < 10))
                {
                    break;
                }
                if (_17118 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_17118].shadow.x > 0.5)
                {
                    do
                    {
                        int _17544 = int(SceneLights_1.gObjectLights.data[_17118].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_17118].shadow.y <= 0.0)
                        {
                            _17531 = 1.0;
                            break;
                        }
                        float _17534 = 0.0;
                        if (_17544 == 16)
                        {
                            _17728 = false;
                            do
                            {
                                int _17740 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17534 = 0.0;
                                int _17730 = 0;
                                for (;;)
                                {
                                    bool _17748_ladder_break = false;
                                    do
                                    {
                                        if (!(_17730 < 4))
                                        {
                                            _17748_ladder_break = true;
                                            break;
                                        }
                                        if (_17730 >= _17740)
                                        {
                                            _17748_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17824 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17730].xyz);
                                        }
                                        else
                                        {
                                            _17824 = vView.z;
                                        }
                                        if (_17824 > DeferredShadows_1.gCascadeSplit[_17730])
                                        {
                                            _17731 = true;
                                        }
                                        else
                                        {
                                            int _17852 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17931 = true;
                                                }
                                                else
                                                {
                                                    _17931 = DeferredShadows_1.gCascadeTexel[_17730] <= 0.0;
                                                }
                                                if (_17931)
                                                {
                                                    _17930 = 1.0;
                                                    break;
                                                }
                                                _17930 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17730]);
                                                break;
                                            } while(false);
                                            if (_17852 >= 3)
                                            {
                                                _17843 = _17852 <= 5;
                                            }
                                            else
                                            {
                                                _17843 = false;
                                            }
                                            if (_17843)
                                            {
                                                _17844 = clamp(int(floor((((float(3 + (2 * (_17852 - 3))) * _17930) - 1.0) * 0.5) + 0.5)), 1, _17852 + (-2)) + 2;
                                                _17845 = 1.0;
                                            }
                                            else
                                            {
                                                _17844 = _17852;
                                                _17845 = _17930;
                                            }
                                            do
                                            {
                                                if (_17844 == 1)
                                                {
                                                    _17975 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17844 == 2)
                                                {
                                                    _17976 = true;
                                                }
                                                else
                                                {
                                                    _17976 = _17844 == 6;
                                                }
                                                if (_17976)
                                                {
                                                    _17975 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17844 >= 3)
                                                {
                                                    _17976 = _17844 <= 5;
                                                }
                                                else
                                                {
                                                    _17976 = false;
                                                }
                                                if (_17976)
                                                {
                                                    _17975 = float(_17844 - 3) + 1.5;
                                                    break;
                                                }
                                                _17975 = 0.0;
                                                break;
                                            } while(false);
                                            float _17868 = _17845;
                                            float _17869 = _17975 * _17868;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _18005 = max(1.0, _17869);
                                            }
                                            else
                                            {
                                                _18005 = 1.0;
                                            }
                                            vec3 _17877 = vView.xyz + (_5490 * ((SceneLights_1.gObjectLights.data[_17118].shadow.z * _18005) * DeferredShadows_1.gCascadeTexel[_17730]));
                                            int _18019 = _17730 * 4;
                                            vec3 _18045 = (((DeferredShadows_1.gCascadeMatrix.data[_18019].xyz * _17877.x) + (DeferredShadows_1.gCascadeMatrix.data[_18019 + 1].xyz * _17877.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18019 + 2].xyz * _17877.z)) + DeferredShadows_1.gCascadeMatrix.data[_18019 + 3].xyz;
                                            float _17883 = (_17869 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17884 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17886 = 1.0 - _17884;
                                            float _17889 = _18045.z;
                                            _20441 = vec4(_17884, _17884, _17886, _17886);
                                            _20442 = float(_17730);
                                            _20443 = _17889;
                                            _19564 = _18045.xy;
                                            _19565 = DeferredShadows_1.gCascadeParams.z * _17845;
                                            _19566 = _17844;
                                            _19567 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17889 >= 1.0)
                                            {
                                                _17845 = 1.0;
                                            }
                                            else
                                            {
                                                _17845 = -1.0;
                                            }
                                            _19568 = _17845;
                                            float _17907 = _18045.x;
                                            if (_17907 < _17883)
                                            {
                                                _17843 = true;
                                            }
                                            else
                                            {
                                                _17843 = _18045.y < _17883;
                                            }
                                            if (_17843)
                                            {
                                                _17843 = true;
                                            }
                                            else
                                            {
                                                _17843 = _17907 > (1.0 - _17883);
                                            }
                                            if (_17843)
                                            {
                                                _17843 = true;
                                            }
                                            else
                                            {
                                                _17843 = _18045.y > (1.0 - _17883);
                                            }
                                            _17731 = !(!_17843);
                                        }
                                        if (_17731)
                                        {
                                            break;
                                        }
                                        _20462 = _20441;
                                        _20463 = _20442;
                                        _20464 = _20443;
                                        _19591 = _19564;
                                        _19592 = _19565;
                                        _19593 = _19566;
                                        _19594 = _19567;
                                        _19595 = _19568;
                                        if (_17730 > 0)
                                        {
                                            _17732 = DeferredShadows_1.gCascadeSplit[_17730 - 1];
                                        }
                                        else
                                        {
                                            _17732 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17789 = (DeferredShadows_1.gCascadeSplit[_17730] - _17732) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17789 > 0.0)
                                        {
                                            _17732 = clamp((_17824 - (DeferredShadows_1.gCascadeSplit[_17730] - _17789)) / _17789, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17732 = 0.0;
                                        }
                                        _17534 = _17732;
                                        if (_17732 > 0.0)
                                        {
                                            if ((_17730 + 1) >= _17740)
                                            {
                                                _19595 = 1.0;
                                            }
                                            else
                                            {
                                                int _17806 = _17730 + 1;
                                                int _18055 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _18134 = true;
                                                    }
                                                    else
                                                    {
                                                        _18134 = DeferredShadows_1.gCascadeTexel[_17806] <= 0.0;
                                                    }
                                                    if (_18134)
                                                    {
                                                        _18133 = 1.0;
                                                        break;
                                                    }
                                                    _18133 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17806]);
                                                    break;
                                                } while(false);
                                                if (_18055 >= 3)
                                                {
                                                    _18046 = _18055 <= 5;
                                                }
                                                else
                                                {
                                                    _18046 = false;
                                                }
                                                if (_18046)
                                                {
                                                    _18047 = clamp(int(floor((((float(3 + (2 * (_18055 - 3))) * _18133) - 1.0) * 0.5) + 0.5)), 1, _18055 + (-2)) + 2;
                                                    _18048 = 1.0;
                                                }
                                                else
                                                {
                                                    _18047 = _18055;
                                                    _18048 = _18133;
                                                }
                                                do
                                                {
                                                    if (_18047 == 1)
                                                    {
                                                        _18178 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_18047 == 2)
                                                    {
                                                        _18179 = true;
                                                    }
                                                    else
                                                    {
                                                        _18179 = _18047 == 6;
                                                    }
                                                    if (_18179)
                                                    {
                                                        _18178 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_18047 >= 3)
                                                    {
                                                        _18179 = _18047 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _18179 = false;
                                                    }
                                                    if (_18179)
                                                    {
                                                        _18178 = float(_18047 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _18178 = 0.0;
                                                    break;
                                                } while(false);
                                                float _18071 = _18048;
                                                float _18072 = _18178 * _18071;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18208 = max(1.0, _18072);
                                                }
                                                else
                                                {
                                                    _18208 = 1.0;
                                                }
                                                vec3 _18080 = vView.xyz + (_5490 * ((SceneLights_1.gObjectLights.data[_17118].shadow.z * _18208) * DeferredShadows_1.gCascadeTexel[_17806]));
                                                int _18222 = _17806 * 4;
                                                vec3 _18248 = (((DeferredShadows_1.gCascadeMatrix.data[_18222].xyz * _18080.x) + (DeferredShadows_1.gCascadeMatrix.data[_18222 + 1].xyz * _18080.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18222 + 2].xyz * _18080.z)) + DeferredShadows_1.gCascadeMatrix.data[_18222 + 3].xyz;
                                                float _18086 = (_18072 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _18087 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _18089 = 1.0 - _18087;
                                                float _18092 = _18248.z;
                                                _20462 = vec4(_18087, _18087, _18089, _18089);
                                                _20463 = float(_17806);
                                                _20464 = _18092;
                                                _19591 = _18248.xy;
                                                _19592 = DeferredShadows_1.gCascadeParams.z * _18048;
                                                _19593 = _18047;
                                                _19594 = DeferredShadows_1.gCascadePcf.y;
                                                if (_18092 >= 1.0)
                                                {
                                                    _18048 = 1.0;
                                                }
                                                else
                                                {
                                                    _18048 = -1.0;
                                                }
                                                _19595 = _18048;
                                                float _18110 = _18248.x;
                                                if (_18110 < _18086)
                                                {
                                                    _18046 = true;
                                                }
                                                else
                                                {
                                                    _18046 = _18248.y < _18086;
                                                }
                                                if (_18046)
                                                {
                                                    _18046 = true;
                                                }
                                                else
                                                {
                                                    _18046 = _18110 > (1.0 - _18086);
                                                }
                                                if (_18046)
                                                {
                                                    _18046 = true;
                                                }
                                                else
                                                {
                                                    _18046 = _18248.y > (1.0 - _18086);
                                                }
                                                if (!(!_18046))
                                                {
                                                    _17534 = 0.0;
                                                }
                                            }
                                        }
                                        _17728 = true;
                                        _17729 = true;
                                        _17748_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17748_ladder_break)
                                    {
                                        break;
                                    }
                                    _17730++;
                                    continue;
                                }
                                if (_17728)
                                {
                                    break;
                                }
                                _17728 = true;
                                _17729 = false;
                                break;
                            } while(false);
                            if (!_17729)
                            {
                                _17531 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17544 < 0)
                            {
                                _17535 = true;
                            }
                            else
                            {
                                _17535 = _17544 >= 16;
                            }
                            if (_17535)
                            {
                                _17531 = 1.0;
                                break;
                            }
                            int _17563 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17563 == 1)
                                {
                                    _17686 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17563 == 2)
                                {
                                    _17687 = true;
                                }
                                else
                                {
                                    _17687 = _17563 == 6;
                                }
                                if (_17687)
                                {
                                    _17686 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17563 >= 3)
                                {
                                    _17687 = _17563 <= 5;
                                }
                                else
                                {
                                    _17687 = false;
                                }
                                if (_17687)
                                {
                                    _17686 = float(_17563 - 3) + 1.5;
                                    break;
                                }
                                _17686 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17716 = max(1.0, _17686);
                            }
                            else
                            {
                                _17716 = 1.0;
                            }
                            vec3 _17576 = vView.xyz + (_5490 * ((SceneLights_1.gObjectLights.data[_17118].shadow.z * _17716) * length(SceneLights_1.gObjectLights.data[_17118].position.xyz - vView.xyz)));
                            int _17577 = _17544 * 4;
                            vec4 _17599 = (((DeferredShadows_1.gShadowMatrix.data[_17577] * _17576.x) + (DeferredShadows_1.gShadowMatrix.data[_17577 + 1] * _17576.y)) + (DeferredShadows_1.gShadowMatrix.data[_17577 + 2] * _17576.z)) + DeferredShadows_1.gShadowMatrix.data[_17577 + 3];
                            float _17600 = _17599.w;
                            if (_17600 <= 0.0)
                            {
                                _17531 = 1.0;
                                break;
                            }
                            vec3 _17606 = _17599.xyz / vec3(_17600);
                            float _17611 = _17606.z;
                            if (_17611 >= 1.0)
                            {
                                _17535 = true;
                            }
                            else
                            {
                                _17535 = _17606.x < DeferredShadows_1.gShadowRect.data[_17544].x;
                            }
                            if (_17535)
                            {
                                _17535 = true;
                            }
                            else
                            {
                                _17535 = _17606.y < DeferredShadows_1.gShadowRect.data[_17544].y;
                            }
                            if (_17535)
                            {
                                _17535 = true;
                            }
                            else
                            {
                                _17535 = _17606.x > DeferredShadows_1.gShadowRect.data[_17544].z;
                            }
                            if (_17535)
                            {
                                _17535 = true;
                            }
                            else
                            {
                                _17535 = _17606.y > DeferredShadows_1.gShadowRect.data[_17544].w;
                            }
                            if (_17535)
                            {
                                _17531 = 1.0;
                                break;
                            }
                            float _17645 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17653 = vec4(DeferredShadows_1.gShadowRect.data[_17544].xy + vec2(_17645), DeferredShadows_1.gShadowRect.data[_17544].zw - vec2(_17645));
                            _20441 = _17653;
                            _20442 = -1.0;
                            _20443 = _17611;
                            vec2 _17656 = _17606.xy;
                            _19564 = _17656;
                            _19565 = DeferredShadows_1.gShadowParams.x;
                            _19566 = _17563;
                            _19567 = DeferredShadows_1.gShadowParams.z;
                            _19568 = -1.0;
                            _20462 = _17653;
                            _20463 = -1.0;
                            _20464 = _17611;
                            _19591 = _17656;
                            _19592 = DeferredShadows_1.gShadowParams.x;
                            _19593 = _17563;
                            _19594 = DeferredShadows_1.gShadowParams.z;
                            _19595 = -1.0;
                        }
                        do
                        {
                            if (_19568 >= 0.0)
                            {
                                _18250 = _19568;
                                break;
                            }
                            do
                            {
                                if (_19566 == 1)
                                {
                                    float _18277 = _19567 * _19565;
                                    float _18278 = _18277 * 0.5;
                                    float _18279 = _18277 * (-0.5);
                                    do
                                    {
                                        vec2 _18375 = clamp(_19564 + vec2(_18279), _20441.xy, _20441.zw);
                                        if (_20442 < 0.0)
                                        {
                                            _18368 = texture(tex8, vec3(_18375, _20443));
                                            break;
                                        }
                                        _18368 = texture(tex9, vec4(vec3(_18375, _20442), _20443));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18397 = clamp(_19564 + vec2(_18278, _18279), _20441.xy, _20441.zw);
                                        if (_20442 < 0.0)
                                        {
                                            _18390 = texture(tex8, vec3(_18397, _20443));
                                            break;
                                        }
                                        _18390 = texture(tex9, vec4(vec3(_18397, _20442), _20443));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18419 = clamp(_19564 + vec2(_18279, _18278), _20441.xy, _20441.zw);
                                        if (_20442 < 0.0)
                                        {
                                            _18412 = texture(tex8, vec3(_18419, _20443));
                                            break;
                                        }
                                        _18412 = texture(tex9, vec4(vec3(_18419, _20442), _20443));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18441 = clamp(_19564 + vec2(_18278), _20441.xy, _20441.zw);
                                        if (_20442 < 0.0)
                                        {
                                            _18434 = texture(tex8, vec3(_18441, _20443));
                                            break;
                                        }
                                        _18434 = texture(tex9, vec4(vec3(_18441, _20442), _20443));
                                        break;
                                    } while(false);
                                    _18267 = (((_18368 + _18390) + _18412) + _18434) * 0.25;
                                    break;
                                }
                                if (_19566 == 2)
                                {
                                    int _18269 = -1;
                                    float _18270 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18269 <= 1))
                                        {
                                            break;
                                        }
                                        int _18271 = -1;
                                        for (;;)
                                        {
                                            if (!(_18271 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18463 = clamp(_19564 + (vec2(float(_18271), float(_18269)) * (_19567 * _19565)), _20441.xy, _20441.zw);
                                                if (_20442 < 0.0)
                                                {
                                                    _18456 = texture(tex8, vec3(_18463, _20443));
                                                    break;
                                                }
                                                _18456 = texture(tex9, vec4(vec3(_18463, _20442), _20443));
                                                break;
                                            } while(false);
                                            _18271++;
                                            _18270 += _18456;
                                            continue;
                                        }
                                        _18269++;
                                        continue;
                                    }
                                    _18267 = _18270 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19566 >= 3)
                                {
                                    _18268 = _19566 <= 5;
                                }
                                else
                                {
                                    _18268 = false;
                                }
                                if (_18268)
                                {
                                    int _18350 = 3 + (2 * (_19566 - 3));
                                    vec2 _18489 = (_19564 / vec2(_19565)) + vec2(0.5);
                                    vec2 _18490 = floor(_18489);
                                    vec2 _18491 = _18489 - _18490;
                                    vec2 _18494 = (_18490 - vec2(0.5)) * _19565;
                                    float _18495 = _18491.x;
                                    if (_18350 == 3)
                                    {
                                        float _18610 = 2.0 * _18495;
                                        float _18611 = 3.0 - _18610;
                                        float _18612 = 1.0 + _18610;
                                        _18477 = vec4(_18611, _18612, 0.0, 0.0);
                                        _18478 = vec4(((2.0 - _18495) / _18611) - 1.0, (_18495 / _18612) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18350 == 5)
                                        {
                                            float _18595 = 3.0 * _18495;
                                            float _18596 = 4.0 - _18595;
                                            float _18597 = 1.0 + _18595;
                                            _18477 = vec4(_18596, 7.0, _18597, 0.0);
                                            _18478 = vec4(((3.0 - (2.0 * _18495)) / _18596) - 2.0, (3.0 + _18495) * 0.14285714924335479736328125, (_18495 / _18597) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18569 = 5.0 * _18495;
                                            float _18570 = _18569 - 6.0;
                                            float _18571 = 11.0 * _18495;
                                            float _18572 = _18571 - 28.0;
                                            float _18574 = (-17.0) - _18571;
                                            float _18576 = (-1.0) - _18569;
                                            _18477 = vec4(_18570, _18572, _18574, _18576);
                                            float _18578 = 4.0 * _18495;
                                            _18478 = vec4(((_18578 - 5.0) / _18570) - 3.0, ((_18578 - 16.0) / _18572) - 1.0, (((-5.0) - (7.0 * _18495)) / _18574) + 1.0, ((-_18495) / _18576) + 3.0);
                                        }
                                    }
                                    float _18497 = _18491.y;
                                    if (_18350 == 3)
                                    {
                                        float _18667 = 2.0 * _18497;
                                        float _18668 = 3.0 - _18667;
                                        float _18669 = 1.0 + _18667;
                                        _18479 = vec4(_18668, _18669, 0.0, 0.0);
                                        _18480 = vec4(((2.0 - _18497) / _18668) - 1.0, (_18497 / _18669) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18350 == 5)
                                        {
                                            float _18652 = 3.0 * _18497;
                                            float _18653 = 4.0 - _18652;
                                            float _18654 = 1.0 + _18652;
                                            _18479 = vec4(_18653, 7.0, _18654, 0.0);
                                            _18480 = vec4(((3.0 - (2.0 * _18497)) / _18653) - 2.0, (3.0 + _18497) * 0.14285714924335479736328125, (_18497 / _18654) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18626 = 5.0 * _18497;
                                            float _18627 = _18626 - 6.0;
                                            float _18628 = 11.0 * _18497;
                                            float _18629 = _18628 - 28.0;
                                            float _18631 = (-17.0) - _18628;
                                            float _18633 = (-1.0) - _18626;
                                            _18479 = vec4(_18627, _18629, _18631, _18633);
                                            float _18635 = 4.0 * _18497;
                                            _18480 = vec4(((_18635 - 5.0) / _18627) - 3.0, ((_18635 - 16.0) / _18629) - 1.0, (((-5.0) - (7.0 * _18497)) / _18631) + 1.0, ((-_18497) / _18633) + 3.0);
                                        }
                                    }
                                    int _18500 = (_18350 / 2) + 1;
                                    int _18481 = 0;
                                    float _18482 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18481 < 4))
                                        {
                                            break;
                                        }
                                        if (_18481 >= _18500)
                                        {
                                            break;
                                        }
                                        int _18483 = 0;
                                        for (;;)
                                        {
                                            if (!(_18483 < 4))
                                            {
                                                break;
                                            }
                                            if (_18483 >= _18500)
                                            {
                                                break;
                                            }
                                            int _18525 = _18483;
                                            do
                                            {
                                                vec2 _18686 = clamp(_18494 + (vec2(_18478[_18525], _18480[_18481]) * _19565), _20441.xy, _20441.zw);
                                                if (_20442 < 0.0)
                                                {
                                                    _18679 = texture(tex8, vec3(_18686, _20443));
                                                    break;
                                                }
                                                _18679 = texture(tex9, vec4(vec3(_18686, _20442), _20443));
                                                break;
                                            } while(false);
                                            _18483++;
                                            _18482 += ((_18477[_18525] * _18479[_18481]) * _18679);
                                            continue;
                                        }
                                        _18481++;
                                        continue;
                                    }
                                    _18267 = _18482 / (dot(_18477, vec4(1.0)) * dot(_18479, vec4(1.0)));
                                    break;
                                }
                                if (_19566 == 6)
                                {
                                    int _18360 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18361 = _19567 * _19565;
                                    float _18705 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18700 = 0;
                                    float _18701 = 0.0;
                                    float _18706 = float(_18360);
                                    for (;;)
                                    {
                                        if (!(_18700 < 32))
                                        {
                                            break;
                                        }
                                        if (_18700 >= _18360)
                                        {
                                            break;
                                        }
                                        float _18727 = (float(_18700) * 2.3999631404876708984375) + _18705;
                                        do
                                        {
                                            vec2 _18760 = clamp(_19564 + (vec2(cos(_18727), sin(_18727)) * (sqrt((float(_18700) + 0.5) / _18706) * _18361)), _20441.xy, _20441.zw);
                                            if (_20442 < 0.0)
                                            {
                                                _18753 = texture(tex8, vec3(_18760, _20443));
                                                break;
                                            }
                                            _18753 = texture(tex9, vec4(vec3(_18760, _20442), _20443));
                                            break;
                                        } while(false);
                                        _18700++;
                                        _18701 += _18753;
                                        continue;
                                    }
                                    _18267 = _18701 / _18706;
                                    break;
                                }
                                do
                                {
                                    vec2 _18782 = clamp(_19564, _20441.xy, _20441.zw);
                                    if (_20442 < 0.0)
                                    {
                                        _18775 = texture(tex8, vec3(_18782, _20443));
                                        break;
                                    }
                                    _18775 = texture(tex9, vec4(vec3(_18782, _20442), _20443));
                                    break;
                                } while(false);
                                _18267 = _18775;
                                break;
                            } while(false);
                            _18250 = _18267;
                            break;
                        } while(false);
                        if (_17534 > 0.0)
                        {
                            do
                            {
                                if (_19595 >= 0.0)
                                {
                                    _18797 = _19595;
                                    break;
                                }
                                do
                                {
                                    if (_19593 == 1)
                                    {
                                        float _18824 = _19594 * _19592;
                                        float _18825 = _18824 * 0.5;
                                        float _18826 = _18824 * (-0.5);
                                        do
                                        {
                                            vec2 _18922 = clamp(_19591 + vec2(_18826), _20462.xy, _20462.zw);
                                            if (_20463 < 0.0)
                                            {
                                                _18915 = texture(tex8, vec3(_18922, _20464));
                                                break;
                                            }
                                            _18915 = texture(tex9, vec4(vec3(_18922, _20463), _20464));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18944 = clamp(_19591 + vec2(_18825, _18826), _20462.xy, _20462.zw);
                                            if (_20463 < 0.0)
                                            {
                                                _18937 = texture(tex8, vec3(_18944, _20464));
                                                break;
                                            }
                                            _18937 = texture(tex9, vec4(vec3(_18944, _20463), _20464));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18966 = clamp(_19591 + vec2(_18826, _18825), _20462.xy, _20462.zw);
                                            if (_20463 < 0.0)
                                            {
                                                _18959 = texture(tex8, vec3(_18966, _20464));
                                                break;
                                            }
                                            _18959 = texture(tex9, vec4(vec3(_18966, _20463), _20464));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18988 = clamp(_19591 + vec2(_18825), _20462.xy, _20462.zw);
                                            if (_20463 < 0.0)
                                            {
                                                _18981 = texture(tex8, vec3(_18988, _20464));
                                                break;
                                            }
                                            _18981 = texture(tex9, vec4(vec3(_18988, _20463), _20464));
                                            break;
                                        } while(false);
                                        _18814 = (((_18915 + _18937) + _18959) + _18981) * 0.25;
                                        break;
                                    }
                                    if (_19593 == 2)
                                    {
                                        int _18816 = -1;
                                        float _18817 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18816 <= 1))
                                            {
                                                break;
                                            }
                                            int _18818 = -1;
                                            for (;;)
                                            {
                                                if (!(_18818 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _19010 = clamp(_19591 + (vec2(float(_18818), float(_18816)) * (_19594 * _19592)), _20462.xy, _20462.zw);
                                                    if (_20463 < 0.0)
                                                    {
                                                        _19003 = texture(tex8, vec3(_19010, _20464));
                                                        break;
                                                    }
                                                    _19003 = texture(tex9, vec4(vec3(_19010, _20463), _20464));
                                                    break;
                                                } while(false);
                                                _18818++;
                                                _18817 += _19003;
                                                continue;
                                            }
                                            _18816++;
                                            continue;
                                        }
                                        _18814 = _18817 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19593 >= 3)
                                    {
                                        _18815 = _19593 <= 5;
                                    }
                                    else
                                    {
                                        _18815 = false;
                                    }
                                    if (_18815)
                                    {
                                        int _18897 = 3 + (2 * (_19593 - 3));
                                        vec2 _19036 = (_19591 / vec2(_19592)) + vec2(0.5);
                                        vec2 _19037 = floor(_19036);
                                        vec2 _19038 = _19036 - _19037;
                                        vec2 _19041 = (_19037 - vec2(0.5)) * _19592;
                                        float _19042 = _19038.x;
                                        if (_18897 == 3)
                                        {
                                            float _19157 = 2.0 * _19042;
                                            float _19158 = 3.0 - _19157;
                                            float _19159 = 1.0 + _19157;
                                            _19024 = vec4(_19158, _19159, 0.0, 0.0);
                                            _19025 = vec4(((2.0 - _19042) / _19158) - 1.0, (_19042 / _19159) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18897 == 5)
                                            {
                                                float _19142 = 3.0 * _19042;
                                                float _19143 = 4.0 - _19142;
                                                float _19144 = 1.0 + _19142;
                                                _19024 = vec4(_19143, 7.0, _19144, 0.0);
                                                _19025 = vec4(((3.0 - (2.0 * _19042)) / _19143) - 2.0, (3.0 + _19042) * 0.14285714924335479736328125, (_19042 / _19144) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19116 = 5.0 * _19042;
                                                float _19117 = _19116 - 6.0;
                                                float _19118 = 11.0 * _19042;
                                                float _19119 = _19118 - 28.0;
                                                float _19121 = (-17.0) - _19118;
                                                float _19123 = (-1.0) - _19116;
                                                _19024 = vec4(_19117, _19119, _19121, _19123);
                                                float _19125 = 4.0 * _19042;
                                                _19025 = vec4(((_19125 - 5.0) / _19117) - 3.0, ((_19125 - 16.0) / _19119) - 1.0, (((-5.0) - (7.0 * _19042)) / _19121) + 1.0, ((-_19042) / _19123) + 3.0);
                                            }
                                        }
                                        float _19044 = _19038.y;
                                        if (_18897 == 3)
                                        {
                                            float _19214 = 2.0 * _19044;
                                            float _19215 = 3.0 - _19214;
                                            float _19216 = 1.0 + _19214;
                                            _19026 = vec4(_19215, _19216, 0.0, 0.0);
                                            _19027 = vec4(((2.0 - _19044) / _19215) - 1.0, (_19044 / _19216) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18897 == 5)
                                            {
                                                float _19199 = 3.0 * _19044;
                                                float _19200 = 4.0 - _19199;
                                                float _19201 = 1.0 + _19199;
                                                _19026 = vec4(_19200, 7.0, _19201, 0.0);
                                                _19027 = vec4(((3.0 - (2.0 * _19044)) / _19200) - 2.0, (3.0 + _19044) * 0.14285714924335479736328125, (_19044 / _19201) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19173 = 5.0 * _19044;
                                                float _19174 = _19173 - 6.0;
                                                float _19175 = 11.0 * _19044;
                                                float _19176 = _19175 - 28.0;
                                                float _19178 = (-17.0) - _19175;
                                                float _19180 = (-1.0) - _19173;
                                                _19026 = vec4(_19174, _19176, _19178, _19180);
                                                float _19182 = 4.0 * _19044;
                                                _19027 = vec4(((_19182 - 5.0) / _19174) - 3.0, ((_19182 - 16.0) / _19176) - 1.0, (((-5.0) - (7.0 * _19044)) / _19178) + 1.0, ((-_19044) / _19180) + 3.0);
                                            }
                                        }
                                        int _19047 = (_18897 / 2) + 1;
                                        int _19028 = 0;
                                        float _19029 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_19028 < 4))
                                            {
                                                break;
                                            }
                                            if (_19028 >= _19047)
                                            {
                                                break;
                                            }
                                            int _19030 = 0;
                                            for (;;)
                                            {
                                                if (!(_19030 < 4))
                                                {
                                                    break;
                                                }
                                                if (_19030 >= _19047)
                                                {
                                                    break;
                                                }
                                                int _19072 = _19030;
                                                do
                                                {
                                                    vec2 _19233 = clamp(_19041 + (vec2(_19025[_19072], _19027[_19028]) * _19592), _20462.xy, _20462.zw);
                                                    if (_20463 < 0.0)
                                                    {
                                                        _19226 = texture(tex8, vec3(_19233, _20464));
                                                        break;
                                                    }
                                                    _19226 = texture(tex9, vec4(vec3(_19233, _20463), _20464));
                                                    break;
                                                } while(false);
                                                _19030++;
                                                _19029 += ((_19024[_19072] * _19026[_19028]) * _19226);
                                                continue;
                                            }
                                            _19028++;
                                            continue;
                                        }
                                        _18814 = _19029 / (dot(_19024, vec4(1.0)) * dot(_19026, vec4(1.0)));
                                        break;
                                    }
                                    if (_19593 == 6)
                                    {
                                        int _18907 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18908 = _19594 * _19592;
                                        float _19252 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19247 = 0;
                                        float _19248 = 0.0;
                                        float _19253 = float(_18907);
                                        for (;;)
                                        {
                                            if (!(_19247 < 32))
                                            {
                                                break;
                                            }
                                            if (_19247 >= _18907)
                                            {
                                                break;
                                            }
                                            float _19274 = (float(_19247) * 2.3999631404876708984375) + _19252;
                                            do
                                            {
                                                vec2 _19307 = clamp(_19591 + (vec2(cos(_19274), sin(_19274)) * (sqrt((float(_19247) + 0.5) / _19253) * _18908)), _20462.xy, _20462.zw);
                                                if (_20463 < 0.0)
                                                {
                                                    _19300 = texture(tex8, vec3(_19307, _20464));
                                                    break;
                                                }
                                                _19300 = texture(tex9, vec4(vec3(_19307, _20463), _20464));
                                                break;
                                            } while(false);
                                            _19247++;
                                            _19248 += _19300;
                                            continue;
                                        }
                                        _18814 = _19248 / _19253;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19329 = clamp(_19591, _20462.xy, _20462.zw);
                                        if (_20463 < 0.0)
                                        {
                                            _19322 = texture(tex8, vec3(_19329, _20464));
                                            break;
                                        }
                                        _19322 = texture(tex9, vec4(vec3(_19329, _20463), _20464));
                                        break;
                                    } while(false);
                                    _18814 = _19322;
                                    break;
                                } while(false);
                                _18797 = _18814;
                                break;
                            } while(false);
                            _17536 = mix(_18250, _18797, _17534);
                        }
                        else
                        {
                            _17536 = _18250;
                        }
                        _17531 = mix(1.0, _17536, SceneLights_1.gObjectLights.data[_17118].shadow.y);
                        break;
                    } while(false);
                    _17119 = _17531;
                }
                else
                {
                    _17119 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_17118].shadow.x + 0.5) - 1) == 16)
                {
                    _17117 = _17119;
                }
                do
                {
                    int _19351 = int(SceneLights_1.gObjectLights.data[_17118].color.w);
                    if (_19351 == 3)
                    {
                        _19346 = -SceneLights_1.gObjectLights.data[_17118].direction.xyz;
                        _19344 = 0.0;
                        _19345 = 1.0;
                    }
                    else
                    {
                        vec3 _19356 = SceneLights_1.gObjectLights.data[_17118].position.xyz - vView.xyz;
                        float _19358 = max(length(_19356), 9.9999999747524270787835121154785e-07);
                        if (_19358 >= SceneLights_1.gObjectLights.data[_17118].position.w)
                        {
                            break;
                        }
                        vec3 _19364 = _19356 / vec3(_19358);
                        float _19365 = _19358 / SceneLights_1.gObjectLights.data[_17118].position.w;
                        float _19370 = clamp(1.0 - (((_19365 * _19365) * _19365) * _19365), 0.0, 1.0);
                        float _19382 = (_19370 * _19370) / max((SceneLights_1.gObjectLights.data[_17118].attenuation.x + (SceneLights_1.gObjectLights.data[_17118].attenuation.y * _19358)) + ((SceneLights_1.gObjectLights.data[_17118].attenuation.z * _19358) * _19358), 9.9999999747524270787835121154785e-07);
                        if (_19351 == 2)
                        {
                            float _19424 = dot(-_19364, SceneLights_1.gObjectLights.data[_17118].direction.xyz);
                            if (_19424 <= SceneLights_1.gObjectLights.data[_17118].spot.y)
                            {
                                break;
                            }
                            if (_19424 < SceneLights_1.gObjectLights.data[_17118].spot.x)
                            {
                                _19345 = _19382 * pow(max((_19424 - SceneLights_1.gObjectLights.data[_17118].spot.y) / max(SceneLights_1.gObjectLights.data[_17118].spot.x - SceneLights_1.gObjectLights.data[_17118].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_17118].direction.w);
                            }
                            else
                            {
                                _19345 = _19382;
                            }
                            _19344 = 0.0;
                        }
                        else
                        {
                            if (_19351 == 4)
                            {
                                vec3 _19389 = -_19356;
                                float _19392 = dot(_19389, SceneLights_1.gObjectLights.data[_17118].direction.xyz);
                                if (_19392 <= SceneLights_1.gObjectLights.data[_17118].attenuation.w)
                                {
                                    break;
                                }
                                float _19404 = sqrt(SceneLights_1.gObjectLights.data[_17118].attenuation.w * 0.5);
                                if (_19404 > 0.0)
                                {
                                    _19344 = smoothstep(SceneLights_1.gObjectLights.data[_17118].attenuation.w, SceneLights_1.gObjectLights.data[_17118].attenuation.w + _19404, _19392);
                                }
                                else
                                {
                                    _19344 = 1.0;
                                }
                                float _19412 = dot(_19389, cross(SceneLights_1.gObjectLights.data[_17118].direction.xyz, SceneLights_1.gObjectLights.data[_17118].up.xyz) * SceneLights_1.gObjectLights.data[_17118].up.w) / _19392;
                                float _19414 = dot(_19389, SceneLights_1.gObjectLights.data[_17118].up.xyz) / _19392;
                                float _19495 = SceneLights_1.gObjectLights.data[_17118].beam.y + (SceneLights_1.gObjectLights.data[_17118].beam.w * clamp(_19412 / SceneLights_1.gObjectLights.data[_17118].shape.z, 0.0, 1.0));
                                float _19512 = SceneLights_1.gObjectLights.data[_17118].spot.y / max(abs(_19414 - SceneLights_1.gObjectLights.data[_17118].spot.x), SceneLights_1.gObjectLights.data[_17118].spot.y);
                                float _19416 = _19344;
                                _19344 = max(0.0, SceneLights_1.gObjectLights.data[_17118].direction.w);
                                _19345 = _19382 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17118].shape.x, SceneLights_1.gObjectLights.data[_17118].beam.x, abs(_19412))) * (1.0 - smoothstep(_19495 - SceneLights_1.gObjectLights.data[_17118].spot.w, _19495 + SceneLights_1.gObjectLights.data[_17118].spot.w, _19414))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17118].shape.y, SceneLights_1.gObjectLights.data[_17118].beam.z, -_19414))) * mix(SceneLights_1.gObjectLights.data[_17118].shape.w, 1.0, _19512 * _19512)) * _19416);
                            }
                            else
                            {
                                _19344 = 0.0;
                                _19345 = _19382;
                            }
                        }
                        _19346 = _19364;
                    }
                    float _19450 = _19345 * _17119;
                    float _19452 = dot(_5490, _19346);
                    float _19457 = (_19452 + _19344) / (1.0 + _19344);
                    if (_19457 <= 0.0)
                    {
                        break;
                    }
                    _17115 += ((SceneLights_1.gObjectLights.data[_17118].color.xyz * _19457) * _19450);
                    if (_19452 <= 0.0)
                    {
                        break;
                    }
                    _17116 += ((SceneLights_1.gObjectLights.data[_17118].color.xyz * pow(max(dot(_5490, normalize(_19346 + _17164)), 0.0), _17168)) * _19450);
                    break;
                } while(false);
                _17118++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _17119 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _17119 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _17113 = max(_17516 - (_17471 * ((1.0 - _17117) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _17114 = _20431 * (1.0 - ((1.0 - _17117) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _17113 = _17516;
                _17114 = _20431;
            }
            _17113 = (_17113 + (max(_17426 - _17471, vec3(0.0)) * min(_17115, vec3(1.0)))) + min(_17116 * _17119, vec3(1.0));
        }
        else
        {
            _17114 = _20431;
            _17113 = _17426;
        }
        vec3 _19524 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19526 = _19524 * vec3(0.077399380505084991455078125);
        vec3 _19531 = pow((_19524 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19519;
        if (_19524.x <= 0.040449999272823333740234375)
        {
            _19519 = _19526.x;
        }
        else
        {
            _19519 = _19531.x;
        }
        float _19520;
        if (_19524.y <= 0.040449999272823333740234375)
        {
            _19520 = _19526.y;
        }
        else
        {
            _19520 = _19531.y;
        }
        float _19521;
        if (_19524.z <= 0.040449999272823333740234375)
        {
            _19521 = _19526.z;
        }
        else
        {
            _19521 = _19531.z;
        }
        _17112 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19519, _19520, _19521), _17113 + _17114, vec3(_17272)), _20428.w);
        break;
    } while(false);
    rhi_FragColor = _17112;
}

