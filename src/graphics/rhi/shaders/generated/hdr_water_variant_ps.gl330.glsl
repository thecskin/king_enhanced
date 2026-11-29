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
    bool _17723 = false;
    bool _14576 = false;
    bool _14369 = false;
    bool _13664 = false;
    bool _11847 = false;
    bool _11640 = false;
    bool _10935 = false;
    bool _9118 = false;
    bool _8911 = false;
    bool _8206 = false;
    vec3 _5515 = dFdx(vView.xyz);
    vec3 _5518 = dFdy(vView.xyz);
    vec3 _5490 = normalize(cross(_5515, _5518));
    vec3 _5484;
    if (dot(_5490, vView.xyz) > 0.0)
    {
        _5484 = -_5490;
    }
    else
    {
        _5484 = _5490;
    }
    float _5497 = length(vNormal.xyz);
    if (_5497 > 9.9999999747524270787835121154785e-07)
    {
        _5484 = vNormal.xyz / vec3(_5497);
    }
    else
    {
        _5484 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5484, _5484) < (-0.89999997615814208984375))
    {
        _5484 = -_5484;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5520;
    do
    {
        int _5521;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5521 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5521 = -1;
        }
        bool _5522;
        if (_5521 >= 0)
        {
            _5522 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5522 = false;
        }
        if (_5522)
        {
            float _5556 = (SceneMaterial_1.gMatParams.z * float(_5521)) * 0.0039215688593685626983642578125;
            float _5523;
            if (_5556 > 0.9900000095367431640625)
            {
                _5523 = 1.0;
            }
            else
            {
                _5523 = _5556;
            }
            _5520 = _5523;
            break;
        }
        _5520 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5520);
    bool _5585 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5815 = dFdx(vView.xyz);
    vec3 _5818 = dFdy(vView.xyz);
    vec3 _5590 = cross(_5815, _5818);
    bool _5591 = STAGES > 0;
    vec4 _5568;
    if (_5591)
    {
        if (S0_TEX != 0)
        {
            vec2 _5819;
            if (S0_UV == 1)
            {
                _5819 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5819 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5819 = vUv3;
                    }
                    else
                    {
                        _5819 = vUv0;
                    }
                }
            }
            _5568 = texture(tex0, _5819);
        }
        else
        {
            _5568 = vec4(1.0);
        }
    }
    else
    {
        _5568 = vec4(1.0);
    }
    bool _5603 = STAGES > 1;
    vec4 _5569;
    vec2 _5570;
    if (_5603)
    {
        if (S1_TEX != 0)
        {
            vec2 _5839;
            if (S1_UV == 1)
            {
                _5839 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5839 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5839 = vUv3;
                    }
                    else
                    {
                        _5839 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5859;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5878 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5881 = cos(_5878) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5883 = sin(_5878) * SceneMaterial_1.gStageBump.data[0].x;
                        _5859 = vec4(_5881, _5883, -_5883, _5881);
                    }
                    else
                    {
                        _5859 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5895 = ((_5568.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5897 = _5895.x;
                    float _5900 = _5895.y;
                    _5570 = _5839 + vec2((_5859.x * _5897) + (_5859.z * _5900), (_5859.y * _5897) + (_5859.w * _5900));
                }
                else
                {
                    _5570 = _5839;
                }
            }
            else
            {
                _5570 = _5839;
            }
            _5569 = texture(tex1, _5570);
        }
        else
        {
            _5569 = vec4(1.0);
        }
    }
    else
    {
        _5569 = vec4(1.0);
    }
    bool _5628 = STAGES > 2;
    vec4 _5571;
    if (_5628)
    {
        if (S2_TEX != 0)
        {
            vec2 _5909;
            if (S2_UV == 1)
            {
                _5909 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5909 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5909 = vUv3;
                    }
                    else
                    {
                        _5909 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5929;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5948 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5951 = cos(_5948) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5953 = sin(_5948) * SceneMaterial_1.gStageBump.data[1].x;
                        _5929 = vec4(_5951, _5953, -_5953, _5951);
                    }
                    else
                    {
                        _5929 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5965 = ((_5569.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5967 = _5965.x;
                    float _5970 = _5965.y;
                    _5570 = _5909 + vec2((_5929.x * _5967) + (_5929.z * _5970), (_5929.y * _5967) + (_5929.w * _5970));
                }
                else
                {
                    _5570 = _5909;
                }
            }
            else
            {
                _5570 = _5909;
            }
            _5571 = texture(tex2, _5570);
        }
        else
        {
            _5571 = vec4(1.0);
        }
    }
    else
    {
        _5571 = vec4(1.0);
    }
    bool _5653 = STAGES > 3;
    vec4 _5572;
    if (_5653)
    {
        if (S3_TEX != 0)
        {
            vec2 _5979;
            if (S3_UV == 1)
            {
                _5979 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5979 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5979 = vUv3;
                    }
                    else
                    {
                        _5979 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5999;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _6018 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _6021 = cos(_6018) * SceneMaterial_1.gStageBump.data[2].x;
                        float _6023 = sin(_6018) * SceneMaterial_1.gStageBump.data[2].x;
                        _5999 = vec4(_6021, _6023, -_6023, _6021);
                    }
                    else
                    {
                        _5999 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _6035 = ((_5571.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _6037 = _6035.x;
                    float _6040 = _6035.y;
                    _5570 = _5979 + vec2((_5999.x * _6037) + (_5999.z * _6040), (_5999.y * _6037) + (_5999.w * _6040));
                }
                else
                {
                    _5570 = _5979;
                }
            }
            else
            {
                _5570 = _5979;
            }
            _5572 = texture(tex3, _5570);
        }
        else
        {
            _5572 = vec4(1.0);
        }
    }
    else
    {
        _5572 = vec4(1.0);
    }
    if (_5591)
    {
        if (S0_TEX == 2)
        {
            if (_5568.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5603)
    {
        if (S1_TEX == 2)
        {
            if (_5569.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5628)
    {
        if (S2_TEX == 2)
        {
            if (_5571.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5653)
    {
        if (S3_TEX == 2)
        {
            if (_5572.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5573;
    if (_5585)
    {
        _5573 = S0_COLOR_OP != 22;
    }
    else
    {
        _5573 = false;
    }
    vec4 _6049;
    if (_5573)
    {
        vec3 _6098 = clamp(_5568.xyz, vec3(0.0), vec3(1.0));
        vec3 _6066 = _6098 * 12.9200000762939453125;
        vec3 _6070 = (pow(_6098, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6060;
        if (_6098.x <= 0.003130800090730190277099609375)
        {
            _6060 = _6066.x;
        }
        else
        {
            _6060 = _6070.x;
        }
        float _6061;
        if (_6098.y <= 0.003130800090730190277099609375)
        {
            _6061 = _6066.y;
        }
        else
        {
            _6061 = _6070.y;
        }
        float _6062;
        if (_6098.z <= 0.003130800090730190277099609375)
        {
            _6062 = _6066.z;
        }
        else
        {
            _6062 = _6070.z;
        }
        _6049 = vec4(vec3(_6060, _6061, _6062), _5568.w);
    }
    else
    {
        _6049 = _5568;
    }
    bool _6099;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6099 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _6099 = false;
    }
    vec4 _6100;
    if (_6099)
    {
        _6100 = vec4(0.0, 0.0, 0.0, _6049.w);
    }
    else
    {
        _6100 = _6049;
    }
    if (_5585)
    {
        _5573 = S1_COLOR_OP != 22;
    }
    else
    {
        _5573 = false;
    }
    vec4 _6127;
    if (_5573)
    {
        vec3 _6176 = clamp(_5569.xyz, vec3(0.0), vec3(1.0));
        vec3 _6144 = _6176 * 12.9200000762939453125;
        vec3 _6148 = (pow(_6176, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6138;
        if (_6176.x <= 0.003130800090730190277099609375)
        {
            _6138 = _6144.x;
        }
        else
        {
            _6138 = _6148.x;
        }
        float _6139;
        if (_6176.y <= 0.003130800090730190277099609375)
        {
            _6139 = _6144.y;
        }
        else
        {
            _6139 = _6148.y;
        }
        float _6140;
        if (_6176.z <= 0.003130800090730190277099609375)
        {
            _6140 = _6144.z;
        }
        else
        {
            _6140 = _6148.z;
        }
        _6127 = vec4(vec3(_6138, _6139, _6140), _5569.w);
    }
    else
    {
        _6127 = _5569;
    }
    bool _6177;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6177 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6177 = false;
    }
    vec4 _6178;
    if (_6177)
    {
        _6178 = vec4(0.0, 0.0, 0.0, _6127.w);
    }
    else
    {
        _6178 = _6127;
    }
    vec4 _5574 = _6178;
    if (_5585)
    {
        _5573 = S2_COLOR_OP != 22;
    }
    else
    {
        _5573 = false;
    }
    vec4 _6205;
    if (_5573)
    {
        vec3 _6254 = clamp(_5571.xyz, vec3(0.0), vec3(1.0));
        vec3 _6222 = _6254 * 12.9200000762939453125;
        vec3 _6226 = (pow(_6254, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6216;
        if (_6254.x <= 0.003130800090730190277099609375)
        {
            _6216 = _6222.x;
        }
        else
        {
            _6216 = _6226.x;
        }
        float _6217;
        if (_6254.y <= 0.003130800090730190277099609375)
        {
            _6217 = _6222.y;
        }
        else
        {
            _6217 = _6226.y;
        }
        float _6218;
        if (_6254.z <= 0.003130800090730190277099609375)
        {
            _6218 = _6222.z;
        }
        else
        {
            _6218 = _6226.z;
        }
        _6205 = vec4(vec3(_6216, _6217, _6218), _5571.w);
    }
    else
    {
        _6205 = _5571;
    }
    bool _6255;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6255 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6255 = false;
    }
    vec4 _6256;
    if (_6255)
    {
        _6256 = vec4(0.0, 0.0, 0.0, _6205.w);
    }
    else
    {
        _6256 = _6205;
    }
    vec4 _5575 = _6256;
    vec4 _6283;
    if (_5585)
    {
        vec3 _6332 = clamp(_5572.xyz, vec3(0.0), vec3(1.0));
        vec3 _6300 = _6332 * 12.9200000762939453125;
        vec3 _6304 = (pow(_6332, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6294;
        if (_6332.x <= 0.003130800090730190277099609375)
        {
            _6294 = _6300.x;
        }
        else
        {
            _6294 = _6304.x;
        }
        float _6295;
        if (_6332.y <= 0.003130800090730190277099609375)
        {
            _6295 = _6300.y;
        }
        else
        {
            _6295 = _6304.y;
        }
        float _6296;
        if (_6332.z <= 0.003130800090730190277099609375)
        {
            _6296 = _6300.z;
        }
        else
        {
            _6296 = _6304.z;
        }
        _6283 = vec4(vec3(_6294, _6295, _6296), _5572.w);
    }
    else
    {
        _6283 = _5572;
    }
    bool _6333;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6333 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6333 = false;
    }
    vec4 _6334;
    if (_6333)
    {
        _6334 = vec4(0.0, 0.0, 0.0, _6283.w);
    }
    else
    {
        _6334 = _6283;
    }
    vec4 _5576 = _6334;
    if (_5603)
    {
        _5573 = S1_TEX != 0;
    }
    else
    {
        _5573 = false;
    }
    if (_5573)
    {
        _5573 = S1_COLOR_OP != 22;
    }
    else
    {
        _5573 = false;
    }
    if (_5573)
    {
        _5573 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _5573 = false;
    }
    if (_5573)
    {
        vec4 _6362;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _6362 = _5569;
                break;
            }
            bool _6375 = _5569.w > 0.5;
            vec3 _6363;
            if (_6375)
            {
                _6363 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
            }
            else
            {
                _6363 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
            }
            vec3 _6395 = _6363;
            vec3 _6396 = _5569.xyz * _6395;
            float _6402 = max(max(_6396.x, _6396.y), max(_6396.z, 0.001000000047497451305389404296875));
            vec3 _6409 = _6396 * ((0.800000011920928955078125 * (1.0 - exp(_6402 * (-1.25)))) / _6402);
            if (!_6375)
            {
                _6363 = _6409 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _5569.w) * (1.0 - dot(_6100.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _6363 = _6409;
            }
            _6362 = vec4(_6363 * SceneEnvironment_1.gDialTint.w, _5569.w);
            break;
        } while(false);
        _5574 = _6362;
    }
    vec3 _5577 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6452 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6437;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6520;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6539 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6542 = cos(_6539) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6544 = sin(_6539) * SceneMaterial_1.gStageBump.data[0].x;
                    _6520 = vec4(_6542, _6544, -_6544, _6542);
                }
                else
                {
                    _6520 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6556 = ((_5568.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6558 = _6556.x;
                float _6561 = _6556.y;
                _6437 = vec2((_6520.x * _6558) + (_6520.z * _6561), (_6520.y * _6558) + (_6520.w * _6561));
            }
            else
            {
                _6437 = vec2(0.0);
            }
        }
        else
        {
            _6437 = vec2(0.0);
        }
        vec2 _6438;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6570;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6589 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6592 = cos(_6589) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6594 = sin(_6589) * SceneMaterial_1.gStageBump.data[1].x;
                    _6570 = vec4(_6592, _6594, -_6594, _6592);
                }
                else
                {
                    _6570 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6606 = ((_5569.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6608 = _6606.x;
                float _6611 = _6606.y;
                _6438 = vec2((_6570.x * _6608) + (_6570.z * _6611), (_6570.y * _6608) + (_6570.w * _6611));
            }
            else
            {
                _6438 = vec2(0.0);
            }
        }
        else
        {
            _6438 = vec2(0.0);
        }
        vec2 _6439;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6620;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6639 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6642 = cos(_6639) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6644 = sin(_6639) * SceneMaterial_1.gStageBump.data[2].x;
                    _6620 = vec4(_6642, _6644, -_6644, _6642);
                }
                else
                {
                    _6620 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6656 = ((_5571.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6658 = _6656.x;
                float _6661 = _6656.y;
                _6439 = vec2((_6620.x * _6658) + (_6620.z * _6661), (_6620.y * _6658) + (_6620.w * _6661));
            }
            else
            {
                _6439 = vec2(0.0);
            }
        }
        else
        {
            _6439 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6452 == 1)
                {
                    vec3 _6670;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6670 = vNormal.xyz;
                    }
                    else
                    {
                        _6670 = _5590;
                    }
                    if (dot(_6670, vView.xyz) > 0.0)
                    {
                        _6670 = -_6670;
                    }
                    vec3 _6874 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6911 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6915 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6919 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6920 = cross(_6915, _6919);
                    vec3 _6929 = vec3(dot(_6874, _6920), dot(_6874, cross(_6919, _6911)), dot(_6874, cross(_6911, _6915))) / vec3(dot(_6911, _6920));
                    vec3 _6695 = -vView.xyz;
                    vec3 _7020 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7024 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7028 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7029 = cross(_7024, _7028);
                    vec3 _6697 = normalize(vec3(dot(_6695, _7029), dot(_6695, cross(_7028, _7020)), dot(_6695, cross(_7020, _7024))) / vec3(dot(_7020, _7029)));
                    vec3 _7129 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7133 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7137 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7138 = cross(_7133, _7137);
                    vec3 _6700 = normalize(vec3(dot(_6670, _7138), dot(_6670, cross(_7137, _7129)), dot(_6670, cross(_7129, _7133))) / vec3(dot(_7129, _7138)));
                    vec3 _6705 = normalize(vec3(_6700.xy * 0.00999999977648258209228515625, _6700.z));
                    vec3 _6671;
                    if (abs(_6705.z) < 0.89999997615814208984375)
                    {
                        _6671 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6671 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6714 = normalize(cross(_6671, _6705));
                    vec2 _6718 = _6437 * SceneWater_1.gWaterParams.x;
                    vec3 _6726 = normalize((_6705 + (_6714 * _6718.x)) + (cross(_6705, _6714) * _6718.y));
                    vec3 _6728 = reflect(-_6697, _6726);
                    float _6729 = dot(_6728, _6705);
                    vec3 _6672;
                    if (_6729 < 0.0)
                    {
                        _6672 = normalize(_6728 - (_6705 * (2.0 * _6729)));
                    }
                    else
                    {
                        _6672 = _6728;
                    }
                    float _7237 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7259 = vec4(_6929, 1.0);
                    vec3 _7267 = vec3(dot(_7259, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7259, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7259, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7306 = _7267 + (vec3(dot(_6705, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6705, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6705, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7267.z))));
                    vec3 _6753 = normalize(vec3(dot(_6672, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6672, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6672, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7344 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20252;
                    float _20253;
                    float _20254;
                    float _20255;
                    float _20256;
                    do
                    {
                        vec2 _20288 = vec2(0.0);
                        float _20289 = 0.0;
                        float _20290 = 0.0;
                        float _20291 = 0.0;
                        float _20292 = 0.0;
                        bool _7366;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7366 = true;
                        }
                        else
                        {
                            _7366 = _7237 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7366)
                        {
                            _7366 = true;
                        }
                        else
                        {
                            _7366 = _7306.z <= 0.0500000007450580596923828125;
                        }
                        if (_7366)
                        {
                            _20252 = _20288;
                            _20253 = _20289;
                            _20254 = _20290;
                            _20255 = _20291;
                            _20256 = _20292;
                            break;
                        }
                        float _7421 = _6753.z;
                        float _7367;
                        if (_7421 < 0.0)
                        {
                            _7367 = min(SceneWater_1.gWaterSsr.params.z, (_7306.z - 0.0500000007450580596923828125) / (-_7421));
                        }
                        else
                        {
                            _7367 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7367 <= 0.0)
                        {
                            _20252 = _20288;
                            _20253 = _20289;
                            _20254 = _20290;
                            _20255 = _20291;
                            _20256 = _20292;
                            break;
                        }
                        vec3 _7438 = _7306 + (_6753 * _7367);
                        float _7727 = _7306.z;
                        vec3 _7748 = vec3((((vec2(((_7306.x * SceneWater_1.gWaterSsr.projection.x) / _7727) + SceneWater_1.gWaterSsr.projection.z, -(((_7306.y * SceneWater_1.gWaterSsr.projection.y) / _7727) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7727);
                        float _7755 = _7438.z;
                        vec3 _7776 = vec3((((vec2(((_7438.x * SceneWater_1.gWaterSsr.projection.x) / _7755) + SceneWater_1.gWaterSsr.projection.z, -(((_7438.y * SceneWater_1.gWaterSsr.projection.y) / _7755) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7755);
                        vec2 _7448 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7450 = _7748.xy;
                        vec2 _7451 = _7776.xy - _7450;
                        float _7452 = length(_7451);
                        float _7780 = _7451.x;
                        float _7777;
                        if (_7780 > 0.0)
                        {
                            _7777 = min(1.0, (_7448.x - _7748.x) / _7780);
                        }
                        else
                        {
                            if (_7780 < 0.0)
                            {
                                _7777 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7748.x) / _7780);
                            }
                            else
                            {
                                _7777 = 1.0;
                            }
                        }
                        float _7799 = _7451.y;
                        if (_7799 > 0.0)
                        {
                            _7777 = min(_7777, (_7448.y - _7748.y) / _7799);
                        }
                        else
                        {
                            if (_7799 < 0.0)
                            {
                                _7777 = min(_7777, (SceneWater_1.gWaterSsr.viewport.y - _7748.y) / _7799);
                            }
                        }
                        float _7820 = max(_7777, 0.0);
                        if ((_7452 * _7820) < 1.5)
                        {
                            _20252 = _20288;
                            _20253 = _20289;
                            _20254 = _20290;
                            _20255 = _20291;
                            _20256 = _20292;
                            break;
                        }
                        int _7461 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7370 = -1.0;
                        _7366 = true;
                        bool _7368 = false;
                        float _7371 = _7306.z;
                        float _7372 = 0.0;
                        bool _7369 = true;
                        float _7373 = 0.0;
                        int _7374 = 0;
                        int _7375 = 0;
                        float _7463 = _7748.z;
                        float _7468 = float(_7461);
                        float _7472 = _7776.z - _7463;
                        float _7376;
                        float _7377;
                        bool _7378;
                        bool _7379;
                        bool _7380;
                        bool _7381;
                        bool _7382;
                        bool _7383;
                        bool _7384;
                        bool _7388;
                        float _7389;
                        float _7390;
                        for (;;)
                        {
                            if (!(_7374 < 128))
                            {
                                _7376 = -1.0;
                                break;
                            }
                            if (_7375 >= _7461)
                            {
                                _7376 = -1.0;
                                break;
                            }
                            float _7491 = (((float(_7375) + 1.0) - _7344) / _7468) * _7820;
                            float _7493 = 1.0 / mix(_7463, _7776.z, _7491);
                            float _7496 = (_7370 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7366)
                            {
                                _7378 = !_7368;
                            }
                            else
                            {
                                _7378 = false;
                            }
                            if (_7378)
                            {
                                _7379 = _7370 > 0.0;
                            }
                            else
                            {
                                _7379 = false;
                            }
                            if (_7379)
                            {
                                _7380 = _7371 < _7496;
                            }
                            else
                            {
                                _7380 = false;
                            }
                            if (_7380)
                            {
                                _7381 = _7496 < _7493;
                            }
                            else
                            {
                                _7381 = false;
                            }
                            if (_7381)
                            {
                                float _7526 = ((1.0 / _7496) - _7463) / _7472;
                                if (_7526 > _7372)
                                {
                                    _7382 = _7526 < _7491;
                                }
                                else
                                {
                                    _7382 = false;
                                }
                                if (_7382)
                                {
                                    _7376 = _7526;
                                    _7377 = _7496;
                                }
                                else
                                {
                                    _7376 = _7491;
                                    _7377 = _7493;
                                }
                            }
                            else
                            {
                                _7382 = _7381;
                                _7376 = _7491;
                                _7377 = _7493;
                            }
                            if (!_7382)
                            {
                                _7375++;
                            }
                            if ((_7376 * _7452) >= 1.5)
                            {
                                float _7548 = _7376;
                                vec2 _7550 = mix(_7450, _7776.xy, vec2(_7548));
                                vec4 _7830 = texelFetch(tex11, ivec2(int(_7550.x), int(_7550.y)), 0);
                                float _7832 = _7830.w;
                                float _7553 = _7377 - _7832;
                                if (_7553 > 0.0)
                                {
                                    _7383 = _7366;
                                }
                                else
                                {
                                    _7383 = false;
                                }
                                if (_7383)
                                {
                                    _7384 = _7553 < (SceneWater_1.gWaterSsr.params.y + abs(_7377 - _7371));
                                }
                                else
                                {
                                    _7384 = false;
                                }
                                if (_7384)
                                {
                                    float _7385 = _7372;
                                    float _7386 = _7376;
                                    int _7387 = 0;
                                    for (;;)
                                    {
                                        if (!(_7387 < 5))
                                        {
                                            break;
                                        }
                                        float _7584 = (_7385 + _7386) * 0.5;
                                        vec2 _7588 = mix(_7450, _7776.xy, vec2(_7584));
                                        if ((1.0 / mix(_7463, _7776.z, _7584)) > texelFetch(tex11, ivec2(int(_7588.x), int(_7588.y)), 0).w)
                                        {
                                            _7389 = _7385;
                                            _7390 = _7584;
                                        }
                                        else
                                        {
                                            _7389 = _7584;
                                            _7390 = _7386;
                                        }
                                        _7385 = _7389;
                                        _7386 = _7390;
                                        _7387++;
                                        continue;
                                    }
                                    float _7606 = 1.0 / mix(_7463, _7776.z, _7385);
                                    float _7609 = 1.0 / mix(_7463, _7776.z, _7386);
                                    vec2 _7614 = mix(_7450, _7776.xy, vec2(_7386));
                                    if ((_7609 - texelFetch(tex11, ivec2(int(_7614.x), int(_7614.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7609 - _7606)))
                                    {
                                        vec2 _7860 = mix(_7450, _7776.xy, vec2(_7385)) - vec2(0.5);
                                        vec2 _7861 = floor(_7860);
                                        vec2 _7862 = _7860 - _7861;
                                        vec2 _7864 = _7861 + vec2(0.5);
                                        vec2 _7866 = _7861 + vec2(1.5, 0.5);
                                        float _7868 = _7862.x;
                                        vec2 _7870 = _7861 + vec2(0.5, 1.5);
                                        vec2 _7872 = _7861 + vec2(1.5);
                                        float _7624 = _7606 - mix(mix(texelFetch(tex11, ivec2(int(_7864.x), int(_7864.y)), 0).w, texelFetch(tex11, ivec2(int(_7866.x), int(_7866.y)), 0).w, _7868), mix(texelFetch(tex11, ivec2(int(_7870.x), int(_7870.y)), 0).w, texelFetch(tex11, ivec2(int(_7872.x), int(_7872.y)), 0).w, _7868), _7862.y);
                                        vec2 _7928 = mix(_7450, _7776.xy, vec2(_7386)) - vec2(0.5);
                                        vec2 _7929 = floor(_7928);
                                        vec2 _7930 = _7928 - _7929;
                                        vec2 _7932 = _7929 + vec2(0.5);
                                        vec2 _7934 = _7929 + vec2(1.5, 0.5);
                                        float _7936 = _7930.x;
                                        vec2 _7938 = _7929 + vec2(0.5, 1.5);
                                        vec2 _7940 = _7929 + vec2(1.5);
                                        float _7629 = _7609 - mix(mix(texelFetch(tex11, ivec2(int(_7932.x), int(_7932.y)), 0).w, texelFetch(tex11, ivec2(int(_7934.x), int(_7934.y)), 0).w, _7936), mix(texelFetch(tex11, ivec2(int(_7938.x), int(_7938.y)), 0).w, texelFetch(tex11, ivec2(int(_7940.x), int(_7940.y)), 0).w, _7936), _7930.y);
                                        if (_7629 > _7624)
                                        {
                                            _7370 = max(_7385 + ((_7386 - _7385) * clamp((-_7624) / (_7629 - _7624), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7370 = _7386;
                                        }
                                        _7376 = _7370;
                                        break;
                                    }
                                }
                                bool _7649 = _7553 <= 0.0;
                                if (_7369)
                                {
                                    _7388 = _7649;
                                }
                                else
                                {
                                    _7388 = false;
                                }
                                _7369 = _7388;
                                _7370 = _7832;
                                _7366 = _7649;
                            }
                            if (_7369)
                            {
                                _7373 = _7376;
                            }
                            _7368 = _7382;
                            _7371 = _7377;
                            _7372 = _7376;
                            _7374++;
                            continue;
                        }
                        if (_7376 < 0.0)
                        {
                            float _7999 = _7306.z;
                            float _8000 = _7438.z - _7999;
                            float _7993;
                            if (abs(_8000) > 9.9999997473787516355514526367188e-05)
                            {
                                _7993 = clamp(((1.0 / mix(_7463, _7776.z, _7373)) - _7999) / _8000, 0.0, 1.0);
                            }
                            else
                            {
                                _7993 = _7373;
                            }
                            float _8010 = _7993 * _7367;
                            _20292 = _8010;
                            _20252 = _20288;
                            _20253 = _20289;
                            _20254 = _20290;
                            _20255 = _20291;
                            _20256 = _8010;
                            break;
                        }
                        vec2 _20317 = mix(_7450, _7776.xy, vec2(_7376));
                        float _20318 = 1.0 / mix(_7463, _7776.z, _7376);
                        float _8017 = _7306.z;
                        float _8018 = _7438.z - _8017;
                        float _8011;
                        if (abs(_8018) > 9.9999997473787516355514526367188e-05)
                        {
                            _8011 = clamp(((1.0 / mix(_7463, _7776.z, _7376)) - _8017) / _8018, 0.0, 1.0);
                        }
                        else
                        {
                            _8011 = _7376;
                        }
                        float _8028 = _8011 * _7367;
                        float _20319 = _8028;
                        float _20321 = _8028;
                        vec2 _7695 = min(_20317 - SceneWater_1.gWaterSsr.viewport.xy, _7448 - _20317) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7377 = clamp(min(_7695.x, _7695.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7377 = 1.0;
                        }
                        _20252 = _20317;
                        _20253 = _20318;
                        _20254 = _20319;
                        _20255 = ((_7377 * clamp((_7421 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20319 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7237));
                        _20256 = _20321;
                        break;
                    } while(false);
                    vec3 _20218;
                    bool _20219;
                    do
                    {
                        vec3 _20231 = _6672;
                        bool _20232 = false;
                        if (_20254 > 0.0)
                        {
                            vec3 _8042 = (_6929 + (_6672 * _20254)) - SceneWater_1.gWaterProbe.xyz;
                            float _8043 = length(_8042);
                            if (_8043 > 0.5)
                            {
                                vec3 _8047 = _8042 / vec3(_8043);
                                _20231 = _8047;
                                _20218 = _8047;
                                _20219 = _20232;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _8075;
                            do
                            {
                                vec3 _8076 = _6929;
                                int _8085 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_8085 == 1)
                                {
                                    vec3 _8095 = _8076;
                                    vec2 _8101 = abs(_8095.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _8106 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_8101.x, _8101.y));
                                    if (_8106 <= 0.0)
                                    {
                                        _8075 = _6672;
                                        break;
                                    }
                                    vec3 _8111 = _8076;
                                    _8111.z = clamp(_8111.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _8076 = _8111;
                                    float _8077;
                                    if (abs(_6672.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8077 = _6672.x;
                                    }
                                    else
                                    {
                                        _8077 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8078;
                                    if (abs(_6672.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8078 = _6672.y;
                                    }
                                    else
                                    {
                                        _8078 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8079;
                                    if (abs(_6672.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _8079 = _6672.z;
                                    }
                                    else
                                    {
                                        _8079 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _8136 = _8077;
                                    vec3 _8139 = vec3(_8136, _8078, _8079);
                                    vec3 _8146 = max((SceneWater_1.gWaterBoxMax.xyz - _8076) / _8139, (SceneWater_1.gWaterBoxMin.xyz - _8076) / _8139);
                                    float _8151 = min(_8146.x, min(_8146.y, _8146.z));
                                    if (_8151 <= 0.0)
                                    {
                                        _8075 = _6672;
                                        break;
                                    }
                                    vec3 _8159 = normalize((_8076 + (_6672 * _8151)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6672.z > 0.0)
                                    {
                                        _8077 = _8106 * clamp((_8159.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8077 = _8106;
                                    }
                                    _8075 = normalize(mix(_6672, _8159, vec3(_8077)));
                                    break;
                                }
                                if (_8085 == 2)
                                {
                                    vec3 _8183;
                                    do
                                    {
                                        vec3 _8187 = _8076 - SceneWater_1.gWaterProbe.xyz;
                                        float _8188 = dot(_8187, _6672);
                                        float _8191 = dot(_8187, _8187) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8191 >= 0.0)
                                        {
                                            _8183 = _6672;
                                            break;
                                        }
                                        _8183 = normalize(_8187 + (_6672 * ((-_8188) + sqrt(max((_8188 * _8188) - _8191, 0.0)))));
                                        break;
                                    } while(false);
                                    _8075 = _8183;
                                    break;
                                }
                                _8075 = _6672;
                                break;
                            } while(false);
                            _20231 = _8075;
                            _20218 = _8075;
                            _20219 = _20232;
                            break;
                        }
                        _8206 = false;
                        vec3 _8032;
                        bool _8207;
                        do
                        {
                            _8032 = _6672;
                            float _8357 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8221 = _6929 - SceneWater_1.gWaterProbe.xyz;
                            float _8223 = max(length(_8221), 0.5);
                            float _8208;
                            if (length(_8221) > 0.5)
                            {
                                _8208 = length(_8221) - textureLod(tex10, vec3(_8221.xzy), 0.0).w;
                            }
                            else
                            {
                                _8208 = -1.0;
                            }
                            float _8209;
                            if (_20256 > 0.0)
                            {
                                vec3 _8235 = _8221 + (_6672 * _20256);
                                vec3 _8388 = vec3(_8235.xzy);
                                vec3 _8390;
                                do
                                {
                                    vec3 _8394 = abs(_8388);
                                    float _8395 = _8394.x;
                                    float _8396 = _8394.y;
                                    float _8399 = max(_8395, max(_8396, _8394.z));
                                    vec3 _8401 = _8388 / vec3(_8399);
                                    vec3 _8416 = (((min(floor(((_8401 * 0.5) + vec3(0.5)) * _8357), vec3(_8357 - 1.0)) + vec3(0.5)) / vec3(_8357)) * 2.0) - vec3(1.0);
                                    if (_8395 >= _8399)
                                    {
                                        _8390 = vec3(_8401.x, _8416.yz);
                                        break;
                                    }
                                    if (_8396 >= _8399)
                                    {
                                        _8390 = vec3(_8416.x, _8401.y, _8416.z);
                                        break;
                                    }
                                    _8390 = vec3(_8416.xy, _8401.z);
                                    break;
                                } while(false);
                                _8208 = _20256;
                                _8209 = length(_8235) - textureLod(tex10, _8390, 0.0).w;
                            }
                            else
                            {
                                float _8232 = _8208;
                                _8208 = 0.0;
                                _8209 = _8232;
                            }
                            int _8210 = 1;
                            bool _8211;
                            float _8216;
                            vec3 _8454;
                            vec3 _8518;
                            for (;;)
                            {
                                bool _8240_ladder_break = false;
                                do
                                {
                                    if (!(_8210 <= 12))
                                    {
                                        _8240_ladder_break = true;
                                        break;
                                    }
                                    float _8249 = float(_8210) * 0.07916666567325592041015625;
                                    float _8252 = (_8223 * _8249) / (1.0 - _8249);
                                    if (_8252 <= _8208)
                                    {
                                        break;
                                    }
                                    vec3 _8258 = _8221 + (_6672 * _8252);
                                    vec3 _8452 = vec3(_8258.xzy);
                                    do
                                    {
                                        vec3 _8458 = abs(_8452);
                                        float _8459 = _8458.x;
                                        float _8460 = _8458.y;
                                        float _8463 = max(_8459, max(_8460, _8458.z));
                                        vec3 _8465 = _8452 / vec3(_8463);
                                        vec3 _8480 = (((min(floor(((_8465 * 0.5) + vec3(0.5)) * _8357), vec3(_8357 - 1.0)) + vec3(0.5)) / vec3(_8357)) * 2.0) - vec3(1.0);
                                        if (_8459 >= _8463)
                                        {
                                            _8454 = vec3(_8465.x, _8480.yz);
                                            break;
                                        }
                                        if (_8460 >= _8463)
                                        {
                                            _8454 = vec3(_8480.x, _8465.y, _8480.z);
                                            break;
                                        }
                                        _8454 = vec3(_8480.xy, _8465.z);
                                        break;
                                    } while(false);
                                    float _8446 = length(_8258) - textureLod(tex10, _8454, 0.0).w;
                                    if (_8446 >= 0.0)
                                    {
                                        _8211 = _8209 < 0.0;
                                    }
                                    else
                                    {
                                        _8211 = false;
                                    }
                                    if (_8211)
                                    {
                                        float _8212 = _8208;
                                        float _8213 = _8252;
                                        float _8214 = _8446;
                                        int _8215 = 0;
                                        for (;;)
                                        {
                                            if (!(_8215 < 5))
                                            {
                                                break;
                                            }
                                            float _8278 = _8213;
                                            float _8280 = (_8212 + _8278) * 0.5;
                                            vec3 _8282 = _8221 + (_6672 * _8280);
                                            vec3 _8516 = vec3(_8282.xzy);
                                            do
                                            {
                                                vec3 _8522 = abs(_8516);
                                                float _8523 = _8522.x;
                                                float _8524 = _8522.y;
                                                float _8527 = max(_8523, max(_8524, _8522.z));
                                                vec3 _8529 = _8516 / vec3(_8527);
                                                vec3 _8544 = (((min(floor(((_8529 * 0.5) + vec3(0.5)) * _8357), vec3(_8357 - 1.0)) + vec3(0.5)) / vec3(_8357)) * 2.0) - vec3(1.0);
                                                if (_8523 >= _8527)
                                                {
                                                    _8518 = vec3(_8529.x, _8544.yz);
                                                    break;
                                                }
                                                if (_8524 >= _8527)
                                                {
                                                    _8518 = vec3(_8544.x, _8529.y, _8544.z);
                                                    break;
                                                }
                                                _8518 = vec3(_8544.xy, _8529.z);
                                                break;
                                            } while(false);
                                            float _8510 = length(_8282) - textureLod(tex10, _8518, 0.0).w;
                                            if (_8510 >= 0.0)
                                            {
                                                _8213 = _8280;
                                                _8214 = _8510;
                                            }
                                            else
                                            {
                                                _8212 = _8280;
                                            }
                                            _8215++;
                                            continue;
                                        }
                                        vec3 _8296 = _8221 + (_6672 * _8213);
                                        if (_8214 <= ((0.5 + ((length(_8296) * 12.0) / _8357)) + (_8213 - _8212)))
                                        {
                                            vec3 _8311 = _8221 + (_6672 * _8212);
                                            float _8573 = length(_8311) - textureLod(tex10, vec3(_8311.xzy), 0.0).w;
                                            float _8588 = length(_8296) - textureLod(tex10, vec3(_8296.xzy), 0.0).w;
                                            if (_8588 > _8573)
                                            {
                                                _8216 = max(_8212 + ((_8213 - _8212) * clamp((-_8573) / (_8588 - _8573), -1.0, 2.0)), 0.5 * _8213);
                                            }
                                            else
                                            {
                                                _8216 = _8213;
                                            }
                                            _8032 = _8221 + (_6672 * _8216);
                                            _8206 = true;
                                            _8207 = true;
                                            _8240_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8208 = _8252;
                                    _8209 = _8446;
                                    break;
                                } while(false);
                                if (_8240_ladder_break)
                                {
                                    break;
                                }
                                _8210++;
                                continue;
                            }
                            if (_8206)
                            {
                                break;
                            }
                            _8206 = true;
                            _8207 = false;
                            break;
                        } while(false);
                        if (_8207)
                        {
                            vec3 _8062 = normalize(_8032);
                            _20231 = _8062;
                            _20218 = _8062;
                            _20219 = _20232;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20232 = true;
                            vec3 _8596;
                            do
                            {
                                vec3 _8600 = _6929 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8601 = dot(_8600, _6672);
                                float _8604 = dot(_8600, _8600) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8604 >= 0.0)
                                {
                                    _8596 = _6672;
                                    break;
                                }
                                _8596 = normalize(_8600 + (_6672 * ((-_8601) + sqrt(max((_8601 * _8601) - _8604, 0.0)))));
                                break;
                            } while(false);
                            _20231 = _8596;
                        }
                        _20218 = _20231;
                        _20219 = _20232;
                        break;
                    } while(false);
                    vec3 _8624 = vec3(_20218.xzy);
                    float _8639 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8641;
                    do
                    {
                        if (_20219)
                        {
                            _8641 = textureLod(tex14, _8624, _8639);
                            break;
                        }
                        _8641 = textureLod(tex10, _8624, _8639);
                        break;
                    } while(false);
                    vec3 _6673;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8661 = vec2(max(_7237, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20191 = _6672;
                        vec3 _20192 = _6705;
                        vec2 _20195 = _8661 * _8661;
                        vec3 _8668 = _6705 - (_6672 * dot(_6705, _6672));
                        float _8669 = length(_8668);
                        vec3 _8656;
                        if (_8669 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6672.z) < 0.89999997615814208984375)
                            {
                                _8656 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8656 = vec3(1.0, 0.0, 0.0);
                            }
                            _8656 = normalize(cross(cross(_6672, _8656), _6672));
                        }
                        else
                        {
                            _8656 = _8668 / vec3(_8669);
                        }
                        vec3 _8690 = cross(_6672, _8656);
                        int _6674 = 0;
                        _6673 = _8641.xyz;
                        vec3 _8700;
                        bool _8701;
                        vec3 _8702;
                        for (;;)
                        {
                            if (!(_6674 < 32))
                            {
                                break;
                            }
                            if (_6674 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8707 = SceneWater_1.gWaterLights.data[_6674].xyz - _6929;
                                float _8708 = length(_8707);
                                if (_8708 < 0.00999999977648258209228515625)
                                {
                                    _8700 = vec3(0.0);
                                    break;
                                }
                                vec3 _8713 = _8707 / vec3(_8708);
                                float _8715 = dot(_8713, _20191);
                                float _8719 = clamp(dot(_8713, _20192) * 20.0, 0.0, 1.0);
                                if (_8715 < 0.001000000047497451305389404296875)
                                {
                                    _8701 = true;
                                }
                                else
                                {
                                    _8701 = _8719 <= 0.0;
                                }
                                if (_8701)
                                {
                                    _8700 = vec3(0.0);
                                    break;
                                }
                                float _8731 = atan(SceneWater_1.gWaterLights.data[_6674].w / max(_8708, 5.0));
                                float _8732 = _8731 * _8731;
                                vec2 _8735 = _20195 + vec2(_8732);
                                vec2 _8742 = vec2(dot(_8713, _8690), dot(_8713, _8656)) / vec2(_8715);
                                float _8743 = _8742.x;
                                float _8745 = _8735.x;
                                float _8748 = _8742.y;
                                float _8750 = _8735.y;
                                float _8752 = (1.0 + ((_8743 * _8743) / _8745)) + ((_8748 * _8748) / _8750);
                                vec3 _8763 = SceneWater_1.gWaterLightColors.data[_6674].xyz * ((_8732 * _8719) / (((((sqrt(_8745 * _8750) * _8752) * _8752) * _8715) * _8715) * _8715));
                                if (max(_8763.x, max(_8763.y, _8763.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8700 = vec3(0.0);
                                    break;
                                }
                                vec3 _8772 = SceneWater_1.gWaterLights.data[_6674].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8773 = length(_8772);
                                if (_8773 > 0.00999999977648258209228515625)
                                {
                                    _8702 = _8763 * clamp(((textureLod(tex10, vec3((_8772 / vec3(_8773)).xzy), 0.0).w - _8773) / max(SceneWater_1.gWaterLightColors.data[_6674].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8702 = _8763;
                                }
                                _8700 = _8702;
                                break;
                            } while(false);
                            _6674++;
                            _6673 += _8700;
                            continue;
                        }
                    }
                    else
                    {
                        _6673 = _8641.xyz;
                    }
                    vec4 _8820;
                    do
                    {
                        if (_20255 <= 0.0)
                        {
                            _8820 = vec4(0.0);
                            break;
                        }
                        float _8837 = ((_7237 * SceneWater_1.gWaterSsr.fade.y) * _20254) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20253, 0.0500000007450580596923828125)));
                        vec3 _8821;
                        if (false)
                        {
                            float _8853 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8862 = clamp(log2(max(max(_8837, _8837 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8822 = 0;
                            _8821 = vec3(0.0);
                            vec3 _9119;
                            float _9274;
                            float _9291;
                            float _9308;
                            for (;;)
                            {
                                if (!(_8822 < 4))
                                {
                                    break;
                                }
                                vec2 _8883 = vec2(_20252.x, clamp(_20252.y + ((((float(_8822) + _7344) * 0.5) - 1.0) * _8837), SceneWater_1.gWaterSsr.viewport.y, _8853));
                                _9118 = false;
                                do
                                {
                                    float _9132 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20253, 0.0500000007450580596923828125)));
                                    vec2 _9135 = _8883 / SceneWater_1.gWaterSsr.target.xy;
                                    int _9120 = 0;
                                    float _9121 = _8862;
                                    float _9122 = 1.0;
                                    vec3 _9123 = vec3(0.0);
                                    vec2 _9137 = _8883 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_9120 < 8))
                                        {
                                            break;
                                        }
                                        if (_9121 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _9151 = _9121;
                                        vec4 _9152 = textureLod(tex11, _9135, _9151);
                                        float _9279 = (0.25 + (0.0500000007450580596923828125 * _20253)) + (exp2(_9151) * _9132);
                                        float _9281 = abs(_9152.w - _20253);
                                        if (_9281 < (2.0 * _9279))
                                        {
                                            _9274 = clamp(2.0 - (_9281 / _9279), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9274 = 0.0;
                                        }
                                        float _9159 = _9122;
                                        float _9160 = _9274 * _9159;
                                        vec3 _9164 = _9123 + (_9152.xyz * _9160);
                                        float _9166 = _9159 - _9160;
                                        if (_9166 <= 0.001000000047497451305389404296875)
                                        {
                                            _9118 = true;
                                            _9119 = _9164;
                                            break;
                                        }
                                        _9120++;
                                        _9121 -= 1.0;
                                        _9122 = _9166;
                                        _9123 = _9164;
                                        continue;
                                    }
                                    if (_9118)
                                    {
                                        break;
                                    }
                                    vec4 _9181 = textureLod(tex11, _9135, 0.0);
                                    vec4 _9124 = _9181;
                                    float _9296 = (0.25 + (0.0500000007450580596923828125 * _20253)) + _9132;
                                    float _9298 = abs(_9181.w - _20253);
                                    if (_9298 < (2.0 * _9296))
                                    {
                                        _9291 = clamp(2.0 - (_9298 / _9296), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9291 = 0.0;
                                    }
                                    if (_9291 < 1.0)
                                    {
                                        vec2 _9187 = floor(_9137);
                                        vec2 _9188 = _9137 - _9187;
                                        int _9125 = 0;
                                        vec3 _9127 = vec3(0.0);
                                        float _9126 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_9125 < 4))
                                            {
                                                break;
                                            }
                                            int _9197 = _9125;
                                            vec2 _9203 = vec2(float(_9197 & 1), float(_9197 >> 1));
                                            vec2 _9206 = (_9187 + _9203) + vec2(0.5);
                                            vec4 _9214 = texelFetch(tex11, ivec2(int(_9206.x), int(_9206.y)), 0);
                                            vec2 _9218 = mix(vec2(1.0) - _9188, _9188, _9203);
                                            float _9313 = (0.25 + (0.0500000007450580596923828125 * _20253)) + _9132;
                                            float _9315 = abs(_9214.w - _20253);
                                            if (_9315 < (2.0 * _9313))
                                            {
                                                _9308 = clamp(2.0 - (_9315 / _9313), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9308 = 0.0;
                                            }
                                            float _9224 = (_9218.x * _9218.y) * _9308;
                                            _9125++;
                                            _9127 += (_9214.xyz * _9224);
                                            _9126 += _9224;
                                            continue;
                                        }
                                        if (_9126 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9244 = _9124;
                                            vec3 _9247 = mix(_9127 / vec3(_9126), _9244.xyz, vec3(_9291));
                                            vec4 _20599 = _9244;
                                            _20599.x = _9247.x;
                                            _20599.y = _9247.y;
                                            _20599.z = _9247.z;
                                            _9124 = _20599;
                                        }
                                    }
                                    _9118 = true;
                                    _9119 = _9123 + (_9124.xyz * _9122);
                                    break;
                                } while(false);
                                _8822++;
                                _8821 += _9119;
                                continue;
                            }
                            _8821 *= vec3(0.25);
                        }
                        else
                        {
                            _8911 = false;
                            vec3 _8912;
                            do
                            {
                                float _8925 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20253, 0.0500000007450580596923828125)));
                                vec2 _8928 = _20252 / SceneWater_1.gWaterSsr.target.xy;
                                int _8913 = 0;
                                float _8914 = clamp(log2(max(_8837, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8915 = 1.0;
                                vec3 _8916 = vec3(0.0);
                                vec2 _8930 = _20252 - vec2(0.5);
                                float _9067;
                                for (;;)
                                {
                                    if (!(_8913 < 8))
                                    {
                                        break;
                                    }
                                    if (_8914 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8944 = _8914;
                                    vec4 _8945 = textureLod(tex11, _8928, _8944);
                                    float _9072 = (0.25 + (0.0500000007450580596923828125 * _20253)) + (exp2(_8944) * _8925);
                                    float _9074 = abs(_8945.w - _20253);
                                    if (_9074 < (2.0 * _9072))
                                    {
                                        _9067 = clamp(2.0 - (_9074 / _9072), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9067 = 0.0;
                                    }
                                    float _8952 = _8915;
                                    float _8953 = _9067 * _8952;
                                    vec3 _8957 = _8916 + (_8945.xyz * _8953);
                                    float _8959 = _8952 - _8953;
                                    if (_8959 <= 0.001000000047497451305389404296875)
                                    {
                                        _8911 = true;
                                        _8912 = _8957;
                                        break;
                                    }
                                    _8913++;
                                    _8914 -= 1.0;
                                    _8915 = _8959;
                                    _8916 = _8957;
                                    continue;
                                }
                                if (_8911)
                                {
                                    break;
                                }
                                vec4 _8974 = textureLod(tex11, _8928, 0.0);
                                vec4 _8917 = _8974;
                                float _9089 = (0.25 + (0.0500000007450580596923828125 * _20253)) + _8925;
                                float _9091 = abs(_8974.w - _20253);
                                float _9084;
                                if (_9091 < (2.0 * _9089))
                                {
                                    _9084 = clamp(2.0 - (_9091 / _9089), 0.0, 1.0);
                                }
                                else
                                {
                                    _9084 = 0.0;
                                }
                                if (_9084 < 1.0)
                                {
                                    vec2 _8980 = floor(_8930);
                                    vec2 _8981 = _8930 - _8980;
                                    int _8918 = 0;
                                    vec3 _8920 = vec3(0.0);
                                    float _8919 = 0.0;
                                    float _9101;
                                    for (;;)
                                    {
                                        if (!(_8918 < 4))
                                        {
                                            break;
                                        }
                                        int _8990 = _8918;
                                        vec2 _8996 = vec2(float(_8990 & 1), float(_8990 >> 1));
                                        vec2 _8999 = (_8980 + _8996) + vec2(0.5);
                                        vec4 _9007 = texelFetch(tex11, ivec2(int(_8999.x), int(_8999.y)), 0);
                                        vec2 _9011 = mix(vec2(1.0) - _8981, _8981, _8996);
                                        float _9106 = (0.25 + (0.0500000007450580596923828125 * _20253)) + _8925;
                                        float _9108 = abs(_9007.w - _20253);
                                        if (_9108 < (2.0 * _9106))
                                        {
                                            _9101 = clamp(2.0 - (_9108 / _9106), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9101 = 0.0;
                                        }
                                        float _9017 = (_9011.x * _9011.y) * _9101;
                                        _8918++;
                                        _8920 += (_9007.xyz * _9017);
                                        _8919 += _9017;
                                        continue;
                                    }
                                    if (_8919 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _9037 = _8917;
                                        vec3 _9040 = mix(_8920 / vec3(_8919), _9037.xyz, vec3(_9084));
                                        vec4 _20593 = _9037;
                                        _20593.x = _9040.x;
                                        _20593.y = _9040.y;
                                        _20593.z = _9040.z;
                                        _8917 = _20593;
                                    }
                                }
                                _8911 = true;
                                _8912 = _8916 + (_8917.xyz * _8915);
                                break;
                            } while(false);
                            _8821 = _8912;
                        }
                        _8820 = vec4(_8821, _20255);
                        break;
                    } while(false);
                    vec3 _9344;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9344 = _8820.xyz * _8820.w;
                            break;
                        }
                        _9344 = mix(_6673, _8820.xyz, vec3(_8820.w));
                        break;
                    } while(false);
                    float _6836 = 1.0 - clamp(dot(_6726, _6697), 0.0, 1.0);
                    float _6837 = _6836 * _6836;
                    float _6675;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6675 = 1.0;
                    }
                    else
                    {
                        _6675 = _5574.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6837) * _6837) * _6836), SceneWater_1.gWaterParams.y);
                    }
                    _5577 = max(_9344 - vec3(1.0), vec3(0.0)) * _6675;
                    vec3 _9400 = clamp(_9344, vec3(0.0), vec3(1.0));
                    vec3 _9368 = _9400 * 12.9200000762939453125;
                    vec3 _9372 = (pow(_9400, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9362;
                    if (_9400.x <= 0.003130800090730190277099609375)
                    {
                        _9362 = _9368.x;
                    }
                    else
                    {
                        _9362 = _9372.x;
                    }
                    float _9363;
                    if (_9400.y <= 0.003130800090730190277099609375)
                    {
                        _9363 = _9368.y;
                    }
                    else
                    {
                        _9363 = _9372.y;
                    }
                    float _9364;
                    if (_9400.z <= 0.003130800090730190277099609375)
                    {
                        _9364 = _9368.z;
                    }
                    else
                    {
                        _9364 = _9372.z;
                    }
                    _5574 = vec4(vec3(_9362, _9363, _9364), _6675);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6452 == 2)
                {
                    vec3 _9401;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9401 = vNormal.xyz;
                    }
                    else
                    {
                        _9401 = _5590;
                    }
                    if (dot(_9401, vView.xyz) > 0.0)
                    {
                        _9401 = -_9401;
                    }
                    vec3 _9605 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9641 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9645 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9649 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9650 = cross(_9645, _9649);
                    vec3 _9659 = vec3(dot(_9605, _9650), dot(_9605, cross(_9649, _9641)), dot(_9605, cross(_9641, _9645))) / vec3(dot(_9641, _9650));
                    vec3 _9426 = -vView.xyz;
                    vec3 _9750 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9754 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9758 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9759 = cross(_9754, _9758);
                    vec3 _9428 = normalize(vec3(dot(_9426, _9759), dot(_9426, cross(_9758, _9750)), dot(_9426, cross(_9750, _9754))) / vec3(dot(_9750, _9759)));
                    vec3 _9859 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9863 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9867 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9868 = cross(_9863, _9867);
                    vec3 _9431 = normalize(vec3(dot(_9401, _9868), dot(_9401, cross(_9867, _9859)), dot(_9401, cross(_9859, _9863))) / vec3(dot(_9859, _9868)));
                    vec3 _9436 = normalize(vec3(_9431.xy * 0.00999999977648258209228515625, _9431.z));
                    vec3 _9402;
                    if (abs(_9436.z) < 0.89999997615814208984375)
                    {
                        _9402 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9402 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9445 = normalize(cross(_9402, _9436));
                    vec2 _9449 = _6438 * SceneWater_1.gWaterParams.x;
                    vec3 _9457 = normalize((_9436 + (_9445 * _9449.x)) + (cross(_9436, _9445) * _9449.y));
                    vec3 _9459 = reflect(-_9428, _9457);
                    float _9460 = dot(_9459, _9436);
                    vec3 _9403;
                    if (_9460 < 0.0)
                    {
                        _9403 = normalize(_9459 - (_9436 * (2.0 * _9460)));
                    }
                    else
                    {
                        _9403 = _9459;
                    }
                    float _9967 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9988 = vec4(_9659, 1.0);
                    vec3 _9996 = vec3(dot(_9988, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9988, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9988, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _10035 = _9996 + (vec3(dot(_9436, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9436, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9436, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9996.z))));
                    vec3 _9484 = normalize(vec3(dot(_9403, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9403, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9403, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _10073 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19994;
                    float _19995;
                    float _19996;
                    float _19997;
                    float _19998;
                    do
                    {
                        vec2 _20030 = vec2(0.0);
                        float _20031 = 0.0;
                        float _20032 = 0.0;
                        float _20033 = 0.0;
                        float _20034 = 0.0;
                        bool _10095;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _10095 = true;
                        }
                        else
                        {
                            _10095 = _9967 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_10095)
                        {
                            _10095 = true;
                        }
                        else
                        {
                            _10095 = _10035.z <= 0.0500000007450580596923828125;
                        }
                        if (_10095)
                        {
                            _19994 = _20030;
                            _19995 = _20031;
                            _19996 = _20032;
                            _19997 = _20033;
                            _19998 = _20034;
                            break;
                        }
                        float _10150 = _9484.z;
                        float _10096;
                        if (_10150 < 0.0)
                        {
                            _10096 = min(SceneWater_1.gWaterSsr.params.z, (_10035.z - 0.0500000007450580596923828125) / (-_10150));
                        }
                        else
                        {
                            _10096 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_10096 <= 0.0)
                        {
                            _19994 = _20030;
                            _19995 = _20031;
                            _19996 = _20032;
                            _19997 = _20033;
                            _19998 = _20034;
                            break;
                        }
                        vec3 _10167 = _10035 + (_9484 * _10096);
                        float _10456 = _10035.z;
                        vec3 _10477 = vec3((((vec2(((_10035.x * SceneWater_1.gWaterSsr.projection.x) / _10456) + SceneWater_1.gWaterSsr.projection.z, -(((_10035.y * SceneWater_1.gWaterSsr.projection.y) / _10456) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10456);
                        float _10484 = _10167.z;
                        vec3 _10505 = vec3((((vec2(((_10167.x * SceneWater_1.gWaterSsr.projection.x) / _10484) + SceneWater_1.gWaterSsr.projection.z, -(((_10167.y * SceneWater_1.gWaterSsr.projection.y) / _10484) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10484);
                        vec2 _10177 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10179 = _10477.xy;
                        vec2 _10180 = _10505.xy - _10179;
                        float _10181 = length(_10180);
                        float _10509 = _10180.x;
                        float _10506;
                        if (_10509 > 0.0)
                        {
                            _10506 = min(1.0, (_10177.x - _10477.x) / _10509);
                        }
                        else
                        {
                            if (_10509 < 0.0)
                            {
                                _10506 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10477.x) / _10509);
                            }
                            else
                            {
                                _10506 = 1.0;
                            }
                        }
                        float _10528 = _10180.y;
                        if (_10528 > 0.0)
                        {
                            _10506 = min(_10506, (_10177.y - _10477.y) / _10528);
                        }
                        else
                        {
                            if (_10528 < 0.0)
                            {
                                _10506 = min(_10506, (SceneWater_1.gWaterSsr.viewport.y - _10477.y) / _10528);
                            }
                        }
                        float _10549 = max(_10506, 0.0);
                        if ((_10181 * _10549) < 1.5)
                        {
                            _19994 = _20030;
                            _19995 = _20031;
                            _19996 = _20032;
                            _19997 = _20033;
                            _19998 = _20034;
                            break;
                        }
                        int _10190 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _10099 = -1.0;
                        _10095 = true;
                        bool _10097 = false;
                        float _10100 = _10035.z;
                        float _10101 = 0.0;
                        bool _10098 = true;
                        float _10102 = 0.0;
                        int _10103 = 0;
                        int _10104 = 0;
                        float _10192 = _10477.z;
                        float _10197 = float(_10190);
                        float _10201 = _10505.z - _10192;
                        float _10105;
                        float _10106;
                        bool _10107;
                        bool _10108;
                        bool _10109;
                        bool _10110;
                        bool _10111;
                        bool _10112;
                        bool _10113;
                        bool _10117;
                        float _10118;
                        float _10119;
                        for (;;)
                        {
                            if (!(_10103 < 128))
                            {
                                _10105 = -1.0;
                                break;
                            }
                            if (_10104 >= _10190)
                            {
                                _10105 = -1.0;
                                break;
                            }
                            float _10220 = (((float(_10104) + 1.0) - _10073) / _10197) * _10549;
                            float _10222 = 1.0 / mix(_10192, _10505.z, _10220);
                            float _10225 = (_10099 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_10095)
                            {
                                _10107 = !_10097;
                            }
                            else
                            {
                                _10107 = false;
                            }
                            if (_10107)
                            {
                                _10108 = _10099 > 0.0;
                            }
                            else
                            {
                                _10108 = false;
                            }
                            if (_10108)
                            {
                                _10109 = _10100 < _10225;
                            }
                            else
                            {
                                _10109 = false;
                            }
                            if (_10109)
                            {
                                _10110 = _10225 < _10222;
                            }
                            else
                            {
                                _10110 = false;
                            }
                            if (_10110)
                            {
                                float _10255 = ((1.0 / _10225) - _10192) / _10201;
                                if (_10255 > _10101)
                                {
                                    _10111 = _10255 < _10220;
                                }
                                else
                                {
                                    _10111 = false;
                                }
                                if (_10111)
                                {
                                    _10105 = _10255;
                                    _10106 = _10225;
                                }
                                else
                                {
                                    _10105 = _10220;
                                    _10106 = _10222;
                                }
                            }
                            else
                            {
                                _10111 = _10110;
                                _10105 = _10220;
                                _10106 = _10222;
                            }
                            if (!_10111)
                            {
                                _10104++;
                            }
                            if ((_10105 * _10181) >= 1.5)
                            {
                                float _10277 = _10105;
                                vec2 _10279 = mix(_10179, _10505.xy, vec2(_10277));
                                vec4 _10559 = texelFetch(tex11, ivec2(int(_10279.x), int(_10279.y)), 0);
                                float _10561 = _10559.w;
                                float _10282 = _10106 - _10561;
                                if (_10282 > 0.0)
                                {
                                    _10112 = _10095;
                                }
                                else
                                {
                                    _10112 = false;
                                }
                                if (_10112)
                                {
                                    _10113 = _10282 < (SceneWater_1.gWaterSsr.params.y + abs(_10106 - _10100));
                                }
                                else
                                {
                                    _10113 = false;
                                }
                                if (_10113)
                                {
                                    float _10114 = _10101;
                                    float _10115 = _10105;
                                    int _10116 = 0;
                                    for (;;)
                                    {
                                        if (!(_10116 < 5))
                                        {
                                            break;
                                        }
                                        float _10313 = (_10114 + _10115) * 0.5;
                                        vec2 _10317 = mix(_10179, _10505.xy, vec2(_10313));
                                        if ((1.0 / mix(_10192, _10505.z, _10313)) > texelFetch(tex11, ivec2(int(_10317.x), int(_10317.y)), 0).w)
                                        {
                                            _10118 = _10114;
                                            _10119 = _10313;
                                        }
                                        else
                                        {
                                            _10118 = _10313;
                                            _10119 = _10115;
                                        }
                                        _10114 = _10118;
                                        _10115 = _10119;
                                        _10116++;
                                        continue;
                                    }
                                    float _10335 = 1.0 / mix(_10192, _10505.z, _10114);
                                    float _10338 = 1.0 / mix(_10192, _10505.z, _10115);
                                    vec2 _10343 = mix(_10179, _10505.xy, vec2(_10115));
                                    if ((_10338 - texelFetch(tex11, ivec2(int(_10343.x), int(_10343.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10338 - _10335)))
                                    {
                                        vec2 _10589 = mix(_10179, _10505.xy, vec2(_10114)) - vec2(0.5);
                                        vec2 _10590 = floor(_10589);
                                        vec2 _10591 = _10589 - _10590;
                                        vec2 _10593 = _10590 + vec2(0.5);
                                        vec2 _10595 = _10590 + vec2(1.5, 0.5);
                                        float _10597 = _10591.x;
                                        vec2 _10599 = _10590 + vec2(0.5, 1.5);
                                        vec2 _10601 = _10590 + vec2(1.5);
                                        float _10353 = _10335 - mix(mix(texelFetch(tex11, ivec2(int(_10593.x), int(_10593.y)), 0).w, texelFetch(tex11, ivec2(int(_10595.x), int(_10595.y)), 0).w, _10597), mix(texelFetch(tex11, ivec2(int(_10599.x), int(_10599.y)), 0).w, texelFetch(tex11, ivec2(int(_10601.x), int(_10601.y)), 0).w, _10597), _10591.y);
                                        vec2 _10657 = mix(_10179, _10505.xy, vec2(_10115)) - vec2(0.5);
                                        vec2 _10658 = floor(_10657);
                                        vec2 _10659 = _10657 - _10658;
                                        vec2 _10661 = _10658 + vec2(0.5);
                                        vec2 _10663 = _10658 + vec2(1.5, 0.5);
                                        float _10665 = _10659.x;
                                        vec2 _10667 = _10658 + vec2(0.5, 1.5);
                                        vec2 _10669 = _10658 + vec2(1.5);
                                        float _10358 = _10338 - mix(mix(texelFetch(tex11, ivec2(int(_10661.x), int(_10661.y)), 0).w, texelFetch(tex11, ivec2(int(_10663.x), int(_10663.y)), 0).w, _10665), mix(texelFetch(tex11, ivec2(int(_10667.x), int(_10667.y)), 0).w, texelFetch(tex11, ivec2(int(_10669.x), int(_10669.y)), 0).w, _10665), _10659.y);
                                        if (_10358 > _10353)
                                        {
                                            _10099 = max(_10114 + ((_10115 - _10114) * clamp((-_10353) / (_10358 - _10353), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _10099 = _10115;
                                        }
                                        _10105 = _10099;
                                        break;
                                    }
                                }
                                bool _10378 = _10282 <= 0.0;
                                if (_10098)
                                {
                                    _10117 = _10378;
                                }
                                else
                                {
                                    _10117 = false;
                                }
                                _10098 = _10117;
                                _10099 = _10561;
                                _10095 = _10378;
                            }
                            if (_10098)
                            {
                                _10102 = _10105;
                            }
                            _10097 = _10111;
                            _10100 = _10106;
                            _10101 = _10105;
                            _10103++;
                            continue;
                        }
                        if (_10105 < 0.0)
                        {
                            float _10728 = _10035.z;
                            float _10729 = _10167.z - _10728;
                            float _10722;
                            if (abs(_10729) > 9.9999997473787516355514526367188e-05)
                            {
                                _10722 = clamp(((1.0 / mix(_10192, _10505.z, _10102)) - _10728) / _10729, 0.0, 1.0);
                            }
                            else
                            {
                                _10722 = _10102;
                            }
                            float _10739 = _10722 * _10096;
                            _20034 = _10739;
                            _19994 = _20030;
                            _19995 = _20031;
                            _19996 = _20032;
                            _19997 = _20033;
                            _19998 = _10739;
                            break;
                        }
                        vec2 _20059 = mix(_10179, _10505.xy, vec2(_10105));
                        float _20060 = 1.0 / mix(_10192, _10505.z, _10105);
                        float _10746 = _10035.z;
                        float _10747 = _10167.z - _10746;
                        float _10740;
                        if (abs(_10747) > 9.9999997473787516355514526367188e-05)
                        {
                            _10740 = clamp(((1.0 / mix(_10192, _10505.z, _10105)) - _10746) / _10747, 0.0, 1.0);
                        }
                        else
                        {
                            _10740 = _10105;
                        }
                        float _10757 = _10740 * _10096;
                        float _20061 = _10757;
                        float _20063 = _10757;
                        vec2 _10424 = min(_20059 - SceneWater_1.gWaterSsr.viewport.xy, _10177 - _20059) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _10106 = clamp(min(_10424.x, _10424.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _10106 = 1.0;
                        }
                        _19994 = _20059;
                        _19995 = _20060;
                        _19996 = _20061;
                        _19997 = ((_10106 * clamp((_10150 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20061 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9967));
                        _19998 = _20063;
                        break;
                    } while(false);
                    vec3 _19960;
                    bool _19961;
                    do
                    {
                        vec3 _19973 = _9403;
                        bool _19974 = false;
                        if (_19996 > 0.0)
                        {
                            vec3 _10771 = (_9659 + (_9403 * _19996)) - SceneWater_1.gWaterProbe.xyz;
                            float _10772 = length(_10771);
                            if (_10772 > 0.5)
                            {
                                vec3 _10776 = _10771 / vec3(_10772);
                                _19973 = _10776;
                                _19960 = _10776;
                                _19961 = _19974;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10804;
                            do
                            {
                                vec3 _10805 = _9659;
                                int _10814 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10814 == 1)
                                {
                                    vec3 _10824 = _10805;
                                    vec2 _10830 = abs(_10824.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10835 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10830.x, _10830.y));
                                    if (_10835 <= 0.0)
                                    {
                                        _10804 = _9403;
                                        break;
                                    }
                                    vec3 _10840 = _10805;
                                    _10840.z = clamp(_10840.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10805 = _10840;
                                    float _10806;
                                    if (abs(_9403.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10806 = _9403.x;
                                    }
                                    else
                                    {
                                        _10806 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10807;
                                    if (abs(_9403.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10807 = _9403.y;
                                    }
                                    else
                                    {
                                        _10807 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10808;
                                    if (abs(_9403.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10808 = _9403.z;
                                    }
                                    else
                                    {
                                        _10808 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10865 = _10806;
                                    vec3 _10868 = vec3(_10865, _10807, _10808);
                                    vec3 _10875 = max((SceneWater_1.gWaterBoxMax.xyz - _10805) / _10868, (SceneWater_1.gWaterBoxMin.xyz - _10805) / _10868);
                                    float _10880 = min(_10875.x, min(_10875.y, _10875.z));
                                    if (_10880 <= 0.0)
                                    {
                                        _10804 = _9403;
                                        break;
                                    }
                                    vec3 _10888 = normalize((_10805 + (_9403 * _10880)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9403.z > 0.0)
                                    {
                                        _10806 = _10835 * clamp((_10888.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10806 = _10835;
                                    }
                                    _10804 = normalize(mix(_9403, _10888, vec3(_10806)));
                                    break;
                                }
                                if (_10814 == 2)
                                {
                                    vec3 _10912;
                                    do
                                    {
                                        vec3 _10916 = _10805 - SceneWater_1.gWaterProbe.xyz;
                                        float _10917 = dot(_10916, _9403);
                                        float _10920 = dot(_10916, _10916) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10920 >= 0.0)
                                        {
                                            _10912 = _9403;
                                            break;
                                        }
                                        _10912 = normalize(_10916 + (_9403 * ((-_10917) + sqrt(max((_10917 * _10917) - _10920, 0.0)))));
                                        break;
                                    } while(false);
                                    _10804 = _10912;
                                    break;
                                }
                                _10804 = _9403;
                                break;
                            } while(false);
                            _19973 = _10804;
                            _19960 = _10804;
                            _19961 = _19974;
                            break;
                        }
                        _10935 = false;
                        vec3 _10761;
                        bool _10936;
                        do
                        {
                            _10761 = _9403;
                            float _11086 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10950 = _9659 - SceneWater_1.gWaterProbe.xyz;
                            float _10952 = max(length(_10950), 0.5);
                            float _10937;
                            if (length(_10950) > 0.5)
                            {
                                _10937 = length(_10950) - textureLod(tex10, vec3(_10950.xzy), 0.0).w;
                            }
                            else
                            {
                                _10937 = -1.0;
                            }
                            float _10938;
                            if (_19998 > 0.0)
                            {
                                vec3 _10964 = _10950 + (_9403 * _19998);
                                vec3 _11117 = vec3(_10964.xzy);
                                vec3 _11119;
                                do
                                {
                                    vec3 _11123 = abs(_11117);
                                    float _11124 = _11123.x;
                                    float _11125 = _11123.y;
                                    float _11128 = max(_11124, max(_11125, _11123.z));
                                    vec3 _11130 = _11117 / vec3(_11128);
                                    vec3 _11145 = (((min(floor(((_11130 * 0.5) + vec3(0.5)) * _11086), vec3(_11086 - 1.0)) + vec3(0.5)) / vec3(_11086)) * 2.0) - vec3(1.0);
                                    if (_11124 >= _11128)
                                    {
                                        _11119 = vec3(_11130.x, _11145.yz);
                                        break;
                                    }
                                    if (_11125 >= _11128)
                                    {
                                        _11119 = vec3(_11145.x, _11130.y, _11145.z);
                                        break;
                                    }
                                    _11119 = vec3(_11145.xy, _11130.z);
                                    break;
                                } while(false);
                                _10937 = _19998;
                                _10938 = length(_10964) - textureLod(tex10, _11119, 0.0).w;
                            }
                            else
                            {
                                float _10961 = _10937;
                                _10937 = 0.0;
                                _10938 = _10961;
                            }
                            int _10939 = 1;
                            bool _10940;
                            float _10945;
                            vec3 _11183;
                            vec3 _11247;
                            for (;;)
                            {
                                bool _10969_ladder_break = false;
                                do
                                {
                                    if (!(_10939 <= 12))
                                    {
                                        _10969_ladder_break = true;
                                        break;
                                    }
                                    float _10978 = float(_10939) * 0.07916666567325592041015625;
                                    float _10981 = (_10952 * _10978) / (1.0 - _10978);
                                    if (_10981 <= _10937)
                                    {
                                        break;
                                    }
                                    vec3 _10987 = _10950 + (_9403 * _10981);
                                    vec3 _11181 = vec3(_10987.xzy);
                                    do
                                    {
                                        vec3 _11187 = abs(_11181);
                                        float _11188 = _11187.x;
                                        float _11189 = _11187.y;
                                        float _11192 = max(_11188, max(_11189, _11187.z));
                                        vec3 _11194 = _11181 / vec3(_11192);
                                        vec3 _11209 = (((min(floor(((_11194 * 0.5) + vec3(0.5)) * _11086), vec3(_11086 - 1.0)) + vec3(0.5)) / vec3(_11086)) * 2.0) - vec3(1.0);
                                        if (_11188 >= _11192)
                                        {
                                            _11183 = vec3(_11194.x, _11209.yz);
                                            break;
                                        }
                                        if (_11189 >= _11192)
                                        {
                                            _11183 = vec3(_11209.x, _11194.y, _11209.z);
                                            break;
                                        }
                                        _11183 = vec3(_11209.xy, _11194.z);
                                        break;
                                    } while(false);
                                    float _11175 = length(_10987) - textureLod(tex10, _11183, 0.0).w;
                                    if (_11175 >= 0.0)
                                    {
                                        _10940 = _10938 < 0.0;
                                    }
                                    else
                                    {
                                        _10940 = false;
                                    }
                                    if (_10940)
                                    {
                                        float _10941 = _10937;
                                        float _10942 = _10981;
                                        float _10943 = _11175;
                                        int _10944 = 0;
                                        for (;;)
                                        {
                                            if (!(_10944 < 5))
                                            {
                                                break;
                                            }
                                            float _11007 = _10942;
                                            float _11009 = (_10941 + _11007) * 0.5;
                                            vec3 _11011 = _10950 + (_9403 * _11009);
                                            vec3 _11245 = vec3(_11011.xzy);
                                            do
                                            {
                                                vec3 _11251 = abs(_11245);
                                                float _11252 = _11251.x;
                                                float _11253 = _11251.y;
                                                float _11256 = max(_11252, max(_11253, _11251.z));
                                                vec3 _11258 = _11245 / vec3(_11256);
                                                vec3 _11273 = (((min(floor(((_11258 * 0.5) + vec3(0.5)) * _11086), vec3(_11086 - 1.0)) + vec3(0.5)) / vec3(_11086)) * 2.0) - vec3(1.0);
                                                if (_11252 >= _11256)
                                                {
                                                    _11247 = vec3(_11258.x, _11273.yz);
                                                    break;
                                                }
                                                if (_11253 >= _11256)
                                                {
                                                    _11247 = vec3(_11273.x, _11258.y, _11273.z);
                                                    break;
                                                }
                                                _11247 = vec3(_11273.xy, _11258.z);
                                                break;
                                            } while(false);
                                            float _11239 = length(_11011) - textureLod(tex10, _11247, 0.0).w;
                                            if (_11239 >= 0.0)
                                            {
                                                _10942 = _11009;
                                                _10943 = _11239;
                                            }
                                            else
                                            {
                                                _10941 = _11009;
                                            }
                                            _10944++;
                                            continue;
                                        }
                                        vec3 _11025 = _10950 + (_9403 * _10942);
                                        if (_10943 <= ((0.5 + ((length(_11025) * 12.0) / _11086)) + (_10942 - _10941)))
                                        {
                                            vec3 _11040 = _10950 + (_9403 * _10941);
                                            float _11302 = length(_11040) - textureLod(tex10, vec3(_11040.xzy), 0.0).w;
                                            float _11317 = length(_11025) - textureLod(tex10, vec3(_11025.xzy), 0.0).w;
                                            if (_11317 > _11302)
                                            {
                                                _10945 = max(_10941 + ((_10942 - _10941) * clamp((-_11302) / (_11317 - _11302), -1.0, 2.0)), 0.5 * _10942);
                                            }
                                            else
                                            {
                                                _10945 = _10942;
                                            }
                                            _10761 = _10950 + (_9403 * _10945);
                                            _10935 = true;
                                            _10936 = true;
                                            _10969_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10937 = _10981;
                                    _10938 = _11175;
                                    break;
                                } while(false);
                                if (_10969_ladder_break)
                                {
                                    break;
                                }
                                _10939++;
                                continue;
                            }
                            if (_10935)
                            {
                                break;
                            }
                            _10935 = true;
                            _10936 = false;
                            break;
                        } while(false);
                        if (_10936)
                        {
                            vec3 _10791 = normalize(_10761);
                            _19973 = _10791;
                            _19960 = _10791;
                            _19961 = _19974;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19974 = true;
                            vec3 _11325;
                            do
                            {
                                vec3 _11329 = _9659 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11330 = dot(_11329, _9403);
                                float _11333 = dot(_11329, _11329) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11333 >= 0.0)
                                {
                                    _11325 = _9403;
                                    break;
                                }
                                _11325 = normalize(_11329 + (_9403 * ((-_11330) + sqrt(max((_11330 * _11330) - _11333, 0.0)))));
                                break;
                            } while(false);
                            _19973 = _11325;
                        }
                        _19960 = _19973;
                        _19961 = _19974;
                        break;
                    } while(false);
                    vec3 _11353 = vec3(_19960.xzy);
                    float _11368 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11370;
                    do
                    {
                        if (_19961)
                        {
                            _11370 = textureLod(tex14, _11353, _11368);
                            break;
                        }
                        _11370 = textureLod(tex10, _11353, _11368);
                        break;
                    } while(false);
                    vec3 _9404;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11390 = vec2(max(_9967, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19933 = _9403;
                        vec3 _19934 = _9436;
                        vec2 _19937 = _11390 * _11390;
                        vec3 _11397 = _9436 - (_9403 * dot(_9436, _9403));
                        float _11398 = length(_11397);
                        vec3 _11385;
                        if (_11398 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9403.z) < 0.89999997615814208984375)
                            {
                                _11385 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11385 = vec3(1.0, 0.0, 0.0);
                            }
                            _11385 = normalize(cross(cross(_9403, _11385), _9403));
                        }
                        else
                        {
                            _11385 = _11397 / vec3(_11398);
                        }
                        vec3 _11419 = cross(_9403, _11385);
                        int _9405 = 0;
                        _9404 = _11370.xyz;
                        vec3 _11429;
                        bool _11430;
                        vec3 _11431;
                        for (;;)
                        {
                            if (!(_9405 < 32))
                            {
                                break;
                            }
                            if (_9405 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11436 = SceneWater_1.gWaterLights.data[_9405].xyz - _9659;
                                float _11437 = length(_11436);
                                if (_11437 < 0.00999999977648258209228515625)
                                {
                                    _11429 = vec3(0.0);
                                    break;
                                }
                                vec3 _11442 = _11436 / vec3(_11437);
                                float _11444 = dot(_11442, _19933);
                                float _11448 = clamp(dot(_11442, _19934) * 20.0, 0.0, 1.0);
                                if (_11444 < 0.001000000047497451305389404296875)
                                {
                                    _11430 = true;
                                }
                                else
                                {
                                    _11430 = _11448 <= 0.0;
                                }
                                if (_11430)
                                {
                                    _11429 = vec3(0.0);
                                    break;
                                }
                                float _11460 = atan(SceneWater_1.gWaterLights.data[_9405].w / max(_11437, 5.0));
                                float _11461 = _11460 * _11460;
                                vec2 _11464 = _19937 + vec2(_11461);
                                vec2 _11471 = vec2(dot(_11442, _11419), dot(_11442, _11385)) / vec2(_11444);
                                float _11472 = _11471.x;
                                float _11474 = _11464.x;
                                float _11477 = _11471.y;
                                float _11479 = _11464.y;
                                float _11481 = (1.0 + ((_11472 * _11472) / _11474)) + ((_11477 * _11477) / _11479);
                                vec3 _11492 = SceneWater_1.gWaterLightColors.data[_9405].xyz * ((_11461 * _11448) / (((((sqrt(_11474 * _11479) * _11481) * _11481) * _11444) * _11444) * _11444));
                                if (max(_11492.x, max(_11492.y, _11492.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11429 = vec3(0.0);
                                    break;
                                }
                                vec3 _11501 = SceneWater_1.gWaterLights.data[_9405].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11502 = length(_11501);
                                if (_11502 > 0.00999999977648258209228515625)
                                {
                                    _11431 = _11492 * clamp(((textureLod(tex10, vec3((_11501 / vec3(_11502)).xzy), 0.0).w - _11502) / max(SceneWater_1.gWaterLightColors.data[_9405].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11431 = _11492;
                                }
                                _11429 = _11431;
                                break;
                            } while(false);
                            _9405++;
                            _9404 += _11429;
                            continue;
                        }
                    }
                    else
                    {
                        _9404 = _11370.xyz;
                    }
                    vec4 _11549;
                    do
                    {
                        if (_19997 <= 0.0)
                        {
                            _11549 = vec4(0.0);
                            break;
                        }
                        float _11566 = ((_9967 * SceneWater_1.gWaterSsr.fade.y) * _19996) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19995, 0.0500000007450580596923828125)));
                        vec3 _11550;
                        if (false)
                        {
                            float _11582 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11591 = clamp(log2(max(max(_11566, _11566 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11551 = 0;
                            _11550 = vec3(0.0);
                            vec3 _11848;
                            float _12003;
                            float _12020;
                            float _12037;
                            for (;;)
                            {
                                if (!(_11551 < 4))
                                {
                                    break;
                                }
                                vec2 _11612 = vec2(_19994.x, clamp(_19994.y + ((((float(_11551) + _10073) * 0.5) - 1.0) * _11566), SceneWater_1.gWaterSsr.viewport.y, _11582));
                                _11847 = false;
                                do
                                {
                                    float _11861 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19995, 0.0500000007450580596923828125)));
                                    vec2 _11864 = _11612 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11849 = 0;
                                    float _11850 = _11591;
                                    float _11851 = 1.0;
                                    vec3 _11852 = vec3(0.0);
                                    vec2 _11866 = _11612 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11849 < 8))
                                        {
                                            break;
                                        }
                                        if (_11850 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11880 = _11850;
                                        vec4 _11881 = textureLod(tex11, _11864, _11880);
                                        float _12008 = (0.25 + (0.0500000007450580596923828125 * _19995)) + (exp2(_11880) * _11861);
                                        float _12010 = abs(_11881.w - _19995);
                                        if (_12010 < (2.0 * _12008))
                                        {
                                            _12003 = clamp(2.0 - (_12010 / _12008), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12003 = 0.0;
                                        }
                                        float _11888 = _11851;
                                        float _11889 = _12003 * _11888;
                                        vec3 _11893 = _11852 + (_11881.xyz * _11889);
                                        float _11895 = _11888 - _11889;
                                        if (_11895 <= 0.001000000047497451305389404296875)
                                        {
                                            _11847 = true;
                                            _11848 = _11893;
                                            break;
                                        }
                                        _11849++;
                                        _11850 -= 1.0;
                                        _11851 = _11895;
                                        _11852 = _11893;
                                        continue;
                                    }
                                    if (_11847)
                                    {
                                        break;
                                    }
                                    vec4 _11910 = textureLod(tex11, _11864, 0.0);
                                    vec4 _11853 = _11910;
                                    float _12025 = (0.25 + (0.0500000007450580596923828125 * _19995)) + _11861;
                                    float _12027 = abs(_11910.w - _19995);
                                    if (_12027 < (2.0 * _12025))
                                    {
                                        _12020 = clamp(2.0 - (_12027 / _12025), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12020 = 0.0;
                                    }
                                    if (_12020 < 1.0)
                                    {
                                        vec2 _11916 = floor(_11866);
                                        vec2 _11917 = _11866 - _11916;
                                        int _11854 = 0;
                                        vec3 _11856 = vec3(0.0);
                                        float _11855 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11854 < 4))
                                            {
                                                break;
                                            }
                                            int _11926 = _11854;
                                            vec2 _11932 = vec2(float(_11926 & 1), float(_11926 >> 1));
                                            vec2 _11935 = (_11916 + _11932) + vec2(0.5);
                                            vec4 _11943 = texelFetch(tex11, ivec2(int(_11935.x), int(_11935.y)), 0);
                                            vec2 _11947 = mix(vec2(1.0) - _11917, _11917, _11932);
                                            float _12042 = (0.25 + (0.0500000007450580596923828125 * _19995)) + _11861;
                                            float _12044 = abs(_11943.w - _19995);
                                            if (_12044 < (2.0 * _12042))
                                            {
                                                _12037 = clamp(2.0 - (_12044 / _12042), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _12037 = 0.0;
                                            }
                                            float _11953 = (_11947.x * _11947.y) * _12037;
                                            _11854++;
                                            _11856 += (_11943.xyz * _11953);
                                            _11855 += _11953;
                                            continue;
                                        }
                                        if (_11855 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11973 = _11853;
                                            vec3 _11976 = mix(_11856 / vec3(_11855), _11973.xyz, vec3(_12020));
                                            vec4 _20613 = _11973;
                                            _20613.x = _11976.x;
                                            _20613.y = _11976.y;
                                            _20613.z = _11976.z;
                                            _11853 = _20613;
                                        }
                                    }
                                    _11847 = true;
                                    _11848 = _11852 + (_11853.xyz * _11851);
                                    break;
                                } while(false);
                                _11551++;
                                _11550 += _11848;
                                continue;
                            }
                            _11550 *= vec3(0.25);
                        }
                        else
                        {
                            _11640 = false;
                            vec3 _11641;
                            do
                            {
                                float _11654 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19995, 0.0500000007450580596923828125)));
                                vec2 _11657 = _19994 / SceneWater_1.gWaterSsr.target.xy;
                                int _11642 = 0;
                                float _11643 = clamp(log2(max(_11566, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11644 = 1.0;
                                vec3 _11645 = vec3(0.0);
                                vec2 _11659 = _19994 - vec2(0.5);
                                float _11796;
                                for (;;)
                                {
                                    if (!(_11642 < 8))
                                    {
                                        break;
                                    }
                                    if (_11643 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11673 = _11643;
                                    vec4 _11674 = textureLod(tex11, _11657, _11673);
                                    float _11801 = (0.25 + (0.0500000007450580596923828125 * _19995)) + (exp2(_11673) * _11654);
                                    float _11803 = abs(_11674.w - _19995);
                                    if (_11803 < (2.0 * _11801))
                                    {
                                        _11796 = clamp(2.0 - (_11803 / _11801), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11796 = 0.0;
                                    }
                                    float _11681 = _11644;
                                    float _11682 = _11796 * _11681;
                                    vec3 _11686 = _11645 + (_11674.xyz * _11682);
                                    float _11688 = _11681 - _11682;
                                    if (_11688 <= 0.001000000047497451305389404296875)
                                    {
                                        _11640 = true;
                                        _11641 = _11686;
                                        break;
                                    }
                                    _11642++;
                                    _11643 -= 1.0;
                                    _11644 = _11688;
                                    _11645 = _11686;
                                    continue;
                                }
                                if (_11640)
                                {
                                    break;
                                }
                                vec4 _11703 = textureLod(tex11, _11657, 0.0);
                                vec4 _11646 = _11703;
                                float _11818 = (0.25 + (0.0500000007450580596923828125 * _19995)) + _11654;
                                float _11820 = abs(_11703.w - _19995);
                                float _11813;
                                if (_11820 < (2.0 * _11818))
                                {
                                    _11813 = clamp(2.0 - (_11820 / _11818), 0.0, 1.0);
                                }
                                else
                                {
                                    _11813 = 0.0;
                                }
                                if (_11813 < 1.0)
                                {
                                    vec2 _11709 = floor(_11659);
                                    vec2 _11710 = _11659 - _11709;
                                    int _11647 = 0;
                                    vec3 _11649 = vec3(0.0);
                                    float _11648 = 0.0;
                                    float _11830;
                                    for (;;)
                                    {
                                        if (!(_11647 < 4))
                                        {
                                            break;
                                        }
                                        int _11719 = _11647;
                                        vec2 _11725 = vec2(float(_11719 & 1), float(_11719 >> 1));
                                        vec2 _11728 = (_11709 + _11725) + vec2(0.5);
                                        vec4 _11736 = texelFetch(tex11, ivec2(int(_11728.x), int(_11728.y)), 0);
                                        vec2 _11740 = mix(vec2(1.0) - _11710, _11710, _11725);
                                        float _11835 = (0.25 + (0.0500000007450580596923828125 * _19995)) + _11654;
                                        float _11837 = abs(_11736.w - _19995);
                                        if (_11837 < (2.0 * _11835))
                                        {
                                            _11830 = clamp(2.0 - (_11837 / _11835), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11830 = 0.0;
                                        }
                                        float _11746 = (_11740.x * _11740.y) * _11830;
                                        _11647++;
                                        _11649 += (_11736.xyz * _11746);
                                        _11648 += _11746;
                                        continue;
                                    }
                                    if (_11648 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11766 = _11646;
                                        vec3 _11769 = mix(_11649 / vec3(_11648), _11766.xyz, vec3(_11813));
                                        vec4 _20607 = _11766;
                                        _20607.x = _11769.x;
                                        _20607.y = _11769.y;
                                        _20607.z = _11769.z;
                                        _11646 = _20607;
                                    }
                                }
                                _11640 = true;
                                _11641 = _11645 + (_11646.xyz * _11644);
                                break;
                            } while(false);
                            _11550 = _11641;
                        }
                        _11549 = vec4(_11550, _19997);
                        break;
                    } while(false);
                    vec3 _12073;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _12073 = _11549.xyz * _11549.w;
                            break;
                        }
                        _12073 = mix(_9404, _11549.xyz, vec3(_11549.w));
                        break;
                    } while(false);
                    float _9567 = 1.0 - clamp(dot(_9457, _9428), 0.0, 1.0);
                    float _9568 = _9567 * _9567;
                    float _9406;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9406 = 1.0;
                    }
                    else
                    {
                        _9406 = _5575.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9568) * _9568) * _9567), SceneWater_1.gWaterParams.y);
                    }
                    _5577 = max(_12073 - vec3(1.0), vec3(0.0)) * _9406;
                    vec3 _12129 = clamp(_12073, vec3(0.0), vec3(1.0));
                    vec3 _12097 = _12129 * 12.9200000762939453125;
                    vec3 _12101 = (pow(_12129, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _12091;
                    if (_12129.x <= 0.003130800090730190277099609375)
                    {
                        _12091 = _12097.x;
                    }
                    else
                    {
                        _12091 = _12101.x;
                    }
                    float _12092;
                    if (_12129.y <= 0.003130800090730190277099609375)
                    {
                        _12092 = _12097.y;
                    }
                    else
                    {
                        _12092 = _12101.y;
                    }
                    float _12093;
                    if (_12129.z <= 0.003130800090730190277099609375)
                    {
                        _12093 = _12097.z;
                    }
                    else
                    {
                        _12093 = _12101.z;
                    }
                    _5575 = vec4(vec3(_12091, _12092, _12093), _9406);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6452 == 3)
                {
                    vec3 _12130;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _12130 = vNormal.xyz;
                    }
                    else
                    {
                        _12130 = _5590;
                    }
                    if (dot(_12130, vView.xyz) > 0.0)
                    {
                        _12130 = -_12130;
                    }
                    vec3 _12334 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12370 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12374 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12378 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12379 = cross(_12374, _12378);
                    vec3 _12388 = vec3(dot(_12334, _12379), dot(_12334, cross(_12378, _12370)), dot(_12334, cross(_12370, _12374))) / vec3(dot(_12370, _12379));
                    vec3 _12155 = -vView.xyz;
                    vec3 _12479 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12483 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12487 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12488 = cross(_12483, _12487);
                    vec3 _12157 = normalize(vec3(dot(_12155, _12488), dot(_12155, cross(_12487, _12479)), dot(_12155, cross(_12479, _12483))) / vec3(dot(_12479, _12488)));
                    vec3 _12588 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12592 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12596 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12597 = cross(_12592, _12596);
                    vec3 _12160 = normalize(vec3(dot(_12130, _12597), dot(_12130, cross(_12596, _12588)), dot(_12130, cross(_12588, _12592))) / vec3(dot(_12588, _12597)));
                    vec3 _12165 = normalize(vec3(_12160.xy * 0.00999999977648258209228515625, _12160.z));
                    vec3 _12131;
                    if (abs(_12165.z) < 0.89999997615814208984375)
                    {
                        _12131 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _12131 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _12174 = normalize(cross(_12131, _12165));
                    vec2 _12178 = _6439 * SceneWater_1.gWaterParams.x;
                    vec3 _12186 = normalize((_12165 + (_12174 * _12178.x)) + (cross(_12165, _12174) * _12178.y));
                    vec3 _12188 = reflect(-_12157, _12186);
                    float _12189 = dot(_12188, _12165);
                    vec3 _12132;
                    if (_12189 < 0.0)
                    {
                        _12132 = normalize(_12188 - (_12165 * (2.0 * _12189)));
                    }
                    else
                    {
                        _12132 = _12188;
                    }
                    float _12696 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12717 = vec4(_12388, 1.0);
                    vec3 _12725 = vec3(dot(_12717, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12717, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12717, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12764 = _12725 + (vec3(dot(_12165, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12165, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12165, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12725.z))));
                    vec3 _12213 = normalize(vec3(dot(_12132, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12132, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12132, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12802 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19736;
                    float _19737;
                    float _19738;
                    float _19739;
                    float _19740;
                    do
                    {
                        vec2 _19772 = vec2(0.0);
                        float _19773 = 0.0;
                        float _19774 = 0.0;
                        float _19775 = 0.0;
                        float _19776 = 0.0;
                        bool _12824;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12824 = true;
                        }
                        else
                        {
                            _12824 = _12696 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12824)
                        {
                            _12824 = true;
                        }
                        else
                        {
                            _12824 = _12764.z <= 0.0500000007450580596923828125;
                        }
                        if (_12824)
                        {
                            _19736 = _19772;
                            _19737 = _19773;
                            _19738 = _19774;
                            _19739 = _19775;
                            _19740 = _19776;
                            break;
                        }
                        float _12879 = _12213.z;
                        float _12825;
                        if (_12879 < 0.0)
                        {
                            _12825 = min(SceneWater_1.gWaterSsr.params.z, (_12764.z - 0.0500000007450580596923828125) / (-_12879));
                        }
                        else
                        {
                            _12825 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12825 <= 0.0)
                        {
                            _19736 = _19772;
                            _19737 = _19773;
                            _19738 = _19774;
                            _19739 = _19775;
                            _19740 = _19776;
                            break;
                        }
                        vec3 _12896 = _12764 + (_12213 * _12825);
                        float _13185 = _12764.z;
                        vec3 _13206 = vec3((((vec2(((_12764.x * SceneWater_1.gWaterSsr.projection.x) / _13185) + SceneWater_1.gWaterSsr.projection.z, -(((_12764.y * SceneWater_1.gWaterSsr.projection.y) / _13185) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13185);
                        float _13213 = _12896.z;
                        vec3 _13234 = vec3((((vec2(((_12896.x * SceneWater_1.gWaterSsr.projection.x) / _13213) + SceneWater_1.gWaterSsr.projection.z, -(((_12896.y * SceneWater_1.gWaterSsr.projection.y) / _13213) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13213);
                        vec2 _12906 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12908 = _13206.xy;
                        vec2 _12909 = _13234.xy - _12908;
                        float _12910 = length(_12909);
                        float _13238 = _12909.x;
                        float _13235;
                        if (_13238 > 0.0)
                        {
                            _13235 = min(1.0, (_12906.x - _13206.x) / _13238);
                        }
                        else
                        {
                            if (_13238 < 0.0)
                            {
                                _13235 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13206.x) / _13238);
                            }
                            else
                            {
                                _13235 = 1.0;
                            }
                        }
                        float _13257 = _12909.y;
                        if (_13257 > 0.0)
                        {
                            _13235 = min(_13235, (_12906.y - _13206.y) / _13257);
                        }
                        else
                        {
                            if (_13257 < 0.0)
                            {
                                _13235 = min(_13235, (SceneWater_1.gWaterSsr.viewport.y - _13206.y) / _13257);
                            }
                        }
                        float _13278 = max(_13235, 0.0);
                        if ((_12910 * _13278) < 1.5)
                        {
                            _19736 = _19772;
                            _19737 = _19773;
                            _19738 = _19774;
                            _19739 = _19775;
                            _19740 = _19776;
                            break;
                        }
                        int _12919 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12828 = -1.0;
                        _12824 = true;
                        bool _12826 = false;
                        float _12829 = _12764.z;
                        float _12830 = 0.0;
                        bool _12827 = true;
                        float _12831 = 0.0;
                        int _12832 = 0;
                        int _12833 = 0;
                        float _12921 = _13206.z;
                        float _12926 = float(_12919);
                        float _12930 = _13234.z - _12921;
                        float _12834;
                        float _12835;
                        bool _12836;
                        bool _12837;
                        bool _12838;
                        bool _12839;
                        bool _12840;
                        bool _12841;
                        bool _12842;
                        bool _12846;
                        float _12847;
                        float _12848;
                        for (;;)
                        {
                            if (!(_12832 < 128))
                            {
                                _12834 = -1.0;
                                break;
                            }
                            if (_12833 >= _12919)
                            {
                                _12834 = -1.0;
                                break;
                            }
                            float _12949 = (((float(_12833) + 1.0) - _12802) / _12926) * _13278;
                            float _12951 = 1.0 / mix(_12921, _13234.z, _12949);
                            float _12954 = (_12828 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12824)
                            {
                                _12836 = !_12826;
                            }
                            else
                            {
                                _12836 = false;
                            }
                            if (_12836)
                            {
                                _12837 = _12828 > 0.0;
                            }
                            else
                            {
                                _12837 = false;
                            }
                            if (_12837)
                            {
                                _12838 = _12829 < _12954;
                            }
                            else
                            {
                                _12838 = false;
                            }
                            if (_12838)
                            {
                                _12839 = _12954 < _12951;
                            }
                            else
                            {
                                _12839 = false;
                            }
                            if (_12839)
                            {
                                float _12984 = ((1.0 / _12954) - _12921) / _12930;
                                if (_12984 > _12830)
                                {
                                    _12840 = _12984 < _12949;
                                }
                                else
                                {
                                    _12840 = false;
                                }
                                if (_12840)
                                {
                                    _12834 = _12984;
                                    _12835 = _12954;
                                }
                                else
                                {
                                    _12834 = _12949;
                                    _12835 = _12951;
                                }
                            }
                            else
                            {
                                _12840 = _12839;
                                _12834 = _12949;
                                _12835 = _12951;
                            }
                            if (!_12840)
                            {
                                _12833++;
                            }
                            if ((_12834 * _12910) >= 1.5)
                            {
                                float _13006 = _12834;
                                vec2 _13008 = mix(_12908, _13234.xy, vec2(_13006));
                                vec4 _13288 = texelFetch(tex11, ivec2(int(_13008.x), int(_13008.y)), 0);
                                float _13290 = _13288.w;
                                float _13011 = _12835 - _13290;
                                if (_13011 > 0.0)
                                {
                                    _12841 = _12824;
                                }
                                else
                                {
                                    _12841 = false;
                                }
                                if (_12841)
                                {
                                    _12842 = _13011 < (SceneWater_1.gWaterSsr.params.y + abs(_12835 - _12829));
                                }
                                else
                                {
                                    _12842 = false;
                                }
                                if (_12842)
                                {
                                    float _12843 = _12830;
                                    float _12844 = _12834;
                                    int _12845 = 0;
                                    for (;;)
                                    {
                                        if (!(_12845 < 5))
                                        {
                                            break;
                                        }
                                        float _13042 = (_12843 + _12844) * 0.5;
                                        vec2 _13046 = mix(_12908, _13234.xy, vec2(_13042));
                                        if ((1.0 / mix(_12921, _13234.z, _13042)) > texelFetch(tex11, ivec2(int(_13046.x), int(_13046.y)), 0).w)
                                        {
                                            _12847 = _12843;
                                            _12848 = _13042;
                                        }
                                        else
                                        {
                                            _12847 = _13042;
                                            _12848 = _12844;
                                        }
                                        _12843 = _12847;
                                        _12844 = _12848;
                                        _12845++;
                                        continue;
                                    }
                                    float _13064 = 1.0 / mix(_12921, _13234.z, _12843);
                                    float _13067 = 1.0 / mix(_12921, _13234.z, _12844);
                                    vec2 _13072 = mix(_12908, _13234.xy, vec2(_12844));
                                    if ((_13067 - texelFetch(tex11, ivec2(int(_13072.x), int(_13072.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_13067 - _13064)))
                                    {
                                        vec2 _13318 = mix(_12908, _13234.xy, vec2(_12843)) - vec2(0.5);
                                        vec2 _13319 = floor(_13318);
                                        vec2 _13320 = _13318 - _13319;
                                        vec2 _13322 = _13319 + vec2(0.5);
                                        vec2 _13324 = _13319 + vec2(1.5, 0.5);
                                        float _13326 = _13320.x;
                                        vec2 _13328 = _13319 + vec2(0.5, 1.5);
                                        vec2 _13330 = _13319 + vec2(1.5);
                                        float _13082 = _13064 - mix(mix(texelFetch(tex11, ivec2(int(_13322.x), int(_13322.y)), 0).w, texelFetch(tex11, ivec2(int(_13324.x), int(_13324.y)), 0).w, _13326), mix(texelFetch(tex11, ivec2(int(_13328.x), int(_13328.y)), 0).w, texelFetch(tex11, ivec2(int(_13330.x), int(_13330.y)), 0).w, _13326), _13320.y);
                                        vec2 _13386 = mix(_12908, _13234.xy, vec2(_12844)) - vec2(0.5);
                                        vec2 _13387 = floor(_13386);
                                        vec2 _13388 = _13386 - _13387;
                                        vec2 _13390 = _13387 + vec2(0.5);
                                        vec2 _13392 = _13387 + vec2(1.5, 0.5);
                                        float _13394 = _13388.x;
                                        vec2 _13396 = _13387 + vec2(0.5, 1.5);
                                        vec2 _13398 = _13387 + vec2(1.5);
                                        float _13087 = _13067 - mix(mix(texelFetch(tex11, ivec2(int(_13390.x), int(_13390.y)), 0).w, texelFetch(tex11, ivec2(int(_13392.x), int(_13392.y)), 0).w, _13394), mix(texelFetch(tex11, ivec2(int(_13396.x), int(_13396.y)), 0).w, texelFetch(tex11, ivec2(int(_13398.x), int(_13398.y)), 0).w, _13394), _13388.y);
                                        if (_13087 > _13082)
                                        {
                                            _12828 = max(_12843 + ((_12844 - _12843) * clamp((-_13082) / (_13087 - _13082), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12828 = _12844;
                                        }
                                        _12834 = _12828;
                                        break;
                                    }
                                }
                                bool _13107 = _13011 <= 0.0;
                                if (_12827)
                                {
                                    _12846 = _13107;
                                }
                                else
                                {
                                    _12846 = false;
                                }
                                _12827 = _12846;
                                _12828 = _13290;
                                _12824 = _13107;
                            }
                            if (_12827)
                            {
                                _12831 = _12834;
                            }
                            _12826 = _12840;
                            _12829 = _12835;
                            _12830 = _12834;
                            _12832++;
                            continue;
                        }
                        if (_12834 < 0.0)
                        {
                            float _13457 = _12764.z;
                            float _13458 = _12896.z - _13457;
                            float _13451;
                            if (abs(_13458) > 9.9999997473787516355514526367188e-05)
                            {
                                _13451 = clamp(((1.0 / mix(_12921, _13234.z, _12831)) - _13457) / _13458, 0.0, 1.0);
                            }
                            else
                            {
                                _13451 = _12831;
                            }
                            float _13468 = _13451 * _12825;
                            _19776 = _13468;
                            _19736 = _19772;
                            _19737 = _19773;
                            _19738 = _19774;
                            _19739 = _19775;
                            _19740 = _13468;
                            break;
                        }
                        vec2 _19801 = mix(_12908, _13234.xy, vec2(_12834));
                        float _19802 = 1.0 / mix(_12921, _13234.z, _12834);
                        float _13475 = _12764.z;
                        float _13476 = _12896.z - _13475;
                        float _13469;
                        if (abs(_13476) > 9.9999997473787516355514526367188e-05)
                        {
                            _13469 = clamp(((1.0 / mix(_12921, _13234.z, _12834)) - _13475) / _13476, 0.0, 1.0);
                        }
                        else
                        {
                            _13469 = _12834;
                        }
                        float _13486 = _13469 * _12825;
                        float _19803 = _13486;
                        float _19805 = _13486;
                        vec2 _13153 = min(_19801 - SceneWater_1.gWaterSsr.viewport.xy, _12906 - _19801) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12835 = clamp(min(_13153.x, _13153.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12835 = 1.0;
                        }
                        _19736 = _19801;
                        _19737 = _19802;
                        _19738 = _19803;
                        _19739 = ((_12835 * clamp((_12879 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19803 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12696));
                        _19740 = _19805;
                        break;
                    } while(false);
                    vec3 _19702;
                    bool _19703;
                    do
                    {
                        vec3 _19715 = _12132;
                        bool _19716 = false;
                        if (_19738 > 0.0)
                        {
                            vec3 _13500 = (_12388 + (_12132 * _19738)) - SceneWater_1.gWaterProbe.xyz;
                            float _13501 = length(_13500);
                            if (_13501 > 0.5)
                            {
                                vec3 _13505 = _13500 / vec3(_13501);
                                _19715 = _13505;
                                _19702 = _13505;
                                _19703 = _19716;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13533;
                            do
                            {
                                vec3 _13534 = _12388;
                                int _13543 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13543 == 1)
                                {
                                    vec3 _13553 = _13534;
                                    vec2 _13559 = abs(_13553.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13564 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13559.x, _13559.y));
                                    if (_13564 <= 0.0)
                                    {
                                        _13533 = _12132;
                                        break;
                                    }
                                    vec3 _13569 = _13534;
                                    _13569.z = clamp(_13569.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13534 = _13569;
                                    float _13535;
                                    if (abs(_12132.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13535 = _12132.x;
                                    }
                                    else
                                    {
                                        _13535 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13536;
                                    if (abs(_12132.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13536 = _12132.y;
                                    }
                                    else
                                    {
                                        _13536 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13537;
                                    if (abs(_12132.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13537 = _12132.z;
                                    }
                                    else
                                    {
                                        _13537 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13594 = _13535;
                                    vec3 _13597 = vec3(_13594, _13536, _13537);
                                    vec3 _13604 = max((SceneWater_1.gWaterBoxMax.xyz - _13534) / _13597, (SceneWater_1.gWaterBoxMin.xyz - _13534) / _13597);
                                    float _13609 = min(_13604.x, min(_13604.y, _13604.z));
                                    if (_13609 <= 0.0)
                                    {
                                        _13533 = _12132;
                                        break;
                                    }
                                    vec3 _13617 = normalize((_13534 + (_12132 * _13609)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_12132.z > 0.0)
                                    {
                                        _13535 = _13564 * clamp((_13617.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13535 = _13564;
                                    }
                                    _13533 = normalize(mix(_12132, _13617, vec3(_13535)));
                                    break;
                                }
                                if (_13543 == 2)
                                {
                                    vec3 _13641;
                                    do
                                    {
                                        vec3 _13645 = _13534 - SceneWater_1.gWaterProbe.xyz;
                                        float _13646 = dot(_13645, _12132);
                                        float _13649 = dot(_13645, _13645) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13649 >= 0.0)
                                        {
                                            _13641 = _12132;
                                            break;
                                        }
                                        _13641 = normalize(_13645 + (_12132 * ((-_13646) + sqrt(max((_13646 * _13646) - _13649, 0.0)))));
                                        break;
                                    } while(false);
                                    _13533 = _13641;
                                    break;
                                }
                                _13533 = _12132;
                                break;
                            } while(false);
                            _19715 = _13533;
                            _19702 = _13533;
                            _19703 = _19716;
                            break;
                        }
                        _13664 = false;
                        vec3 _13490;
                        bool _13665;
                        do
                        {
                            _13490 = _12132;
                            float _13815 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13679 = _12388 - SceneWater_1.gWaterProbe.xyz;
                            float _13681 = max(length(_13679), 0.5);
                            float _13666;
                            if (length(_13679) > 0.5)
                            {
                                _13666 = length(_13679) - textureLod(tex10, vec3(_13679.xzy), 0.0).w;
                            }
                            else
                            {
                                _13666 = -1.0;
                            }
                            float _13667;
                            if (_19740 > 0.0)
                            {
                                vec3 _13693 = _13679 + (_12132 * _19740);
                                vec3 _13846 = vec3(_13693.xzy);
                                vec3 _13848;
                                do
                                {
                                    vec3 _13852 = abs(_13846);
                                    float _13853 = _13852.x;
                                    float _13854 = _13852.y;
                                    float _13857 = max(_13853, max(_13854, _13852.z));
                                    vec3 _13859 = _13846 / vec3(_13857);
                                    vec3 _13874 = (((min(floor(((_13859 * 0.5) + vec3(0.5)) * _13815), vec3(_13815 - 1.0)) + vec3(0.5)) / vec3(_13815)) * 2.0) - vec3(1.0);
                                    if (_13853 >= _13857)
                                    {
                                        _13848 = vec3(_13859.x, _13874.yz);
                                        break;
                                    }
                                    if (_13854 >= _13857)
                                    {
                                        _13848 = vec3(_13874.x, _13859.y, _13874.z);
                                        break;
                                    }
                                    _13848 = vec3(_13874.xy, _13859.z);
                                    break;
                                } while(false);
                                _13666 = _19740;
                                _13667 = length(_13693) - textureLod(tex10, _13848, 0.0).w;
                            }
                            else
                            {
                                float _13690 = _13666;
                                _13666 = 0.0;
                                _13667 = _13690;
                            }
                            int _13668 = 1;
                            bool _13669;
                            float _13674;
                            vec3 _13912;
                            vec3 _13976;
                            for (;;)
                            {
                                bool _13698_ladder_break = false;
                                do
                                {
                                    if (!(_13668 <= 12))
                                    {
                                        _13698_ladder_break = true;
                                        break;
                                    }
                                    float _13707 = float(_13668) * 0.07916666567325592041015625;
                                    float _13710 = (_13681 * _13707) / (1.0 - _13707);
                                    if (_13710 <= _13666)
                                    {
                                        break;
                                    }
                                    vec3 _13716 = _13679 + (_12132 * _13710);
                                    vec3 _13910 = vec3(_13716.xzy);
                                    do
                                    {
                                        vec3 _13916 = abs(_13910);
                                        float _13917 = _13916.x;
                                        float _13918 = _13916.y;
                                        float _13921 = max(_13917, max(_13918, _13916.z));
                                        vec3 _13923 = _13910 / vec3(_13921);
                                        vec3 _13938 = (((min(floor(((_13923 * 0.5) + vec3(0.5)) * _13815), vec3(_13815 - 1.0)) + vec3(0.5)) / vec3(_13815)) * 2.0) - vec3(1.0);
                                        if (_13917 >= _13921)
                                        {
                                            _13912 = vec3(_13923.x, _13938.yz);
                                            break;
                                        }
                                        if (_13918 >= _13921)
                                        {
                                            _13912 = vec3(_13938.x, _13923.y, _13938.z);
                                            break;
                                        }
                                        _13912 = vec3(_13938.xy, _13923.z);
                                        break;
                                    } while(false);
                                    float _13904 = length(_13716) - textureLod(tex10, _13912, 0.0).w;
                                    if (_13904 >= 0.0)
                                    {
                                        _13669 = _13667 < 0.0;
                                    }
                                    else
                                    {
                                        _13669 = false;
                                    }
                                    if (_13669)
                                    {
                                        float _13670 = _13666;
                                        float _13671 = _13710;
                                        float _13672 = _13904;
                                        int _13673 = 0;
                                        for (;;)
                                        {
                                            if (!(_13673 < 5))
                                            {
                                                break;
                                            }
                                            float _13736 = _13671;
                                            float _13738 = (_13670 + _13736) * 0.5;
                                            vec3 _13740 = _13679 + (_12132 * _13738);
                                            vec3 _13974 = vec3(_13740.xzy);
                                            do
                                            {
                                                vec3 _13980 = abs(_13974);
                                                float _13981 = _13980.x;
                                                float _13982 = _13980.y;
                                                float _13985 = max(_13981, max(_13982, _13980.z));
                                                vec3 _13987 = _13974 / vec3(_13985);
                                                vec3 _14002 = (((min(floor(((_13987 * 0.5) + vec3(0.5)) * _13815), vec3(_13815 - 1.0)) + vec3(0.5)) / vec3(_13815)) * 2.0) - vec3(1.0);
                                                if (_13981 >= _13985)
                                                {
                                                    _13976 = vec3(_13987.x, _14002.yz);
                                                    break;
                                                }
                                                if (_13982 >= _13985)
                                                {
                                                    _13976 = vec3(_14002.x, _13987.y, _14002.z);
                                                    break;
                                                }
                                                _13976 = vec3(_14002.xy, _13987.z);
                                                break;
                                            } while(false);
                                            float _13968 = length(_13740) - textureLod(tex10, _13976, 0.0).w;
                                            if (_13968 >= 0.0)
                                            {
                                                _13671 = _13738;
                                                _13672 = _13968;
                                            }
                                            else
                                            {
                                                _13670 = _13738;
                                            }
                                            _13673++;
                                            continue;
                                        }
                                        vec3 _13754 = _13679 + (_12132 * _13671);
                                        if (_13672 <= ((0.5 + ((length(_13754) * 12.0) / _13815)) + (_13671 - _13670)))
                                        {
                                            vec3 _13769 = _13679 + (_12132 * _13670);
                                            float _14031 = length(_13769) - textureLod(tex10, vec3(_13769.xzy), 0.0).w;
                                            float _14046 = length(_13754) - textureLod(tex10, vec3(_13754.xzy), 0.0).w;
                                            if (_14046 > _14031)
                                            {
                                                _13674 = max(_13670 + ((_13671 - _13670) * clamp((-_14031) / (_14046 - _14031), -1.0, 2.0)), 0.5 * _13671);
                                            }
                                            else
                                            {
                                                _13674 = _13671;
                                            }
                                            _13490 = _13679 + (_12132 * _13674);
                                            _13664 = true;
                                            _13665 = true;
                                            _13698_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13666 = _13710;
                                    _13667 = _13904;
                                    break;
                                } while(false);
                                if (_13698_ladder_break)
                                {
                                    break;
                                }
                                _13668++;
                                continue;
                            }
                            if (_13664)
                            {
                                break;
                            }
                            _13664 = true;
                            _13665 = false;
                            break;
                        } while(false);
                        if (_13665)
                        {
                            vec3 _13520 = normalize(_13490);
                            _19715 = _13520;
                            _19702 = _13520;
                            _19703 = _19716;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19716 = true;
                            vec3 _14054;
                            do
                            {
                                vec3 _14058 = _12388 - SceneWater_1.gWaterFarProbe.xyz;
                                float _14059 = dot(_14058, _12132);
                                float _14062 = dot(_14058, _14058) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_14062 >= 0.0)
                                {
                                    _14054 = _12132;
                                    break;
                                }
                                _14054 = normalize(_14058 + (_12132 * ((-_14059) + sqrt(max((_14059 * _14059) - _14062, 0.0)))));
                                break;
                            } while(false);
                            _19715 = _14054;
                        }
                        _19702 = _19715;
                        _19703 = _19716;
                        break;
                    } while(false);
                    vec3 _14082 = vec3(_19702.xzy);
                    float _14097 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _14099;
                    do
                    {
                        if (_19703)
                        {
                            _14099 = textureLod(tex14, _14082, _14097);
                            break;
                        }
                        _14099 = textureLod(tex10, _14082, _14097);
                        break;
                    } while(false);
                    vec3 _12133;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _14119 = vec2(max(_12696, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19675 = _12132;
                        vec3 _19676 = _12165;
                        vec2 _19679 = _14119 * _14119;
                        vec3 _14126 = _12165 - (_12132 * dot(_12165, _12132));
                        float _14127 = length(_14126);
                        vec3 _14114;
                        if (_14127 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_12132.z) < 0.89999997615814208984375)
                            {
                                _14114 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _14114 = vec3(1.0, 0.0, 0.0);
                            }
                            _14114 = normalize(cross(cross(_12132, _14114), _12132));
                        }
                        else
                        {
                            _14114 = _14126 / vec3(_14127);
                        }
                        vec3 _14148 = cross(_12132, _14114);
                        int _12134 = 0;
                        _12133 = _14099.xyz;
                        vec3 _14158;
                        bool _14159;
                        vec3 _14160;
                        for (;;)
                        {
                            if (!(_12134 < 32))
                            {
                                break;
                            }
                            if (_12134 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _14165 = SceneWater_1.gWaterLights.data[_12134].xyz - _12388;
                                float _14166 = length(_14165);
                                if (_14166 < 0.00999999977648258209228515625)
                                {
                                    _14158 = vec3(0.0);
                                    break;
                                }
                                vec3 _14171 = _14165 / vec3(_14166);
                                float _14173 = dot(_14171, _19675);
                                float _14177 = clamp(dot(_14171, _19676) * 20.0, 0.0, 1.0);
                                if (_14173 < 0.001000000047497451305389404296875)
                                {
                                    _14159 = true;
                                }
                                else
                                {
                                    _14159 = _14177 <= 0.0;
                                }
                                if (_14159)
                                {
                                    _14158 = vec3(0.0);
                                    break;
                                }
                                float _14189 = atan(SceneWater_1.gWaterLights.data[_12134].w / max(_14166, 5.0));
                                float _14190 = _14189 * _14189;
                                vec2 _14193 = _19679 + vec2(_14190);
                                vec2 _14200 = vec2(dot(_14171, _14148), dot(_14171, _14114)) / vec2(_14173);
                                float _14201 = _14200.x;
                                float _14203 = _14193.x;
                                float _14206 = _14200.y;
                                float _14208 = _14193.y;
                                float _14210 = (1.0 + ((_14201 * _14201) / _14203)) + ((_14206 * _14206) / _14208);
                                vec3 _14221 = SceneWater_1.gWaterLightColors.data[_12134].xyz * ((_14190 * _14177) / (((((sqrt(_14203 * _14208) * _14210) * _14210) * _14173) * _14173) * _14173));
                                if (max(_14221.x, max(_14221.y, _14221.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _14158 = vec3(0.0);
                                    break;
                                }
                                vec3 _14230 = SceneWater_1.gWaterLights.data[_12134].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14231 = length(_14230);
                                if (_14231 > 0.00999999977648258209228515625)
                                {
                                    _14160 = _14221 * clamp(((textureLod(tex10, vec3((_14230 / vec3(_14231)).xzy), 0.0).w - _14231) / max(SceneWater_1.gWaterLightColors.data[_12134].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _14160 = _14221;
                                }
                                _14158 = _14160;
                                break;
                            } while(false);
                            _12134++;
                            _12133 += _14158;
                            continue;
                        }
                    }
                    else
                    {
                        _12133 = _14099.xyz;
                    }
                    vec4 _14278;
                    do
                    {
                        if (_19739 <= 0.0)
                        {
                            _14278 = vec4(0.0);
                            break;
                        }
                        float _14295 = ((_12696 * SceneWater_1.gWaterSsr.fade.y) * _19738) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19737, 0.0500000007450580596923828125)));
                        vec3 _14279;
                        if (false)
                        {
                            float _14311 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14320 = clamp(log2(max(max(_14295, _14295 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14280 = 0;
                            _14279 = vec3(0.0);
                            vec3 _14577;
                            float _14732;
                            float _14749;
                            float _14766;
                            for (;;)
                            {
                                if (!(_14280 < 4))
                                {
                                    break;
                                }
                                vec2 _14341 = vec2(_19736.x, clamp(_19736.y + ((((float(_14280) + _12802) * 0.5) - 1.0) * _14295), SceneWater_1.gWaterSsr.viewport.y, _14311));
                                _14576 = false;
                                do
                                {
                                    float _14590 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19737, 0.0500000007450580596923828125)));
                                    vec2 _14593 = _14341 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14578 = 0;
                                    float _14579 = _14320;
                                    float _14580 = 1.0;
                                    vec3 _14581 = vec3(0.0);
                                    vec2 _14595 = _14341 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14578 < 8))
                                        {
                                            break;
                                        }
                                        if (_14579 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14609 = _14579;
                                        vec4 _14610 = textureLod(tex11, _14593, _14609);
                                        float _14737 = (0.25 + (0.0500000007450580596923828125 * _19737)) + (exp2(_14609) * _14590);
                                        float _14739 = abs(_14610.w - _19737);
                                        if (_14739 < (2.0 * _14737))
                                        {
                                            _14732 = clamp(2.0 - (_14739 / _14737), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14732 = 0.0;
                                        }
                                        float _14617 = _14580;
                                        float _14618 = _14732 * _14617;
                                        vec3 _14622 = _14581 + (_14610.xyz * _14618);
                                        float _14624 = _14617 - _14618;
                                        if (_14624 <= 0.001000000047497451305389404296875)
                                        {
                                            _14576 = true;
                                            _14577 = _14622;
                                            break;
                                        }
                                        _14578++;
                                        _14579 -= 1.0;
                                        _14580 = _14624;
                                        _14581 = _14622;
                                        continue;
                                    }
                                    if (_14576)
                                    {
                                        break;
                                    }
                                    vec4 _14639 = textureLod(tex11, _14593, 0.0);
                                    vec4 _14582 = _14639;
                                    float _14754 = (0.25 + (0.0500000007450580596923828125 * _19737)) + _14590;
                                    float _14756 = abs(_14639.w - _19737);
                                    if (_14756 < (2.0 * _14754))
                                    {
                                        _14749 = clamp(2.0 - (_14756 / _14754), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14749 = 0.0;
                                    }
                                    if (_14749 < 1.0)
                                    {
                                        vec2 _14645 = floor(_14595);
                                        vec2 _14646 = _14595 - _14645;
                                        int _14583 = 0;
                                        vec3 _14585 = vec3(0.0);
                                        float _14584 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14583 < 4))
                                            {
                                                break;
                                            }
                                            int _14655 = _14583;
                                            vec2 _14661 = vec2(float(_14655 & 1), float(_14655 >> 1));
                                            vec2 _14664 = (_14645 + _14661) + vec2(0.5);
                                            vec4 _14672 = texelFetch(tex11, ivec2(int(_14664.x), int(_14664.y)), 0);
                                            vec2 _14676 = mix(vec2(1.0) - _14646, _14646, _14661);
                                            float _14771 = (0.25 + (0.0500000007450580596923828125 * _19737)) + _14590;
                                            float _14773 = abs(_14672.w - _19737);
                                            if (_14773 < (2.0 * _14771))
                                            {
                                                _14766 = clamp(2.0 - (_14773 / _14771), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14766 = 0.0;
                                            }
                                            float _14682 = (_14676.x * _14676.y) * _14766;
                                            _14583++;
                                            _14585 += (_14672.xyz * _14682);
                                            _14584 += _14682;
                                            continue;
                                        }
                                        if (_14584 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14702 = _14582;
                                            vec3 _14705 = mix(_14585 / vec3(_14584), _14702.xyz, vec3(_14749));
                                            vec4 _20627 = _14702;
                                            _20627.x = _14705.x;
                                            _20627.y = _14705.y;
                                            _20627.z = _14705.z;
                                            _14582 = _20627;
                                        }
                                    }
                                    _14576 = true;
                                    _14577 = _14581 + (_14582.xyz * _14580);
                                    break;
                                } while(false);
                                _14280++;
                                _14279 += _14577;
                                continue;
                            }
                            _14279 *= vec3(0.25);
                        }
                        else
                        {
                            _14369 = false;
                            vec3 _14370;
                            do
                            {
                                float _14383 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19737, 0.0500000007450580596923828125)));
                                vec2 _14386 = _19736 / SceneWater_1.gWaterSsr.target.xy;
                                int _14371 = 0;
                                float _14372 = clamp(log2(max(_14295, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14373 = 1.0;
                                vec3 _14374 = vec3(0.0);
                                vec2 _14388 = _19736 - vec2(0.5);
                                float _14525;
                                for (;;)
                                {
                                    if (!(_14371 < 8))
                                    {
                                        break;
                                    }
                                    if (_14372 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14402 = _14372;
                                    vec4 _14403 = textureLod(tex11, _14386, _14402);
                                    float _14530 = (0.25 + (0.0500000007450580596923828125 * _19737)) + (exp2(_14402) * _14383);
                                    float _14532 = abs(_14403.w - _19737);
                                    if (_14532 < (2.0 * _14530))
                                    {
                                        _14525 = clamp(2.0 - (_14532 / _14530), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14525 = 0.0;
                                    }
                                    float _14410 = _14373;
                                    float _14411 = _14525 * _14410;
                                    vec3 _14415 = _14374 + (_14403.xyz * _14411);
                                    float _14417 = _14410 - _14411;
                                    if (_14417 <= 0.001000000047497451305389404296875)
                                    {
                                        _14369 = true;
                                        _14370 = _14415;
                                        break;
                                    }
                                    _14371++;
                                    _14372 -= 1.0;
                                    _14373 = _14417;
                                    _14374 = _14415;
                                    continue;
                                }
                                if (_14369)
                                {
                                    break;
                                }
                                vec4 _14432 = textureLod(tex11, _14386, 0.0);
                                vec4 _14375 = _14432;
                                float _14547 = (0.25 + (0.0500000007450580596923828125 * _19737)) + _14383;
                                float _14549 = abs(_14432.w - _19737);
                                float _14542;
                                if (_14549 < (2.0 * _14547))
                                {
                                    _14542 = clamp(2.0 - (_14549 / _14547), 0.0, 1.0);
                                }
                                else
                                {
                                    _14542 = 0.0;
                                }
                                if (_14542 < 1.0)
                                {
                                    vec2 _14438 = floor(_14388);
                                    vec2 _14439 = _14388 - _14438;
                                    int _14376 = 0;
                                    vec3 _14378 = vec3(0.0);
                                    float _14377 = 0.0;
                                    float _14559;
                                    for (;;)
                                    {
                                        if (!(_14376 < 4))
                                        {
                                            break;
                                        }
                                        int _14448 = _14376;
                                        vec2 _14454 = vec2(float(_14448 & 1), float(_14448 >> 1));
                                        vec2 _14457 = (_14438 + _14454) + vec2(0.5);
                                        vec4 _14465 = texelFetch(tex11, ivec2(int(_14457.x), int(_14457.y)), 0);
                                        vec2 _14469 = mix(vec2(1.0) - _14439, _14439, _14454);
                                        float _14564 = (0.25 + (0.0500000007450580596923828125 * _19737)) + _14383;
                                        float _14566 = abs(_14465.w - _19737);
                                        if (_14566 < (2.0 * _14564))
                                        {
                                            _14559 = clamp(2.0 - (_14566 / _14564), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14559 = 0.0;
                                        }
                                        float _14475 = (_14469.x * _14469.y) * _14559;
                                        _14376++;
                                        _14378 += (_14465.xyz * _14475);
                                        _14377 += _14475;
                                        continue;
                                    }
                                    if (_14377 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14495 = _14375;
                                        vec3 _14498 = mix(_14378 / vec3(_14377), _14495.xyz, vec3(_14542));
                                        vec4 _20621 = _14495;
                                        _20621.x = _14498.x;
                                        _20621.y = _14498.y;
                                        _20621.z = _14498.z;
                                        _14375 = _20621;
                                    }
                                }
                                _14369 = true;
                                _14370 = _14374 + (_14375.xyz * _14373);
                                break;
                            } while(false);
                            _14279 = _14370;
                        }
                        _14278 = vec4(_14279, _19739);
                        break;
                    } while(false);
                    vec3 _14802;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14802 = _14278.xyz * _14278.w;
                            break;
                        }
                        _14802 = mix(_12133, _14278.xyz, vec3(_14278.w));
                        break;
                    } while(false);
                    float _12296 = 1.0 - clamp(dot(_12186, _12157), 0.0, 1.0);
                    float _12297 = _12296 * _12296;
                    float _12135;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _12135 = 1.0;
                    }
                    else
                    {
                        _12135 = _5576.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12297) * _12297) * _12296), SceneWater_1.gWaterParams.y);
                    }
                    _5577 = max(_14802 - vec3(1.0), vec3(0.0)) * _12135;
                    vec3 _14858 = clamp(_14802, vec3(0.0), vec3(1.0));
                    vec3 _14826 = _14858 * 12.9200000762939453125;
                    vec3 _14830 = (pow(_14858, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14820;
                    if (_14858.x <= 0.003130800090730190277099609375)
                    {
                        _14820 = _14826.x;
                    }
                    else
                    {
                        _14820 = _14830.x;
                    }
                    float _14821;
                    if (_14858.y <= 0.003130800090730190277099609375)
                    {
                        _14821 = _14826.y;
                    }
                    else
                    {
                        _14821 = _14830.y;
                    }
                    float _14822;
                    if (_14858.z <= 0.003130800090730190277099609375)
                    {
                        _14822 = _14826.z;
                    }
                    else
                    {
                        _14822 = _14830.z;
                    }
                    _5576 = vec4(vec3(_14820, _14821, _14822), _12135);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5568 = _203;
    }
    else
    {
        _5568 = vDiffuse;
    }
    vec4 _14859;
    if (STAGES > 0)
    {
        int _14899 = S0_COLOR_ARG1 & 15;
        vec4 _14896;
        if (_14899 == 0)
        {
            _14896 = _5568;
        }
        else
        {
            if (_14899 == 2)
            {
                _14896 = _6100;
            }
            else
            {
                if (_14899 == 3)
                {
                    _14896 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14896 = _5568;
                }
            }
        }
        int _14916 = S0_COLOR_ARG2 & 15;
        vec4 _14913;
        if (_14916 == 0)
        {
            _14913 = _5568;
        }
        else
        {
            if (_14916 == 2)
            {
                _14913 = _6100;
            }
            else
            {
                if (_14916 == 3)
                {
                    _14913 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14913 = _5568;
                }
            }
        }
        vec4 _14930;
        if (S0_COLOR_OP == 2)
        {
            _14930 = _14896;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14930 = _14913;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14930 = _14896 * _14913;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14930 = (_14896 * _14913) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14930 = _14896 + _14913;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14930 = mix(_14913, _14896, vec4(_6100.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14930 = mix(_14913, _14896, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14930 = mix(_14913, _14896, vec4(_5568.w));
                                    }
                                    else
                                    {
                                        _14930 = _5568;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14982 = S0_ALPHA_ARG1 & 15;
        vec4 _14979;
        if (_14982 == 0)
        {
            _14979 = _5568;
        }
        else
        {
            if (_14982 == 2)
            {
                _14979 = _6100;
            }
            else
            {
                if (_14982 == 3)
                {
                    _14979 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14979 = _5568;
                }
            }
        }
        int _14999 = S0_ALPHA_ARG2 & 15;
        vec4 _14996;
        if (_14999 == 0)
        {
            _14996 = _5568;
        }
        else
        {
            if (_14999 == 2)
            {
                _14996 = _6100;
            }
            else
            {
                if (_14999 == 3)
                {
                    _14996 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14996 = _5568;
                }
            }
        }
        vec4 _15013;
        if (S0_ALPHA_OP == 2)
        {
            _15013 = _14979;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _15013 = _14996;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _15013 = _14979 * _14996;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _15013 = (_14979 * _14996) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _15013 = _14979 + _14996;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _15013 = mix(_14996, _14979, vec4(_6100.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _15013 = mix(_14996, _14979, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _15013 = mix(_14996, _14979, vec4(_5568.w));
                                    }
                                    else
                                    {
                                        _15013 = _5568;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14859 = vec4(_14930.xyz, _15013.w);
    }
    else
    {
        _14859 = _5568;
    }
    if (STAGES > 1)
    {
        int _15076 = S1_COLOR_ARG1 & 15;
        vec4 _15073;
        if (_15076 == 0)
        {
            _15073 = _5568;
        }
        else
        {
            if (_15076 == 2)
            {
                _15073 = _5574;
            }
            else
            {
                if (_15076 == 3)
                {
                    _15073 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15073 = _14859;
                }
            }
        }
        int _15093 = S1_COLOR_ARG2 & 15;
        vec4 _15090;
        if (_15093 == 0)
        {
            _15090 = _5568;
        }
        else
        {
            if (_15093 == 2)
            {
                _15090 = _5574;
            }
            else
            {
                if (_15093 == 3)
                {
                    _15090 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15090 = _14859;
                }
            }
        }
        vec4 _15107;
        if (S1_COLOR_OP == 2)
        {
            _15107 = _15073;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _15107 = _15090;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _15107 = _15073 * _15090;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _15107 = (_15073 * _15090) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _15107 = _15073 + _15090;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _15107 = mix(_15090, _15073, vec4(_5574.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _15107 = mix(_15090, _15073, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _15107 = mix(_15090, _15073, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15107 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15159 = S1_ALPHA_ARG1 & 15;
        vec4 _15156;
        if (_15159 == 0)
        {
            _15156 = _5568;
        }
        else
        {
            if (_15159 == 2)
            {
                _15156 = _5574;
            }
            else
            {
                if (_15159 == 3)
                {
                    _15156 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15156 = _14859;
                }
            }
        }
        int _15176 = S1_ALPHA_ARG2 & 15;
        vec4 _15173;
        if (_15176 == 0)
        {
            _15173 = _5568;
        }
        else
        {
            if (_15176 == 2)
            {
                _15173 = _5574;
            }
            else
            {
                if (_15176 == 3)
                {
                    _15173 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15173 = _14859;
                }
            }
        }
        vec4 _15190;
        if (S1_ALPHA_OP == 2)
        {
            _15190 = _15156;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15190 = _15173;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15190 = _15156 * _15173;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15190 = (_15156 * _15173) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15190 = _15156 + _15173;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15190 = mix(_15173, _15156, vec4(_5574.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15190 = mix(_15173, _15156, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15190 = mix(_15173, _15156, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15190 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14859 = vec4(_15107.xyz, _15190.w);
    }
    if (STAGES > 2)
    {
        int _15253 = S2_COLOR_ARG1 & 15;
        vec4 _15250;
        if (_15253 == 0)
        {
            _15250 = _5568;
        }
        else
        {
            if (_15253 == 2)
            {
                _15250 = _5575;
            }
            else
            {
                if (_15253 == 3)
                {
                    _15250 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15250 = _14859;
                }
            }
        }
        int _15270 = S2_COLOR_ARG2 & 15;
        vec4 _15267;
        if (_15270 == 0)
        {
            _15267 = _5568;
        }
        else
        {
            if (_15270 == 2)
            {
                _15267 = _5575;
            }
            else
            {
                if (_15270 == 3)
                {
                    _15267 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15267 = _14859;
                }
            }
        }
        vec4 _15284;
        if (S2_COLOR_OP == 2)
        {
            _15284 = _15250;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15284 = _15267;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15284 = _15250 * _15267;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15284 = (_15250 * _15267) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15284 = _15250 + _15267;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15284 = mix(_15267, _15250, vec4(_5575.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15284 = mix(_15267, _15250, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15284 = mix(_15267, _15250, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15284 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15336 = S2_ALPHA_ARG1 & 15;
        vec4 _15333;
        if (_15336 == 0)
        {
            _15333 = _5568;
        }
        else
        {
            if (_15336 == 2)
            {
                _15333 = _5575;
            }
            else
            {
                if (_15336 == 3)
                {
                    _15333 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15333 = _14859;
                }
            }
        }
        int _15353 = S2_ALPHA_ARG2 & 15;
        vec4 _15350;
        if (_15353 == 0)
        {
            _15350 = _5568;
        }
        else
        {
            if (_15353 == 2)
            {
                _15350 = _5575;
            }
            else
            {
                if (_15353 == 3)
                {
                    _15350 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15350 = _14859;
                }
            }
        }
        vec4 _15367;
        if (S2_ALPHA_OP == 2)
        {
            _15367 = _15333;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15367 = _15350;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15367 = _15333 * _15350;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15367 = (_15333 * _15350) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15367 = _15333 + _15350;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15367 = mix(_15350, _15333, vec4(_5575.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15367 = mix(_15350, _15333, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15367 = mix(_15350, _15333, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15367 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14859 = vec4(_15284.xyz, _15367.w);
    }
    if (STAGES > 3)
    {
        int _15430 = S3_COLOR_ARG1 & 15;
        vec4 _15427;
        if (_15430 == 0)
        {
            _15427 = _5568;
        }
        else
        {
            if (_15430 == 2)
            {
                _15427 = _5576;
            }
            else
            {
                if (_15430 == 3)
                {
                    _15427 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15427 = _14859;
                }
            }
        }
        int _15447 = S3_COLOR_ARG2 & 15;
        vec4 _15444;
        if (_15447 == 0)
        {
            _15444 = _5568;
        }
        else
        {
            if (_15447 == 2)
            {
                _15444 = _5576;
            }
            else
            {
                if (_15447 == 3)
                {
                    _15444 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15444 = _14859;
                }
            }
        }
        vec4 _15461;
        if (S3_COLOR_OP == 2)
        {
            _15461 = _15427;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15461 = _15444;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15461 = _15427 * _15444;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15461 = (_15427 * _15444) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15461 = _15427 + _15444;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15461 = mix(_15444, _15427, vec4(_5576.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15461 = mix(_15444, _15427, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15461 = mix(_15444, _15427, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15461 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15513 = S3_ALPHA_ARG1 & 15;
        vec4 _15510;
        if (_15513 == 0)
        {
            _15510 = _5568;
        }
        else
        {
            if (_15513 == 2)
            {
                _15510 = _5576;
            }
            else
            {
                if (_15513 == 3)
                {
                    _15510 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15510 = _14859;
                }
            }
        }
        int _15530 = S3_ALPHA_ARG2 & 15;
        vec4 _15527;
        if (_15530 == 0)
        {
            _15527 = _5568;
        }
        else
        {
            if (_15530 == 2)
            {
                _15527 = _5576;
            }
            else
            {
                if (_15530 == 3)
                {
                    _15527 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15527 = _14859;
                }
            }
        }
        vec4 _15544;
        if (S3_ALPHA_OP == 2)
        {
            _15544 = _15510;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15544 = _15527;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15544 = _15510 * _15527;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15544 = (_15510 * _15527) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15544 = _15510 + _15527;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15544 = mix(_15527, _15510, vec4(_5576.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15544 = mix(_15527, _15510, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15544 = mix(_15527, _15510, vec4(_14859.w));
                                    }
                                    else
                                    {
                                        _15544 = _14859;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14859 = vec4(_15461.xyz, _15544.w);
    }
    vec4 _20412 = _14859;
    vec4 _20413 = _14859;
    vec4 _20414 = _14859;
    vec3 _20415 = _5577;
    if (lit)
    {
        vec4 _5789 = vec4(0.0, 0.0, 0.0, _5520);
        vec4 _15593;
        if (STAGES > 0)
        {
            int _15633 = S0_COLOR_ARG1 & 15;
            vec4 _15630;
            if (_15633 == 0)
            {
                _15630 = _5789;
            }
            else
            {
                if (_15633 == 2)
                {
                    _15630 = _6100;
                }
                else
                {
                    if (_15633 == 3)
                    {
                        _15630 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15630 = _5789;
                    }
                }
            }
            int _15650 = S0_COLOR_ARG2 & 15;
            vec4 _15647;
            if (_15650 == 0)
            {
                _15647 = _5789;
            }
            else
            {
                if (_15650 == 2)
                {
                    _15647 = _6100;
                }
                else
                {
                    if (_15650 == 3)
                    {
                        _15647 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15647 = _5789;
                    }
                }
            }
            vec4 _15664;
            if (S0_COLOR_OP == 2)
            {
                _15664 = _15630;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15664 = _15647;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15664 = _15630 * _15647;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15664 = (_15630 * _15647) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15664 = _15630 + _15647;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15664 = mix(_15647, _15630, vec4(_6100.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15664 = mix(_15647, _15630, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15664 = mix(_15647, _15630, vec4(_5520));
                                        }
                                        else
                                        {
                                            _15664 = _5789;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15716 = S0_ALPHA_ARG1 & 15;
            vec4 _15713;
            if (_15716 == 0)
            {
                _15713 = _5789;
            }
            else
            {
                if (_15716 == 2)
                {
                    _15713 = _6100;
                }
                else
                {
                    if (_15716 == 3)
                    {
                        _15713 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15713 = _5789;
                    }
                }
            }
            int _15733 = S0_ALPHA_ARG2 & 15;
            vec4 _15730;
            if (_15733 == 0)
            {
                _15730 = _5789;
            }
            else
            {
                if (_15733 == 2)
                {
                    _15730 = _6100;
                }
                else
                {
                    if (_15733 == 3)
                    {
                        _15730 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15730 = _5789;
                    }
                }
            }
            vec4 _15747;
            if (S0_ALPHA_OP == 2)
            {
                _15747 = _15713;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15747 = _15730;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15747 = _15713 * _15730;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15747 = (_15713 * _15730) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15747 = _15713 + _15730;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15747 = mix(_15730, _15713, vec4(_6100.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15747 = mix(_15730, _15713, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15747 = mix(_15730, _15713, vec4(_5520));
                                        }
                                        else
                                        {
                                            _15747 = _5789;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15593 = vec4(_15664.xyz, _15747.w);
        }
        else
        {
            _15593 = _5789;
        }
        if (STAGES > 1)
        {
            int _15810 = S1_COLOR_ARG1 & 15;
            vec4 _15807;
            if (_15810 == 0)
            {
                _15807 = _5789;
            }
            else
            {
                if (_15810 == 2)
                {
                    _15807 = _5574;
                }
                else
                {
                    if (_15810 == 3)
                    {
                        _15807 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15807 = _15593;
                    }
                }
            }
            int _15827 = S1_COLOR_ARG2 & 15;
            vec4 _15824;
            if (_15827 == 0)
            {
                _15824 = _5789;
            }
            else
            {
                if (_15827 == 2)
                {
                    _15824 = _5574;
                }
                else
                {
                    if (_15827 == 3)
                    {
                        _15824 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15824 = _15593;
                    }
                }
            }
            vec4 _15841;
            if (S1_COLOR_OP == 2)
            {
                _15841 = _15807;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15841 = _15824;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15841 = _15807 * _15824;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15841 = (_15807 * _15824) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15841 = _15807 + _15824;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15841 = mix(_15824, _15807, vec4(_5574.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15841 = mix(_15824, _15807, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15841 = mix(_15824, _15807, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _15841 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15893 = S1_ALPHA_ARG1 & 15;
            vec4 _15890;
            if (_15893 == 0)
            {
                _15890 = _5789;
            }
            else
            {
                if (_15893 == 2)
                {
                    _15890 = _5574;
                }
                else
                {
                    if (_15893 == 3)
                    {
                        _15890 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15890 = _15593;
                    }
                }
            }
            int _15910 = S1_ALPHA_ARG2 & 15;
            vec4 _15907;
            if (_15910 == 0)
            {
                _15907 = _5789;
            }
            else
            {
                if (_15910 == 2)
                {
                    _15907 = _5574;
                }
                else
                {
                    if (_15910 == 3)
                    {
                        _15907 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15907 = _15593;
                    }
                }
            }
            vec4 _15924;
            if (S1_ALPHA_OP == 2)
            {
                _15924 = _15890;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15924 = _15907;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15924 = _15890 * _15907;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15924 = (_15890 * _15907) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15924 = _15890 + _15907;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15924 = mix(_15907, _15890, vec4(_5574.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15924 = mix(_15907, _15890, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15924 = mix(_15907, _15890, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _15924 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15593 = vec4(_15841.xyz, _15924.w);
        }
        if (STAGES > 2)
        {
            int _15987 = S2_COLOR_ARG1 & 15;
            vec4 _15984;
            if (_15987 == 0)
            {
                _15984 = _5789;
            }
            else
            {
                if (_15987 == 2)
                {
                    _15984 = _5575;
                }
                else
                {
                    if (_15987 == 3)
                    {
                        _15984 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15984 = _15593;
                    }
                }
            }
            int _16004 = S2_COLOR_ARG2 & 15;
            vec4 _16001;
            if (_16004 == 0)
            {
                _16001 = _5789;
            }
            else
            {
                if (_16004 == 2)
                {
                    _16001 = _5575;
                }
                else
                {
                    if (_16004 == 3)
                    {
                        _16001 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16001 = _15593;
                    }
                }
            }
            vec4 _16018;
            if (S2_COLOR_OP == 2)
            {
                _16018 = _15984;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16018 = _16001;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16018 = _15984 * _16001;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16018 = (_15984 * _16001) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16018 = _15984 + _16001;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16018 = mix(_16001, _15984, vec4(_5575.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16018 = mix(_16001, _15984, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16018 = mix(_16001, _15984, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _16018 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16070 = S2_ALPHA_ARG1 & 15;
            vec4 _16067;
            if (_16070 == 0)
            {
                _16067 = _5789;
            }
            else
            {
                if (_16070 == 2)
                {
                    _16067 = _5575;
                }
                else
                {
                    if (_16070 == 3)
                    {
                        _16067 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16067 = _15593;
                    }
                }
            }
            int _16087 = S2_ALPHA_ARG2 & 15;
            vec4 _16084;
            if (_16087 == 0)
            {
                _16084 = _5789;
            }
            else
            {
                if (_16087 == 2)
                {
                    _16084 = _5575;
                }
                else
                {
                    if (_16087 == 3)
                    {
                        _16084 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16084 = _15593;
                    }
                }
            }
            vec4 _16101;
            if (S2_ALPHA_OP == 2)
            {
                _16101 = _16067;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16101 = _16084;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16101 = _16067 * _16084;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16101 = (_16067 * _16084) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16101 = _16067 + _16084;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16101 = mix(_16084, _16067, vec4(_5575.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16101 = mix(_16084, _16067, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16101 = mix(_16084, _16067, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _16101 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15593 = vec4(_16018.xyz, _16101.w);
        }
        if (STAGES > 3)
        {
            int _16164 = S3_COLOR_ARG1 & 15;
            vec4 _16161;
            if (_16164 == 0)
            {
                _16161 = _5789;
            }
            else
            {
                if (_16164 == 2)
                {
                    _16161 = _5576;
                }
                else
                {
                    if (_16164 == 3)
                    {
                        _16161 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16161 = _15593;
                    }
                }
            }
            int _16181 = S3_COLOR_ARG2 & 15;
            vec4 _16178;
            if (_16181 == 0)
            {
                _16178 = _5789;
            }
            else
            {
                if (_16181 == 2)
                {
                    _16178 = _5576;
                }
                else
                {
                    if (_16181 == 3)
                    {
                        _16178 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16178 = _15593;
                    }
                }
            }
            vec4 _16195;
            if (S3_COLOR_OP == 2)
            {
                _16195 = _16161;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16195 = _16178;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16195 = _16161 * _16178;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16195 = (_16161 * _16178) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16195 = _16161 + _16178;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16195 = mix(_16178, _16161, vec4(_5576.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16195 = mix(_16178, _16161, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16195 = mix(_16178, _16161, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _16195 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16247 = S3_ALPHA_ARG1 & 15;
            vec4 _16244;
            if (_16247 == 0)
            {
                _16244 = _5789;
            }
            else
            {
                if (_16247 == 2)
                {
                    _16244 = _5576;
                }
                else
                {
                    if (_16247 == 3)
                    {
                        _16244 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16244 = _15593;
                    }
                }
            }
            int _16264 = S3_ALPHA_ARG2 & 15;
            vec4 _16261;
            if (_16264 == 0)
            {
                _16261 = _5789;
            }
            else
            {
                if (_16264 == 2)
                {
                    _16261 = _5576;
                }
                else
                {
                    if (_16264 == 3)
                    {
                        _16261 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16261 = _15593;
                    }
                }
            }
            vec4 _16278;
            if (S3_ALPHA_OP == 2)
            {
                _16278 = _16244;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16278 = _16261;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16278 = _16244 * _16261;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16278 = (_16244 * _16261) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16278 = _16244 + _16261;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16278 = mix(_16261, _16244, vec4(_5576.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16278 = mix(_16261, _16244, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16278 = mix(_16261, _16244, vec4(_15593.w));
                                        }
                                        else
                                        {
                                            _16278 = _15593;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15593 = vec4(_16195.xyz, _16278.w);
        }
        _20413 = _15593;
        vec4 _16328;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16328 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5520);
                break;
            }
            _16328 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5520);
            break;
        } while(false);
        vec4 _16372;
        if (STAGES > 0)
        {
            int _16412 = S0_COLOR_ARG1 & 15;
            vec4 _16409;
            if (_16412 == 0)
            {
                _16409 = _16328;
            }
            else
            {
                if (_16412 == 2)
                {
                    _16409 = _6100;
                }
                else
                {
                    if (_16412 == 3)
                    {
                        _16409 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16409 = _16328;
                    }
                }
            }
            int _16429 = S0_COLOR_ARG2 & 15;
            vec4 _16426;
            if (_16429 == 0)
            {
                _16426 = _16328;
            }
            else
            {
                if (_16429 == 2)
                {
                    _16426 = _6100;
                }
                else
                {
                    if (_16429 == 3)
                    {
                        _16426 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16426 = _16328;
                    }
                }
            }
            vec4 _16443;
            if (S0_COLOR_OP == 2)
            {
                _16443 = _16409;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16443 = _16426;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16443 = _16409 * _16426;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16443 = (_16409 * _16426) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16443 = _16409 + _16426;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16443 = mix(_16426, _16409, vec4(_6100.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16443 = mix(_16426, _16409, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16443 = mix(_16426, _16409, vec4(_16328.w));
                                        }
                                        else
                                        {
                                            _16443 = _16328;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16495 = S0_ALPHA_ARG1 & 15;
            vec4 _16492;
            if (_16495 == 0)
            {
                _16492 = _16328;
            }
            else
            {
                if (_16495 == 2)
                {
                    _16492 = _6100;
                }
                else
                {
                    if (_16495 == 3)
                    {
                        _16492 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16492 = _16328;
                    }
                }
            }
            int _16512 = S0_ALPHA_ARG2 & 15;
            vec4 _16509;
            if (_16512 == 0)
            {
                _16509 = _16328;
            }
            else
            {
                if (_16512 == 2)
                {
                    _16509 = _6100;
                }
                else
                {
                    if (_16512 == 3)
                    {
                        _16509 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16509 = _16328;
                    }
                }
            }
            vec4 _16526;
            if (S0_ALPHA_OP == 2)
            {
                _16526 = _16492;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16526 = _16509;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16526 = _16492 * _16509;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16526 = (_16492 * _16509) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16526 = _16492 + _16509;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16526 = mix(_16509, _16492, vec4(_6100.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16526 = mix(_16509, _16492, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16526 = mix(_16509, _16492, vec4(_16328.w));
                                        }
                                        else
                                        {
                                            _16526 = _16328;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16372 = vec4(_16443.xyz, _16526.w);
        }
        else
        {
            _16372 = _16328;
        }
        if (STAGES > 1)
        {
            int _16589 = S1_COLOR_ARG1 & 15;
            vec4 _16586;
            if (_16589 == 0)
            {
                _16586 = _16328;
            }
            else
            {
                if (_16589 == 2)
                {
                    _16586 = _5574;
                }
                else
                {
                    if (_16589 == 3)
                    {
                        _16586 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16586 = _16372;
                    }
                }
            }
            int _16606 = S1_COLOR_ARG2 & 15;
            vec4 _16603;
            if (_16606 == 0)
            {
                _16603 = _16328;
            }
            else
            {
                if (_16606 == 2)
                {
                    _16603 = _5574;
                }
                else
                {
                    if (_16606 == 3)
                    {
                        _16603 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16603 = _16372;
                    }
                }
            }
            vec4 _16620;
            if (S1_COLOR_OP == 2)
            {
                _16620 = _16586;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16620 = _16603;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16620 = _16586 * _16603;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16620 = (_16586 * _16603) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16620 = _16586 + _16603;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16620 = mix(_16603, _16586, vec4(_5574.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16620 = mix(_16603, _16586, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16620 = mix(_16603, _16586, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _16620 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16672 = S1_ALPHA_ARG1 & 15;
            vec4 _16669;
            if (_16672 == 0)
            {
                _16669 = _16328;
            }
            else
            {
                if (_16672 == 2)
                {
                    _16669 = _5574;
                }
                else
                {
                    if (_16672 == 3)
                    {
                        _16669 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16669 = _16372;
                    }
                }
            }
            int _16689 = S1_ALPHA_ARG2 & 15;
            vec4 _16686;
            if (_16689 == 0)
            {
                _16686 = _16328;
            }
            else
            {
                if (_16689 == 2)
                {
                    _16686 = _5574;
                }
                else
                {
                    if (_16689 == 3)
                    {
                        _16686 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16686 = _16372;
                    }
                }
            }
            vec4 _16703;
            if (S1_ALPHA_OP == 2)
            {
                _16703 = _16669;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16703 = _16686;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16703 = _16669 * _16686;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16703 = (_16669 * _16686) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16703 = _16669 + _16686;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16703 = mix(_16686, _16669, vec4(_5574.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16703 = mix(_16686, _16669, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16703 = mix(_16686, _16669, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _16703 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16372 = vec4(_16620.xyz, _16703.w);
        }
        if (STAGES > 2)
        {
            int _16766 = S2_COLOR_ARG1 & 15;
            vec4 _16763;
            if (_16766 == 0)
            {
                _16763 = _16328;
            }
            else
            {
                if (_16766 == 2)
                {
                    _16763 = _5575;
                }
                else
                {
                    if (_16766 == 3)
                    {
                        _16763 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16763 = _16372;
                    }
                }
            }
            int _16783 = S2_COLOR_ARG2 & 15;
            vec4 _16780;
            if (_16783 == 0)
            {
                _16780 = _16328;
            }
            else
            {
                if (_16783 == 2)
                {
                    _16780 = _5575;
                }
                else
                {
                    if (_16783 == 3)
                    {
                        _16780 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16780 = _16372;
                    }
                }
            }
            vec4 _16797;
            if (S2_COLOR_OP == 2)
            {
                _16797 = _16763;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16797 = _16780;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16797 = _16763 * _16780;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16797 = (_16763 * _16780) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16797 = _16763 + _16780;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16797 = mix(_16780, _16763, vec4(_5575.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16797 = mix(_16780, _16763, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16797 = mix(_16780, _16763, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _16797 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16849 = S2_ALPHA_ARG1 & 15;
            vec4 _16846;
            if (_16849 == 0)
            {
                _16846 = _16328;
            }
            else
            {
                if (_16849 == 2)
                {
                    _16846 = _5575;
                }
                else
                {
                    if (_16849 == 3)
                    {
                        _16846 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16846 = _16372;
                    }
                }
            }
            int _16866 = S2_ALPHA_ARG2 & 15;
            vec4 _16863;
            if (_16866 == 0)
            {
                _16863 = _16328;
            }
            else
            {
                if (_16866 == 2)
                {
                    _16863 = _5575;
                }
                else
                {
                    if (_16866 == 3)
                    {
                        _16863 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16863 = _16372;
                    }
                }
            }
            vec4 _16880;
            if (S2_ALPHA_OP == 2)
            {
                _16880 = _16846;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16880 = _16863;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16880 = _16846 * _16863;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16880 = (_16846 * _16863) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16880 = _16846 + _16863;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16880 = mix(_16863, _16846, vec4(_5575.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16880 = mix(_16863, _16846, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16880 = mix(_16863, _16846, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _16880 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16372 = vec4(_16797.xyz, _16880.w);
        }
        if (STAGES > 3)
        {
            int _16943 = S3_COLOR_ARG1 & 15;
            vec4 _16940;
            if (_16943 == 0)
            {
                _16940 = _16328;
            }
            else
            {
                if (_16943 == 2)
                {
                    _16940 = _5576;
                }
                else
                {
                    if (_16943 == 3)
                    {
                        _16940 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16940 = _16372;
                    }
                }
            }
            int _16960 = S3_COLOR_ARG2 & 15;
            vec4 _16957;
            if (_16960 == 0)
            {
                _16957 = _16328;
            }
            else
            {
                if (_16960 == 2)
                {
                    _16957 = _5576;
                }
                else
                {
                    if (_16960 == 3)
                    {
                        _16957 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16957 = _16372;
                    }
                }
            }
            vec4 _16974;
            if (S3_COLOR_OP == 2)
            {
                _16974 = _16940;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16974 = _16957;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16974 = _16940 * _16957;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16974 = (_16940 * _16957) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16974 = _16940 + _16957;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16974 = mix(_16957, _16940, vec4(_5576.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16974 = mix(_16957, _16940, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16974 = mix(_16957, _16940, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _16974 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _17026 = S3_ALPHA_ARG1 & 15;
            vec4 _17023;
            if (_17026 == 0)
            {
                _17023 = _16328;
            }
            else
            {
                if (_17026 == 2)
                {
                    _17023 = _5576;
                }
                else
                {
                    if (_17026 == 3)
                    {
                        _17023 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17023 = _16372;
                    }
                }
            }
            int _17043 = S3_ALPHA_ARG2 & 15;
            vec4 _17040;
            if (_17043 == 0)
            {
                _17040 = _16328;
            }
            else
            {
                if (_17043 == 2)
                {
                    _17040 = _5576;
                }
                else
                {
                    if (_17043 == 3)
                    {
                        _17040 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _17040 = _16372;
                    }
                }
            }
            vec4 _17057;
            if (S3_ALPHA_OP == 2)
            {
                _17057 = _17023;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _17057 = _17040;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _17057 = _17023 * _17040;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _17057 = (_17023 * _17040) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _17057 = _17023 + _17040;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _17057 = mix(_17040, _17023, vec4(_5576.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _17057 = mix(_17040, _17023, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _17057 = mix(_17040, _17023, vec4(_16372.w));
                                        }
                                        else
                                        {
                                            _17057 = _16372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16372 = vec4(_16974.xyz, _17057.w);
        }
        _20414 = _16372;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20412.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20421 = _20412;
    vec4 _20422 = _20413;
    vec4 _20423 = _20414;
    vec3 _20424 = _20415;
    vec4 _17107;
    do
    {
        float _17267;
        if (vView.w != 0.0)
        {
            _17267 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17267 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17292 = clamp(_20421.xyz, vec3(0.0), vec3(1.0));
            vec3 _17130 = _17292 * clamp(_20421.w, 0.0, 1.0);
            vec3 _17298 = abs(_17130);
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
            vec3 _17340 = abs(_17292);
            vec3 _17342 = _17340 * vec3(0.077399380505084991455078125);
            vec3 _17347 = pow((_17340 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17335;
            if (_17340.x <= 0.040449999272823333740234375)
            {
                _17335 = _17342.x;
            }
            else
            {
                _17335 = _17347.x;
            }
            float _17336;
            if (_17340.y <= 0.040449999272823333740234375)
            {
                _17336 = _17342.y;
            }
            else
            {
                _17336 = _17347.y;
            }
            float _17337;
            if (_17340.z <= 0.040449999272823333740234375)
            {
                _17337 = _17342.z;
            }
            else
            {
                _17337 = _17347.z;
            }
            _17107 = vec4(min((vec3(ivec3(sign(_17130))) * vec3(_17293, _17294, _17295)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17292))) * vec3(_17335, _17336, _17337)) * _17267, 1.0);
            break;
        }
        vec3 _17379 = clamp(_20421.xyz, vec3(0.0), vec3(1.0));
        vec3 _17385 = abs(_17379);
        vec3 _17387 = _17385 * vec3(0.077399380505084991455078125);
        vec3 _17392 = pow((_17385 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17380;
        if (_17385.x <= 0.040449999272823333740234375)
        {
            _17380 = _17387.x;
        }
        else
        {
            _17380 = _17392.x;
        }
        float _17381;
        if (_17385.y <= 0.040449999272823333740234375)
        {
            _17381 = _17387.y;
        }
        else
        {
            _17381 = _17392.y;
        }
        float _17382;
        if (_17385.z <= 0.040449999272823333740234375)
        {
            _17382 = _17387.z;
        }
        else
        {
            _17382 = _17392.z;
        }
        vec3 _17421 = vec3(ivec3(sign(_17379))) * vec3(_17380, _17381, _17382);
        vec3 _17108;
        vec3 _17109;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17424 = clamp(_20422.xyz, vec3(0.0), vec3(1.0));
            vec3 _17430 = abs(_17424);
            vec3 _17432 = _17430 * vec3(0.077399380505084991455078125);
            vec3 _17437 = pow((_17430 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17425;
            if (_17430.x <= 0.040449999272823333740234375)
            {
                _17425 = _17432.x;
            }
            else
            {
                _17425 = _17437.x;
            }
            float _17426;
            if (_17430.y <= 0.040449999272823333740234375)
            {
                _17426 = _17432.y;
            }
            else
            {
                _17426 = _17437.y;
            }
            float _17427;
            if (_17430.z <= 0.040449999272823333740234375)
            {
                _17427 = _17432.z;
            }
            else
            {
                _17427 = _17437.z;
            }
            vec3 _17466 = vec3(ivec3(sign(_17424))) * vec3(_17425, _17426, _17427);
            vec3 _17159 = normalize(-vView.xyz);
            float _17163 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _17110 = vec3(0.0);
            vec3 _17111 = vec3(0.0);
            float _17112 = 1.0;
            int _17113 = 0;
            vec3 _17469 = clamp(_20423.xyz, vec3(0.0), vec3(1.0));
            vec3 _17475 = abs(_17469);
            vec3 _17477 = _17475 * vec3(0.077399380505084991455078125);
            vec3 _17482 = pow((_17475 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17470;
            if (_17475.x <= 0.040449999272823333740234375)
            {
                _17470 = _17477.x;
            }
            else
            {
                _17470 = _17482.x;
            }
            float _17471;
            if (_17475.y <= 0.040449999272823333740234375)
            {
                _17471 = _17477.y;
            }
            else
            {
                _17471 = _17482.y;
            }
            float _17472;
            if (_17475.z <= 0.040449999272823333740234375)
            {
                _17472 = _17477.z;
            }
            else
            {
                _17472 = _17482.z;
            }
            vec3 _17511 = vec3(ivec3(sign(_17469))) * vec3(_17470, _17471, _17472);
            float _17114;
            float _17526;
            bool _17530;
            float _17531;
            float _17681;
            bool _17682;
            float _17711;
            bool _17724;
            bool _17726;
            float _17727;
            float _17819;
            bool _17838;
            int _17839;
            float _17840;
            float _17925;
            bool _17926;
            float _17970;
            bool _17971;
            float _18000;
            bool _18041;
            int _18042;
            float _18043;
            float _18128;
            bool _18129;
            float _18173;
            bool _18174;
            float _18203;
            float _18245;
            float _18262;
            bool _18263;
            float _18363;
            float _18385;
            float _18407;
            float _18429;
            float _18451;
            vec4 _18472;
            vec4 _18473;
            vec4 _18474;
            vec4 _18475;
            float _18674;
            float _18748;
            float _18770;
            float _18792;
            float _18809;
            bool _18810;
            float _18910;
            float _18932;
            float _18954;
            float _18976;
            float _18998;
            vec4 _19019;
            vec4 _19020;
            vec4 _19021;
            vec4 _19022;
            float _19221;
            float _19295;
            float _19317;
            float _19339;
            float _19340;
            vec3 _19341;
            vec2 _19557;
            float _19558;
            int _19559;
            float _19560;
            float _19561;
            vec2 _19584;
            float _19585;
            int _19586;
            float _19587;
            float _19588;
            vec4 _20434;
            float _20435;
            float _20436;
            vec4 _20455;
            float _20456;
            float _20457;
            for (;;)
            {
                if (!(_17113 < 10))
                {
                    break;
                }
                if (_17113 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_17113].shadow.x > 0.5)
                {
                    do
                    {
                        int _17539 = int(SceneLights_1.gObjectLights.data[_17113].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_17113].shadow.y <= 0.0)
                        {
                            _17526 = 1.0;
                            break;
                        }
                        float _17529 = 0.0;
                        if (_17539 == 16)
                        {
                            _17723 = false;
                            do
                            {
                                int _17735 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17529 = 0.0;
                                int _17725 = 0;
                                for (;;)
                                {
                                    bool _17743_ladder_break = false;
                                    do
                                    {
                                        if (!(_17725 < 4))
                                        {
                                            _17743_ladder_break = true;
                                            break;
                                        }
                                        if (_17725 >= _17735)
                                        {
                                            _17743_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17819 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17725].xyz);
                                        }
                                        else
                                        {
                                            _17819 = vView.z;
                                        }
                                        if (_17819 > DeferredShadows_1.gCascadeSplit[_17725])
                                        {
                                            _17726 = true;
                                        }
                                        else
                                        {
                                            int _17847 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17926 = true;
                                                }
                                                else
                                                {
                                                    _17926 = DeferredShadows_1.gCascadeTexel[_17725] <= 0.0;
                                                }
                                                if (_17926)
                                                {
                                                    _17925 = 1.0;
                                                    break;
                                                }
                                                _17925 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17725]);
                                                break;
                                            } while(false);
                                            if (_17847 >= 3)
                                            {
                                                _17838 = _17847 <= 5;
                                            }
                                            else
                                            {
                                                _17838 = false;
                                            }
                                            if (_17838)
                                            {
                                                _17839 = clamp(int(floor((((float(3 + (2 * (_17847 - 3))) * _17925) - 1.0) * 0.5) + 0.5)), 1, _17847 + (-2)) + 2;
                                                _17840 = 1.0;
                                            }
                                            else
                                            {
                                                _17839 = _17847;
                                                _17840 = _17925;
                                            }
                                            do
                                            {
                                                if (_17839 == 1)
                                                {
                                                    _17970 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17839 == 2)
                                                {
                                                    _17971 = true;
                                                }
                                                else
                                                {
                                                    _17971 = _17839 == 6;
                                                }
                                                if (_17971)
                                                {
                                                    _17970 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17839 >= 3)
                                                {
                                                    _17971 = _17839 <= 5;
                                                }
                                                else
                                                {
                                                    _17971 = false;
                                                }
                                                if (_17971)
                                                {
                                                    _17970 = float(_17839 - 3) + 1.5;
                                                    break;
                                                }
                                                _17970 = 0.0;
                                                break;
                                            } while(false);
                                            float _17863 = _17840;
                                            float _17864 = _17970 * _17863;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _18000 = max(1.0, _17864);
                                            }
                                            else
                                            {
                                                _18000 = 1.0;
                                            }
                                            vec3 _17872 = vView.xyz + (_5484 * ((SceneLights_1.gObjectLights.data[_17113].shadow.z * _18000) * DeferredShadows_1.gCascadeTexel[_17725]));
                                            int _18014 = _17725 * 4;
                                            vec3 _18040 = (((DeferredShadows_1.gCascadeMatrix.data[_18014].xyz * _17872.x) + (DeferredShadows_1.gCascadeMatrix.data[_18014 + 1].xyz * _17872.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18014 + 2].xyz * _17872.z)) + DeferredShadows_1.gCascadeMatrix.data[_18014 + 3].xyz;
                                            float _17878 = (_17864 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17879 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17881 = 1.0 - _17879;
                                            float _17884 = _18040.z;
                                            _20434 = vec4(_17879, _17879, _17881, _17881);
                                            _20435 = float(_17725);
                                            _20436 = _17884;
                                            _19557 = _18040.xy;
                                            _19558 = DeferredShadows_1.gCascadeParams.z * _17840;
                                            _19559 = _17839;
                                            _19560 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17884 >= 1.0)
                                            {
                                                _17840 = 1.0;
                                            }
                                            else
                                            {
                                                _17840 = -1.0;
                                            }
                                            _19561 = _17840;
                                            float _17902 = _18040.x;
                                            if (_17902 < _17878)
                                            {
                                                _17838 = true;
                                            }
                                            else
                                            {
                                                _17838 = _18040.y < _17878;
                                            }
                                            if (_17838)
                                            {
                                                _17838 = true;
                                            }
                                            else
                                            {
                                                _17838 = _17902 > (1.0 - _17878);
                                            }
                                            if (_17838)
                                            {
                                                _17838 = true;
                                            }
                                            else
                                            {
                                                _17838 = _18040.y > (1.0 - _17878);
                                            }
                                            _17726 = !(!_17838);
                                        }
                                        if (_17726)
                                        {
                                            break;
                                        }
                                        _20455 = _20434;
                                        _20456 = _20435;
                                        _20457 = _20436;
                                        _19584 = _19557;
                                        _19585 = _19558;
                                        _19586 = _19559;
                                        _19587 = _19560;
                                        _19588 = _19561;
                                        if (_17725 > 0)
                                        {
                                            _17727 = DeferredShadows_1.gCascadeSplit[_17725 - 1];
                                        }
                                        else
                                        {
                                            _17727 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17784 = (DeferredShadows_1.gCascadeSplit[_17725] - _17727) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17784 > 0.0)
                                        {
                                            _17727 = clamp((_17819 - (DeferredShadows_1.gCascadeSplit[_17725] - _17784)) / _17784, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17727 = 0.0;
                                        }
                                        _17529 = _17727;
                                        if (_17727 > 0.0)
                                        {
                                            if ((_17725 + 1) >= _17735)
                                            {
                                                _19588 = 1.0;
                                            }
                                            else
                                            {
                                                int _17801 = _17725 + 1;
                                                int _18050 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _18129 = true;
                                                    }
                                                    else
                                                    {
                                                        _18129 = DeferredShadows_1.gCascadeTexel[_17801] <= 0.0;
                                                    }
                                                    if (_18129)
                                                    {
                                                        _18128 = 1.0;
                                                        break;
                                                    }
                                                    _18128 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17801]);
                                                    break;
                                                } while(false);
                                                if (_18050 >= 3)
                                                {
                                                    _18041 = _18050 <= 5;
                                                }
                                                else
                                                {
                                                    _18041 = false;
                                                }
                                                if (_18041)
                                                {
                                                    _18042 = clamp(int(floor((((float(3 + (2 * (_18050 - 3))) * _18128) - 1.0) * 0.5) + 0.5)), 1, _18050 + (-2)) + 2;
                                                    _18043 = 1.0;
                                                }
                                                else
                                                {
                                                    _18042 = _18050;
                                                    _18043 = _18128;
                                                }
                                                do
                                                {
                                                    if (_18042 == 1)
                                                    {
                                                        _18173 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_18042 == 2)
                                                    {
                                                        _18174 = true;
                                                    }
                                                    else
                                                    {
                                                        _18174 = _18042 == 6;
                                                    }
                                                    if (_18174)
                                                    {
                                                        _18173 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_18042 >= 3)
                                                    {
                                                        _18174 = _18042 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _18174 = false;
                                                    }
                                                    if (_18174)
                                                    {
                                                        _18173 = float(_18042 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _18173 = 0.0;
                                                    break;
                                                } while(false);
                                                float _18066 = _18043;
                                                float _18067 = _18173 * _18066;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18203 = max(1.0, _18067);
                                                }
                                                else
                                                {
                                                    _18203 = 1.0;
                                                }
                                                vec3 _18075 = vView.xyz + (_5484 * ((SceneLights_1.gObjectLights.data[_17113].shadow.z * _18203) * DeferredShadows_1.gCascadeTexel[_17801]));
                                                int _18217 = _17801 * 4;
                                                vec3 _18243 = (((DeferredShadows_1.gCascadeMatrix.data[_18217].xyz * _18075.x) + (DeferredShadows_1.gCascadeMatrix.data[_18217 + 1].xyz * _18075.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18217 + 2].xyz * _18075.z)) + DeferredShadows_1.gCascadeMatrix.data[_18217 + 3].xyz;
                                                float _18081 = (_18067 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _18082 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _18084 = 1.0 - _18082;
                                                float _18087 = _18243.z;
                                                _20455 = vec4(_18082, _18082, _18084, _18084);
                                                _20456 = float(_17801);
                                                _20457 = _18087;
                                                _19584 = _18243.xy;
                                                _19585 = DeferredShadows_1.gCascadeParams.z * _18043;
                                                _19586 = _18042;
                                                _19587 = DeferredShadows_1.gCascadePcf.y;
                                                if (_18087 >= 1.0)
                                                {
                                                    _18043 = 1.0;
                                                }
                                                else
                                                {
                                                    _18043 = -1.0;
                                                }
                                                _19588 = _18043;
                                                float _18105 = _18243.x;
                                                if (_18105 < _18081)
                                                {
                                                    _18041 = true;
                                                }
                                                else
                                                {
                                                    _18041 = _18243.y < _18081;
                                                }
                                                if (_18041)
                                                {
                                                    _18041 = true;
                                                }
                                                else
                                                {
                                                    _18041 = _18105 > (1.0 - _18081);
                                                }
                                                if (_18041)
                                                {
                                                    _18041 = true;
                                                }
                                                else
                                                {
                                                    _18041 = _18243.y > (1.0 - _18081);
                                                }
                                                if (!(!_18041))
                                                {
                                                    _17529 = 0.0;
                                                }
                                            }
                                        }
                                        _17723 = true;
                                        _17724 = true;
                                        _17743_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17743_ladder_break)
                                    {
                                        break;
                                    }
                                    _17725++;
                                    continue;
                                }
                                if (_17723)
                                {
                                    break;
                                }
                                _17723 = true;
                                _17724 = false;
                                break;
                            } while(false);
                            if (!_17724)
                            {
                                _17526 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17539 < 0)
                            {
                                _17530 = true;
                            }
                            else
                            {
                                _17530 = _17539 >= 16;
                            }
                            if (_17530)
                            {
                                _17526 = 1.0;
                                break;
                            }
                            int _17558 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17558 == 1)
                                {
                                    _17681 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17558 == 2)
                                {
                                    _17682 = true;
                                }
                                else
                                {
                                    _17682 = _17558 == 6;
                                }
                                if (_17682)
                                {
                                    _17681 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17558 >= 3)
                                {
                                    _17682 = _17558 <= 5;
                                }
                                else
                                {
                                    _17682 = false;
                                }
                                if (_17682)
                                {
                                    _17681 = float(_17558 - 3) + 1.5;
                                    break;
                                }
                                _17681 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17711 = max(1.0, _17681);
                            }
                            else
                            {
                                _17711 = 1.0;
                            }
                            vec3 _17571 = vView.xyz + (_5484 * ((SceneLights_1.gObjectLights.data[_17113].shadow.z * _17711) * length(SceneLights_1.gObjectLights.data[_17113].position.xyz - vView.xyz)));
                            int _17572 = _17539 * 4;
                            vec4 _17594 = (((DeferredShadows_1.gShadowMatrix.data[_17572] * _17571.x) + (DeferredShadows_1.gShadowMatrix.data[_17572 + 1] * _17571.y)) + (DeferredShadows_1.gShadowMatrix.data[_17572 + 2] * _17571.z)) + DeferredShadows_1.gShadowMatrix.data[_17572 + 3];
                            float _17595 = _17594.w;
                            if (_17595 <= 0.0)
                            {
                                _17526 = 1.0;
                                break;
                            }
                            vec3 _17601 = _17594.xyz / vec3(_17595);
                            float _17606 = _17601.z;
                            if (_17606 >= 1.0)
                            {
                                _17530 = true;
                            }
                            else
                            {
                                _17530 = _17601.x < DeferredShadows_1.gShadowRect.data[_17539].x;
                            }
                            if (_17530)
                            {
                                _17530 = true;
                            }
                            else
                            {
                                _17530 = _17601.y < DeferredShadows_1.gShadowRect.data[_17539].y;
                            }
                            if (_17530)
                            {
                                _17530 = true;
                            }
                            else
                            {
                                _17530 = _17601.x > DeferredShadows_1.gShadowRect.data[_17539].z;
                            }
                            if (_17530)
                            {
                                _17530 = true;
                            }
                            else
                            {
                                _17530 = _17601.y > DeferredShadows_1.gShadowRect.data[_17539].w;
                            }
                            if (_17530)
                            {
                                _17526 = 1.0;
                                break;
                            }
                            float _17640 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17648 = vec4(DeferredShadows_1.gShadowRect.data[_17539].xy + vec2(_17640), DeferredShadows_1.gShadowRect.data[_17539].zw - vec2(_17640));
                            _20434 = _17648;
                            _20435 = -1.0;
                            _20436 = _17606;
                            vec2 _17651 = _17601.xy;
                            _19557 = _17651;
                            _19558 = DeferredShadows_1.gShadowParams.x;
                            _19559 = _17558;
                            _19560 = DeferredShadows_1.gShadowParams.z;
                            _19561 = -1.0;
                            _20455 = _17648;
                            _20456 = -1.0;
                            _20457 = _17606;
                            _19584 = _17651;
                            _19585 = DeferredShadows_1.gShadowParams.x;
                            _19586 = _17558;
                            _19587 = DeferredShadows_1.gShadowParams.z;
                            _19588 = -1.0;
                        }
                        do
                        {
                            if (_19561 >= 0.0)
                            {
                                _18245 = _19561;
                                break;
                            }
                            do
                            {
                                if (_19559 == 1)
                                {
                                    float _18272 = _19560 * _19558;
                                    float _18273 = _18272 * 0.5;
                                    float _18274 = _18272 * (-0.5);
                                    do
                                    {
                                        vec2 _18370 = clamp(_19557 + vec2(_18274), _20434.xy, _20434.zw);
                                        if (_20435 < 0.0)
                                        {
                                            _18363 = texture(tex8, vec3(_18370, _20436));
                                            break;
                                        }
                                        _18363 = texture(tex9, vec4(vec3(_18370, _20435), _20436));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18392 = clamp(_19557 + vec2(_18273, _18274), _20434.xy, _20434.zw);
                                        if (_20435 < 0.0)
                                        {
                                            _18385 = texture(tex8, vec3(_18392, _20436));
                                            break;
                                        }
                                        _18385 = texture(tex9, vec4(vec3(_18392, _20435), _20436));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18414 = clamp(_19557 + vec2(_18274, _18273), _20434.xy, _20434.zw);
                                        if (_20435 < 0.0)
                                        {
                                            _18407 = texture(tex8, vec3(_18414, _20436));
                                            break;
                                        }
                                        _18407 = texture(tex9, vec4(vec3(_18414, _20435), _20436));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18436 = clamp(_19557 + vec2(_18273), _20434.xy, _20434.zw);
                                        if (_20435 < 0.0)
                                        {
                                            _18429 = texture(tex8, vec3(_18436, _20436));
                                            break;
                                        }
                                        _18429 = texture(tex9, vec4(vec3(_18436, _20435), _20436));
                                        break;
                                    } while(false);
                                    _18262 = (((_18363 + _18385) + _18407) + _18429) * 0.25;
                                    break;
                                }
                                if (_19559 == 2)
                                {
                                    int _18264 = -1;
                                    float _18265 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18264 <= 1))
                                        {
                                            break;
                                        }
                                        int _18266 = -1;
                                        for (;;)
                                        {
                                            if (!(_18266 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18458 = clamp(_19557 + (vec2(float(_18266), float(_18264)) * (_19560 * _19558)), _20434.xy, _20434.zw);
                                                if (_20435 < 0.0)
                                                {
                                                    _18451 = texture(tex8, vec3(_18458, _20436));
                                                    break;
                                                }
                                                _18451 = texture(tex9, vec4(vec3(_18458, _20435), _20436));
                                                break;
                                            } while(false);
                                            _18266++;
                                            _18265 += _18451;
                                            continue;
                                        }
                                        _18264++;
                                        continue;
                                    }
                                    _18262 = _18265 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19559 >= 3)
                                {
                                    _18263 = _19559 <= 5;
                                }
                                else
                                {
                                    _18263 = false;
                                }
                                if (_18263)
                                {
                                    int _18345 = 3 + (2 * (_19559 - 3));
                                    vec2 _18484 = (_19557 / vec2(_19558)) + vec2(0.5);
                                    vec2 _18485 = floor(_18484);
                                    vec2 _18486 = _18484 - _18485;
                                    vec2 _18489 = (_18485 - vec2(0.5)) * _19558;
                                    float _18490 = _18486.x;
                                    if (_18345 == 3)
                                    {
                                        float _18605 = 2.0 * _18490;
                                        float _18606 = 3.0 - _18605;
                                        float _18607 = 1.0 + _18605;
                                        _18472 = vec4(_18606, _18607, 0.0, 0.0);
                                        _18473 = vec4(((2.0 - _18490) / _18606) - 1.0, (_18490 / _18607) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18345 == 5)
                                        {
                                            float _18590 = 3.0 * _18490;
                                            float _18591 = 4.0 - _18590;
                                            float _18592 = 1.0 + _18590;
                                            _18472 = vec4(_18591, 7.0, _18592, 0.0);
                                            _18473 = vec4(((3.0 - (2.0 * _18490)) / _18591) - 2.0, (3.0 + _18490) * 0.14285714924335479736328125, (_18490 / _18592) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18564 = 5.0 * _18490;
                                            float _18565 = _18564 - 6.0;
                                            float _18566 = 11.0 * _18490;
                                            float _18567 = _18566 - 28.0;
                                            float _18569 = (-17.0) - _18566;
                                            float _18571 = (-1.0) - _18564;
                                            _18472 = vec4(_18565, _18567, _18569, _18571);
                                            float _18573 = 4.0 * _18490;
                                            _18473 = vec4(((_18573 - 5.0) / _18565) - 3.0, ((_18573 - 16.0) / _18567) - 1.0, (((-5.0) - (7.0 * _18490)) / _18569) + 1.0, ((-_18490) / _18571) + 3.0);
                                        }
                                    }
                                    float _18492 = _18486.y;
                                    if (_18345 == 3)
                                    {
                                        float _18662 = 2.0 * _18492;
                                        float _18663 = 3.0 - _18662;
                                        float _18664 = 1.0 + _18662;
                                        _18474 = vec4(_18663, _18664, 0.0, 0.0);
                                        _18475 = vec4(((2.0 - _18492) / _18663) - 1.0, (_18492 / _18664) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18345 == 5)
                                        {
                                            float _18647 = 3.0 * _18492;
                                            float _18648 = 4.0 - _18647;
                                            float _18649 = 1.0 + _18647;
                                            _18474 = vec4(_18648, 7.0, _18649, 0.0);
                                            _18475 = vec4(((3.0 - (2.0 * _18492)) / _18648) - 2.0, (3.0 + _18492) * 0.14285714924335479736328125, (_18492 / _18649) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18621 = 5.0 * _18492;
                                            float _18622 = _18621 - 6.0;
                                            float _18623 = 11.0 * _18492;
                                            float _18624 = _18623 - 28.0;
                                            float _18626 = (-17.0) - _18623;
                                            float _18628 = (-1.0) - _18621;
                                            _18474 = vec4(_18622, _18624, _18626, _18628);
                                            float _18630 = 4.0 * _18492;
                                            _18475 = vec4(((_18630 - 5.0) / _18622) - 3.0, ((_18630 - 16.0) / _18624) - 1.0, (((-5.0) - (7.0 * _18492)) / _18626) + 1.0, ((-_18492) / _18628) + 3.0);
                                        }
                                    }
                                    int _18495 = (_18345 / 2) + 1;
                                    int _18476 = 0;
                                    float _18477 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18476 < 4))
                                        {
                                            break;
                                        }
                                        if (_18476 >= _18495)
                                        {
                                            break;
                                        }
                                        int _18478 = 0;
                                        for (;;)
                                        {
                                            if (!(_18478 < 4))
                                            {
                                                break;
                                            }
                                            if (_18478 >= _18495)
                                            {
                                                break;
                                            }
                                            int _18520 = _18478;
                                            do
                                            {
                                                vec2 _18681 = clamp(_18489 + (vec2(_18473[_18520], _18475[_18476]) * _19558), _20434.xy, _20434.zw);
                                                if (_20435 < 0.0)
                                                {
                                                    _18674 = texture(tex8, vec3(_18681, _20436));
                                                    break;
                                                }
                                                _18674 = texture(tex9, vec4(vec3(_18681, _20435), _20436));
                                                break;
                                            } while(false);
                                            _18478++;
                                            _18477 += ((_18472[_18520] * _18474[_18476]) * _18674);
                                            continue;
                                        }
                                        _18476++;
                                        continue;
                                    }
                                    _18262 = _18477 / (dot(_18472, vec4(1.0)) * dot(_18474, vec4(1.0)));
                                    break;
                                }
                                if (_19559 == 6)
                                {
                                    int _18355 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18356 = _19560 * _19558;
                                    float _18700 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18695 = 0;
                                    float _18696 = 0.0;
                                    float _18701 = float(_18355);
                                    for (;;)
                                    {
                                        if (!(_18695 < 32))
                                        {
                                            break;
                                        }
                                        if (_18695 >= _18355)
                                        {
                                            break;
                                        }
                                        float _18722 = (float(_18695) * 2.3999631404876708984375) + _18700;
                                        do
                                        {
                                            vec2 _18755 = clamp(_19557 + (vec2(cos(_18722), sin(_18722)) * (sqrt((float(_18695) + 0.5) / _18701) * _18356)), _20434.xy, _20434.zw);
                                            if (_20435 < 0.0)
                                            {
                                                _18748 = texture(tex8, vec3(_18755, _20436));
                                                break;
                                            }
                                            _18748 = texture(tex9, vec4(vec3(_18755, _20435), _20436));
                                            break;
                                        } while(false);
                                        _18695++;
                                        _18696 += _18748;
                                        continue;
                                    }
                                    _18262 = _18696 / _18701;
                                    break;
                                }
                                do
                                {
                                    vec2 _18777 = clamp(_19557, _20434.xy, _20434.zw);
                                    if (_20435 < 0.0)
                                    {
                                        _18770 = texture(tex8, vec3(_18777, _20436));
                                        break;
                                    }
                                    _18770 = texture(tex9, vec4(vec3(_18777, _20435), _20436));
                                    break;
                                } while(false);
                                _18262 = _18770;
                                break;
                            } while(false);
                            _18245 = _18262;
                            break;
                        } while(false);
                        if (_17529 > 0.0)
                        {
                            do
                            {
                                if (_19588 >= 0.0)
                                {
                                    _18792 = _19588;
                                    break;
                                }
                                do
                                {
                                    if (_19586 == 1)
                                    {
                                        float _18819 = _19587 * _19585;
                                        float _18820 = _18819 * 0.5;
                                        float _18821 = _18819 * (-0.5);
                                        do
                                        {
                                            vec2 _18917 = clamp(_19584 + vec2(_18821), _20455.xy, _20455.zw);
                                            if (_20456 < 0.0)
                                            {
                                                _18910 = texture(tex8, vec3(_18917, _20457));
                                                break;
                                            }
                                            _18910 = texture(tex9, vec4(vec3(_18917, _20456), _20457));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18939 = clamp(_19584 + vec2(_18820, _18821), _20455.xy, _20455.zw);
                                            if (_20456 < 0.0)
                                            {
                                                _18932 = texture(tex8, vec3(_18939, _20457));
                                                break;
                                            }
                                            _18932 = texture(tex9, vec4(vec3(_18939, _20456), _20457));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18961 = clamp(_19584 + vec2(_18821, _18820), _20455.xy, _20455.zw);
                                            if (_20456 < 0.0)
                                            {
                                                _18954 = texture(tex8, vec3(_18961, _20457));
                                                break;
                                            }
                                            _18954 = texture(tex9, vec4(vec3(_18961, _20456), _20457));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18983 = clamp(_19584 + vec2(_18820), _20455.xy, _20455.zw);
                                            if (_20456 < 0.0)
                                            {
                                                _18976 = texture(tex8, vec3(_18983, _20457));
                                                break;
                                            }
                                            _18976 = texture(tex9, vec4(vec3(_18983, _20456), _20457));
                                            break;
                                        } while(false);
                                        _18809 = (((_18910 + _18932) + _18954) + _18976) * 0.25;
                                        break;
                                    }
                                    if (_19586 == 2)
                                    {
                                        int _18811 = -1;
                                        float _18812 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18811 <= 1))
                                            {
                                                break;
                                            }
                                            int _18813 = -1;
                                            for (;;)
                                            {
                                                if (!(_18813 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _19005 = clamp(_19584 + (vec2(float(_18813), float(_18811)) * (_19587 * _19585)), _20455.xy, _20455.zw);
                                                    if (_20456 < 0.0)
                                                    {
                                                        _18998 = texture(tex8, vec3(_19005, _20457));
                                                        break;
                                                    }
                                                    _18998 = texture(tex9, vec4(vec3(_19005, _20456), _20457));
                                                    break;
                                                } while(false);
                                                _18813++;
                                                _18812 += _18998;
                                                continue;
                                            }
                                            _18811++;
                                            continue;
                                        }
                                        _18809 = _18812 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19586 >= 3)
                                    {
                                        _18810 = _19586 <= 5;
                                    }
                                    else
                                    {
                                        _18810 = false;
                                    }
                                    if (_18810)
                                    {
                                        int _18892 = 3 + (2 * (_19586 - 3));
                                        vec2 _19031 = (_19584 / vec2(_19585)) + vec2(0.5);
                                        vec2 _19032 = floor(_19031);
                                        vec2 _19033 = _19031 - _19032;
                                        vec2 _19036 = (_19032 - vec2(0.5)) * _19585;
                                        float _19037 = _19033.x;
                                        if (_18892 == 3)
                                        {
                                            float _19152 = 2.0 * _19037;
                                            float _19153 = 3.0 - _19152;
                                            float _19154 = 1.0 + _19152;
                                            _19019 = vec4(_19153, _19154, 0.0, 0.0);
                                            _19020 = vec4(((2.0 - _19037) / _19153) - 1.0, (_19037 / _19154) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18892 == 5)
                                            {
                                                float _19137 = 3.0 * _19037;
                                                float _19138 = 4.0 - _19137;
                                                float _19139 = 1.0 + _19137;
                                                _19019 = vec4(_19138, 7.0, _19139, 0.0);
                                                _19020 = vec4(((3.0 - (2.0 * _19037)) / _19138) - 2.0, (3.0 + _19037) * 0.14285714924335479736328125, (_19037 / _19139) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19111 = 5.0 * _19037;
                                                float _19112 = _19111 - 6.0;
                                                float _19113 = 11.0 * _19037;
                                                float _19114 = _19113 - 28.0;
                                                float _19116 = (-17.0) - _19113;
                                                float _19118 = (-1.0) - _19111;
                                                _19019 = vec4(_19112, _19114, _19116, _19118);
                                                float _19120 = 4.0 * _19037;
                                                _19020 = vec4(((_19120 - 5.0) / _19112) - 3.0, ((_19120 - 16.0) / _19114) - 1.0, (((-5.0) - (7.0 * _19037)) / _19116) + 1.0, ((-_19037) / _19118) + 3.0);
                                            }
                                        }
                                        float _19039 = _19033.y;
                                        if (_18892 == 3)
                                        {
                                            float _19209 = 2.0 * _19039;
                                            float _19210 = 3.0 - _19209;
                                            float _19211 = 1.0 + _19209;
                                            _19021 = vec4(_19210, _19211, 0.0, 0.0);
                                            _19022 = vec4(((2.0 - _19039) / _19210) - 1.0, (_19039 / _19211) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18892 == 5)
                                            {
                                                float _19194 = 3.0 * _19039;
                                                float _19195 = 4.0 - _19194;
                                                float _19196 = 1.0 + _19194;
                                                _19021 = vec4(_19195, 7.0, _19196, 0.0);
                                                _19022 = vec4(((3.0 - (2.0 * _19039)) / _19195) - 2.0, (3.0 + _19039) * 0.14285714924335479736328125, (_19039 / _19196) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19168 = 5.0 * _19039;
                                                float _19169 = _19168 - 6.0;
                                                float _19170 = 11.0 * _19039;
                                                float _19171 = _19170 - 28.0;
                                                float _19173 = (-17.0) - _19170;
                                                float _19175 = (-1.0) - _19168;
                                                _19021 = vec4(_19169, _19171, _19173, _19175);
                                                float _19177 = 4.0 * _19039;
                                                _19022 = vec4(((_19177 - 5.0) / _19169) - 3.0, ((_19177 - 16.0) / _19171) - 1.0, (((-5.0) - (7.0 * _19039)) / _19173) + 1.0, ((-_19039) / _19175) + 3.0);
                                            }
                                        }
                                        int _19042 = (_18892 / 2) + 1;
                                        int _19023 = 0;
                                        float _19024 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_19023 < 4))
                                            {
                                                break;
                                            }
                                            if (_19023 >= _19042)
                                            {
                                                break;
                                            }
                                            int _19025 = 0;
                                            for (;;)
                                            {
                                                if (!(_19025 < 4))
                                                {
                                                    break;
                                                }
                                                if (_19025 >= _19042)
                                                {
                                                    break;
                                                }
                                                int _19067 = _19025;
                                                do
                                                {
                                                    vec2 _19228 = clamp(_19036 + (vec2(_19020[_19067], _19022[_19023]) * _19585), _20455.xy, _20455.zw);
                                                    if (_20456 < 0.0)
                                                    {
                                                        _19221 = texture(tex8, vec3(_19228, _20457));
                                                        break;
                                                    }
                                                    _19221 = texture(tex9, vec4(vec3(_19228, _20456), _20457));
                                                    break;
                                                } while(false);
                                                _19025++;
                                                _19024 += ((_19019[_19067] * _19021[_19023]) * _19221);
                                                continue;
                                            }
                                            _19023++;
                                            continue;
                                        }
                                        _18809 = _19024 / (dot(_19019, vec4(1.0)) * dot(_19021, vec4(1.0)));
                                        break;
                                    }
                                    if (_19586 == 6)
                                    {
                                        int _18902 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18903 = _19587 * _19585;
                                        float _19247 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19242 = 0;
                                        float _19243 = 0.0;
                                        float _19248 = float(_18902);
                                        for (;;)
                                        {
                                            if (!(_19242 < 32))
                                            {
                                                break;
                                            }
                                            if (_19242 >= _18902)
                                            {
                                                break;
                                            }
                                            float _19269 = (float(_19242) * 2.3999631404876708984375) + _19247;
                                            do
                                            {
                                                vec2 _19302 = clamp(_19584 + (vec2(cos(_19269), sin(_19269)) * (sqrt((float(_19242) + 0.5) / _19248) * _18903)), _20455.xy, _20455.zw);
                                                if (_20456 < 0.0)
                                                {
                                                    _19295 = texture(tex8, vec3(_19302, _20457));
                                                    break;
                                                }
                                                _19295 = texture(tex9, vec4(vec3(_19302, _20456), _20457));
                                                break;
                                            } while(false);
                                            _19242++;
                                            _19243 += _19295;
                                            continue;
                                        }
                                        _18809 = _19243 / _19248;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19324 = clamp(_19584, _20455.xy, _20455.zw);
                                        if (_20456 < 0.0)
                                        {
                                            _19317 = texture(tex8, vec3(_19324, _20457));
                                            break;
                                        }
                                        _19317 = texture(tex9, vec4(vec3(_19324, _20456), _20457));
                                        break;
                                    } while(false);
                                    _18809 = _19317;
                                    break;
                                } while(false);
                                _18792 = _18809;
                                break;
                            } while(false);
                            _17531 = mix(_18245, _18792, _17529);
                        }
                        else
                        {
                            _17531 = _18245;
                        }
                        _17526 = mix(1.0, _17531, SceneLights_1.gObjectLights.data[_17113].shadow.y);
                        break;
                    } while(false);
                    _17114 = _17526;
                }
                else
                {
                    _17114 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_17113].shadow.x + 0.5) - 1) == 16)
                {
                    _17112 = _17114;
                }
                do
                {
                    int _19346 = int(SceneLights_1.gObjectLights.data[_17113].color.w);
                    if (_19346 == 3)
                    {
                        _19341 = -SceneLights_1.gObjectLights.data[_17113].direction.xyz;
                        _19339 = 0.0;
                        _19340 = 1.0;
                    }
                    else
                    {
                        vec3 _19351 = SceneLights_1.gObjectLights.data[_17113].position.xyz - vView.xyz;
                        float _19353 = max(length(_19351), 9.9999999747524270787835121154785e-07);
                        if (_19353 >= SceneLights_1.gObjectLights.data[_17113].position.w)
                        {
                            break;
                        }
                        vec3 _19359 = _19351 / vec3(_19353);
                        float _19360 = _19353 / SceneLights_1.gObjectLights.data[_17113].position.w;
                        float _19365 = clamp(1.0 - (((_19360 * _19360) * _19360) * _19360), 0.0, 1.0);
                        float _19377 = (_19365 * _19365) / max((SceneLights_1.gObjectLights.data[_17113].attenuation.x + (SceneLights_1.gObjectLights.data[_17113].attenuation.y * _19353)) + ((SceneLights_1.gObjectLights.data[_17113].attenuation.z * _19353) * _19353), 9.9999999747524270787835121154785e-07);
                        if (_19346 == 2)
                        {
                            float _19419 = dot(-_19359, SceneLights_1.gObjectLights.data[_17113].direction.xyz);
                            if (_19419 <= SceneLights_1.gObjectLights.data[_17113].spot.y)
                            {
                                break;
                            }
                            if (_19419 < SceneLights_1.gObjectLights.data[_17113].spot.x)
                            {
                                _19340 = _19377 * pow(max((_19419 - SceneLights_1.gObjectLights.data[_17113].spot.y) / max(SceneLights_1.gObjectLights.data[_17113].spot.x - SceneLights_1.gObjectLights.data[_17113].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_17113].direction.w);
                            }
                            else
                            {
                                _19340 = _19377;
                            }
                            _19339 = 0.0;
                        }
                        else
                        {
                            if (_19346 == 4)
                            {
                                vec3 _19384 = -_19351;
                                float _19387 = dot(_19384, SceneLights_1.gObjectLights.data[_17113].direction.xyz);
                                if (_19387 <= SceneLights_1.gObjectLights.data[_17113].attenuation.w)
                                {
                                    break;
                                }
                                float _19399 = sqrt(SceneLights_1.gObjectLights.data[_17113].attenuation.w * 0.5);
                                if (_19399 > 0.0)
                                {
                                    _19339 = smoothstep(SceneLights_1.gObjectLights.data[_17113].attenuation.w, SceneLights_1.gObjectLights.data[_17113].attenuation.w + _19399, _19387);
                                }
                                else
                                {
                                    _19339 = 1.0;
                                }
                                float _19407 = dot(_19384, cross(SceneLights_1.gObjectLights.data[_17113].direction.xyz, SceneLights_1.gObjectLights.data[_17113].up.xyz) * SceneLights_1.gObjectLights.data[_17113].up.w) / _19387;
                                float _19409 = dot(_19384, SceneLights_1.gObjectLights.data[_17113].up.xyz) / _19387;
                                float _19490 = SceneLights_1.gObjectLights.data[_17113].beam.y + (SceneLights_1.gObjectLights.data[_17113].beam.w * clamp(_19407 / SceneLights_1.gObjectLights.data[_17113].shape.z, 0.0, 1.0));
                                float _19507 = SceneLights_1.gObjectLights.data[_17113].spot.y / max(abs(_19409 - SceneLights_1.gObjectLights.data[_17113].spot.x), SceneLights_1.gObjectLights.data[_17113].spot.y);
                                float _19411 = _19339;
                                _19339 = max(0.0, SceneLights_1.gObjectLights.data[_17113].direction.w);
                                _19340 = _19377 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17113].shape.x, SceneLights_1.gObjectLights.data[_17113].beam.x, abs(_19407))) * (1.0 - smoothstep(_19490 - SceneLights_1.gObjectLights.data[_17113].spot.w, _19490 + SceneLights_1.gObjectLights.data[_17113].spot.w, _19409))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_17113].shape.y, SceneLights_1.gObjectLights.data[_17113].beam.z, -_19409))) * mix(SceneLights_1.gObjectLights.data[_17113].shape.w, 1.0, _19507 * _19507)) * _19411);
                            }
                            else
                            {
                                _19339 = 0.0;
                                _19340 = _19377;
                            }
                        }
                        _19341 = _19359;
                    }
                    float _19445 = _19340 * _17114;
                    float _19447 = dot(_5484, _19341);
                    float _19452 = (_19447 + _19339) / (1.0 + _19339);
                    if (_19452 <= 0.0)
                    {
                        break;
                    }
                    _17110 += ((SceneLights_1.gObjectLights.data[_17113].color.xyz * _19452) * _19445);
                    if (_19447 <= 0.0)
                    {
                        break;
                    }
                    _17111 += ((SceneLights_1.gObjectLights.data[_17113].color.xyz * pow(max(dot(_5484, normalize(_19341 + _17159)), 0.0), _17163)) * _19445);
                    break;
                } while(false);
                _17113++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _17114 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _17114 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _17108 = max(_17511 - (_17466 * ((1.0 - _17112) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _17109 = _20424 * (1.0 - ((1.0 - _17112) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _17108 = _17511;
                _17109 = _20424;
            }
            _17108 = (_17108 + (max(_17421 - _17466, vec3(0.0)) * min(_17110, vec3(1.0)))) + min(_17111 * _17114, vec3(1.0));
        }
        else
        {
            _17109 = _20424;
            _17108 = _17421;
        }
        vec3 _19519 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19521 = _19519 * vec3(0.077399380505084991455078125);
        vec3 _19526 = pow((_19519 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19514;
        if (_19519.x <= 0.040449999272823333740234375)
        {
            _19514 = _19521.x;
        }
        else
        {
            _19514 = _19526.x;
        }
        float _19515;
        if (_19519.y <= 0.040449999272823333740234375)
        {
            _19515 = _19521.y;
        }
        else
        {
            _19515 = _19526.y;
        }
        float _19516;
        if (_19519.z <= 0.040449999272823333740234375)
        {
            _19516 = _19521.z;
        }
        else
        {
            _19516 = _19526.z;
        }
        _17107 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19514, _19515, _19516), _17108 + _17109, vec3(_17267)), _20421.w);
        break;
    } while(false);
    rhi_FragColor = _17107;
}

