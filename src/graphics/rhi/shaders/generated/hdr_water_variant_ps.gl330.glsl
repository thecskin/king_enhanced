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
    bool _17503 = false;
    bool _14355 = false;
    bool _14148 = false;
    bool _13443 = false;
    bool _11626 = false;
    bool _11419 = false;
    bool _10714 = false;
    bool _8897 = false;
    bool _8690 = false;
    bool _7985 = false;
    vec3 _5392 = dFdx(vView.xyz);
    vec3 _5395 = dFdy(vView.xyz);
    vec3 _5367 = normalize(cross(_5392, _5395));
    vec3 _5361;
    if (dot(_5367, vView.xyz) > 0.0)
    {
        _5361 = -_5367;
    }
    else
    {
        _5361 = _5367;
    }
    float _5374 = length(vNormal.xyz);
    if (_5374 > 9.9999999747524270787835121154785e-07)
    {
        _5361 = vNormal.xyz / vec3(_5374);
    }
    else
    {
        _5361 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5361, _5361) < (-0.89999997615814208984375))
    {
        _5361 = -_5361;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5397;
    do
    {
        int _5398;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5398 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5398 = -1;
        }
        bool _5399;
        if (_5398 >= 0)
        {
            _5399 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5399 = false;
        }
        if (_5399)
        {
            float _5433 = (SceneMaterial_1.gMatParams.z * float(_5398)) * 0.0039215688593685626983642578125;
            float _5400;
            if (_5433 > 0.9900000095367431640625)
            {
                _5400 = 1.0;
            }
            else
            {
                _5400 = _5433;
            }
            _5397 = _5400;
            break;
        }
        _5397 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5397);
    bool _5462 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5669 = dFdx(vView.xyz);
    vec3 _5672 = dFdy(vView.xyz);
    vec3 _5467 = cross(_5669, _5672);
    bool _5468 = STAGES > 0;
    vec4 _5445;
    if (_5468)
    {
        if (S0_TEX != 0)
        {
            vec2 _5673;
            if (S0_UV == 1)
            {
                _5673 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5673 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5673 = vUv3;
                    }
                    else
                    {
                        _5673 = vUv0;
                    }
                }
            }
            _5445 = texture(tex0, _5673);
        }
        else
        {
            _5445 = vec4(1.0);
        }
    }
    else
    {
        _5445 = vec4(1.0);
    }
    bool _5480 = STAGES > 1;
    vec4 _5446;
    vec2 _5447;
    if (_5480)
    {
        if (S1_TEX != 0)
        {
            vec2 _5693;
            if (S1_UV == 1)
            {
                _5693 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5693 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5693 = vUv3;
                    }
                    else
                    {
                        _5693 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5713;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5732 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5735 = cos(_5732) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5737 = sin(_5732) * SceneMaterial_1.gStageBump.data[0].x;
                        _5713 = vec4(_5735, _5737, -_5737, _5735);
                    }
                    else
                    {
                        _5713 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5749 = ((_5445.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5751 = _5749.x;
                    float _5754 = _5749.y;
                    _5447 = _5693 + vec2((_5713.x * _5751) + (_5713.z * _5754), (_5713.y * _5751) + (_5713.w * _5754));
                }
                else
                {
                    _5447 = _5693;
                }
            }
            else
            {
                _5447 = _5693;
            }
            _5446 = texture(tex1, _5447);
        }
        else
        {
            _5446 = vec4(1.0);
        }
    }
    else
    {
        _5446 = vec4(1.0);
    }
    bool _5505 = STAGES > 2;
    vec4 _5448;
    if (_5505)
    {
        if (S2_TEX != 0)
        {
            vec2 _5763;
            if (S2_UV == 1)
            {
                _5763 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5763 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5763 = vUv3;
                    }
                    else
                    {
                        _5763 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5783;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5802 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5805 = cos(_5802) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5807 = sin(_5802) * SceneMaterial_1.gStageBump.data[1].x;
                        _5783 = vec4(_5805, _5807, -_5807, _5805);
                    }
                    else
                    {
                        _5783 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5819 = ((_5446.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5821 = _5819.x;
                    float _5824 = _5819.y;
                    _5447 = _5763 + vec2((_5783.x * _5821) + (_5783.z * _5824), (_5783.y * _5821) + (_5783.w * _5824));
                }
                else
                {
                    _5447 = _5763;
                }
            }
            else
            {
                _5447 = _5763;
            }
            _5448 = texture(tex2, _5447);
        }
        else
        {
            _5448 = vec4(1.0);
        }
    }
    else
    {
        _5448 = vec4(1.0);
    }
    bool _5530 = STAGES > 3;
    vec4 _5449;
    if (_5530)
    {
        if (S3_TEX != 0)
        {
            vec2 _5833;
            if (S3_UV == 1)
            {
                _5833 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5833 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5833 = vUv3;
                    }
                    else
                    {
                        _5833 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5853;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5872 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5875 = cos(_5872) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5877 = sin(_5872) * SceneMaterial_1.gStageBump.data[2].x;
                        _5853 = vec4(_5875, _5877, -_5877, _5875);
                    }
                    else
                    {
                        _5853 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5889 = ((_5448.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5891 = _5889.x;
                    float _5894 = _5889.y;
                    _5447 = _5833 + vec2((_5853.x * _5891) + (_5853.z * _5894), (_5853.y * _5891) + (_5853.w * _5894));
                }
                else
                {
                    _5447 = _5833;
                }
            }
            else
            {
                _5447 = _5833;
            }
            _5449 = texture(tex3, _5447);
        }
        else
        {
            _5449 = vec4(1.0);
        }
    }
    else
    {
        _5449 = vec4(1.0);
    }
    if (_5468)
    {
        if (S0_TEX == 2)
        {
            if (_5445.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5480)
    {
        if (S1_TEX == 2)
        {
            if (_5446.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5505)
    {
        if (S2_TEX == 2)
        {
            if (_5448.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5530)
    {
        if (S3_TEX == 2)
        {
            if (_5449.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5450;
    if (_5462)
    {
        _5450 = S0_COLOR_OP != 22;
    }
    else
    {
        _5450 = false;
    }
    vec4 _5903;
    if (_5450)
    {
        vec3 _5952 = clamp(_5445.xyz, vec3(0.0), vec3(1.0));
        vec3 _5920 = _5952 * 12.9200000762939453125;
        vec3 _5924 = (pow(_5952, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5914;
        if (_5952.x <= 0.003130800090730190277099609375)
        {
            _5914 = _5920.x;
        }
        else
        {
            _5914 = _5924.x;
        }
        float _5915;
        if (_5952.y <= 0.003130800090730190277099609375)
        {
            _5915 = _5920.y;
        }
        else
        {
            _5915 = _5924.y;
        }
        float _5916;
        if (_5952.z <= 0.003130800090730190277099609375)
        {
            _5916 = _5920.z;
        }
        else
        {
            _5916 = _5924.z;
        }
        _5903 = vec4(vec3(_5914, _5915, _5916), _5445.w);
    }
    else
    {
        _5903 = _5445;
    }
    bool _5953;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5953 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5953 = false;
    }
    vec4 _5954;
    if (_5953)
    {
        _5954 = vec4(0.0, 0.0, 0.0, _5903.w);
    }
    else
    {
        _5954 = _5903;
    }
    if (_5462)
    {
        _5450 = S1_COLOR_OP != 22;
    }
    else
    {
        _5450 = false;
    }
    vec4 _5981;
    if (_5450)
    {
        vec3 _6030 = clamp(_5446.xyz, vec3(0.0), vec3(1.0));
        vec3 _5998 = _6030 * 12.9200000762939453125;
        vec3 _6002 = (pow(_6030, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5992;
        if (_6030.x <= 0.003130800090730190277099609375)
        {
            _5992 = _5998.x;
        }
        else
        {
            _5992 = _6002.x;
        }
        float _5993;
        if (_6030.y <= 0.003130800090730190277099609375)
        {
            _5993 = _5998.y;
        }
        else
        {
            _5993 = _6002.y;
        }
        float _5994;
        if (_6030.z <= 0.003130800090730190277099609375)
        {
            _5994 = _5998.z;
        }
        else
        {
            _5994 = _6002.z;
        }
        _5981 = vec4(vec3(_5992, _5993, _5994), _5446.w);
    }
    else
    {
        _5981 = _5446;
    }
    bool _6031;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6031 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6031 = false;
    }
    vec4 _6032;
    if (_6031)
    {
        _6032 = vec4(0.0, 0.0, 0.0, _5981.w);
    }
    else
    {
        _6032 = _5981;
    }
    vec4 _5451 = _6032;
    if (_5462)
    {
        _5450 = S2_COLOR_OP != 22;
    }
    else
    {
        _5450 = false;
    }
    vec4 _6059;
    if (_5450)
    {
        vec3 _6108 = clamp(_5448.xyz, vec3(0.0), vec3(1.0));
        vec3 _6076 = _6108 * 12.9200000762939453125;
        vec3 _6080 = (pow(_6108, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6070;
        if (_6108.x <= 0.003130800090730190277099609375)
        {
            _6070 = _6076.x;
        }
        else
        {
            _6070 = _6080.x;
        }
        float _6071;
        if (_6108.y <= 0.003130800090730190277099609375)
        {
            _6071 = _6076.y;
        }
        else
        {
            _6071 = _6080.y;
        }
        float _6072;
        if (_6108.z <= 0.003130800090730190277099609375)
        {
            _6072 = _6076.z;
        }
        else
        {
            _6072 = _6080.z;
        }
        _6059 = vec4(vec3(_6070, _6071, _6072), _5448.w);
    }
    else
    {
        _6059 = _5448;
    }
    bool _6109;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6109 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6109 = false;
    }
    vec4 _6110;
    if (_6109)
    {
        _6110 = vec4(0.0, 0.0, 0.0, _6059.w);
    }
    else
    {
        _6110 = _6059;
    }
    vec4 _5452 = _6110;
    vec4 _6137;
    if (_5462)
    {
        vec3 _6186 = clamp(_5449.xyz, vec3(0.0), vec3(1.0));
        vec3 _6154 = _6186 * 12.9200000762939453125;
        vec3 _6158 = (pow(_6186, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6148;
        if (_6186.x <= 0.003130800090730190277099609375)
        {
            _6148 = _6154.x;
        }
        else
        {
            _6148 = _6158.x;
        }
        float _6149;
        if (_6186.y <= 0.003130800090730190277099609375)
        {
            _6149 = _6154.y;
        }
        else
        {
            _6149 = _6158.y;
        }
        float _6150;
        if (_6186.z <= 0.003130800090730190277099609375)
        {
            _6150 = _6154.z;
        }
        else
        {
            _6150 = _6158.z;
        }
        _6137 = vec4(vec3(_6148, _6149, _6150), _5449.w);
    }
    else
    {
        _6137 = _5449;
    }
    bool _6187;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6187 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6187 = false;
    }
    vec4 _6188;
    if (_6187)
    {
        _6188 = vec4(0.0, 0.0, 0.0, _6137.w);
    }
    else
    {
        _6188 = _6137;
    }
    vec4 _5453 = _6188;
    vec3 _5454 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6231 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6216;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6299;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6318 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6321 = cos(_6318) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6323 = sin(_6318) * SceneMaterial_1.gStageBump.data[0].x;
                    _6299 = vec4(_6321, _6323, -_6323, _6321);
                }
                else
                {
                    _6299 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6335 = ((_5445.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6337 = _6335.x;
                float _6340 = _6335.y;
                _6216 = vec2((_6299.x * _6337) + (_6299.z * _6340), (_6299.y * _6337) + (_6299.w * _6340));
            }
            else
            {
                _6216 = vec2(0.0);
            }
        }
        else
        {
            _6216 = vec2(0.0);
        }
        vec2 _6217;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6349;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6368 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6371 = cos(_6368) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6373 = sin(_6368) * SceneMaterial_1.gStageBump.data[1].x;
                    _6349 = vec4(_6371, _6373, -_6373, _6371);
                }
                else
                {
                    _6349 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6385 = ((_5446.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6387 = _6385.x;
                float _6390 = _6385.y;
                _6217 = vec2((_6349.x * _6387) + (_6349.z * _6390), (_6349.y * _6387) + (_6349.w * _6390));
            }
            else
            {
                _6217 = vec2(0.0);
            }
        }
        else
        {
            _6217 = vec2(0.0);
        }
        vec2 _6218;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6399;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6418 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6421 = cos(_6418) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6423 = sin(_6418) * SceneMaterial_1.gStageBump.data[2].x;
                    _6399 = vec4(_6421, _6423, -_6423, _6421);
                }
                else
                {
                    _6399 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6435 = ((_5448.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6437 = _6435.x;
                float _6440 = _6435.y;
                _6218 = vec2((_6399.x * _6437) + (_6399.z * _6440), (_6399.y * _6437) + (_6399.w * _6440));
            }
            else
            {
                _6218 = vec2(0.0);
            }
        }
        else
        {
            _6218 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6231 == 1)
                {
                    vec3 _6449;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6449 = vNormal.xyz;
                    }
                    else
                    {
                        _6449 = _5467;
                    }
                    if (dot(_6449, vView.xyz) > 0.0)
                    {
                        _6449 = -_6449;
                    }
                    vec3 _6653 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6690 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6694 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6698 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6699 = cross(_6694, _6698);
                    vec3 _6708 = vec3(dot(_6653, _6699), dot(_6653, cross(_6698, _6690)), dot(_6653, cross(_6690, _6694))) / vec3(dot(_6690, _6699));
                    vec3 _6474 = -vView.xyz;
                    vec3 _6799 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6803 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6807 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6808 = cross(_6803, _6807);
                    vec3 _6476 = normalize(vec3(dot(_6474, _6808), dot(_6474, cross(_6807, _6799)), dot(_6474, cross(_6799, _6803))) / vec3(dot(_6799, _6808)));
                    vec3 _6908 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6912 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6916 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6917 = cross(_6912, _6916);
                    vec3 _6479 = normalize(vec3(dot(_6449, _6917), dot(_6449, cross(_6916, _6908)), dot(_6449, cross(_6908, _6912))) / vec3(dot(_6908, _6917)));
                    vec3 _6484 = normalize(vec3(_6479.xy * 0.00999999977648258209228515625, _6479.z));
                    vec3 _6450;
                    if (abs(_6484.z) < 0.89999997615814208984375)
                    {
                        _6450 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6450 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6493 = normalize(cross(_6450, _6484));
                    vec2 _6497 = _6216 * SceneWater_1.gWaterParams.x;
                    vec3 _6505 = normalize((_6484 + (_6493 * _6497.x)) + (cross(_6484, _6493) * _6497.y));
                    vec3 _6507 = reflect(-_6476, _6505);
                    float _6508 = dot(_6507, _6484);
                    vec3 _6451;
                    if (_6508 < 0.0)
                    {
                        _6451 = normalize(_6507 - (_6484 * (2.0 * _6508)));
                    }
                    else
                    {
                        _6451 = _6507;
                    }
                    float _7016 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7038 = vec4(_6708, 1.0);
                    vec3 _7046 = vec3(dot(_7038, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7038, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7038, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7085 = _7046 + (vec3(dot(_6484, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6484, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6484, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7046.z))));
                    vec3 _6532 = normalize(vec3(dot(_6451, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6451, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6451, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7123 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20047;
                    float _20048;
                    float _20049;
                    float _20050;
                    float _20051;
                    do
                    {
                        vec2 _20083 = vec2(0.0);
                        float _20084 = 0.0;
                        float _20085 = 0.0;
                        float _20086 = 0.0;
                        float _20087 = 0.0;
                        bool _7145;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7145 = true;
                        }
                        else
                        {
                            _7145 = _7016 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7145)
                        {
                            _7145 = true;
                        }
                        else
                        {
                            _7145 = _7085.z <= 0.0500000007450580596923828125;
                        }
                        if (_7145)
                        {
                            _20047 = _20083;
                            _20048 = _20084;
                            _20049 = _20085;
                            _20050 = _20086;
                            _20051 = _20087;
                            break;
                        }
                        float _7200 = _6532.z;
                        float _7146;
                        if (_7200 < 0.0)
                        {
                            _7146 = min(SceneWater_1.gWaterSsr.params.z, (_7085.z - 0.0500000007450580596923828125) / (-_7200));
                        }
                        else
                        {
                            _7146 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7146 <= 0.0)
                        {
                            _20047 = _20083;
                            _20048 = _20084;
                            _20049 = _20085;
                            _20050 = _20086;
                            _20051 = _20087;
                            break;
                        }
                        vec3 _7217 = _7085 + (_6532 * _7146);
                        float _7506 = _7085.z;
                        vec3 _7527 = vec3((((vec2(((_7085.x * SceneWater_1.gWaterSsr.projection.x) / _7506) + SceneWater_1.gWaterSsr.projection.z, -(((_7085.y * SceneWater_1.gWaterSsr.projection.y) / _7506) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7506);
                        float _7534 = _7217.z;
                        vec3 _7555 = vec3((((vec2(((_7217.x * SceneWater_1.gWaterSsr.projection.x) / _7534) + SceneWater_1.gWaterSsr.projection.z, -(((_7217.y * SceneWater_1.gWaterSsr.projection.y) / _7534) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7534);
                        vec2 _7227 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7229 = _7527.xy;
                        vec2 _7230 = _7555.xy - _7229;
                        float _7231 = length(_7230);
                        float _7559 = _7230.x;
                        float _7556;
                        if (_7559 > 0.0)
                        {
                            _7556 = min(1.0, (_7227.x - _7527.x) / _7559);
                        }
                        else
                        {
                            if (_7559 < 0.0)
                            {
                                _7556 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7527.x) / _7559);
                            }
                            else
                            {
                                _7556 = 1.0;
                            }
                        }
                        float _7578 = _7230.y;
                        if (_7578 > 0.0)
                        {
                            _7556 = min(_7556, (_7227.y - _7527.y) / _7578);
                        }
                        else
                        {
                            if (_7578 < 0.0)
                            {
                                _7556 = min(_7556, (SceneWater_1.gWaterSsr.viewport.y - _7527.y) / _7578);
                            }
                        }
                        float _7599 = max(_7556, 0.0);
                        if ((_7231 * _7599) < 1.5)
                        {
                            _20047 = _20083;
                            _20048 = _20084;
                            _20049 = _20085;
                            _20050 = _20086;
                            _20051 = _20087;
                            break;
                        }
                        int _7240 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7149 = -1.0;
                        _7145 = true;
                        bool _7147 = false;
                        float _7150 = _7085.z;
                        float _7151 = 0.0;
                        bool _7148 = true;
                        float _7152 = 0.0;
                        int _7153 = 0;
                        int _7154 = 0;
                        float _7242 = _7527.z;
                        float _7247 = float(_7240);
                        float _7251 = _7555.z - _7242;
                        float _7155;
                        float _7156;
                        bool _7157;
                        bool _7158;
                        bool _7159;
                        bool _7160;
                        bool _7161;
                        bool _7162;
                        bool _7163;
                        bool _7167;
                        float _7168;
                        float _7169;
                        for (;;)
                        {
                            if (!(_7153 < 128))
                            {
                                _7155 = -1.0;
                                break;
                            }
                            if (_7154 >= _7240)
                            {
                                _7155 = -1.0;
                                break;
                            }
                            float _7270 = (((float(_7154) + 1.0) - _7123) / _7247) * _7599;
                            float _7272 = 1.0 / mix(_7242, _7555.z, _7270);
                            float _7275 = (_7149 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7145)
                            {
                                _7157 = !_7147;
                            }
                            else
                            {
                                _7157 = false;
                            }
                            if (_7157)
                            {
                                _7158 = _7149 > 0.0;
                            }
                            else
                            {
                                _7158 = false;
                            }
                            if (_7158)
                            {
                                _7159 = _7150 < _7275;
                            }
                            else
                            {
                                _7159 = false;
                            }
                            if (_7159)
                            {
                                _7160 = _7275 < _7272;
                            }
                            else
                            {
                                _7160 = false;
                            }
                            if (_7160)
                            {
                                float _7305 = ((1.0 / _7275) - _7242) / _7251;
                                if (_7305 > _7151)
                                {
                                    _7161 = _7305 < _7270;
                                }
                                else
                                {
                                    _7161 = false;
                                }
                                if (_7161)
                                {
                                    _7155 = _7305;
                                    _7156 = _7275;
                                }
                                else
                                {
                                    _7155 = _7270;
                                    _7156 = _7272;
                                }
                            }
                            else
                            {
                                _7161 = _7160;
                                _7155 = _7270;
                                _7156 = _7272;
                            }
                            if (!_7161)
                            {
                                _7154++;
                            }
                            if ((_7155 * _7231) >= 1.5)
                            {
                                float _7327 = _7155;
                                vec2 _7329 = mix(_7229, _7555.xy, vec2(_7327));
                                vec4 _7609 = texelFetch(tex11, ivec2(int(_7329.x), int(_7329.y)), 0);
                                float _7611 = _7609.w;
                                float _7332 = _7156 - _7611;
                                if (_7332 > 0.0)
                                {
                                    _7162 = _7145;
                                }
                                else
                                {
                                    _7162 = false;
                                }
                                if (_7162)
                                {
                                    _7163 = _7332 < (SceneWater_1.gWaterSsr.params.y + abs(_7156 - _7150));
                                }
                                else
                                {
                                    _7163 = false;
                                }
                                if (_7163)
                                {
                                    float _7164 = _7151;
                                    float _7165 = _7155;
                                    int _7166 = 0;
                                    for (;;)
                                    {
                                        if (!(_7166 < 5))
                                        {
                                            break;
                                        }
                                        float _7363 = (_7164 + _7165) * 0.5;
                                        vec2 _7367 = mix(_7229, _7555.xy, vec2(_7363));
                                        if ((1.0 / mix(_7242, _7555.z, _7363)) > texelFetch(tex11, ivec2(int(_7367.x), int(_7367.y)), 0).w)
                                        {
                                            _7168 = _7164;
                                            _7169 = _7363;
                                        }
                                        else
                                        {
                                            _7168 = _7363;
                                            _7169 = _7165;
                                        }
                                        _7164 = _7168;
                                        _7165 = _7169;
                                        _7166++;
                                        continue;
                                    }
                                    float _7385 = 1.0 / mix(_7242, _7555.z, _7164);
                                    float _7388 = 1.0 / mix(_7242, _7555.z, _7165);
                                    vec2 _7393 = mix(_7229, _7555.xy, vec2(_7165));
                                    if ((_7388 - texelFetch(tex11, ivec2(int(_7393.x), int(_7393.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7388 - _7385)))
                                    {
                                        vec2 _7639 = mix(_7229, _7555.xy, vec2(_7164)) - vec2(0.5);
                                        vec2 _7640 = floor(_7639);
                                        vec2 _7641 = _7639 - _7640;
                                        vec2 _7643 = _7640 + vec2(0.5);
                                        vec2 _7645 = _7640 + vec2(1.5, 0.5);
                                        float _7647 = _7641.x;
                                        vec2 _7649 = _7640 + vec2(0.5, 1.5);
                                        vec2 _7651 = _7640 + vec2(1.5);
                                        float _7403 = _7385 - mix(mix(texelFetch(tex11, ivec2(int(_7643.x), int(_7643.y)), 0).w, texelFetch(tex11, ivec2(int(_7645.x), int(_7645.y)), 0).w, _7647), mix(texelFetch(tex11, ivec2(int(_7649.x), int(_7649.y)), 0).w, texelFetch(tex11, ivec2(int(_7651.x), int(_7651.y)), 0).w, _7647), _7641.y);
                                        vec2 _7707 = mix(_7229, _7555.xy, vec2(_7165)) - vec2(0.5);
                                        vec2 _7708 = floor(_7707);
                                        vec2 _7709 = _7707 - _7708;
                                        vec2 _7711 = _7708 + vec2(0.5);
                                        vec2 _7713 = _7708 + vec2(1.5, 0.5);
                                        float _7715 = _7709.x;
                                        vec2 _7717 = _7708 + vec2(0.5, 1.5);
                                        vec2 _7719 = _7708 + vec2(1.5);
                                        float _7408 = _7388 - mix(mix(texelFetch(tex11, ivec2(int(_7711.x), int(_7711.y)), 0).w, texelFetch(tex11, ivec2(int(_7713.x), int(_7713.y)), 0).w, _7715), mix(texelFetch(tex11, ivec2(int(_7717.x), int(_7717.y)), 0).w, texelFetch(tex11, ivec2(int(_7719.x), int(_7719.y)), 0).w, _7715), _7709.y);
                                        if (_7408 > _7403)
                                        {
                                            _7149 = max(_7164 + ((_7165 - _7164) * clamp((-_7403) / (_7408 - _7403), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7149 = _7165;
                                        }
                                        _7155 = _7149;
                                        break;
                                    }
                                }
                                bool _7428 = _7332 <= 0.0;
                                if (_7148)
                                {
                                    _7167 = _7428;
                                }
                                else
                                {
                                    _7167 = false;
                                }
                                _7148 = _7167;
                                _7149 = _7611;
                                _7145 = _7428;
                            }
                            if (_7148)
                            {
                                _7152 = _7155;
                            }
                            _7147 = _7161;
                            _7150 = _7156;
                            _7151 = _7155;
                            _7153++;
                            continue;
                        }
                        if (_7155 < 0.0)
                        {
                            float _7778 = _7085.z;
                            float _7779 = _7217.z - _7778;
                            float _7772;
                            if (abs(_7779) > 9.9999997473787516355514526367188e-05)
                            {
                                _7772 = clamp(((1.0 / mix(_7242, _7555.z, _7152)) - _7778) / _7779, 0.0, 1.0);
                            }
                            else
                            {
                                _7772 = _7152;
                            }
                            float _7789 = _7772 * _7146;
                            _20087 = _7789;
                            _20047 = _20083;
                            _20048 = _20084;
                            _20049 = _20085;
                            _20050 = _20086;
                            _20051 = _7789;
                            break;
                        }
                        vec2 _20112 = mix(_7229, _7555.xy, vec2(_7155));
                        float _20113 = 1.0 / mix(_7242, _7555.z, _7155);
                        float _7796 = _7085.z;
                        float _7797 = _7217.z - _7796;
                        float _7790;
                        if (abs(_7797) > 9.9999997473787516355514526367188e-05)
                        {
                            _7790 = clamp(((1.0 / mix(_7242, _7555.z, _7155)) - _7796) / _7797, 0.0, 1.0);
                        }
                        else
                        {
                            _7790 = _7155;
                        }
                        float _7807 = _7790 * _7146;
                        float _20114 = _7807;
                        float _20116 = _7807;
                        vec2 _7474 = min(_20112 - SceneWater_1.gWaterSsr.viewport.xy, _7227 - _20112) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7156 = clamp(min(_7474.x, _7474.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7156 = 1.0;
                        }
                        _20047 = _20112;
                        _20048 = _20113;
                        _20049 = _20114;
                        _20050 = ((_7156 * clamp((_7200 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20114 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7016));
                        _20051 = _20116;
                        break;
                    } while(false);
                    vec3 _20013;
                    bool _20014;
                    do
                    {
                        vec3 _20026 = _6451;
                        bool _20027 = false;
                        if (_20049 > 0.0)
                        {
                            vec3 _7821 = (_6708 + (_6451 * _20049)) - SceneWater_1.gWaterProbe.xyz;
                            float _7822 = length(_7821);
                            if (_7822 > 0.5)
                            {
                                vec3 _7826 = _7821 / vec3(_7822);
                                _20026 = _7826;
                                _20013 = _7826;
                                _20014 = _20027;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7854;
                            do
                            {
                                vec3 _7855 = _6708;
                                int _7864 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7864 == 1)
                                {
                                    vec3 _7874 = _7855;
                                    vec2 _7880 = abs(_7874.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7885 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7880.x, _7880.y));
                                    if (_7885 <= 0.0)
                                    {
                                        _7854 = _6451;
                                        break;
                                    }
                                    vec3 _7890 = _7855;
                                    _7890.z = clamp(_7890.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7855 = _7890;
                                    float _7856;
                                    if (abs(_6451.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7856 = _6451.x;
                                    }
                                    else
                                    {
                                        _7856 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7857;
                                    if (abs(_6451.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7857 = _6451.y;
                                    }
                                    else
                                    {
                                        _7857 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7858;
                                    if (abs(_6451.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7858 = _6451.z;
                                    }
                                    else
                                    {
                                        _7858 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7915 = _7856;
                                    vec3 _7918 = vec3(_7915, _7857, _7858);
                                    vec3 _7925 = max((SceneWater_1.gWaterBoxMax.xyz - _7855) / _7918, (SceneWater_1.gWaterBoxMin.xyz - _7855) / _7918);
                                    float _7930 = min(_7925.x, min(_7925.y, _7925.z));
                                    if (_7930 <= 0.0)
                                    {
                                        _7854 = _6451;
                                        break;
                                    }
                                    vec3 _7938 = normalize((_7855 + (_6451 * _7930)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6451.z > 0.0)
                                    {
                                        _7856 = _7885 * clamp((_7938.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7856 = _7885;
                                    }
                                    _7854 = normalize(mix(_6451, _7938, vec3(_7856)));
                                    break;
                                }
                                if (_7864 == 2)
                                {
                                    vec3 _7962;
                                    do
                                    {
                                        vec3 _7966 = _7855 - SceneWater_1.gWaterProbe.xyz;
                                        float _7967 = dot(_7966, _6451);
                                        float _7970 = dot(_7966, _7966) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_7970 >= 0.0)
                                        {
                                            _7962 = _6451;
                                            break;
                                        }
                                        _7962 = normalize(_7966 + (_6451 * ((-_7967) + sqrt(max((_7967 * _7967) - _7970, 0.0)))));
                                        break;
                                    } while(false);
                                    _7854 = _7962;
                                    break;
                                }
                                _7854 = _6451;
                                break;
                            } while(false);
                            _20026 = _7854;
                            _20013 = _7854;
                            _20014 = _20027;
                            break;
                        }
                        _7985 = false;
                        vec3 _7811;
                        bool _7986;
                        do
                        {
                            _7811 = _6451;
                            float _8136 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8000 = _6708 - SceneWater_1.gWaterProbe.xyz;
                            float _8002 = max(length(_8000), 0.5);
                            float _7987;
                            if (length(_8000) > 0.5)
                            {
                                _7987 = length(_8000) - textureLod(tex10, vec3(_8000.xzy), 0.0).w;
                            }
                            else
                            {
                                _7987 = -1.0;
                            }
                            float _7988;
                            if (_20051 > 0.0)
                            {
                                vec3 _8014 = _8000 + (_6451 * _20051);
                                vec3 _8167 = vec3(_8014.xzy);
                                vec3 _8169;
                                do
                                {
                                    vec3 _8173 = abs(_8167);
                                    float _8174 = _8173.x;
                                    float _8175 = _8173.y;
                                    float _8178 = max(_8174, max(_8175, _8173.z));
                                    vec3 _8180 = _8167 / vec3(_8178);
                                    vec3 _8195 = (((min(floor(((_8180 * 0.5) + vec3(0.5)) * _8136), vec3(_8136 - 1.0)) + vec3(0.5)) / vec3(_8136)) * 2.0) - vec3(1.0);
                                    if (_8174 >= _8178)
                                    {
                                        _8169 = vec3(_8180.x, _8195.yz);
                                        break;
                                    }
                                    if (_8175 >= _8178)
                                    {
                                        _8169 = vec3(_8195.x, _8180.y, _8195.z);
                                        break;
                                    }
                                    _8169 = vec3(_8195.xy, _8180.z);
                                    break;
                                } while(false);
                                _7987 = _20051;
                                _7988 = length(_8014) - textureLod(tex10, _8169, 0.0).w;
                            }
                            else
                            {
                                float _8011 = _7987;
                                _7987 = 0.0;
                                _7988 = _8011;
                            }
                            int _7989 = 1;
                            bool _7990;
                            float _7995;
                            vec3 _8233;
                            vec3 _8297;
                            for (;;)
                            {
                                bool _8019_ladder_break = false;
                                do
                                {
                                    if (!(_7989 <= 12))
                                    {
                                        _8019_ladder_break = true;
                                        break;
                                    }
                                    float _8028 = float(_7989) * 0.07916666567325592041015625;
                                    float _8031 = (_8002 * _8028) / (1.0 - _8028);
                                    if (_8031 <= _7987)
                                    {
                                        break;
                                    }
                                    vec3 _8037 = _8000 + (_6451 * _8031);
                                    vec3 _8231 = vec3(_8037.xzy);
                                    do
                                    {
                                        vec3 _8237 = abs(_8231);
                                        float _8238 = _8237.x;
                                        float _8239 = _8237.y;
                                        float _8242 = max(_8238, max(_8239, _8237.z));
                                        vec3 _8244 = _8231 / vec3(_8242);
                                        vec3 _8259 = (((min(floor(((_8244 * 0.5) + vec3(0.5)) * _8136), vec3(_8136 - 1.0)) + vec3(0.5)) / vec3(_8136)) * 2.0) - vec3(1.0);
                                        if (_8238 >= _8242)
                                        {
                                            _8233 = vec3(_8244.x, _8259.yz);
                                            break;
                                        }
                                        if (_8239 >= _8242)
                                        {
                                            _8233 = vec3(_8259.x, _8244.y, _8259.z);
                                            break;
                                        }
                                        _8233 = vec3(_8259.xy, _8244.z);
                                        break;
                                    } while(false);
                                    float _8225 = length(_8037) - textureLod(tex10, _8233, 0.0).w;
                                    if (_8225 >= 0.0)
                                    {
                                        _7990 = _7988 < 0.0;
                                    }
                                    else
                                    {
                                        _7990 = false;
                                    }
                                    if (_7990)
                                    {
                                        float _7991 = _7987;
                                        float _7992 = _8031;
                                        float _7993 = _8225;
                                        int _7994 = 0;
                                        for (;;)
                                        {
                                            if (!(_7994 < 5))
                                            {
                                                break;
                                            }
                                            float _8057 = _7992;
                                            float _8059 = (_7991 + _8057) * 0.5;
                                            vec3 _8061 = _8000 + (_6451 * _8059);
                                            vec3 _8295 = vec3(_8061.xzy);
                                            do
                                            {
                                                vec3 _8301 = abs(_8295);
                                                float _8302 = _8301.x;
                                                float _8303 = _8301.y;
                                                float _8306 = max(_8302, max(_8303, _8301.z));
                                                vec3 _8308 = _8295 / vec3(_8306);
                                                vec3 _8323 = (((min(floor(((_8308 * 0.5) + vec3(0.5)) * _8136), vec3(_8136 - 1.0)) + vec3(0.5)) / vec3(_8136)) * 2.0) - vec3(1.0);
                                                if (_8302 >= _8306)
                                                {
                                                    _8297 = vec3(_8308.x, _8323.yz);
                                                    break;
                                                }
                                                if (_8303 >= _8306)
                                                {
                                                    _8297 = vec3(_8323.x, _8308.y, _8323.z);
                                                    break;
                                                }
                                                _8297 = vec3(_8323.xy, _8308.z);
                                                break;
                                            } while(false);
                                            float _8289 = length(_8061) - textureLod(tex10, _8297, 0.0).w;
                                            if (_8289 >= 0.0)
                                            {
                                                _7992 = _8059;
                                                _7993 = _8289;
                                            }
                                            else
                                            {
                                                _7991 = _8059;
                                            }
                                            _7994++;
                                            continue;
                                        }
                                        vec3 _8075 = _8000 + (_6451 * _7992);
                                        if (_7993 <= ((0.5 + ((length(_8075) * 12.0) / _8136)) + (_7992 - _7991)))
                                        {
                                            vec3 _8090 = _8000 + (_6451 * _7991);
                                            float _8352 = length(_8090) - textureLod(tex10, vec3(_8090.xzy), 0.0).w;
                                            float _8367 = length(_8075) - textureLod(tex10, vec3(_8075.xzy), 0.0).w;
                                            if (_8367 > _8352)
                                            {
                                                _7995 = max(_7991 + ((_7992 - _7991) * clamp((-_8352) / (_8367 - _8352), -1.0, 2.0)), 0.5 * _7992);
                                            }
                                            else
                                            {
                                                _7995 = _7992;
                                            }
                                            _7811 = _8000 + (_6451 * _7995);
                                            _7985 = true;
                                            _7986 = true;
                                            _8019_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _7987 = _8031;
                                    _7988 = _8225;
                                    break;
                                } while(false);
                                if (_8019_ladder_break)
                                {
                                    break;
                                }
                                _7989++;
                                continue;
                            }
                            if (_7985)
                            {
                                break;
                            }
                            _7985 = true;
                            _7986 = false;
                            break;
                        } while(false);
                        if (_7986)
                        {
                            vec3 _7841 = normalize(_7811);
                            _20026 = _7841;
                            _20013 = _7841;
                            _20014 = _20027;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20027 = true;
                            vec3 _8375;
                            do
                            {
                                vec3 _8379 = _6708 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8380 = dot(_8379, _6451);
                                float _8383 = dot(_8379, _8379) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8383 >= 0.0)
                                {
                                    _8375 = _6451;
                                    break;
                                }
                                _8375 = normalize(_8379 + (_6451 * ((-_8380) + sqrt(max((_8380 * _8380) - _8383, 0.0)))));
                                break;
                            } while(false);
                            _20026 = _8375;
                        }
                        _20013 = _20026;
                        _20014 = _20027;
                        break;
                    } while(false);
                    vec3 _8403 = vec3(_20013.xzy);
                    float _8418 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8420;
                    do
                    {
                        if (_20014)
                        {
                            _8420 = textureLod(tex14, _8403, _8418);
                            break;
                        }
                        _8420 = textureLod(tex10, _8403, _8418);
                        break;
                    } while(false);
                    vec3 _6452;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8440 = vec2(max(_7016, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19986 = _6451;
                        vec3 _19987 = _6484;
                        vec2 _19990 = _8440 * _8440;
                        vec3 _8447 = _6484 - (_6451 * dot(_6484, _6451));
                        float _8448 = length(_8447);
                        vec3 _8435;
                        if (_8448 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6451.z) < 0.89999997615814208984375)
                            {
                                _8435 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8435 = vec3(1.0, 0.0, 0.0);
                            }
                            _8435 = normalize(cross(cross(_6451, _8435), _6451));
                        }
                        else
                        {
                            _8435 = _8447 / vec3(_8448);
                        }
                        vec3 _8469 = cross(_6451, _8435);
                        int _6453 = 0;
                        _6452 = _8420.xyz;
                        vec3 _8479;
                        bool _8480;
                        vec3 _8481;
                        for (;;)
                        {
                            if (!(_6453 < 32))
                            {
                                break;
                            }
                            if (_6453 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8486 = SceneWater_1.gWaterLights.data[_6453].xyz - _6708;
                                float _8487 = length(_8486);
                                if (_8487 < 0.00999999977648258209228515625)
                                {
                                    _8479 = vec3(0.0);
                                    break;
                                }
                                vec3 _8492 = _8486 / vec3(_8487);
                                float _8494 = dot(_8492, _19986);
                                float _8498 = clamp(dot(_8492, _19987) * 20.0, 0.0, 1.0);
                                if (_8494 < 0.001000000047497451305389404296875)
                                {
                                    _8480 = true;
                                }
                                else
                                {
                                    _8480 = _8498 <= 0.0;
                                }
                                if (_8480)
                                {
                                    _8479 = vec3(0.0);
                                    break;
                                }
                                float _8510 = atan(SceneWater_1.gWaterLights.data[_6453].w / max(_8487, 5.0));
                                float _8511 = _8510 * _8510;
                                vec2 _8514 = _19990 + vec2(_8511);
                                vec2 _8521 = vec2(dot(_8492, _8469), dot(_8492, _8435)) / vec2(_8494);
                                float _8522 = _8521.x;
                                float _8524 = _8514.x;
                                float _8527 = _8521.y;
                                float _8529 = _8514.y;
                                float _8531 = (1.0 + ((_8522 * _8522) / _8524)) + ((_8527 * _8527) / _8529);
                                vec3 _8542 = SceneWater_1.gWaterLightColors.data[_6453].xyz * ((_8511 * _8498) / (((((sqrt(_8524 * _8529) * _8531) * _8531) * _8494) * _8494) * _8494));
                                if (max(_8542.x, max(_8542.y, _8542.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8479 = vec3(0.0);
                                    break;
                                }
                                vec3 _8551 = SceneWater_1.gWaterLights.data[_6453].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8552 = length(_8551);
                                if (_8552 > 0.00999999977648258209228515625)
                                {
                                    _8481 = _8542 * clamp(((textureLod(tex10, vec3((_8551 / vec3(_8552)).xzy), 0.0).w - _8552) / max(SceneWater_1.gWaterLightColors.data[_6453].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8481 = _8542;
                                }
                                _8479 = _8481;
                                break;
                            } while(false);
                            _6453++;
                            _6452 += _8479;
                            continue;
                        }
                    }
                    else
                    {
                        _6452 = _8420.xyz;
                    }
                    vec4 _8599;
                    do
                    {
                        if (_20050 <= 0.0)
                        {
                            _8599 = vec4(0.0);
                            break;
                        }
                        float _8616 = ((_7016 * SceneWater_1.gWaterSsr.fade.y) * _20049) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20048, 0.0500000007450580596923828125)));
                        vec3 _8600;
                        if (false)
                        {
                            float _8632 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8641 = clamp(log2(max(max(_8616, _8616 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8601 = 0;
                            _8600 = vec3(0.0);
                            vec3 _8898;
                            float _9053;
                            float _9070;
                            float _9087;
                            for (;;)
                            {
                                if (!(_8601 < 4))
                                {
                                    break;
                                }
                                vec2 _8662 = vec2(_20047.x, clamp(_20047.y + ((((float(_8601) + _7123) * 0.5) - 1.0) * _8616), SceneWater_1.gWaterSsr.viewport.y, _8632));
                                _8897 = false;
                                do
                                {
                                    float _8911 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20048, 0.0500000007450580596923828125)));
                                    vec2 _8914 = _8662 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8899 = 0;
                                    float _8900 = _8641;
                                    float _8901 = 1.0;
                                    vec3 _8902 = vec3(0.0);
                                    vec2 _8916 = _8662 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8899 < 8))
                                        {
                                            break;
                                        }
                                        if (_8900 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8930 = _8900;
                                        vec4 _8931 = textureLod(tex11, _8914, _8930);
                                        float _9058 = (0.25 + (0.0500000007450580596923828125 * _20048)) + (exp2(_8930) * _8911);
                                        float _9060 = abs(_8931.w - _20048);
                                        if (_9060 < (2.0 * _9058))
                                        {
                                            _9053 = clamp(2.0 - (_9060 / _9058), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9053 = 0.0;
                                        }
                                        float _8938 = _8901;
                                        float _8939 = _9053 * _8938;
                                        vec3 _8943 = _8902 + (_8931.xyz * _8939);
                                        float _8945 = _8938 - _8939;
                                        if (_8945 <= 0.001000000047497451305389404296875)
                                        {
                                            _8897 = true;
                                            _8898 = _8943;
                                            break;
                                        }
                                        _8899++;
                                        _8900 -= 1.0;
                                        _8901 = _8945;
                                        _8902 = _8943;
                                        continue;
                                    }
                                    if (_8897)
                                    {
                                        break;
                                    }
                                    vec4 _8960 = textureLod(tex11, _8914, 0.0);
                                    vec4 _8903 = _8960;
                                    float _9075 = (0.25 + (0.0500000007450580596923828125 * _20048)) + _8911;
                                    float _9077 = abs(_8960.w - _20048);
                                    if (_9077 < (2.0 * _9075))
                                    {
                                        _9070 = clamp(2.0 - (_9077 / _9075), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9070 = 0.0;
                                    }
                                    if (_9070 < 1.0)
                                    {
                                        vec2 _8966 = floor(_8916);
                                        vec2 _8967 = _8916 - _8966;
                                        int _8904 = 0;
                                        vec3 _8906 = vec3(0.0);
                                        float _8905 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8904 < 4))
                                            {
                                                break;
                                            }
                                            int _8976 = _8904;
                                            vec2 _8982 = vec2(float(_8976 & 1), float(_8976 >> 1));
                                            vec2 _8985 = (_8966 + _8982) + vec2(0.5);
                                            vec4 _8993 = texelFetch(tex11, ivec2(int(_8985.x), int(_8985.y)), 0);
                                            vec2 _8997 = mix(vec2(1.0) - _8967, _8967, _8982);
                                            float _9092 = (0.25 + (0.0500000007450580596923828125 * _20048)) + _8911;
                                            float _9094 = abs(_8993.w - _20048);
                                            if (_9094 < (2.0 * _9092))
                                            {
                                                _9087 = clamp(2.0 - (_9094 / _9092), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9087 = 0.0;
                                            }
                                            float _9003 = (_8997.x * _8997.y) * _9087;
                                            _8904++;
                                            _8906 += (_8993.xyz * _9003);
                                            _8905 += _9003;
                                            continue;
                                        }
                                        if (_8905 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9023 = _8903;
                                            vec3 _9026 = mix(_8906 / vec3(_8905), _9023.xyz, vec3(_9070));
                                            vec4 _20392 = _9023;
                                            _20392.x = _9026.x;
                                            _20392.y = _9026.y;
                                            _20392.z = _9026.z;
                                            _8903 = _20392;
                                        }
                                    }
                                    _8897 = true;
                                    _8898 = _8902 + (_8903.xyz * _8901);
                                    break;
                                } while(false);
                                _8601++;
                                _8600 += _8898;
                                continue;
                            }
                            _8600 *= vec3(0.25);
                        }
                        else
                        {
                            _8690 = false;
                            vec3 _8691;
                            do
                            {
                                float _8704 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20048, 0.0500000007450580596923828125)));
                                vec2 _8707 = _20047 / SceneWater_1.gWaterSsr.target.xy;
                                int _8692 = 0;
                                float _8693 = clamp(log2(max(_8616, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8694 = 1.0;
                                vec3 _8695 = vec3(0.0);
                                vec2 _8709 = _20047 - vec2(0.5);
                                float _8846;
                                for (;;)
                                {
                                    if (!(_8692 < 8))
                                    {
                                        break;
                                    }
                                    if (_8693 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8723 = _8693;
                                    vec4 _8724 = textureLod(tex11, _8707, _8723);
                                    float _8851 = (0.25 + (0.0500000007450580596923828125 * _20048)) + (exp2(_8723) * _8704);
                                    float _8853 = abs(_8724.w - _20048);
                                    if (_8853 < (2.0 * _8851))
                                    {
                                        _8846 = clamp(2.0 - (_8853 / _8851), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8846 = 0.0;
                                    }
                                    float _8731 = _8694;
                                    float _8732 = _8846 * _8731;
                                    vec3 _8736 = _8695 + (_8724.xyz * _8732);
                                    float _8738 = _8731 - _8732;
                                    if (_8738 <= 0.001000000047497451305389404296875)
                                    {
                                        _8690 = true;
                                        _8691 = _8736;
                                        break;
                                    }
                                    _8692++;
                                    _8693 -= 1.0;
                                    _8694 = _8738;
                                    _8695 = _8736;
                                    continue;
                                }
                                if (_8690)
                                {
                                    break;
                                }
                                vec4 _8753 = textureLod(tex11, _8707, 0.0);
                                vec4 _8696 = _8753;
                                float _8868 = (0.25 + (0.0500000007450580596923828125 * _20048)) + _8704;
                                float _8870 = abs(_8753.w - _20048);
                                float _8863;
                                if (_8870 < (2.0 * _8868))
                                {
                                    _8863 = clamp(2.0 - (_8870 / _8868), 0.0, 1.0);
                                }
                                else
                                {
                                    _8863 = 0.0;
                                }
                                if (_8863 < 1.0)
                                {
                                    vec2 _8759 = floor(_8709);
                                    vec2 _8760 = _8709 - _8759;
                                    int _8697 = 0;
                                    vec3 _8699 = vec3(0.0);
                                    float _8698 = 0.0;
                                    float _8880;
                                    for (;;)
                                    {
                                        if (!(_8697 < 4))
                                        {
                                            break;
                                        }
                                        int _8769 = _8697;
                                        vec2 _8775 = vec2(float(_8769 & 1), float(_8769 >> 1));
                                        vec2 _8778 = (_8759 + _8775) + vec2(0.5);
                                        vec4 _8786 = texelFetch(tex11, ivec2(int(_8778.x), int(_8778.y)), 0);
                                        vec2 _8790 = mix(vec2(1.0) - _8760, _8760, _8775);
                                        float _8885 = (0.25 + (0.0500000007450580596923828125 * _20048)) + _8704;
                                        float _8887 = abs(_8786.w - _20048);
                                        if (_8887 < (2.0 * _8885))
                                        {
                                            _8880 = clamp(2.0 - (_8887 / _8885), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8880 = 0.0;
                                        }
                                        float _8796 = (_8790.x * _8790.y) * _8880;
                                        _8697++;
                                        _8699 += (_8786.xyz * _8796);
                                        _8698 += _8796;
                                        continue;
                                    }
                                    if (_8698 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8816 = _8696;
                                        vec3 _8819 = mix(_8699 / vec3(_8698), _8816.xyz, vec3(_8863));
                                        vec4 _20386 = _8816;
                                        _20386.x = _8819.x;
                                        _20386.y = _8819.y;
                                        _20386.z = _8819.z;
                                        _8696 = _20386;
                                    }
                                }
                                _8690 = true;
                                _8691 = _8695 + (_8696.xyz * _8694);
                                break;
                            } while(false);
                            _8600 = _8691;
                        }
                        _8599 = vec4(_8600, _20050);
                        break;
                    } while(false);
                    vec3 _9123;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9123 = _8599.xyz * _8599.w;
                            break;
                        }
                        _9123 = mix(_6452, _8599.xyz, vec3(_8599.w));
                        break;
                    } while(false);
                    float _6615 = 1.0 - clamp(dot(_6505, _6476), 0.0, 1.0);
                    float _6616 = _6615 * _6615;
                    float _6454;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6454 = 1.0;
                    }
                    else
                    {
                        _6454 = _5451.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6616) * _6616) * _6615), SceneWater_1.gWaterParams.y);
                    }
                    _5454 = max(_9123 - vec3(1.0), vec3(0.0)) * _6454;
                    vec3 _9179 = clamp(_9123, vec3(0.0), vec3(1.0));
                    vec3 _9147 = _9179 * 12.9200000762939453125;
                    vec3 _9151 = (pow(_9179, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9141;
                    if (_9179.x <= 0.003130800090730190277099609375)
                    {
                        _9141 = _9147.x;
                    }
                    else
                    {
                        _9141 = _9151.x;
                    }
                    float _9142;
                    if (_9179.y <= 0.003130800090730190277099609375)
                    {
                        _9142 = _9147.y;
                    }
                    else
                    {
                        _9142 = _9151.y;
                    }
                    float _9143;
                    if (_9179.z <= 0.003130800090730190277099609375)
                    {
                        _9143 = _9147.z;
                    }
                    else
                    {
                        _9143 = _9151.z;
                    }
                    _5451 = vec4(vec3(_9141, _9142, _9143), _6454);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6231 == 2)
                {
                    vec3 _9180;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9180 = vNormal.xyz;
                    }
                    else
                    {
                        _9180 = _5467;
                    }
                    if (dot(_9180, vView.xyz) > 0.0)
                    {
                        _9180 = -_9180;
                    }
                    vec3 _9384 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9420 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9424 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9428 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9429 = cross(_9424, _9428);
                    vec3 _9438 = vec3(dot(_9384, _9429), dot(_9384, cross(_9428, _9420)), dot(_9384, cross(_9420, _9424))) / vec3(dot(_9420, _9429));
                    vec3 _9205 = -vView.xyz;
                    vec3 _9529 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9533 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9537 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9538 = cross(_9533, _9537);
                    vec3 _9207 = normalize(vec3(dot(_9205, _9538), dot(_9205, cross(_9537, _9529)), dot(_9205, cross(_9529, _9533))) / vec3(dot(_9529, _9538)));
                    vec3 _9638 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9642 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9646 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9647 = cross(_9642, _9646);
                    vec3 _9210 = normalize(vec3(dot(_9180, _9647), dot(_9180, cross(_9646, _9638)), dot(_9180, cross(_9638, _9642))) / vec3(dot(_9638, _9647)));
                    vec3 _9215 = normalize(vec3(_9210.xy * 0.00999999977648258209228515625, _9210.z));
                    vec3 _9181;
                    if (abs(_9215.z) < 0.89999997615814208984375)
                    {
                        _9181 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9181 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9224 = normalize(cross(_9181, _9215));
                    vec2 _9228 = _6217 * SceneWater_1.gWaterParams.x;
                    vec3 _9236 = normalize((_9215 + (_9224 * _9228.x)) + (cross(_9215, _9224) * _9228.y));
                    vec3 _9238 = reflect(-_9207, _9236);
                    float _9239 = dot(_9238, _9215);
                    vec3 _9182;
                    if (_9239 < 0.0)
                    {
                        _9182 = normalize(_9238 - (_9215 * (2.0 * _9239)));
                    }
                    else
                    {
                        _9182 = _9238;
                    }
                    float _9746 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9767 = vec4(_9438, 1.0);
                    vec3 _9775 = vec3(dot(_9767, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9767, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9767, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9814 = _9775 + (vec3(dot(_9215, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9215, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9215, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9775.z))));
                    vec3 _9263 = normalize(vec3(dot(_9182, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9182, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9182, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9852 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19789;
                    float _19790;
                    float _19791;
                    float _19792;
                    float _19793;
                    do
                    {
                        vec2 _19825 = vec2(0.0);
                        float _19826 = 0.0;
                        float _19827 = 0.0;
                        float _19828 = 0.0;
                        float _19829 = 0.0;
                        bool _9874;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9874 = true;
                        }
                        else
                        {
                            _9874 = _9746 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9874)
                        {
                            _9874 = true;
                        }
                        else
                        {
                            _9874 = _9814.z <= 0.0500000007450580596923828125;
                        }
                        if (_9874)
                        {
                            _19789 = _19825;
                            _19790 = _19826;
                            _19791 = _19827;
                            _19792 = _19828;
                            _19793 = _19829;
                            break;
                        }
                        float _9929 = _9263.z;
                        float _9875;
                        if (_9929 < 0.0)
                        {
                            _9875 = min(SceneWater_1.gWaterSsr.params.z, (_9814.z - 0.0500000007450580596923828125) / (-_9929));
                        }
                        else
                        {
                            _9875 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9875 <= 0.0)
                        {
                            _19789 = _19825;
                            _19790 = _19826;
                            _19791 = _19827;
                            _19792 = _19828;
                            _19793 = _19829;
                            break;
                        }
                        vec3 _9946 = _9814 + (_9263 * _9875);
                        float _10235 = _9814.z;
                        vec3 _10256 = vec3((((vec2(((_9814.x * SceneWater_1.gWaterSsr.projection.x) / _10235) + SceneWater_1.gWaterSsr.projection.z, -(((_9814.y * SceneWater_1.gWaterSsr.projection.y) / _10235) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10235);
                        float _10263 = _9946.z;
                        vec3 _10284 = vec3((((vec2(((_9946.x * SceneWater_1.gWaterSsr.projection.x) / _10263) + SceneWater_1.gWaterSsr.projection.z, -(((_9946.y * SceneWater_1.gWaterSsr.projection.y) / _10263) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10263);
                        vec2 _9956 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9958 = _10256.xy;
                        vec2 _9959 = _10284.xy - _9958;
                        float _9960 = length(_9959);
                        float _10288 = _9959.x;
                        float _10285;
                        if (_10288 > 0.0)
                        {
                            _10285 = min(1.0, (_9956.x - _10256.x) / _10288);
                        }
                        else
                        {
                            if (_10288 < 0.0)
                            {
                                _10285 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10256.x) / _10288);
                            }
                            else
                            {
                                _10285 = 1.0;
                            }
                        }
                        float _10307 = _9959.y;
                        if (_10307 > 0.0)
                        {
                            _10285 = min(_10285, (_9956.y - _10256.y) / _10307);
                        }
                        else
                        {
                            if (_10307 < 0.0)
                            {
                                _10285 = min(_10285, (SceneWater_1.gWaterSsr.viewport.y - _10256.y) / _10307);
                            }
                        }
                        float _10328 = max(_10285, 0.0);
                        if ((_9960 * _10328) < 1.5)
                        {
                            _19789 = _19825;
                            _19790 = _19826;
                            _19791 = _19827;
                            _19792 = _19828;
                            _19793 = _19829;
                            break;
                        }
                        int _9969 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9878 = -1.0;
                        _9874 = true;
                        bool _9876 = false;
                        float _9879 = _9814.z;
                        float _9880 = 0.0;
                        bool _9877 = true;
                        float _9881 = 0.0;
                        int _9882 = 0;
                        int _9883 = 0;
                        float _9971 = _10256.z;
                        float _9976 = float(_9969);
                        float _9980 = _10284.z - _9971;
                        float _9884;
                        float _9885;
                        bool _9886;
                        bool _9887;
                        bool _9888;
                        bool _9889;
                        bool _9890;
                        bool _9891;
                        bool _9892;
                        bool _9896;
                        float _9897;
                        float _9898;
                        for (;;)
                        {
                            if (!(_9882 < 128))
                            {
                                _9884 = -1.0;
                                break;
                            }
                            if (_9883 >= _9969)
                            {
                                _9884 = -1.0;
                                break;
                            }
                            float _9999 = (((float(_9883) + 1.0) - _9852) / _9976) * _10328;
                            float _10001 = 1.0 / mix(_9971, _10284.z, _9999);
                            float _10004 = (_9878 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9874)
                            {
                                _9886 = !_9876;
                            }
                            else
                            {
                                _9886 = false;
                            }
                            if (_9886)
                            {
                                _9887 = _9878 > 0.0;
                            }
                            else
                            {
                                _9887 = false;
                            }
                            if (_9887)
                            {
                                _9888 = _9879 < _10004;
                            }
                            else
                            {
                                _9888 = false;
                            }
                            if (_9888)
                            {
                                _9889 = _10004 < _10001;
                            }
                            else
                            {
                                _9889 = false;
                            }
                            if (_9889)
                            {
                                float _10034 = ((1.0 / _10004) - _9971) / _9980;
                                if (_10034 > _9880)
                                {
                                    _9890 = _10034 < _9999;
                                }
                                else
                                {
                                    _9890 = false;
                                }
                                if (_9890)
                                {
                                    _9884 = _10034;
                                    _9885 = _10004;
                                }
                                else
                                {
                                    _9884 = _9999;
                                    _9885 = _10001;
                                }
                            }
                            else
                            {
                                _9890 = _9889;
                                _9884 = _9999;
                                _9885 = _10001;
                            }
                            if (!_9890)
                            {
                                _9883++;
                            }
                            if ((_9884 * _9960) >= 1.5)
                            {
                                float _10056 = _9884;
                                vec2 _10058 = mix(_9958, _10284.xy, vec2(_10056));
                                vec4 _10338 = texelFetch(tex11, ivec2(int(_10058.x), int(_10058.y)), 0);
                                float _10340 = _10338.w;
                                float _10061 = _9885 - _10340;
                                if (_10061 > 0.0)
                                {
                                    _9891 = _9874;
                                }
                                else
                                {
                                    _9891 = false;
                                }
                                if (_9891)
                                {
                                    _9892 = _10061 < (SceneWater_1.gWaterSsr.params.y + abs(_9885 - _9879));
                                }
                                else
                                {
                                    _9892 = false;
                                }
                                if (_9892)
                                {
                                    float _9893 = _9880;
                                    float _9894 = _9884;
                                    int _9895 = 0;
                                    for (;;)
                                    {
                                        if (!(_9895 < 5))
                                        {
                                            break;
                                        }
                                        float _10092 = (_9893 + _9894) * 0.5;
                                        vec2 _10096 = mix(_9958, _10284.xy, vec2(_10092));
                                        if ((1.0 / mix(_9971, _10284.z, _10092)) > texelFetch(tex11, ivec2(int(_10096.x), int(_10096.y)), 0).w)
                                        {
                                            _9897 = _9893;
                                            _9898 = _10092;
                                        }
                                        else
                                        {
                                            _9897 = _10092;
                                            _9898 = _9894;
                                        }
                                        _9893 = _9897;
                                        _9894 = _9898;
                                        _9895++;
                                        continue;
                                    }
                                    float _10114 = 1.0 / mix(_9971, _10284.z, _9893);
                                    float _10117 = 1.0 / mix(_9971, _10284.z, _9894);
                                    vec2 _10122 = mix(_9958, _10284.xy, vec2(_9894));
                                    if ((_10117 - texelFetch(tex11, ivec2(int(_10122.x), int(_10122.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10117 - _10114)))
                                    {
                                        vec2 _10368 = mix(_9958, _10284.xy, vec2(_9893)) - vec2(0.5);
                                        vec2 _10369 = floor(_10368);
                                        vec2 _10370 = _10368 - _10369;
                                        vec2 _10372 = _10369 + vec2(0.5);
                                        vec2 _10374 = _10369 + vec2(1.5, 0.5);
                                        float _10376 = _10370.x;
                                        vec2 _10378 = _10369 + vec2(0.5, 1.5);
                                        vec2 _10380 = _10369 + vec2(1.5);
                                        float _10132 = _10114 - mix(mix(texelFetch(tex11, ivec2(int(_10372.x), int(_10372.y)), 0).w, texelFetch(tex11, ivec2(int(_10374.x), int(_10374.y)), 0).w, _10376), mix(texelFetch(tex11, ivec2(int(_10378.x), int(_10378.y)), 0).w, texelFetch(tex11, ivec2(int(_10380.x), int(_10380.y)), 0).w, _10376), _10370.y);
                                        vec2 _10436 = mix(_9958, _10284.xy, vec2(_9894)) - vec2(0.5);
                                        vec2 _10437 = floor(_10436);
                                        vec2 _10438 = _10436 - _10437;
                                        vec2 _10440 = _10437 + vec2(0.5);
                                        vec2 _10442 = _10437 + vec2(1.5, 0.5);
                                        float _10444 = _10438.x;
                                        vec2 _10446 = _10437 + vec2(0.5, 1.5);
                                        vec2 _10448 = _10437 + vec2(1.5);
                                        float _10137 = _10117 - mix(mix(texelFetch(tex11, ivec2(int(_10440.x), int(_10440.y)), 0).w, texelFetch(tex11, ivec2(int(_10442.x), int(_10442.y)), 0).w, _10444), mix(texelFetch(tex11, ivec2(int(_10446.x), int(_10446.y)), 0).w, texelFetch(tex11, ivec2(int(_10448.x), int(_10448.y)), 0).w, _10444), _10438.y);
                                        if (_10137 > _10132)
                                        {
                                            _9878 = max(_9893 + ((_9894 - _9893) * clamp((-_10132) / (_10137 - _10132), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9878 = _9894;
                                        }
                                        _9884 = _9878;
                                        break;
                                    }
                                }
                                bool _10157 = _10061 <= 0.0;
                                if (_9877)
                                {
                                    _9896 = _10157;
                                }
                                else
                                {
                                    _9896 = false;
                                }
                                _9877 = _9896;
                                _9878 = _10340;
                                _9874 = _10157;
                            }
                            if (_9877)
                            {
                                _9881 = _9884;
                            }
                            _9876 = _9890;
                            _9879 = _9885;
                            _9880 = _9884;
                            _9882++;
                            continue;
                        }
                        if (_9884 < 0.0)
                        {
                            float _10507 = _9814.z;
                            float _10508 = _9946.z - _10507;
                            float _10501;
                            if (abs(_10508) > 9.9999997473787516355514526367188e-05)
                            {
                                _10501 = clamp(((1.0 / mix(_9971, _10284.z, _9881)) - _10507) / _10508, 0.0, 1.0);
                            }
                            else
                            {
                                _10501 = _9881;
                            }
                            float _10518 = _10501 * _9875;
                            _19829 = _10518;
                            _19789 = _19825;
                            _19790 = _19826;
                            _19791 = _19827;
                            _19792 = _19828;
                            _19793 = _10518;
                            break;
                        }
                        vec2 _19854 = mix(_9958, _10284.xy, vec2(_9884));
                        float _19855 = 1.0 / mix(_9971, _10284.z, _9884);
                        float _10525 = _9814.z;
                        float _10526 = _9946.z - _10525;
                        float _10519;
                        if (abs(_10526) > 9.9999997473787516355514526367188e-05)
                        {
                            _10519 = clamp(((1.0 / mix(_9971, _10284.z, _9884)) - _10525) / _10526, 0.0, 1.0);
                        }
                        else
                        {
                            _10519 = _9884;
                        }
                        float _10536 = _10519 * _9875;
                        float _19856 = _10536;
                        float _19858 = _10536;
                        vec2 _10203 = min(_19854 - SceneWater_1.gWaterSsr.viewport.xy, _9956 - _19854) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9885 = clamp(min(_10203.x, _10203.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9885 = 1.0;
                        }
                        _19789 = _19854;
                        _19790 = _19855;
                        _19791 = _19856;
                        _19792 = ((_9885 * clamp((_9929 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19856 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9746));
                        _19793 = _19858;
                        break;
                    } while(false);
                    vec3 _19755;
                    bool _19756;
                    do
                    {
                        vec3 _19768 = _9182;
                        bool _19769 = false;
                        if (_19791 > 0.0)
                        {
                            vec3 _10550 = (_9438 + (_9182 * _19791)) - SceneWater_1.gWaterProbe.xyz;
                            float _10551 = length(_10550);
                            if (_10551 > 0.5)
                            {
                                vec3 _10555 = _10550 / vec3(_10551);
                                _19768 = _10555;
                                _19755 = _10555;
                                _19756 = _19769;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10583;
                            do
                            {
                                vec3 _10584 = _9438;
                                int _10593 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10593 == 1)
                                {
                                    vec3 _10603 = _10584;
                                    vec2 _10609 = abs(_10603.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10614 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10609.x, _10609.y));
                                    if (_10614 <= 0.0)
                                    {
                                        _10583 = _9182;
                                        break;
                                    }
                                    vec3 _10619 = _10584;
                                    _10619.z = clamp(_10619.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10584 = _10619;
                                    float _10585;
                                    if (abs(_9182.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10585 = _9182.x;
                                    }
                                    else
                                    {
                                        _10585 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10586;
                                    if (abs(_9182.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10586 = _9182.y;
                                    }
                                    else
                                    {
                                        _10586 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10587;
                                    if (abs(_9182.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10587 = _9182.z;
                                    }
                                    else
                                    {
                                        _10587 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10644 = _10585;
                                    vec3 _10647 = vec3(_10644, _10586, _10587);
                                    vec3 _10654 = max((SceneWater_1.gWaterBoxMax.xyz - _10584) / _10647, (SceneWater_1.gWaterBoxMin.xyz - _10584) / _10647);
                                    float _10659 = min(_10654.x, min(_10654.y, _10654.z));
                                    if (_10659 <= 0.0)
                                    {
                                        _10583 = _9182;
                                        break;
                                    }
                                    vec3 _10667 = normalize((_10584 + (_9182 * _10659)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9182.z > 0.0)
                                    {
                                        _10585 = _10614 * clamp((_10667.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10585 = _10614;
                                    }
                                    _10583 = normalize(mix(_9182, _10667, vec3(_10585)));
                                    break;
                                }
                                if (_10593 == 2)
                                {
                                    vec3 _10691;
                                    do
                                    {
                                        vec3 _10695 = _10584 - SceneWater_1.gWaterProbe.xyz;
                                        float _10696 = dot(_10695, _9182);
                                        float _10699 = dot(_10695, _10695) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10699 >= 0.0)
                                        {
                                            _10691 = _9182;
                                            break;
                                        }
                                        _10691 = normalize(_10695 + (_9182 * ((-_10696) + sqrt(max((_10696 * _10696) - _10699, 0.0)))));
                                        break;
                                    } while(false);
                                    _10583 = _10691;
                                    break;
                                }
                                _10583 = _9182;
                                break;
                            } while(false);
                            _19768 = _10583;
                            _19755 = _10583;
                            _19756 = _19769;
                            break;
                        }
                        _10714 = false;
                        vec3 _10540;
                        bool _10715;
                        do
                        {
                            _10540 = _9182;
                            float _10865 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10729 = _9438 - SceneWater_1.gWaterProbe.xyz;
                            float _10731 = max(length(_10729), 0.5);
                            float _10716;
                            if (length(_10729) > 0.5)
                            {
                                _10716 = length(_10729) - textureLod(tex10, vec3(_10729.xzy), 0.0).w;
                            }
                            else
                            {
                                _10716 = -1.0;
                            }
                            float _10717;
                            if (_19793 > 0.0)
                            {
                                vec3 _10743 = _10729 + (_9182 * _19793);
                                vec3 _10896 = vec3(_10743.xzy);
                                vec3 _10898;
                                do
                                {
                                    vec3 _10902 = abs(_10896);
                                    float _10903 = _10902.x;
                                    float _10904 = _10902.y;
                                    float _10907 = max(_10903, max(_10904, _10902.z));
                                    vec3 _10909 = _10896 / vec3(_10907);
                                    vec3 _10924 = (((min(floor(((_10909 * 0.5) + vec3(0.5)) * _10865), vec3(_10865 - 1.0)) + vec3(0.5)) / vec3(_10865)) * 2.0) - vec3(1.0);
                                    if (_10903 >= _10907)
                                    {
                                        _10898 = vec3(_10909.x, _10924.yz);
                                        break;
                                    }
                                    if (_10904 >= _10907)
                                    {
                                        _10898 = vec3(_10924.x, _10909.y, _10924.z);
                                        break;
                                    }
                                    _10898 = vec3(_10924.xy, _10909.z);
                                    break;
                                } while(false);
                                _10716 = _19793;
                                _10717 = length(_10743) - textureLod(tex10, _10898, 0.0).w;
                            }
                            else
                            {
                                float _10740 = _10716;
                                _10716 = 0.0;
                                _10717 = _10740;
                            }
                            int _10718 = 1;
                            bool _10719;
                            float _10724;
                            vec3 _10962;
                            vec3 _11026;
                            for (;;)
                            {
                                bool _10748_ladder_break = false;
                                do
                                {
                                    if (!(_10718 <= 12))
                                    {
                                        _10748_ladder_break = true;
                                        break;
                                    }
                                    float _10757 = float(_10718) * 0.07916666567325592041015625;
                                    float _10760 = (_10731 * _10757) / (1.0 - _10757);
                                    if (_10760 <= _10716)
                                    {
                                        break;
                                    }
                                    vec3 _10766 = _10729 + (_9182 * _10760);
                                    vec3 _10960 = vec3(_10766.xzy);
                                    do
                                    {
                                        vec3 _10966 = abs(_10960);
                                        float _10967 = _10966.x;
                                        float _10968 = _10966.y;
                                        float _10971 = max(_10967, max(_10968, _10966.z));
                                        vec3 _10973 = _10960 / vec3(_10971);
                                        vec3 _10988 = (((min(floor(((_10973 * 0.5) + vec3(0.5)) * _10865), vec3(_10865 - 1.0)) + vec3(0.5)) / vec3(_10865)) * 2.0) - vec3(1.0);
                                        if (_10967 >= _10971)
                                        {
                                            _10962 = vec3(_10973.x, _10988.yz);
                                            break;
                                        }
                                        if (_10968 >= _10971)
                                        {
                                            _10962 = vec3(_10988.x, _10973.y, _10988.z);
                                            break;
                                        }
                                        _10962 = vec3(_10988.xy, _10973.z);
                                        break;
                                    } while(false);
                                    float _10954 = length(_10766) - textureLod(tex10, _10962, 0.0).w;
                                    if (_10954 >= 0.0)
                                    {
                                        _10719 = _10717 < 0.0;
                                    }
                                    else
                                    {
                                        _10719 = false;
                                    }
                                    if (_10719)
                                    {
                                        float _10720 = _10716;
                                        float _10721 = _10760;
                                        float _10722 = _10954;
                                        int _10723 = 0;
                                        for (;;)
                                        {
                                            if (!(_10723 < 5))
                                            {
                                                break;
                                            }
                                            float _10786 = _10721;
                                            float _10788 = (_10720 + _10786) * 0.5;
                                            vec3 _10790 = _10729 + (_9182 * _10788);
                                            vec3 _11024 = vec3(_10790.xzy);
                                            do
                                            {
                                                vec3 _11030 = abs(_11024);
                                                float _11031 = _11030.x;
                                                float _11032 = _11030.y;
                                                float _11035 = max(_11031, max(_11032, _11030.z));
                                                vec3 _11037 = _11024 / vec3(_11035);
                                                vec3 _11052 = (((min(floor(((_11037 * 0.5) + vec3(0.5)) * _10865), vec3(_10865 - 1.0)) + vec3(0.5)) / vec3(_10865)) * 2.0) - vec3(1.0);
                                                if (_11031 >= _11035)
                                                {
                                                    _11026 = vec3(_11037.x, _11052.yz);
                                                    break;
                                                }
                                                if (_11032 >= _11035)
                                                {
                                                    _11026 = vec3(_11052.x, _11037.y, _11052.z);
                                                    break;
                                                }
                                                _11026 = vec3(_11052.xy, _11037.z);
                                                break;
                                            } while(false);
                                            float _11018 = length(_10790) - textureLod(tex10, _11026, 0.0).w;
                                            if (_11018 >= 0.0)
                                            {
                                                _10721 = _10788;
                                                _10722 = _11018;
                                            }
                                            else
                                            {
                                                _10720 = _10788;
                                            }
                                            _10723++;
                                            continue;
                                        }
                                        vec3 _10804 = _10729 + (_9182 * _10721);
                                        if (_10722 <= ((0.5 + ((length(_10804) * 12.0) / _10865)) + (_10721 - _10720)))
                                        {
                                            vec3 _10819 = _10729 + (_9182 * _10720);
                                            float _11081 = length(_10819) - textureLod(tex10, vec3(_10819.xzy), 0.0).w;
                                            float _11096 = length(_10804) - textureLod(tex10, vec3(_10804.xzy), 0.0).w;
                                            if (_11096 > _11081)
                                            {
                                                _10724 = max(_10720 + ((_10721 - _10720) * clamp((-_11081) / (_11096 - _11081), -1.0, 2.0)), 0.5 * _10721);
                                            }
                                            else
                                            {
                                                _10724 = _10721;
                                            }
                                            _10540 = _10729 + (_9182 * _10724);
                                            _10714 = true;
                                            _10715 = true;
                                            _10748_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10716 = _10760;
                                    _10717 = _10954;
                                    break;
                                } while(false);
                                if (_10748_ladder_break)
                                {
                                    break;
                                }
                                _10718++;
                                continue;
                            }
                            if (_10714)
                            {
                                break;
                            }
                            _10714 = true;
                            _10715 = false;
                            break;
                        } while(false);
                        if (_10715)
                        {
                            vec3 _10570 = normalize(_10540);
                            _19768 = _10570;
                            _19755 = _10570;
                            _19756 = _19769;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19769 = true;
                            vec3 _11104;
                            do
                            {
                                vec3 _11108 = _9438 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11109 = dot(_11108, _9182);
                                float _11112 = dot(_11108, _11108) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11112 >= 0.0)
                                {
                                    _11104 = _9182;
                                    break;
                                }
                                _11104 = normalize(_11108 + (_9182 * ((-_11109) + sqrt(max((_11109 * _11109) - _11112, 0.0)))));
                                break;
                            } while(false);
                            _19768 = _11104;
                        }
                        _19755 = _19768;
                        _19756 = _19769;
                        break;
                    } while(false);
                    vec3 _11132 = vec3(_19755.xzy);
                    float _11147 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11149;
                    do
                    {
                        if (_19756)
                        {
                            _11149 = textureLod(tex14, _11132, _11147);
                            break;
                        }
                        _11149 = textureLod(tex10, _11132, _11147);
                        break;
                    } while(false);
                    vec3 _9183;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11169 = vec2(max(_9746, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19728 = _9182;
                        vec3 _19729 = _9215;
                        vec2 _19732 = _11169 * _11169;
                        vec3 _11176 = _9215 - (_9182 * dot(_9215, _9182));
                        float _11177 = length(_11176);
                        vec3 _11164;
                        if (_11177 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9182.z) < 0.89999997615814208984375)
                            {
                                _11164 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11164 = vec3(1.0, 0.0, 0.0);
                            }
                            _11164 = normalize(cross(cross(_9182, _11164), _9182));
                        }
                        else
                        {
                            _11164 = _11176 / vec3(_11177);
                        }
                        vec3 _11198 = cross(_9182, _11164);
                        int _9184 = 0;
                        _9183 = _11149.xyz;
                        vec3 _11208;
                        bool _11209;
                        vec3 _11210;
                        for (;;)
                        {
                            if (!(_9184 < 32))
                            {
                                break;
                            }
                            if (_9184 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11215 = SceneWater_1.gWaterLights.data[_9184].xyz - _9438;
                                float _11216 = length(_11215);
                                if (_11216 < 0.00999999977648258209228515625)
                                {
                                    _11208 = vec3(0.0);
                                    break;
                                }
                                vec3 _11221 = _11215 / vec3(_11216);
                                float _11223 = dot(_11221, _19728);
                                float _11227 = clamp(dot(_11221, _19729) * 20.0, 0.0, 1.0);
                                if (_11223 < 0.001000000047497451305389404296875)
                                {
                                    _11209 = true;
                                }
                                else
                                {
                                    _11209 = _11227 <= 0.0;
                                }
                                if (_11209)
                                {
                                    _11208 = vec3(0.0);
                                    break;
                                }
                                float _11239 = atan(SceneWater_1.gWaterLights.data[_9184].w / max(_11216, 5.0));
                                float _11240 = _11239 * _11239;
                                vec2 _11243 = _19732 + vec2(_11240);
                                vec2 _11250 = vec2(dot(_11221, _11198), dot(_11221, _11164)) / vec2(_11223);
                                float _11251 = _11250.x;
                                float _11253 = _11243.x;
                                float _11256 = _11250.y;
                                float _11258 = _11243.y;
                                float _11260 = (1.0 + ((_11251 * _11251) / _11253)) + ((_11256 * _11256) / _11258);
                                vec3 _11271 = SceneWater_1.gWaterLightColors.data[_9184].xyz * ((_11240 * _11227) / (((((sqrt(_11253 * _11258) * _11260) * _11260) * _11223) * _11223) * _11223));
                                if (max(_11271.x, max(_11271.y, _11271.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11208 = vec3(0.0);
                                    break;
                                }
                                vec3 _11280 = SceneWater_1.gWaterLights.data[_9184].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11281 = length(_11280);
                                if (_11281 > 0.00999999977648258209228515625)
                                {
                                    _11210 = _11271 * clamp(((textureLod(tex10, vec3((_11280 / vec3(_11281)).xzy), 0.0).w - _11281) / max(SceneWater_1.gWaterLightColors.data[_9184].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11210 = _11271;
                                }
                                _11208 = _11210;
                                break;
                            } while(false);
                            _9184++;
                            _9183 += _11208;
                            continue;
                        }
                    }
                    else
                    {
                        _9183 = _11149.xyz;
                    }
                    vec4 _11328;
                    do
                    {
                        if (_19792 <= 0.0)
                        {
                            _11328 = vec4(0.0);
                            break;
                        }
                        float _11345 = ((_9746 * SceneWater_1.gWaterSsr.fade.y) * _19791) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19790, 0.0500000007450580596923828125)));
                        vec3 _11329;
                        if (false)
                        {
                            float _11361 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11370 = clamp(log2(max(max(_11345, _11345 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11330 = 0;
                            _11329 = vec3(0.0);
                            vec3 _11627;
                            float _11782;
                            float _11799;
                            float _11816;
                            for (;;)
                            {
                                if (!(_11330 < 4))
                                {
                                    break;
                                }
                                vec2 _11391 = vec2(_19789.x, clamp(_19789.y + ((((float(_11330) + _9852) * 0.5) - 1.0) * _11345), SceneWater_1.gWaterSsr.viewport.y, _11361));
                                _11626 = false;
                                do
                                {
                                    float _11640 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19790, 0.0500000007450580596923828125)));
                                    vec2 _11643 = _11391 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11628 = 0;
                                    float _11629 = _11370;
                                    float _11630 = 1.0;
                                    vec3 _11631 = vec3(0.0);
                                    vec2 _11645 = _11391 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11628 < 8))
                                        {
                                            break;
                                        }
                                        if (_11629 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11659 = _11629;
                                        vec4 _11660 = textureLod(tex11, _11643, _11659);
                                        float _11787 = (0.25 + (0.0500000007450580596923828125 * _19790)) + (exp2(_11659) * _11640);
                                        float _11789 = abs(_11660.w - _19790);
                                        if (_11789 < (2.0 * _11787))
                                        {
                                            _11782 = clamp(2.0 - (_11789 / _11787), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11782 = 0.0;
                                        }
                                        float _11667 = _11630;
                                        float _11668 = _11782 * _11667;
                                        vec3 _11672 = _11631 + (_11660.xyz * _11668);
                                        float _11674 = _11667 - _11668;
                                        if (_11674 <= 0.001000000047497451305389404296875)
                                        {
                                            _11626 = true;
                                            _11627 = _11672;
                                            break;
                                        }
                                        _11628++;
                                        _11629 -= 1.0;
                                        _11630 = _11674;
                                        _11631 = _11672;
                                        continue;
                                    }
                                    if (_11626)
                                    {
                                        break;
                                    }
                                    vec4 _11689 = textureLod(tex11, _11643, 0.0);
                                    vec4 _11632 = _11689;
                                    float _11804 = (0.25 + (0.0500000007450580596923828125 * _19790)) + _11640;
                                    float _11806 = abs(_11689.w - _19790);
                                    if (_11806 < (2.0 * _11804))
                                    {
                                        _11799 = clamp(2.0 - (_11806 / _11804), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11799 = 0.0;
                                    }
                                    if (_11799 < 1.0)
                                    {
                                        vec2 _11695 = floor(_11645);
                                        vec2 _11696 = _11645 - _11695;
                                        int _11633 = 0;
                                        vec3 _11635 = vec3(0.0);
                                        float _11634 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11633 < 4))
                                            {
                                                break;
                                            }
                                            int _11705 = _11633;
                                            vec2 _11711 = vec2(float(_11705 & 1), float(_11705 >> 1));
                                            vec2 _11714 = (_11695 + _11711) + vec2(0.5);
                                            vec4 _11722 = texelFetch(tex11, ivec2(int(_11714.x), int(_11714.y)), 0);
                                            vec2 _11726 = mix(vec2(1.0) - _11696, _11696, _11711);
                                            float _11821 = (0.25 + (0.0500000007450580596923828125 * _19790)) + _11640;
                                            float _11823 = abs(_11722.w - _19790);
                                            if (_11823 < (2.0 * _11821))
                                            {
                                                _11816 = clamp(2.0 - (_11823 / _11821), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11816 = 0.0;
                                            }
                                            float _11732 = (_11726.x * _11726.y) * _11816;
                                            _11633++;
                                            _11635 += (_11722.xyz * _11732);
                                            _11634 += _11732;
                                            continue;
                                        }
                                        if (_11634 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11752 = _11632;
                                            vec3 _11755 = mix(_11635 / vec3(_11634), _11752.xyz, vec3(_11799));
                                            vec4 _20406 = _11752;
                                            _20406.x = _11755.x;
                                            _20406.y = _11755.y;
                                            _20406.z = _11755.z;
                                            _11632 = _20406;
                                        }
                                    }
                                    _11626 = true;
                                    _11627 = _11631 + (_11632.xyz * _11630);
                                    break;
                                } while(false);
                                _11330++;
                                _11329 += _11627;
                                continue;
                            }
                            _11329 *= vec3(0.25);
                        }
                        else
                        {
                            _11419 = false;
                            vec3 _11420;
                            do
                            {
                                float _11433 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19790, 0.0500000007450580596923828125)));
                                vec2 _11436 = _19789 / SceneWater_1.gWaterSsr.target.xy;
                                int _11421 = 0;
                                float _11422 = clamp(log2(max(_11345, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11423 = 1.0;
                                vec3 _11424 = vec3(0.0);
                                vec2 _11438 = _19789 - vec2(0.5);
                                float _11575;
                                for (;;)
                                {
                                    if (!(_11421 < 8))
                                    {
                                        break;
                                    }
                                    if (_11422 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11452 = _11422;
                                    vec4 _11453 = textureLod(tex11, _11436, _11452);
                                    float _11580 = (0.25 + (0.0500000007450580596923828125 * _19790)) + (exp2(_11452) * _11433);
                                    float _11582 = abs(_11453.w - _19790);
                                    if (_11582 < (2.0 * _11580))
                                    {
                                        _11575 = clamp(2.0 - (_11582 / _11580), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11575 = 0.0;
                                    }
                                    float _11460 = _11423;
                                    float _11461 = _11575 * _11460;
                                    vec3 _11465 = _11424 + (_11453.xyz * _11461);
                                    float _11467 = _11460 - _11461;
                                    if (_11467 <= 0.001000000047497451305389404296875)
                                    {
                                        _11419 = true;
                                        _11420 = _11465;
                                        break;
                                    }
                                    _11421++;
                                    _11422 -= 1.0;
                                    _11423 = _11467;
                                    _11424 = _11465;
                                    continue;
                                }
                                if (_11419)
                                {
                                    break;
                                }
                                vec4 _11482 = textureLod(tex11, _11436, 0.0);
                                vec4 _11425 = _11482;
                                float _11597 = (0.25 + (0.0500000007450580596923828125 * _19790)) + _11433;
                                float _11599 = abs(_11482.w - _19790);
                                float _11592;
                                if (_11599 < (2.0 * _11597))
                                {
                                    _11592 = clamp(2.0 - (_11599 / _11597), 0.0, 1.0);
                                }
                                else
                                {
                                    _11592 = 0.0;
                                }
                                if (_11592 < 1.0)
                                {
                                    vec2 _11488 = floor(_11438);
                                    vec2 _11489 = _11438 - _11488;
                                    int _11426 = 0;
                                    vec3 _11428 = vec3(0.0);
                                    float _11427 = 0.0;
                                    float _11609;
                                    for (;;)
                                    {
                                        if (!(_11426 < 4))
                                        {
                                            break;
                                        }
                                        int _11498 = _11426;
                                        vec2 _11504 = vec2(float(_11498 & 1), float(_11498 >> 1));
                                        vec2 _11507 = (_11488 + _11504) + vec2(0.5);
                                        vec4 _11515 = texelFetch(tex11, ivec2(int(_11507.x), int(_11507.y)), 0);
                                        vec2 _11519 = mix(vec2(1.0) - _11489, _11489, _11504);
                                        float _11614 = (0.25 + (0.0500000007450580596923828125 * _19790)) + _11433;
                                        float _11616 = abs(_11515.w - _19790);
                                        if (_11616 < (2.0 * _11614))
                                        {
                                            _11609 = clamp(2.0 - (_11616 / _11614), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11609 = 0.0;
                                        }
                                        float _11525 = (_11519.x * _11519.y) * _11609;
                                        _11426++;
                                        _11428 += (_11515.xyz * _11525);
                                        _11427 += _11525;
                                        continue;
                                    }
                                    if (_11427 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11545 = _11425;
                                        vec3 _11548 = mix(_11428 / vec3(_11427), _11545.xyz, vec3(_11592));
                                        vec4 _20400 = _11545;
                                        _20400.x = _11548.x;
                                        _20400.y = _11548.y;
                                        _20400.z = _11548.z;
                                        _11425 = _20400;
                                    }
                                }
                                _11419 = true;
                                _11420 = _11424 + (_11425.xyz * _11423);
                                break;
                            } while(false);
                            _11329 = _11420;
                        }
                        _11328 = vec4(_11329, _19792);
                        break;
                    } while(false);
                    vec3 _11852;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11852 = _11328.xyz * _11328.w;
                            break;
                        }
                        _11852 = mix(_9183, _11328.xyz, vec3(_11328.w));
                        break;
                    } while(false);
                    float _9346 = 1.0 - clamp(dot(_9236, _9207), 0.0, 1.0);
                    float _9347 = _9346 * _9346;
                    float _9185;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9185 = 1.0;
                    }
                    else
                    {
                        _9185 = _5452.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9347) * _9347) * _9346), SceneWater_1.gWaterParams.y);
                    }
                    _5454 = max(_11852 - vec3(1.0), vec3(0.0)) * _9185;
                    vec3 _11908 = clamp(_11852, vec3(0.0), vec3(1.0));
                    vec3 _11876 = _11908 * 12.9200000762939453125;
                    vec3 _11880 = (pow(_11908, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11870;
                    if (_11908.x <= 0.003130800090730190277099609375)
                    {
                        _11870 = _11876.x;
                    }
                    else
                    {
                        _11870 = _11880.x;
                    }
                    float _11871;
                    if (_11908.y <= 0.003130800090730190277099609375)
                    {
                        _11871 = _11876.y;
                    }
                    else
                    {
                        _11871 = _11880.y;
                    }
                    float _11872;
                    if (_11908.z <= 0.003130800090730190277099609375)
                    {
                        _11872 = _11876.z;
                    }
                    else
                    {
                        _11872 = _11880.z;
                    }
                    _5452 = vec4(vec3(_11870, _11871, _11872), _9185);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6231 == 3)
                {
                    vec3 _11909;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11909 = vNormal.xyz;
                    }
                    else
                    {
                        _11909 = _5467;
                    }
                    if (dot(_11909, vView.xyz) > 0.0)
                    {
                        _11909 = -_11909;
                    }
                    vec3 _12113 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12149 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12153 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12157 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12158 = cross(_12153, _12157);
                    vec3 _12167 = vec3(dot(_12113, _12158), dot(_12113, cross(_12157, _12149)), dot(_12113, cross(_12149, _12153))) / vec3(dot(_12149, _12158));
                    vec3 _11934 = -vView.xyz;
                    vec3 _12258 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12262 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12266 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12267 = cross(_12262, _12266);
                    vec3 _11936 = normalize(vec3(dot(_11934, _12267), dot(_11934, cross(_12266, _12258)), dot(_11934, cross(_12258, _12262))) / vec3(dot(_12258, _12267)));
                    vec3 _12367 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12371 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12375 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12376 = cross(_12371, _12375);
                    vec3 _11939 = normalize(vec3(dot(_11909, _12376), dot(_11909, cross(_12375, _12367)), dot(_11909, cross(_12367, _12371))) / vec3(dot(_12367, _12376)));
                    vec3 _11944 = normalize(vec3(_11939.xy * 0.00999999977648258209228515625, _11939.z));
                    vec3 _11910;
                    if (abs(_11944.z) < 0.89999997615814208984375)
                    {
                        _11910 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11910 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11953 = normalize(cross(_11910, _11944));
                    vec2 _11957 = _6218 * SceneWater_1.gWaterParams.x;
                    vec3 _11965 = normalize((_11944 + (_11953 * _11957.x)) + (cross(_11944, _11953) * _11957.y));
                    vec3 _11967 = reflect(-_11936, _11965);
                    float _11968 = dot(_11967, _11944);
                    vec3 _11911;
                    if (_11968 < 0.0)
                    {
                        _11911 = normalize(_11967 - (_11944 * (2.0 * _11968)));
                    }
                    else
                    {
                        _11911 = _11967;
                    }
                    float _12475 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12496 = vec4(_12167, 1.0);
                    vec3 _12504 = vec3(dot(_12496, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12496, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12496, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12543 = _12504 + (vec3(dot(_11944, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11944, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11944, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12504.z))));
                    vec3 _11992 = normalize(vec3(dot(_11911, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11911, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11911, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12581 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19531;
                    float _19532;
                    float _19533;
                    float _19534;
                    float _19535;
                    do
                    {
                        vec2 _19567 = vec2(0.0);
                        float _19568 = 0.0;
                        float _19569 = 0.0;
                        float _19570 = 0.0;
                        float _19571 = 0.0;
                        bool _12603;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12603 = true;
                        }
                        else
                        {
                            _12603 = _12475 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12603)
                        {
                            _12603 = true;
                        }
                        else
                        {
                            _12603 = _12543.z <= 0.0500000007450580596923828125;
                        }
                        if (_12603)
                        {
                            _19531 = _19567;
                            _19532 = _19568;
                            _19533 = _19569;
                            _19534 = _19570;
                            _19535 = _19571;
                            break;
                        }
                        float _12658 = _11992.z;
                        float _12604;
                        if (_12658 < 0.0)
                        {
                            _12604 = min(SceneWater_1.gWaterSsr.params.z, (_12543.z - 0.0500000007450580596923828125) / (-_12658));
                        }
                        else
                        {
                            _12604 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12604 <= 0.0)
                        {
                            _19531 = _19567;
                            _19532 = _19568;
                            _19533 = _19569;
                            _19534 = _19570;
                            _19535 = _19571;
                            break;
                        }
                        vec3 _12675 = _12543 + (_11992 * _12604);
                        float _12964 = _12543.z;
                        vec3 _12985 = vec3((((vec2(((_12543.x * SceneWater_1.gWaterSsr.projection.x) / _12964) + SceneWater_1.gWaterSsr.projection.z, -(((_12543.y * SceneWater_1.gWaterSsr.projection.y) / _12964) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12964);
                        float _12992 = _12675.z;
                        vec3 _13013 = vec3((((vec2(((_12675.x * SceneWater_1.gWaterSsr.projection.x) / _12992) + SceneWater_1.gWaterSsr.projection.z, -(((_12675.y * SceneWater_1.gWaterSsr.projection.y) / _12992) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12992);
                        vec2 _12685 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12687 = _12985.xy;
                        vec2 _12688 = _13013.xy - _12687;
                        float _12689 = length(_12688);
                        float _13017 = _12688.x;
                        float _13014;
                        if (_13017 > 0.0)
                        {
                            _13014 = min(1.0, (_12685.x - _12985.x) / _13017);
                        }
                        else
                        {
                            if (_13017 < 0.0)
                            {
                                _13014 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _12985.x) / _13017);
                            }
                            else
                            {
                                _13014 = 1.0;
                            }
                        }
                        float _13036 = _12688.y;
                        if (_13036 > 0.0)
                        {
                            _13014 = min(_13014, (_12685.y - _12985.y) / _13036);
                        }
                        else
                        {
                            if (_13036 < 0.0)
                            {
                                _13014 = min(_13014, (SceneWater_1.gWaterSsr.viewport.y - _12985.y) / _13036);
                            }
                        }
                        float _13057 = max(_13014, 0.0);
                        if ((_12689 * _13057) < 1.5)
                        {
                            _19531 = _19567;
                            _19532 = _19568;
                            _19533 = _19569;
                            _19534 = _19570;
                            _19535 = _19571;
                            break;
                        }
                        int _12698 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12607 = -1.0;
                        _12603 = true;
                        bool _12605 = false;
                        float _12608 = _12543.z;
                        float _12609 = 0.0;
                        bool _12606 = true;
                        float _12610 = 0.0;
                        int _12611 = 0;
                        int _12612 = 0;
                        float _12700 = _12985.z;
                        float _12705 = float(_12698);
                        float _12709 = _13013.z - _12700;
                        float _12613;
                        float _12614;
                        bool _12615;
                        bool _12616;
                        bool _12617;
                        bool _12618;
                        bool _12619;
                        bool _12620;
                        bool _12621;
                        bool _12625;
                        float _12626;
                        float _12627;
                        for (;;)
                        {
                            if (!(_12611 < 128))
                            {
                                _12613 = -1.0;
                                break;
                            }
                            if (_12612 >= _12698)
                            {
                                _12613 = -1.0;
                                break;
                            }
                            float _12728 = (((float(_12612) + 1.0) - _12581) / _12705) * _13057;
                            float _12730 = 1.0 / mix(_12700, _13013.z, _12728);
                            float _12733 = (_12607 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12603)
                            {
                                _12615 = !_12605;
                            }
                            else
                            {
                                _12615 = false;
                            }
                            if (_12615)
                            {
                                _12616 = _12607 > 0.0;
                            }
                            else
                            {
                                _12616 = false;
                            }
                            if (_12616)
                            {
                                _12617 = _12608 < _12733;
                            }
                            else
                            {
                                _12617 = false;
                            }
                            if (_12617)
                            {
                                _12618 = _12733 < _12730;
                            }
                            else
                            {
                                _12618 = false;
                            }
                            if (_12618)
                            {
                                float _12763 = ((1.0 / _12733) - _12700) / _12709;
                                if (_12763 > _12609)
                                {
                                    _12619 = _12763 < _12728;
                                }
                                else
                                {
                                    _12619 = false;
                                }
                                if (_12619)
                                {
                                    _12613 = _12763;
                                    _12614 = _12733;
                                }
                                else
                                {
                                    _12613 = _12728;
                                    _12614 = _12730;
                                }
                            }
                            else
                            {
                                _12619 = _12618;
                                _12613 = _12728;
                                _12614 = _12730;
                            }
                            if (!_12619)
                            {
                                _12612++;
                            }
                            if ((_12613 * _12689) >= 1.5)
                            {
                                float _12785 = _12613;
                                vec2 _12787 = mix(_12687, _13013.xy, vec2(_12785));
                                vec4 _13067 = texelFetch(tex11, ivec2(int(_12787.x), int(_12787.y)), 0);
                                float _13069 = _13067.w;
                                float _12790 = _12614 - _13069;
                                if (_12790 > 0.0)
                                {
                                    _12620 = _12603;
                                }
                                else
                                {
                                    _12620 = false;
                                }
                                if (_12620)
                                {
                                    _12621 = _12790 < (SceneWater_1.gWaterSsr.params.y + abs(_12614 - _12608));
                                }
                                else
                                {
                                    _12621 = false;
                                }
                                if (_12621)
                                {
                                    float _12622 = _12609;
                                    float _12623 = _12613;
                                    int _12624 = 0;
                                    for (;;)
                                    {
                                        if (!(_12624 < 5))
                                        {
                                            break;
                                        }
                                        float _12821 = (_12622 + _12623) * 0.5;
                                        vec2 _12825 = mix(_12687, _13013.xy, vec2(_12821));
                                        if ((1.0 / mix(_12700, _13013.z, _12821)) > texelFetch(tex11, ivec2(int(_12825.x), int(_12825.y)), 0).w)
                                        {
                                            _12626 = _12622;
                                            _12627 = _12821;
                                        }
                                        else
                                        {
                                            _12626 = _12821;
                                            _12627 = _12623;
                                        }
                                        _12622 = _12626;
                                        _12623 = _12627;
                                        _12624++;
                                        continue;
                                    }
                                    float _12843 = 1.0 / mix(_12700, _13013.z, _12622);
                                    float _12846 = 1.0 / mix(_12700, _13013.z, _12623);
                                    vec2 _12851 = mix(_12687, _13013.xy, vec2(_12623));
                                    if ((_12846 - texelFetch(tex11, ivec2(int(_12851.x), int(_12851.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12846 - _12843)))
                                    {
                                        vec2 _13097 = mix(_12687, _13013.xy, vec2(_12622)) - vec2(0.5);
                                        vec2 _13098 = floor(_13097);
                                        vec2 _13099 = _13097 - _13098;
                                        vec2 _13101 = _13098 + vec2(0.5);
                                        vec2 _13103 = _13098 + vec2(1.5, 0.5);
                                        float _13105 = _13099.x;
                                        vec2 _13107 = _13098 + vec2(0.5, 1.5);
                                        vec2 _13109 = _13098 + vec2(1.5);
                                        float _12861 = _12843 - mix(mix(texelFetch(tex11, ivec2(int(_13101.x), int(_13101.y)), 0).w, texelFetch(tex11, ivec2(int(_13103.x), int(_13103.y)), 0).w, _13105), mix(texelFetch(tex11, ivec2(int(_13107.x), int(_13107.y)), 0).w, texelFetch(tex11, ivec2(int(_13109.x), int(_13109.y)), 0).w, _13105), _13099.y);
                                        vec2 _13165 = mix(_12687, _13013.xy, vec2(_12623)) - vec2(0.5);
                                        vec2 _13166 = floor(_13165);
                                        vec2 _13167 = _13165 - _13166;
                                        vec2 _13169 = _13166 + vec2(0.5);
                                        vec2 _13171 = _13166 + vec2(1.5, 0.5);
                                        float _13173 = _13167.x;
                                        vec2 _13175 = _13166 + vec2(0.5, 1.5);
                                        vec2 _13177 = _13166 + vec2(1.5);
                                        float _12866 = _12846 - mix(mix(texelFetch(tex11, ivec2(int(_13169.x), int(_13169.y)), 0).w, texelFetch(tex11, ivec2(int(_13171.x), int(_13171.y)), 0).w, _13173), mix(texelFetch(tex11, ivec2(int(_13175.x), int(_13175.y)), 0).w, texelFetch(tex11, ivec2(int(_13177.x), int(_13177.y)), 0).w, _13173), _13167.y);
                                        if (_12866 > _12861)
                                        {
                                            _12607 = max(_12622 + ((_12623 - _12622) * clamp((-_12861) / (_12866 - _12861), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12607 = _12623;
                                        }
                                        _12613 = _12607;
                                        break;
                                    }
                                }
                                bool _12886 = _12790 <= 0.0;
                                if (_12606)
                                {
                                    _12625 = _12886;
                                }
                                else
                                {
                                    _12625 = false;
                                }
                                _12606 = _12625;
                                _12607 = _13069;
                                _12603 = _12886;
                            }
                            if (_12606)
                            {
                                _12610 = _12613;
                            }
                            _12605 = _12619;
                            _12608 = _12614;
                            _12609 = _12613;
                            _12611++;
                            continue;
                        }
                        if (_12613 < 0.0)
                        {
                            float _13236 = _12543.z;
                            float _13237 = _12675.z - _13236;
                            float _13230;
                            if (abs(_13237) > 9.9999997473787516355514526367188e-05)
                            {
                                _13230 = clamp(((1.0 / mix(_12700, _13013.z, _12610)) - _13236) / _13237, 0.0, 1.0);
                            }
                            else
                            {
                                _13230 = _12610;
                            }
                            float _13247 = _13230 * _12604;
                            _19571 = _13247;
                            _19531 = _19567;
                            _19532 = _19568;
                            _19533 = _19569;
                            _19534 = _19570;
                            _19535 = _13247;
                            break;
                        }
                        vec2 _19596 = mix(_12687, _13013.xy, vec2(_12613));
                        float _19597 = 1.0 / mix(_12700, _13013.z, _12613);
                        float _13254 = _12543.z;
                        float _13255 = _12675.z - _13254;
                        float _13248;
                        if (abs(_13255) > 9.9999997473787516355514526367188e-05)
                        {
                            _13248 = clamp(((1.0 / mix(_12700, _13013.z, _12613)) - _13254) / _13255, 0.0, 1.0);
                        }
                        else
                        {
                            _13248 = _12613;
                        }
                        float _13265 = _13248 * _12604;
                        float _19598 = _13265;
                        float _19600 = _13265;
                        vec2 _12932 = min(_19596 - SceneWater_1.gWaterSsr.viewport.xy, _12685 - _19596) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12614 = clamp(min(_12932.x, _12932.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12614 = 1.0;
                        }
                        _19531 = _19596;
                        _19532 = _19597;
                        _19533 = _19598;
                        _19534 = ((_12614 * clamp((_12658 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19598 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12475));
                        _19535 = _19600;
                        break;
                    } while(false);
                    vec3 _19497;
                    bool _19498;
                    do
                    {
                        vec3 _19510 = _11911;
                        bool _19511 = false;
                        if (_19533 > 0.0)
                        {
                            vec3 _13279 = (_12167 + (_11911 * _19533)) - SceneWater_1.gWaterProbe.xyz;
                            float _13280 = length(_13279);
                            if (_13280 > 0.5)
                            {
                                vec3 _13284 = _13279 / vec3(_13280);
                                _19510 = _13284;
                                _19497 = _13284;
                                _19498 = _19511;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13312;
                            do
                            {
                                vec3 _13313 = _12167;
                                int _13322 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13322 == 1)
                                {
                                    vec3 _13332 = _13313;
                                    vec2 _13338 = abs(_13332.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13343 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13338.x, _13338.y));
                                    if (_13343 <= 0.0)
                                    {
                                        _13312 = _11911;
                                        break;
                                    }
                                    vec3 _13348 = _13313;
                                    _13348.z = clamp(_13348.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13313 = _13348;
                                    float _13314;
                                    if (abs(_11911.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13314 = _11911.x;
                                    }
                                    else
                                    {
                                        _13314 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13315;
                                    if (abs(_11911.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13315 = _11911.y;
                                    }
                                    else
                                    {
                                        _13315 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13316;
                                    if (abs(_11911.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13316 = _11911.z;
                                    }
                                    else
                                    {
                                        _13316 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13373 = _13314;
                                    vec3 _13376 = vec3(_13373, _13315, _13316);
                                    vec3 _13383 = max((SceneWater_1.gWaterBoxMax.xyz - _13313) / _13376, (SceneWater_1.gWaterBoxMin.xyz - _13313) / _13376);
                                    float _13388 = min(_13383.x, min(_13383.y, _13383.z));
                                    if (_13388 <= 0.0)
                                    {
                                        _13312 = _11911;
                                        break;
                                    }
                                    vec3 _13396 = normalize((_13313 + (_11911 * _13388)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11911.z > 0.0)
                                    {
                                        _13314 = _13343 * clamp((_13396.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13314 = _13343;
                                    }
                                    _13312 = normalize(mix(_11911, _13396, vec3(_13314)));
                                    break;
                                }
                                if (_13322 == 2)
                                {
                                    vec3 _13420;
                                    do
                                    {
                                        vec3 _13424 = _13313 - SceneWater_1.gWaterProbe.xyz;
                                        float _13425 = dot(_13424, _11911);
                                        float _13428 = dot(_13424, _13424) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13428 >= 0.0)
                                        {
                                            _13420 = _11911;
                                            break;
                                        }
                                        _13420 = normalize(_13424 + (_11911 * ((-_13425) + sqrt(max((_13425 * _13425) - _13428, 0.0)))));
                                        break;
                                    } while(false);
                                    _13312 = _13420;
                                    break;
                                }
                                _13312 = _11911;
                                break;
                            } while(false);
                            _19510 = _13312;
                            _19497 = _13312;
                            _19498 = _19511;
                            break;
                        }
                        _13443 = false;
                        vec3 _13269;
                        bool _13444;
                        do
                        {
                            _13269 = _11911;
                            float _13594 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13458 = _12167 - SceneWater_1.gWaterProbe.xyz;
                            float _13460 = max(length(_13458), 0.5);
                            float _13445;
                            if (length(_13458) > 0.5)
                            {
                                _13445 = length(_13458) - textureLod(tex10, vec3(_13458.xzy), 0.0).w;
                            }
                            else
                            {
                                _13445 = -1.0;
                            }
                            float _13446;
                            if (_19535 > 0.0)
                            {
                                vec3 _13472 = _13458 + (_11911 * _19535);
                                vec3 _13625 = vec3(_13472.xzy);
                                vec3 _13627;
                                do
                                {
                                    vec3 _13631 = abs(_13625);
                                    float _13632 = _13631.x;
                                    float _13633 = _13631.y;
                                    float _13636 = max(_13632, max(_13633, _13631.z));
                                    vec3 _13638 = _13625 / vec3(_13636);
                                    vec3 _13653 = (((min(floor(((_13638 * 0.5) + vec3(0.5)) * _13594), vec3(_13594 - 1.0)) + vec3(0.5)) / vec3(_13594)) * 2.0) - vec3(1.0);
                                    if (_13632 >= _13636)
                                    {
                                        _13627 = vec3(_13638.x, _13653.yz);
                                        break;
                                    }
                                    if (_13633 >= _13636)
                                    {
                                        _13627 = vec3(_13653.x, _13638.y, _13653.z);
                                        break;
                                    }
                                    _13627 = vec3(_13653.xy, _13638.z);
                                    break;
                                } while(false);
                                _13445 = _19535;
                                _13446 = length(_13472) - textureLod(tex10, _13627, 0.0).w;
                            }
                            else
                            {
                                float _13469 = _13445;
                                _13445 = 0.0;
                                _13446 = _13469;
                            }
                            int _13447 = 1;
                            bool _13448;
                            float _13453;
                            vec3 _13691;
                            vec3 _13755;
                            for (;;)
                            {
                                bool _13477_ladder_break = false;
                                do
                                {
                                    if (!(_13447 <= 12))
                                    {
                                        _13477_ladder_break = true;
                                        break;
                                    }
                                    float _13486 = float(_13447) * 0.07916666567325592041015625;
                                    float _13489 = (_13460 * _13486) / (1.0 - _13486);
                                    if (_13489 <= _13445)
                                    {
                                        break;
                                    }
                                    vec3 _13495 = _13458 + (_11911 * _13489);
                                    vec3 _13689 = vec3(_13495.xzy);
                                    do
                                    {
                                        vec3 _13695 = abs(_13689);
                                        float _13696 = _13695.x;
                                        float _13697 = _13695.y;
                                        float _13700 = max(_13696, max(_13697, _13695.z));
                                        vec3 _13702 = _13689 / vec3(_13700);
                                        vec3 _13717 = (((min(floor(((_13702 * 0.5) + vec3(0.5)) * _13594), vec3(_13594 - 1.0)) + vec3(0.5)) / vec3(_13594)) * 2.0) - vec3(1.0);
                                        if (_13696 >= _13700)
                                        {
                                            _13691 = vec3(_13702.x, _13717.yz);
                                            break;
                                        }
                                        if (_13697 >= _13700)
                                        {
                                            _13691 = vec3(_13717.x, _13702.y, _13717.z);
                                            break;
                                        }
                                        _13691 = vec3(_13717.xy, _13702.z);
                                        break;
                                    } while(false);
                                    float _13683 = length(_13495) - textureLod(tex10, _13691, 0.0).w;
                                    if (_13683 >= 0.0)
                                    {
                                        _13448 = _13446 < 0.0;
                                    }
                                    else
                                    {
                                        _13448 = false;
                                    }
                                    if (_13448)
                                    {
                                        float _13449 = _13445;
                                        float _13450 = _13489;
                                        float _13451 = _13683;
                                        int _13452 = 0;
                                        for (;;)
                                        {
                                            if (!(_13452 < 5))
                                            {
                                                break;
                                            }
                                            float _13515 = _13450;
                                            float _13517 = (_13449 + _13515) * 0.5;
                                            vec3 _13519 = _13458 + (_11911 * _13517);
                                            vec3 _13753 = vec3(_13519.xzy);
                                            do
                                            {
                                                vec3 _13759 = abs(_13753);
                                                float _13760 = _13759.x;
                                                float _13761 = _13759.y;
                                                float _13764 = max(_13760, max(_13761, _13759.z));
                                                vec3 _13766 = _13753 / vec3(_13764);
                                                vec3 _13781 = (((min(floor(((_13766 * 0.5) + vec3(0.5)) * _13594), vec3(_13594 - 1.0)) + vec3(0.5)) / vec3(_13594)) * 2.0) - vec3(1.0);
                                                if (_13760 >= _13764)
                                                {
                                                    _13755 = vec3(_13766.x, _13781.yz);
                                                    break;
                                                }
                                                if (_13761 >= _13764)
                                                {
                                                    _13755 = vec3(_13781.x, _13766.y, _13781.z);
                                                    break;
                                                }
                                                _13755 = vec3(_13781.xy, _13766.z);
                                                break;
                                            } while(false);
                                            float _13747 = length(_13519) - textureLod(tex10, _13755, 0.0).w;
                                            if (_13747 >= 0.0)
                                            {
                                                _13450 = _13517;
                                                _13451 = _13747;
                                            }
                                            else
                                            {
                                                _13449 = _13517;
                                            }
                                            _13452++;
                                            continue;
                                        }
                                        vec3 _13533 = _13458 + (_11911 * _13450);
                                        if (_13451 <= ((0.5 + ((length(_13533) * 12.0) / _13594)) + (_13450 - _13449)))
                                        {
                                            vec3 _13548 = _13458 + (_11911 * _13449);
                                            float _13810 = length(_13548) - textureLod(tex10, vec3(_13548.xzy), 0.0).w;
                                            float _13825 = length(_13533) - textureLod(tex10, vec3(_13533.xzy), 0.0).w;
                                            if (_13825 > _13810)
                                            {
                                                _13453 = max(_13449 + ((_13450 - _13449) * clamp((-_13810) / (_13825 - _13810), -1.0, 2.0)), 0.5 * _13450);
                                            }
                                            else
                                            {
                                                _13453 = _13450;
                                            }
                                            _13269 = _13458 + (_11911 * _13453);
                                            _13443 = true;
                                            _13444 = true;
                                            _13477_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13445 = _13489;
                                    _13446 = _13683;
                                    break;
                                } while(false);
                                if (_13477_ladder_break)
                                {
                                    break;
                                }
                                _13447++;
                                continue;
                            }
                            if (_13443)
                            {
                                break;
                            }
                            _13443 = true;
                            _13444 = false;
                            break;
                        } while(false);
                        if (_13444)
                        {
                            vec3 _13299 = normalize(_13269);
                            _19510 = _13299;
                            _19497 = _13299;
                            _19498 = _19511;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19511 = true;
                            vec3 _13833;
                            do
                            {
                                vec3 _13837 = _12167 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13838 = dot(_13837, _11911);
                                float _13841 = dot(_13837, _13837) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13841 >= 0.0)
                                {
                                    _13833 = _11911;
                                    break;
                                }
                                _13833 = normalize(_13837 + (_11911 * ((-_13838) + sqrt(max((_13838 * _13838) - _13841, 0.0)))));
                                break;
                            } while(false);
                            _19510 = _13833;
                        }
                        _19497 = _19510;
                        _19498 = _19511;
                        break;
                    } while(false);
                    vec3 _13861 = vec3(_19497.xzy);
                    float _13876 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13878;
                    do
                    {
                        if (_19498)
                        {
                            _13878 = textureLod(tex14, _13861, _13876);
                            break;
                        }
                        _13878 = textureLod(tex10, _13861, _13876);
                        break;
                    } while(false);
                    vec3 _11912;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13898 = vec2(max(_12475, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19470 = _11911;
                        vec3 _19471 = _11944;
                        vec2 _19474 = _13898 * _13898;
                        vec3 _13905 = _11944 - (_11911 * dot(_11944, _11911));
                        float _13906 = length(_13905);
                        vec3 _13893;
                        if (_13906 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11911.z) < 0.89999997615814208984375)
                            {
                                _13893 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13893 = vec3(1.0, 0.0, 0.0);
                            }
                            _13893 = normalize(cross(cross(_11911, _13893), _11911));
                        }
                        else
                        {
                            _13893 = _13905 / vec3(_13906);
                        }
                        vec3 _13927 = cross(_11911, _13893);
                        int _11913 = 0;
                        _11912 = _13878.xyz;
                        vec3 _13937;
                        bool _13938;
                        vec3 _13939;
                        for (;;)
                        {
                            if (!(_11913 < 32))
                            {
                                break;
                            }
                            if (_11913 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13944 = SceneWater_1.gWaterLights.data[_11913].xyz - _12167;
                                float _13945 = length(_13944);
                                if (_13945 < 0.00999999977648258209228515625)
                                {
                                    _13937 = vec3(0.0);
                                    break;
                                }
                                vec3 _13950 = _13944 / vec3(_13945);
                                float _13952 = dot(_13950, _19470);
                                float _13956 = clamp(dot(_13950, _19471) * 20.0, 0.0, 1.0);
                                if (_13952 < 0.001000000047497451305389404296875)
                                {
                                    _13938 = true;
                                }
                                else
                                {
                                    _13938 = _13956 <= 0.0;
                                }
                                if (_13938)
                                {
                                    _13937 = vec3(0.0);
                                    break;
                                }
                                float _13968 = atan(SceneWater_1.gWaterLights.data[_11913].w / max(_13945, 5.0));
                                float _13969 = _13968 * _13968;
                                vec2 _13972 = _19474 + vec2(_13969);
                                vec2 _13979 = vec2(dot(_13950, _13927), dot(_13950, _13893)) / vec2(_13952);
                                float _13980 = _13979.x;
                                float _13982 = _13972.x;
                                float _13985 = _13979.y;
                                float _13987 = _13972.y;
                                float _13989 = (1.0 + ((_13980 * _13980) / _13982)) + ((_13985 * _13985) / _13987);
                                vec3 _14000 = SceneWater_1.gWaterLightColors.data[_11913].xyz * ((_13969 * _13956) / (((((sqrt(_13982 * _13987) * _13989) * _13989) * _13952) * _13952) * _13952));
                                if (max(_14000.x, max(_14000.y, _14000.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13937 = vec3(0.0);
                                    break;
                                }
                                vec3 _14009 = SceneWater_1.gWaterLights.data[_11913].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14010 = length(_14009);
                                if (_14010 > 0.00999999977648258209228515625)
                                {
                                    _13939 = _14000 * clamp(((textureLod(tex10, vec3((_14009 / vec3(_14010)).xzy), 0.0).w - _14010) / max(SceneWater_1.gWaterLightColors.data[_11913].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13939 = _14000;
                                }
                                _13937 = _13939;
                                break;
                            } while(false);
                            _11913++;
                            _11912 += _13937;
                            continue;
                        }
                    }
                    else
                    {
                        _11912 = _13878.xyz;
                    }
                    vec4 _14057;
                    do
                    {
                        if (_19534 <= 0.0)
                        {
                            _14057 = vec4(0.0);
                            break;
                        }
                        float _14074 = ((_12475 * SceneWater_1.gWaterSsr.fade.y) * _19533) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19532, 0.0500000007450580596923828125)));
                        vec3 _14058;
                        if (false)
                        {
                            float _14090 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14099 = clamp(log2(max(max(_14074, _14074 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14059 = 0;
                            _14058 = vec3(0.0);
                            vec3 _14356;
                            float _14511;
                            float _14528;
                            float _14545;
                            for (;;)
                            {
                                if (!(_14059 < 4))
                                {
                                    break;
                                }
                                vec2 _14120 = vec2(_19531.x, clamp(_19531.y + ((((float(_14059) + _12581) * 0.5) - 1.0) * _14074), SceneWater_1.gWaterSsr.viewport.y, _14090));
                                _14355 = false;
                                do
                                {
                                    float _14369 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19532, 0.0500000007450580596923828125)));
                                    vec2 _14372 = _14120 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14357 = 0;
                                    float _14358 = _14099;
                                    float _14359 = 1.0;
                                    vec3 _14360 = vec3(0.0);
                                    vec2 _14374 = _14120 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14357 < 8))
                                        {
                                            break;
                                        }
                                        if (_14358 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14388 = _14358;
                                        vec4 _14389 = textureLod(tex11, _14372, _14388);
                                        float _14516 = (0.25 + (0.0500000007450580596923828125 * _19532)) + (exp2(_14388) * _14369);
                                        float _14518 = abs(_14389.w - _19532);
                                        if (_14518 < (2.0 * _14516))
                                        {
                                            _14511 = clamp(2.0 - (_14518 / _14516), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14511 = 0.0;
                                        }
                                        float _14396 = _14359;
                                        float _14397 = _14511 * _14396;
                                        vec3 _14401 = _14360 + (_14389.xyz * _14397);
                                        float _14403 = _14396 - _14397;
                                        if (_14403 <= 0.001000000047497451305389404296875)
                                        {
                                            _14355 = true;
                                            _14356 = _14401;
                                            break;
                                        }
                                        _14357++;
                                        _14358 -= 1.0;
                                        _14359 = _14403;
                                        _14360 = _14401;
                                        continue;
                                    }
                                    if (_14355)
                                    {
                                        break;
                                    }
                                    vec4 _14418 = textureLod(tex11, _14372, 0.0);
                                    vec4 _14361 = _14418;
                                    float _14533 = (0.25 + (0.0500000007450580596923828125 * _19532)) + _14369;
                                    float _14535 = abs(_14418.w - _19532);
                                    if (_14535 < (2.0 * _14533))
                                    {
                                        _14528 = clamp(2.0 - (_14535 / _14533), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14528 = 0.0;
                                    }
                                    if (_14528 < 1.0)
                                    {
                                        vec2 _14424 = floor(_14374);
                                        vec2 _14425 = _14374 - _14424;
                                        int _14362 = 0;
                                        vec3 _14364 = vec3(0.0);
                                        float _14363 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14362 < 4))
                                            {
                                                break;
                                            }
                                            int _14434 = _14362;
                                            vec2 _14440 = vec2(float(_14434 & 1), float(_14434 >> 1));
                                            vec2 _14443 = (_14424 + _14440) + vec2(0.5);
                                            vec4 _14451 = texelFetch(tex11, ivec2(int(_14443.x), int(_14443.y)), 0);
                                            vec2 _14455 = mix(vec2(1.0) - _14425, _14425, _14440);
                                            float _14550 = (0.25 + (0.0500000007450580596923828125 * _19532)) + _14369;
                                            float _14552 = abs(_14451.w - _19532);
                                            if (_14552 < (2.0 * _14550))
                                            {
                                                _14545 = clamp(2.0 - (_14552 / _14550), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14545 = 0.0;
                                            }
                                            float _14461 = (_14455.x * _14455.y) * _14545;
                                            _14362++;
                                            _14364 += (_14451.xyz * _14461);
                                            _14363 += _14461;
                                            continue;
                                        }
                                        if (_14363 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14481 = _14361;
                                            vec3 _14484 = mix(_14364 / vec3(_14363), _14481.xyz, vec3(_14528));
                                            vec4 _20420 = _14481;
                                            _20420.x = _14484.x;
                                            _20420.y = _14484.y;
                                            _20420.z = _14484.z;
                                            _14361 = _20420;
                                        }
                                    }
                                    _14355 = true;
                                    _14356 = _14360 + (_14361.xyz * _14359);
                                    break;
                                } while(false);
                                _14059++;
                                _14058 += _14356;
                                continue;
                            }
                            _14058 *= vec3(0.25);
                        }
                        else
                        {
                            _14148 = false;
                            vec3 _14149;
                            do
                            {
                                float _14162 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19532, 0.0500000007450580596923828125)));
                                vec2 _14165 = _19531 / SceneWater_1.gWaterSsr.target.xy;
                                int _14150 = 0;
                                float _14151 = clamp(log2(max(_14074, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14152 = 1.0;
                                vec3 _14153 = vec3(0.0);
                                vec2 _14167 = _19531 - vec2(0.5);
                                float _14304;
                                for (;;)
                                {
                                    if (!(_14150 < 8))
                                    {
                                        break;
                                    }
                                    if (_14151 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14181 = _14151;
                                    vec4 _14182 = textureLod(tex11, _14165, _14181);
                                    float _14309 = (0.25 + (0.0500000007450580596923828125 * _19532)) + (exp2(_14181) * _14162);
                                    float _14311 = abs(_14182.w - _19532);
                                    if (_14311 < (2.0 * _14309))
                                    {
                                        _14304 = clamp(2.0 - (_14311 / _14309), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14304 = 0.0;
                                    }
                                    float _14189 = _14152;
                                    float _14190 = _14304 * _14189;
                                    vec3 _14194 = _14153 + (_14182.xyz * _14190);
                                    float _14196 = _14189 - _14190;
                                    if (_14196 <= 0.001000000047497451305389404296875)
                                    {
                                        _14148 = true;
                                        _14149 = _14194;
                                        break;
                                    }
                                    _14150++;
                                    _14151 -= 1.0;
                                    _14152 = _14196;
                                    _14153 = _14194;
                                    continue;
                                }
                                if (_14148)
                                {
                                    break;
                                }
                                vec4 _14211 = textureLod(tex11, _14165, 0.0);
                                vec4 _14154 = _14211;
                                float _14326 = (0.25 + (0.0500000007450580596923828125 * _19532)) + _14162;
                                float _14328 = abs(_14211.w - _19532);
                                float _14321;
                                if (_14328 < (2.0 * _14326))
                                {
                                    _14321 = clamp(2.0 - (_14328 / _14326), 0.0, 1.0);
                                }
                                else
                                {
                                    _14321 = 0.0;
                                }
                                if (_14321 < 1.0)
                                {
                                    vec2 _14217 = floor(_14167);
                                    vec2 _14218 = _14167 - _14217;
                                    int _14155 = 0;
                                    vec3 _14157 = vec3(0.0);
                                    float _14156 = 0.0;
                                    float _14338;
                                    for (;;)
                                    {
                                        if (!(_14155 < 4))
                                        {
                                            break;
                                        }
                                        int _14227 = _14155;
                                        vec2 _14233 = vec2(float(_14227 & 1), float(_14227 >> 1));
                                        vec2 _14236 = (_14217 + _14233) + vec2(0.5);
                                        vec4 _14244 = texelFetch(tex11, ivec2(int(_14236.x), int(_14236.y)), 0);
                                        vec2 _14248 = mix(vec2(1.0) - _14218, _14218, _14233);
                                        float _14343 = (0.25 + (0.0500000007450580596923828125 * _19532)) + _14162;
                                        float _14345 = abs(_14244.w - _19532);
                                        if (_14345 < (2.0 * _14343))
                                        {
                                            _14338 = clamp(2.0 - (_14345 / _14343), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14338 = 0.0;
                                        }
                                        float _14254 = (_14248.x * _14248.y) * _14338;
                                        _14155++;
                                        _14157 += (_14244.xyz * _14254);
                                        _14156 += _14254;
                                        continue;
                                    }
                                    if (_14156 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14274 = _14154;
                                        vec3 _14277 = mix(_14157 / vec3(_14156), _14274.xyz, vec3(_14321));
                                        vec4 _20414 = _14274;
                                        _20414.x = _14277.x;
                                        _20414.y = _14277.y;
                                        _20414.z = _14277.z;
                                        _14154 = _20414;
                                    }
                                }
                                _14148 = true;
                                _14149 = _14153 + (_14154.xyz * _14152);
                                break;
                            } while(false);
                            _14058 = _14149;
                        }
                        _14057 = vec4(_14058, _19534);
                        break;
                    } while(false);
                    vec3 _14581;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14581 = _14057.xyz * _14057.w;
                            break;
                        }
                        _14581 = mix(_11912, _14057.xyz, vec3(_14057.w));
                        break;
                    } while(false);
                    float _12075 = 1.0 - clamp(dot(_11965, _11936), 0.0, 1.0);
                    float _12076 = _12075 * _12075;
                    float _11914;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11914 = 1.0;
                    }
                    else
                    {
                        _11914 = _5453.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12076) * _12076) * _12075), SceneWater_1.gWaterParams.y);
                    }
                    _5454 = max(_14581 - vec3(1.0), vec3(0.0)) * _11914;
                    vec3 _14637 = clamp(_14581, vec3(0.0), vec3(1.0));
                    vec3 _14605 = _14637 * 12.9200000762939453125;
                    vec3 _14609 = (pow(_14637, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14599;
                    if (_14637.x <= 0.003130800090730190277099609375)
                    {
                        _14599 = _14605.x;
                    }
                    else
                    {
                        _14599 = _14609.x;
                    }
                    float _14600;
                    if (_14637.y <= 0.003130800090730190277099609375)
                    {
                        _14600 = _14605.y;
                    }
                    else
                    {
                        _14600 = _14609.y;
                    }
                    float _14601;
                    if (_14637.z <= 0.003130800090730190277099609375)
                    {
                        _14601 = _14605.z;
                    }
                    else
                    {
                        _14601 = _14609.z;
                    }
                    _5453 = vec4(vec3(_14599, _14600, _14601), _11914);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5445 = _203;
    }
    else
    {
        _5445 = vDiffuse;
    }
    vec4 _14638;
    if (STAGES > 0)
    {
        int _14678 = S0_COLOR_ARG1 & 15;
        vec4 _14675;
        if (_14678 == 0)
        {
            _14675 = _5445;
        }
        else
        {
            if (_14678 == 2)
            {
                _14675 = _5954;
            }
            else
            {
                if (_14678 == 3)
                {
                    _14675 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14675 = _5445;
                }
            }
        }
        int _14695 = S0_COLOR_ARG2 & 15;
        vec4 _14692;
        if (_14695 == 0)
        {
            _14692 = _5445;
        }
        else
        {
            if (_14695 == 2)
            {
                _14692 = _5954;
            }
            else
            {
                if (_14695 == 3)
                {
                    _14692 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14692 = _5445;
                }
            }
        }
        vec4 _14709;
        if (S0_COLOR_OP == 2)
        {
            _14709 = _14675;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14709 = _14692;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14709 = _14675 * _14692;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14709 = (_14675 * _14692) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14709 = _14675 + _14692;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14709 = mix(_14692, _14675, vec4(_5954.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14709 = mix(_14692, _14675, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14709 = mix(_14692, _14675, vec4(_5445.w));
                                    }
                                    else
                                    {
                                        _14709 = _5445;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14761 = S0_ALPHA_ARG1 & 15;
        vec4 _14758;
        if (_14761 == 0)
        {
            _14758 = _5445;
        }
        else
        {
            if (_14761 == 2)
            {
                _14758 = _5954;
            }
            else
            {
                if (_14761 == 3)
                {
                    _14758 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14758 = _5445;
                }
            }
        }
        int _14778 = S0_ALPHA_ARG2 & 15;
        vec4 _14775;
        if (_14778 == 0)
        {
            _14775 = _5445;
        }
        else
        {
            if (_14778 == 2)
            {
                _14775 = _5954;
            }
            else
            {
                if (_14778 == 3)
                {
                    _14775 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14775 = _5445;
                }
            }
        }
        vec4 _14792;
        if (S0_ALPHA_OP == 2)
        {
            _14792 = _14758;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14792 = _14775;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14792 = _14758 * _14775;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14792 = (_14758 * _14775) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14792 = _14758 + _14775;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14792 = mix(_14775, _14758, vec4(_5954.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14792 = mix(_14775, _14758, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14792 = mix(_14775, _14758, vec4(_5445.w));
                                    }
                                    else
                                    {
                                        _14792 = _5445;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14638 = vec4(_14709.xyz, _14792.w);
    }
    else
    {
        _14638 = _5445;
    }
    if (STAGES > 1)
    {
        int _14855 = S1_COLOR_ARG1 & 15;
        vec4 _14852;
        if (_14855 == 0)
        {
            _14852 = _5445;
        }
        else
        {
            if (_14855 == 2)
            {
                _14852 = _5451;
            }
            else
            {
                if (_14855 == 3)
                {
                    _14852 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14852 = _14638;
                }
            }
        }
        int _14872 = S1_COLOR_ARG2 & 15;
        vec4 _14869;
        if (_14872 == 0)
        {
            _14869 = _5445;
        }
        else
        {
            if (_14872 == 2)
            {
                _14869 = _5451;
            }
            else
            {
                if (_14872 == 3)
                {
                    _14869 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14869 = _14638;
                }
            }
        }
        vec4 _14886;
        if (S1_COLOR_OP == 2)
        {
            _14886 = _14852;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14886 = _14869;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14886 = _14852 * _14869;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14886 = (_14852 * _14869) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14886 = _14852 + _14869;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14886 = mix(_14869, _14852, vec4(_5451.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14886 = mix(_14869, _14852, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14886 = mix(_14869, _14852, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _14886 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14938 = S1_ALPHA_ARG1 & 15;
        vec4 _14935;
        if (_14938 == 0)
        {
            _14935 = _5445;
        }
        else
        {
            if (_14938 == 2)
            {
                _14935 = _5451;
            }
            else
            {
                if (_14938 == 3)
                {
                    _14935 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14935 = _14638;
                }
            }
        }
        int _14955 = S1_ALPHA_ARG2 & 15;
        vec4 _14952;
        if (_14955 == 0)
        {
            _14952 = _5445;
        }
        else
        {
            if (_14955 == 2)
            {
                _14952 = _5451;
            }
            else
            {
                if (_14955 == 3)
                {
                    _14952 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14952 = _14638;
                }
            }
        }
        vec4 _14969;
        if (S1_ALPHA_OP == 2)
        {
            _14969 = _14935;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _14969 = _14952;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _14969 = _14935 * _14952;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _14969 = (_14935 * _14952) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _14969 = _14935 + _14952;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _14969 = mix(_14952, _14935, vec4(_5451.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _14969 = mix(_14952, _14935, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _14969 = mix(_14952, _14935, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _14969 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14638 = vec4(_14886.xyz, _14969.w);
    }
    if (STAGES > 2)
    {
        int _15032 = S2_COLOR_ARG1 & 15;
        vec4 _15029;
        if (_15032 == 0)
        {
            _15029 = _5445;
        }
        else
        {
            if (_15032 == 2)
            {
                _15029 = _5452;
            }
            else
            {
                if (_15032 == 3)
                {
                    _15029 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15029 = _14638;
                }
            }
        }
        int _15049 = S2_COLOR_ARG2 & 15;
        vec4 _15046;
        if (_15049 == 0)
        {
            _15046 = _5445;
        }
        else
        {
            if (_15049 == 2)
            {
                _15046 = _5452;
            }
            else
            {
                if (_15049 == 3)
                {
                    _15046 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15046 = _14638;
                }
            }
        }
        vec4 _15063;
        if (S2_COLOR_OP == 2)
        {
            _15063 = _15029;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15063 = _15046;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15063 = _15029 * _15046;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15063 = (_15029 * _15046) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15063 = _15029 + _15046;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15063 = mix(_15046, _15029, vec4(_5452.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15063 = mix(_15046, _15029, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15063 = mix(_15046, _15029, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _15063 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15115 = S2_ALPHA_ARG1 & 15;
        vec4 _15112;
        if (_15115 == 0)
        {
            _15112 = _5445;
        }
        else
        {
            if (_15115 == 2)
            {
                _15112 = _5452;
            }
            else
            {
                if (_15115 == 3)
                {
                    _15112 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15112 = _14638;
                }
            }
        }
        int _15132 = S2_ALPHA_ARG2 & 15;
        vec4 _15129;
        if (_15132 == 0)
        {
            _15129 = _5445;
        }
        else
        {
            if (_15132 == 2)
            {
                _15129 = _5452;
            }
            else
            {
                if (_15132 == 3)
                {
                    _15129 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15129 = _14638;
                }
            }
        }
        vec4 _15146;
        if (S2_ALPHA_OP == 2)
        {
            _15146 = _15112;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15146 = _15129;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15146 = _15112 * _15129;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15146 = (_15112 * _15129) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15146 = _15112 + _15129;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15146 = mix(_15129, _15112, vec4(_5452.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15146 = mix(_15129, _15112, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15146 = mix(_15129, _15112, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _15146 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14638 = vec4(_15063.xyz, _15146.w);
    }
    if (STAGES > 3)
    {
        int _15209 = S3_COLOR_ARG1 & 15;
        vec4 _15206;
        if (_15209 == 0)
        {
            _15206 = _5445;
        }
        else
        {
            if (_15209 == 2)
            {
                _15206 = _5453;
            }
            else
            {
                if (_15209 == 3)
                {
                    _15206 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15206 = _14638;
                }
            }
        }
        int _15226 = S3_COLOR_ARG2 & 15;
        vec4 _15223;
        if (_15226 == 0)
        {
            _15223 = _5445;
        }
        else
        {
            if (_15226 == 2)
            {
                _15223 = _5453;
            }
            else
            {
                if (_15226 == 3)
                {
                    _15223 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15223 = _14638;
                }
            }
        }
        vec4 _15240;
        if (S3_COLOR_OP == 2)
        {
            _15240 = _15206;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15240 = _15223;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15240 = _15206 * _15223;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15240 = (_15206 * _15223) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15240 = _15206 + _15223;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15240 = mix(_15223, _15206, vec4(_5453.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15240 = mix(_15223, _15206, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15240 = mix(_15223, _15206, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _15240 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15292 = S3_ALPHA_ARG1 & 15;
        vec4 _15289;
        if (_15292 == 0)
        {
            _15289 = _5445;
        }
        else
        {
            if (_15292 == 2)
            {
                _15289 = _5453;
            }
            else
            {
                if (_15292 == 3)
                {
                    _15289 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15289 = _14638;
                }
            }
        }
        int _15309 = S3_ALPHA_ARG2 & 15;
        vec4 _15306;
        if (_15309 == 0)
        {
            _15306 = _5445;
        }
        else
        {
            if (_15309 == 2)
            {
                _15306 = _5453;
            }
            else
            {
                if (_15309 == 3)
                {
                    _15306 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15306 = _14638;
                }
            }
        }
        vec4 _15323;
        if (S3_ALPHA_OP == 2)
        {
            _15323 = _15289;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15323 = _15306;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15323 = _15289 * _15306;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15323 = (_15289 * _15306) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15323 = _15289 + _15306;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15323 = mix(_15306, _15289, vec4(_5453.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15323 = mix(_15306, _15289, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15323 = mix(_15306, _15289, vec4(_14638.w));
                                    }
                                    else
                                    {
                                        _15323 = _14638;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14638 = vec4(_15240.xyz, _15323.w);
    }
    vec4 _20207 = _14638;
    vec4 _20208 = _14638;
    vec4 _20209 = _14638;
    vec3 _20210 = _5454;
    if (lit)
    {
        vec4 _5643 = vec4(0.0, 0.0, 0.0, _5397);
        vec4 _15372;
        if (STAGES > 0)
        {
            int _15412 = S0_COLOR_ARG1 & 15;
            vec4 _15409;
            if (_15412 == 0)
            {
                _15409 = _5643;
            }
            else
            {
                if (_15412 == 2)
                {
                    _15409 = _5954;
                }
                else
                {
                    if (_15412 == 3)
                    {
                        _15409 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15409 = _5643;
                    }
                }
            }
            int _15429 = S0_COLOR_ARG2 & 15;
            vec4 _15426;
            if (_15429 == 0)
            {
                _15426 = _5643;
            }
            else
            {
                if (_15429 == 2)
                {
                    _15426 = _5954;
                }
                else
                {
                    if (_15429 == 3)
                    {
                        _15426 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15426 = _5643;
                    }
                }
            }
            vec4 _15443;
            if (S0_COLOR_OP == 2)
            {
                _15443 = _15409;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15443 = _15426;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15443 = _15409 * _15426;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15443 = (_15409 * _15426) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15443 = _15409 + _15426;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15443 = mix(_15426, _15409, vec4(_5954.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15443 = mix(_15426, _15409, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15443 = mix(_15426, _15409, vec4(_5397));
                                        }
                                        else
                                        {
                                            _15443 = _5643;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15495 = S0_ALPHA_ARG1 & 15;
            vec4 _15492;
            if (_15495 == 0)
            {
                _15492 = _5643;
            }
            else
            {
                if (_15495 == 2)
                {
                    _15492 = _5954;
                }
                else
                {
                    if (_15495 == 3)
                    {
                        _15492 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15492 = _5643;
                    }
                }
            }
            int _15512 = S0_ALPHA_ARG2 & 15;
            vec4 _15509;
            if (_15512 == 0)
            {
                _15509 = _5643;
            }
            else
            {
                if (_15512 == 2)
                {
                    _15509 = _5954;
                }
                else
                {
                    if (_15512 == 3)
                    {
                        _15509 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15509 = _5643;
                    }
                }
            }
            vec4 _15526;
            if (S0_ALPHA_OP == 2)
            {
                _15526 = _15492;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15526 = _15509;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15526 = _15492 * _15509;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15526 = (_15492 * _15509) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15526 = _15492 + _15509;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15526 = mix(_15509, _15492, vec4(_5954.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15526 = mix(_15509, _15492, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15526 = mix(_15509, _15492, vec4(_5397));
                                        }
                                        else
                                        {
                                            _15526 = _5643;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15372 = vec4(_15443.xyz, _15526.w);
        }
        else
        {
            _15372 = _5643;
        }
        if (STAGES > 1)
        {
            int _15589 = S1_COLOR_ARG1 & 15;
            vec4 _15586;
            if (_15589 == 0)
            {
                _15586 = _5643;
            }
            else
            {
                if (_15589 == 2)
                {
                    _15586 = _5451;
                }
                else
                {
                    if (_15589 == 3)
                    {
                        _15586 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15586 = _15372;
                    }
                }
            }
            int _15606 = S1_COLOR_ARG2 & 15;
            vec4 _15603;
            if (_15606 == 0)
            {
                _15603 = _5643;
            }
            else
            {
                if (_15606 == 2)
                {
                    _15603 = _5451;
                }
                else
                {
                    if (_15606 == 3)
                    {
                        _15603 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15603 = _15372;
                    }
                }
            }
            vec4 _15620;
            if (S1_COLOR_OP == 2)
            {
                _15620 = _15586;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15620 = _15603;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15620 = _15586 * _15603;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15620 = (_15586 * _15603) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15620 = _15586 + _15603;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15620 = mix(_15603, _15586, vec4(_5451.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15620 = mix(_15603, _15586, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15620 = mix(_15603, _15586, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _15620 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15672 = S1_ALPHA_ARG1 & 15;
            vec4 _15669;
            if (_15672 == 0)
            {
                _15669 = _5643;
            }
            else
            {
                if (_15672 == 2)
                {
                    _15669 = _5451;
                }
                else
                {
                    if (_15672 == 3)
                    {
                        _15669 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15669 = _15372;
                    }
                }
            }
            int _15689 = S1_ALPHA_ARG2 & 15;
            vec4 _15686;
            if (_15689 == 0)
            {
                _15686 = _5643;
            }
            else
            {
                if (_15689 == 2)
                {
                    _15686 = _5451;
                }
                else
                {
                    if (_15689 == 3)
                    {
                        _15686 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15686 = _15372;
                    }
                }
            }
            vec4 _15703;
            if (S1_ALPHA_OP == 2)
            {
                _15703 = _15669;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15703 = _15686;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15703 = _15669 * _15686;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15703 = (_15669 * _15686) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15703 = _15669 + _15686;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15703 = mix(_15686, _15669, vec4(_5451.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15703 = mix(_15686, _15669, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15703 = mix(_15686, _15669, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _15703 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15372 = vec4(_15620.xyz, _15703.w);
        }
        if (STAGES > 2)
        {
            int _15766 = S2_COLOR_ARG1 & 15;
            vec4 _15763;
            if (_15766 == 0)
            {
                _15763 = _5643;
            }
            else
            {
                if (_15766 == 2)
                {
                    _15763 = _5452;
                }
                else
                {
                    if (_15766 == 3)
                    {
                        _15763 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15763 = _15372;
                    }
                }
            }
            int _15783 = S2_COLOR_ARG2 & 15;
            vec4 _15780;
            if (_15783 == 0)
            {
                _15780 = _5643;
            }
            else
            {
                if (_15783 == 2)
                {
                    _15780 = _5452;
                }
                else
                {
                    if (_15783 == 3)
                    {
                        _15780 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15780 = _15372;
                    }
                }
            }
            vec4 _15797;
            if (S2_COLOR_OP == 2)
            {
                _15797 = _15763;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15797 = _15780;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15797 = _15763 * _15780;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15797 = (_15763 * _15780) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15797 = _15763 + _15780;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15797 = mix(_15780, _15763, vec4(_5452.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15797 = mix(_15780, _15763, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15797 = mix(_15780, _15763, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _15797 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15849 = S2_ALPHA_ARG1 & 15;
            vec4 _15846;
            if (_15849 == 0)
            {
                _15846 = _5643;
            }
            else
            {
                if (_15849 == 2)
                {
                    _15846 = _5452;
                }
                else
                {
                    if (_15849 == 3)
                    {
                        _15846 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15846 = _15372;
                    }
                }
            }
            int _15866 = S2_ALPHA_ARG2 & 15;
            vec4 _15863;
            if (_15866 == 0)
            {
                _15863 = _5643;
            }
            else
            {
                if (_15866 == 2)
                {
                    _15863 = _5452;
                }
                else
                {
                    if (_15866 == 3)
                    {
                        _15863 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15863 = _15372;
                    }
                }
            }
            vec4 _15880;
            if (S2_ALPHA_OP == 2)
            {
                _15880 = _15846;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15880 = _15863;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15880 = _15846 * _15863;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15880 = (_15846 * _15863) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15880 = _15846 + _15863;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15880 = mix(_15863, _15846, vec4(_5452.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15880 = mix(_15863, _15846, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15880 = mix(_15863, _15846, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _15880 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15372 = vec4(_15797.xyz, _15880.w);
        }
        if (STAGES > 3)
        {
            int _15943 = S3_COLOR_ARG1 & 15;
            vec4 _15940;
            if (_15943 == 0)
            {
                _15940 = _5643;
            }
            else
            {
                if (_15943 == 2)
                {
                    _15940 = _5453;
                }
                else
                {
                    if (_15943 == 3)
                    {
                        _15940 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15940 = _15372;
                    }
                }
            }
            int _15960 = S3_COLOR_ARG2 & 15;
            vec4 _15957;
            if (_15960 == 0)
            {
                _15957 = _5643;
            }
            else
            {
                if (_15960 == 2)
                {
                    _15957 = _5453;
                }
                else
                {
                    if (_15960 == 3)
                    {
                        _15957 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15957 = _15372;
                    }
                }
            }
            vec4 _15974;
            if (S3_COLOR_OP == 2)
            {
                _15974 = _15940;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15974 = _15957;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15974 = _15940 * _15957;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15974 = (_15940 * _15957) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15974 = _15940 + _15957;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15974 = mix(_15957, _15940, vec4(_5453.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15974 = mix(_15957, _15940, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15974 = mix(_15957, _15940, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _15974 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16026 = S3_ALPHA_ARG1 & 15;
            vec4 _16023;
            if (_16026 == 0)
            {
                _16023 = _5643;
            }
            else
            {
                if (_16026 == 2)
                {
                    _16023 = _5453;
                }
                else
                {
                    if (_16026 == 3)
                    {
                        _16023 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16023 = _15372;
                    }
                }
            }
            int _16043 = S3_ALPHA_ARG2 & 15;
            vec4 _16040;
            if (_16043 == 0)
            {
                _16040 = _5643;
            }
            else
            {
                if (_16043 == 2)
                {
                    _16040 = _5453;
                }
                else
                {
                    if (_16043 == 3)
                    {
                        _16040 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16040 = _15372;
                    }
                }
            }
            vec4 _16057;
            if (S3_ALPHA_OP == 2)
            {
                _16057 = _16023;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16057 = _16040;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16057 = _16023 * _16040;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16057 = (_16023 * _16040) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16057 = _16023 + _16040;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16057 = mix(_16040, _16023, vec4(_5453.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16057 = mix(_16040, _16023, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16057 = mix(_16040, _16023, vec4(_15372.w));
                                        }
                                        else
                                        {
                                            _16057 = _15372;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15372 = vec4(_15974.xyz, _16057.w);
        }
        _20208 = _15372;
        vec4 _16107;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16107 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5397);
                break;
            }
            _16107 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5397);
            break;
        } while(false);
        vec4 _16151;
        if (STAGES > 0)
        {
            int _16191 = S0_COLOR_ARG1 & 15;
            vec4 _16188;
            if (_16191 == 0)
            {
                _16188 = _16107;
            }
            else
            {
                if (_16191 == 2)
                {
                    _16188 = _5954;
                }
                else
                {
                    if (_16191 == 3)
                    {
                        _16188 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16188 = _16107;
                    }
                }
            }
            int _16208 = S0_COLOR_ARG2 & 15;
            vec4 _16205;
            if (_16208 == 0)
            {
                _16205 = _16107;
            }
            else
            {
                if (_16208 == 2)
                {
                    _16205 = _5954;
                }
                else
                {
                    if (_16208 == 3)
                    {
                        _16205 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16205 = _16107;
                    }
                }
            }
            vec4 _16222;
            if (S0_COLOR_OP == 2)
            {
                _16222 = _16188;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16222 = _16205;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16222 = _16188 * _16205;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16222 = (_16188 * _16205) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16222 = _16188 + _16205;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16222 = mix(_16205, _16188, vec4(_5954.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16222 = mix(_16205, _16188, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16222 = mix(_16205, _16188, vec4(_16107.w));
                                        }
                                        else
                                        {
                                            _16222 = _16107;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16274 = S0_ALPHA_ARG1 & 15;
            vec4 _16271;
            if (_16274 == 0)
            {
                _16271 = _16107;
            }
            else
            {
                if (_16274 == 2)
                {
                    _16271 = _5954;
                }
                else
                {
                    if (_16274 == 3)
                    {
                        _16271 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16271 = _16107;
                    }
                }
            }
            int _16291 = S0_ALPHA_ARG2 & 15;
            vec4 _16288;
            if (_16291 == 0)
            {
                _16288 = _16107;
            }
            else
            {
                if (_16291 == 2)
                {
                    _16288 = _5954;
                }
                else
                {
                    if (_16291 == 3)
                    {
                        _16288 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16288 = _16107;
                    }
                }
            }
            vec4 _16305;
            if (S0_ALPHA_OP == 2)
            {
                _16305 = _16271;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16305 = _16288;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16305 = _16271 * _16288;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16305 = (_16271 * _16288) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16305 = _16271 + _16288;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16305 = mix(_16288, _16271, vec4(_5954.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16305 = mix(_16288, _16271, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16305 = mix(_16288, _16271, vec4(_16107.w));
                                        }
                                        else
                                        {
                                            _16305 = _16107;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16151 = vec4(_16222.xyz, _16305.w);
        }
        else
        {
            _16151 = _16107;
        }
        if (STAGES > 1)
        {
            int _16368 = S1_COLOR_ARG1 & 15;
            vec4 _16365;
            if (_16368 == 0)
            {
                _16365 = _16107;
            }
            else
            {
                if (_16368 == 2)
                {
                    _16365 = _5451;
                }
                else
                {
                    if (_16368 == 3)
                    {
                        _16365 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16365 = _16151;
                    }
                }
            }
            int _16385 = S1_COLOR_ARG2 & 15;
            vec4 _16382;
            if (_16385 == 0)
            {
                _16382 = _16107;
            }
            else
            {
                if (_16385 == 2)
                {
                    _16382 = _5451;
                }
                else
                {
                    if (_16385 == 3)
                    {
                        _16382 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16382 = _16151;
                    }
                }
            }
            vec4 _16399;
            if (S1_COLOR_OP == 2)
            {
                _16399 = _16365;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16399 = _16382;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16399 = _16365 * _16382;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16399 = (_16365 * _16382) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16399 = _16365 + _16382;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16399 = mix(_16382, _16365, vec4(_5451.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16399 = mix(_16382, _16365, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16399 = mix(_16382, _16365, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16399 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16451 = S1_ALPHA_ARG1 & 15;
            vec4 _16448;
            if (_16451 == 0)
            {
                _16448 = _16107;
            }
            else
            {
                if (_16451 == 2)
                {
                    _16448 = _5451;
                }
                else
                {
                    if (_16451 == 3)
                    {
                        _16448 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16448 = _16151;
                    }
                }
            }
            int _16468 = S1_ALPHA_ARG2 & 15;
            vec4 _16465;
            if (_16468 == 0)
            {
                _16465 = _16107;
            }
            else
            {
                if (_16468 == 2)
                {
                    _16465 = _5451;
                }
                else
                {
                    if (_16468 == 3)
                    {
                        _16465 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16465 = _16151;
                    }
                }
            }
            vec4 _16482;
            if (S1_ALPHA_OP == 2)
            {
                _16482 = _16448;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16482 = _16465;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16482 = _16448 * _16465;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16482 = (_16448 * _16465) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16482 = _16448 + _16465;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16482 = mix(_16465, _16448, vec4(_5451.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16482 = mix(_16465, _16448, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16482 = mix(_16465, _16448, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16482 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16151 = vec4(_16399.xyz, _16482.w);
        }
        if (STAGES > 2)
        {
            int _16545 = S2_COLOR_ARG1 & 15;
            vec4 _16542;
            if (_16545 == 0)
            {
                _16542 = _16107;
            }
            else
            {
                if (_16545 == 2)
                {
                    _16542 = _5452;
                }
                else
                {
                    if (_16545 == 3)
                    {
                        _16542 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16542 = _16151;
                    }
                }
            }
            int _16562 = S2_COLOR_ARG2 & 15;
            vec4 _16559;
            if (_16562 == 0)
            {
                _16559 = _16107;
            }
            else
            {
                if (_16562 == 2)
                {
                    _16559 = _5452;
                }
                else
                {
                    if (_16562 == 3)
                    {
                        _16559 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16559 = _16151;
                    }
                }
            }
            vec4 _16576;
            if (S2_COLOR_OP == 2)
            {
                _16576 = _16542;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16576 = _16559;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16576 = _16542 * _16559;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16576 = (_16542 * _16559) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16576 = _16542 + _16559;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16576 = mix(_16559, _16542, vec4(_5452.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16576 = mix(_16559, _16542, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16576 = mix(_16559, _16542, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16576 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16628 = S2_ALPHA_ARG1 & 15;
            vec4 _16625;
            if (_16628 == 0)
            {
                _16625 = _16107;
            }
            else
            {
                if (_16628 == 2)
                {
                    _16625 = _5452;
                }
                else
                {
                    if (_16628 == 3)
                    {
                        _16625 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16625 = _16151;
                    }
                }
            }
            int _16645 = S2_ALPHA_ARG2 & 15;
            vec4 _16642;
            if (_16645 == 0)
            {
                _16642 = _16107;
            }
            else
            {
                if (_16645 == 2)
                {
                    _16642 = _5452;
                }
                else
                {
                    if (_16645 == 3)
                    {
                        _16642 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16642 = _16151;
                    }
                }
            }
            vec4 _16659;
            if (S2_ALPHA_OP == 2)
            {
                _16659 = _16625;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16659 = _16642;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16659 = _16625 * _16642;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16659 = (_16625 * _16642) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16659 = _16625 + _16642;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16659 = mix(_16642, _16625, vec4(_5452.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16659 = mix(_16642, _16625, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16659 = mix(_16642, _16625, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16659 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16151 = vec4(_16576.xyz, _16659.w);
        }
        if (STAGES > 3)
        {
            int _16722 = S3_COLOR_ARG1 & 15;
            vec4 _16719;
            if (_16722 == 0)
            {
                _16719 = _16107;
            }
            else
            {
                if (_16722 == 2)
                {
                    _16719 = _5453;
                }
                else
                {
                    if (_16722 == 3)
                    {
                        _16719 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16719 = _16151;
                    }
                }
            }
            int _16739 = S3_COLOR_ARG2 & 15;
            vec4 _16736;
            if (_16739 == 0)
            {
                _16736 = _16107;
            }
            else
            {
                if (_16739 == 2)
                {
                    _16736 = _5453;
                }
                else
                {
                    if (_16739 == 3)
                    {
                        _16736 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16736 = _16151;
                    }
                }
            }
            vec4 _16753;
            if (S3_COLOR_OP == 2)
            {
                _16753 = _16719;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16753 = _16736;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16753 = _16719 * _16736;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16753 = (_16719 * _16736) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16753 = _16719 + _16736;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16753 = mix(_16736, _16719, vec4(_5453.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16753 = mix(_16736, _16719, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16753 = mix(_16736, _16719, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16753 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16805 = S3_ALPHA_ARG1 & 15;
            vec4 _16802;
            if (_16805 == 0)
            {
                _16802 = _16107;
            }
            else
            {
                if (_16805 == 2)
                {
                    _16802 = _5453;
                }
                else
                {
                    if (_16805 == 3)
                    {
                        _16802 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16802 = _16151;
                    }
                }
            }
            int _16822 = S3_ALPHA_ARG2 & 15;
            vec4 _16819;
            if (_16822 == 0)
            {
                _16819 = _16107;
            }
            else
            {
                if (_16822 == 2)
                {
                    _16819 = _5453;
                }
                else
                {
                    if (_16822 == 3)
                    {
                        _16819 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16819 = _16151;
                    }
                }
            }
            vec4 _16836;
            if (S3_ALPHA_OP == 2)
            {
                _16836 = _16802;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16836 = _16819;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16836 = _16802 * _16819;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16836 = (_16802 * _16819) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16836 = _16802 + _16819;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16836 = mix(_16819, _16802, vec4(_5453.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16836 = mix(_16819, _16802, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16836 = mix(_16819, _16802, vec4(_16151.w));
                                        }
                                        else
                                        {
                                            _16836 = _16151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16151 = vec4(_16753.xyz, _16836.w);
        }
        _20209 = _16151;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20207.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20216 = _20207;
    vec4 _20217 = _20208;
    vec4 _20218 = _20209;
    vec3 _20219 = _20210;
    vec4 _16886;
    do
    {
        float _17046;
        if (vView.w != 0.0)
        {
            _17046 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17046 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17071 = clamp(_20216.xyz, vec3(0.0), vec3(1.0));
            vec3 _16909 = _17071 * clamp(_20216.w, 0.0, 1.0);
            vec3 _17077 = abs(_16909);
            vec3 _17079 = _17077 * vec3(0.077399380505084991455078125);
            vec3 _17084 = pow((_17077 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17072;
            if (_17077.x <= 0.040449999272823333740234375)
            {
                _17072 = _17079.x;
            }
            else
            {
                _17072 = _17084.x;
            }
            float _17073;
            if (_17077.y <= 0.040449999272823333740234375)
            {
                _17073 = _17079.y;
            }
            else
            {
                _17073 = _17084.y;
            }
            float _17074;
            if (_17077.z <= 0.040449999272823333740234375)
            {
                _17074 = _17079.z;
            }
            else
            {
                _17074 = _17084.z;
            }
            vec3 _17119 = abs(_17071);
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
            _16886 = vec4(min((vec3(ivec3(sign(_16909))) * vec3(_17072, _17073, _17074)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17071))) * vec3(_17114, _17115, _17116)) * _17046, 1.0);
            break;
        }
        vec3 _17158 = clamp(_20216.xyz, vec3(0.0), vec3(1.0));
        vec3 _17164 = abs(_17158);
        vec3 _17166 = _17164 * vec3(0.077399380505084991455078125);
        vec3 _17171 = pow((_17164 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17159;
        if (_17164.x <= 0.040449999272823333740234375)
        {
            _17159 = _17166.x;
        }
        else
        {
            _17159 = _17171.x;
        }
        float _17160;
        if (_17164.y <= 0.040449999272823333740234375)
        {
            _17160 = _17166.y;
        }
        else
        {
            _17160 = _17171.y;
        }
        float _17161;
        if (_17164.z <= 0.040449999272823333740234375)
        {
            _17161 = _17166.z;
        }
        else
        {
            _17161 = _17171.z;
        }
        vec3 _17200 = vec3(ivec3(sign(_17158))) * vec3(_17159, _17160, _17161);
        vec3 _16887;
        vec3 _16888;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17203 = clamp(_20217.xyz, vec3(0.0), vec3(1.0));
            vec3 _17209 = abs(_17203);
            vec3 _17211 = _17209 * vec3(0.077399380505084991455078125);
            vec3 _17216 = pow((_17209 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17204;
            if (_17209.x <= 0.040449999272823333740234375)
            {
                _17204 = _17211.x;
            }
            else
            {
                _17204 = _17216.x;
            }
            float _17205;
            if (_17209.y <= 0.040449999272823333740234375)
            {
                _17205 = _17211.y;
            }
            else
            {
                _17205 = _17216.y;
            }
            float _17206;
            if (_17209.z <= 0.040449999272823333740234375)
            {
                _17206 = _17211.z;
            }
            else
            {
                _17206 = _17216.z;
            }
            vec3 _17245 = vec3(ivec3(sign(_17203))) * vec3(_17204, _17205, _17206);
            vec3 _16938 = normalize(-vView.xyz);
            float _16942 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16889 = vec3(0.0);
            vec3 _16890 = vec3(0.0);
            float _16891 = 1.0;
            int _16892 = 0;
            vec3 _17248 = clamp(_20218.xyz, vec3(0.0), vec3(1.0));
            vec3 _17254 = abs(_17248);
            vec3 _17256 = _17254 * vec3(0.077399380505084991455078125);
            vec3 _17261 = pow((_17254 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17249;
            if (_17254.x <= 0.040449999272823333740234375)
            {
                _17249 = _17256.x;
            }
            else
            {
                _17249 = _17261.x;
            }
            float _17250;
            if (_17254.y <= 0.040449999272823333740234375)
            {
                _17250 = _17256.y;
            }
            else
            {
                _17250 = _17261.y;
            }
            float _17251;
            if (_17254.z <= 0.040449999272823333740234375)
            {
                _17251 = _17256.z;
            }
            else
            {
                _17251 = _17261.z;
            }
            vec3 _17290 = vec3(ivec3(sign(_17248))) * vec3(_17249, _17250, _17251);
            float _16893;
            float _17306;
            bool _17310;
            float _17311;
            float _17461;
            bool _17462;
            float _17491;
            bool _17504;
            bool _17506;
            float _17507;
            float _17599;
            bool _17618;
            int _17619;
            float _17620;
            float _17705;
            bool _17706;
            float _17750;
            bool _17751;
            float _17780;
            bool _17821;
            int _17822;
            float _17823;
            float _17908;
            bool _17909;
            float _17953;
            bool _17954;
            float _17983;
            float _18025;
            float _18042;
            bool _18043;
            float _18143;
            float _18165;
            float _18187;
            float _18209;
            float _18231;
            vec4 _18252;
            vec4 _18253;
            vec4 _18254;
            vec4 _18255;
            float _18454;
            float _18528;
            float _18550;
            float _18572;
            float _18589;
            bool _18590;
            float _18690;
            float _18712;
            float _18734;
            float _18756;
            float _18778;
            vec4 _18799;
            vec4 _18800;
            vec4 _18801;
            vec4 _18802;
            float _19001;
            float _19075;
            float _19097;
            float _19119;
            float _19120;
            vec3 _19121;
            vec2 _19349;
            float _19350;
            int _19351;
            float _19352;
            float _19353;
            vec2 _19376;
            float _19377;
            int _19378;
            float _19379;
            float _19380;
            vec4 _20229;
            float _20230;
            float _20231;
            vec4 _20250;
            float _20251;
            float _20252;
            for (;;)
            {
                if (!(_16892 < 10))
                {
                    break;
                }
                if (_16892 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16892].shadow.x > 0.5)
                {
                    do
                    {
                        int _17319 = int(SceneLights_1.gObjectLights.data[_16892].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16892].shadow.y <= 0.0)
                        {
                            _17306 = 1.0;
                            break;
                        }
                        float _17309 = 0.0;
                        if (_17319 == 16)
                        {
                            _17503 = false;
                            do
                            {
                                int _17515 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17309 = 0.0;
                                int _17505 = 0;
                                for (;;)
                                {
                                    bool _17523_ladder_break = false;
                                    do
                                    {
                                        if (!(_17505 < 4))
                                        {
                                            _17523_ladder_break = true;
                                            break;
                                        }
                                        if (_17505 >= _17515)
                                        {
                                            _17523_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17599 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17505].xyz);
                                        }
                                        else
                                        {
                                            _17599 = vView.z;
                                        }
                                        if (_17599 > DeferredShadows_1.gCascadeSplit[_17505])
                                        {
                                            _17506 = true;
                                        }
                                        else
                                        {
                                            int _17627 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17706 = true;
                                                }
                                                else
                                                {
                                                    _17706 = DeferredShadows_1.gCascadeTexel[_17505] <= 0.0;
                                                }
                                                if (_17706)
                                                {
                                                    _17705 = 1.0;
                                                    break;
                                                }
                                                _17705 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17505]);
                                                break;
                                            } while(false);
                                            if (_17627 >= 3)
                                            {
                                                _17618 = _17627 <= 5;
                                            }
                                            else
                                            {
                                                _17618 = false;
                                            }
                                            if (_17618)
                                            {
                                                _17619 = clamp(int(floor((((float(3 + (2 * (_17627 - 3))) * _17705) - 1.0) * 0.5) + 0.5)), 1, _17627 + (-2)) + 2;
                                                _17620 = 1.0;
                                            }
                                            else
                                            {
                                                _17619 = _17627;
                                                _17620 = _17705;
                                            }
                                            do
                                            {
                                                if (_17619 == 1)
                                                {
                                                    _17750 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17619 == 2)
                                                {
                                                    _17751 = true;
                                                }
                                                else
                                                {
                                                    _17751 = _17619 == 6;
                                                }
                                                if (_17751)
                                                {
                                                    _17750 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17619 >= 3)
                                                {
                                                    _17751 = _17619 <= 5;
                                                }
                                                else
                                                {
                                                    _17751 = false;
                                                }
                                                if (_17751)
                                                {
                                                    _17750 = float(_17619 - 3) + 1.5;
                                                    break;
                                                }
                                                _17750 = 0.0;
                                                break;
                                            } while(false);
                                            float _17643 = _17620;
                                            float _17644 = _17750 * _17643;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17780 = max(1.0, _17644);
                                            }
                                            else
                                            {
                                                _17780 = 1.0;
                                            }
                                            vec3 _17652 = vView.xyz + (_5361 * ((SceneLights_1.gObjectLights.data[_16892].shadow.z * _17780) * DeferredShadows_1.gCascadeTexel[_17505]));
                                            int _17794 = _17505 * 4;
                                            vec3 _17820 = (((DeferredShadows_1.gCascadeMatrix.data[_17794].xyz * _17652.x) + (DeferredShadows_1.gCascadeMatrix.data[_17794 + 1].xyz * _17652.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17794 + 2].xyz * _17652.z)) + DeferredShadows_1.gCascadeMatrix.data[_17794 + 3].xyz;
                                            float _17658 = (_17644 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17659 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17661 = 1.0 - _17659;
                                            float _17664 = _17820.z;
                                            _20229 = vec4(_17659, _17659, _17661, _17661);
                                            _20230 = float(_17505);
                                            _20231 = _17664;
                                            _19349 = _17820.xy;
                                            _19350 = DeferredShadows_1.gCascadeParams.z * _17620;
                                            _19351 = _17619;
                                            _19352 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17664 >= 1.0)
                                            {
                                                _17620 = 1.0;
                                            }
                                            else
                                            {
                                                _17620 = -1.0;
                                            }
                                            _19353 = _17620;
                                            float _17682 = _17820.x;
                                            if (_17682 < _17658)
                                            {
                                                _17618 = true;
                                            }
                                            else
                                            {
                                                _17618 = _17820.y < _17658;
                                            }
                                            if (_17618)
                                            {
                                                _17618 = true;
                                            }
                                            else
                                            {
                                                _17618 = _17682 > (1.0 - _17658);
                                            }
                                            if (_17618)
                                            {
                                                _17618 = true;
                                            }
                                            else
                                            {
                                                _17618 = _17820.y > (1.0 - _17658);
                                            }
                                            _17506 = !(!_17618);
                                        }
                                        if (_17506)
                                        {
                                            break;
                                        }
                                        _20250 = _20229;
                                        _20251 = _20230;
                                        _20252 = _20231;
                                        _19376 = _19349;
                                        _19377 = _19350;
                                        _19378 = _19351;
                                        _19379 = _19352;
                                        _19380 = _19353;
                                        if (_17505 > 0)
                                        {
                                            _17507 = DeferredShadows_1.gCascadeSplit[_17505 - 1];
                                        }
                                        else
                                        {
                                            _17507 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17564 = (DeferredShadows_1.gCascadeSplit[_17505] - _17507) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17564 > 0.0)
                                        {
                                            _17507 = clamp((_17599 - (DeferredShadows_1.gCascadeSplit[_17505] - _17564)) / _17564, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17507 = 0.0;
                                        }
                                        _17309 = _17507;
                                        if (_17507 > 0.0)
                                        {
                                            if ((_17505 + 1) >= _17515)
                                            {
                                                _19380 = 1.0;
                                            }
                                            else
                                            {
                                                int _17581 = _17505 + 1;
                                                int _17830 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17909 = true;
                                                    }
                                                    else
                                                    {
                                                        _17909 = DeferredShadows_1.gCascadeTexel[_17581] <= 0.0;
                                                    }
                                                    if (_17909)
                                                    {
                                                        _17908 = 1.0;
                                                        break;
                                                    }
                                                    _17908 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17581]);
                                                    break;
                                                } while(false);
                                                if (_17830 >= 3)
                                                {
                                                    _17821 = _17830 <= 5;
                                                }
                                                else
                                                {
                                                    _17821 = false;
                                                }
                                                if (_17821)
                                                {
                                                    _17822 = clamp(int(floor((((float(3 + (2 * (_17830 - 3))) * _17908) - 1.0) * 0.5) + 0.5)), 1, _17830 + (-2)) + 2;
                                                    _17823 = 1.0;
                                                }
                                                else
                                                {
                                                    _17822 = _17830;
                                                    _17823 = _17908;
                                                }
                                                do
                                                {
                                                    if (_17822 == 1)
                                                    {
                                                        _17953 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17822 == 2)
                                                    {
                                                        _17954 = true;
                                                    }
                                                    else
                                                    {
                                                        _17954 = _17822 == 6;
                                                    }
                                                    if (_17954)
                                                    {
                                                        _17953 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17822 >= 3)
                                                    {
                                                        _17954 = _17822 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17954 = false;
                                                    }
                                                    if (_17954)
                                                    {
                                                        _17953 = float(_17822 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17953 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17846 = _17823;
                                                float _17847 = _17953 * _17846;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _17983 = max(1.0, _17847);
                                                }
                                                else
                                                {
                                                    _17983 = 1.0;
                                                }
                                                vec3 _17855 = vView.xyz + (_5361 * ((SceneLights_1.gObjectLights.data[_16892].shadow.z * _17983) * DeferredShadows_1.gCascadeTexel[_17581]));
                                                int _17997 = _17581 * 4;
                                                vec3 _18023 = (((DeferredShadows_1.gCascadeMatrix.data[_17997].xyz * _17855.x) + (DeferredShadows_1.gCascadeMatrix.data[_17997 + 1].xyz * _17855.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17997 + 2].xyz * _17855.z)) + DeferredShadows_1.gCascadeMatrix.data[_17997 + 3].xyz;
                                                float _17861 = (_17847 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17862 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17864 = 1.0 - _17862;
                                                float _17867 = _18023.z;
                                                _20250 = vec4(_17862, _17862, _17864, _17864);
                                                _20251 = float(_17581);
                                                _20252 = _17867;
                                                _19376 = _18023.xy;
                                                _19377 = DeferredShadows_1.gCascadeParams.z * _17823;
                                                _19378 = _17822;
                                                _19379 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17867 >= 1.0)
                                                {
                                                    _17823 = 1.0;
                                                }
                                                else
                                                {
                                                    _17823 = -1.0;
                                                }
                                                _19380 = _17823;
                                                float _17885 = _18023.x;
                                                if (_17885 < _17861)
                                                {
                                                    _17821 = true;
                                                }
                                                else
                                                {
                                                    _17821 = _18023.y < _17861;
                                                }
                                                if (_17821)
                                                {
                                                    _17821 = true;
                                                }
                                                else
                                                {
                                                    _17821 = _17885 > (1.0 - _17861);
                                                }
                                                if (_17821)
                                                {
                                                    _17821 = true;
                                                }
                                                else
                                                {
                                                    _17821 = _18023.y > (1.0 - _17861);
                                                }
                                                if (!(!_17821))
                                                {
                                                    _17309 = 0.0;
                                                }
                                            }
                                        }
                                        _17503 = true;
                                        _17504 = true;
                                        _17523_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17523_ladder_break)
                                    {
                                        break;
                                    }
                                    _17505++;
                                    continue;
                                }
                                if (_17503)
                                {
                                    break;
                                }
                                _17503 = true;
                                _17504 = false;
                                break;
                            } while(false);
                            if (!_17504)
                            {
                                _17306 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17319 < 0)
                            {
                                _17310 = true;
                            }
                            else
                            {
                                _17310 = _17319 >= 16;
                            }
                            if (_17310)
                            {
                                _17306 = 1.0;
                                break;
                            }
                            int _17338 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17338 == 1)
                                {
                                    _17461 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17338 == 2)
                                {
                                    _17462 = true;
                                }
                                else
                                {
                                    _17462 = _17338 == 6;
                                }
                                if (_17462)
                                {
                                    _17461 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17338 >= 3)
                                {
                                    _17462 = _17338 <= 5;
                                }
                                else
                                {
                                    _17462 = false;
                                }
                                if (_17462)
                                {
                                    _17461 = float(_17338 - 3) + 1.5;
                                    break;
                                }
                                _17461 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17491 = max(1.0, _17461);
                            }
                            else
                            {
                                _17491 = 1.0;
                            }
                            vec3 _17351 = vView.xyz + (_5361 * ((SceneLights_1.gObjectLights.data[_16892].shadow.z * _17491) * length(SceneLights_1.gObjectLights.data[_16892].position.xyz - vView.xyz)));
                            int _17352 = _17319 * 4;
                            vec4 _17374 = (((DeferredShadows_1.gShadowMatrix.data[_17352] * _17351.x) + (DeferredShadows_1.gShadowMatrix.data[_17352 + 1] * _17351.y)) + (DeferredShadows_1.gShadowMatrix.data[_17352 + 2] * _17351.z)) + DeferredShadows_1.gShadowMatrix.data[_17352 + 3];
                            float _17375 = _17374.w;
                            if (_17375 <= 0.0)
                            {
                                _17306 = 1.0;
                                break;
                            }
                            vec3 _17381 = _17374.xyz / vec3(_17375);
                            float _17386 = _17381.z;
                            if (_17386 >= 1.0)
                            {
                                _17310 = true;
                            }
                            else
                            {
                                _17310 = _17381.x < DeferredShadows_1.gShadowRect.data[_17319].x;
                            }
                            if (_17310)
                            {
                                _17310 = true;
                            }
                            else
                            {
                                _17310 = _17381.y < DeferredShadows_1.gShadowRect.data[_17319].y;
                            }
                            if (_17310)
                            {
                                _17310 = true;
                            }
                            else
                            {
                                _17310 = _17381.x > DeferredShadows_1.gShadowRect.data[_17319].z;
                            }
                            if (_17310)
                            {
                                _17310 = true;
                            }
                            else
                            {
                                _17310 = _17381.y > DeferredShadows_1.gShadowRect.data[_17319].w;
                            }
                            if (_17310)
                            {
                                _17306 = 1.0;
                                break;
                            }
                            float _17420 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17428 = vec4(DeferredShadows_1.gShadowRect.data[_17319].xy + vec2(_17420), DeferredShadows_1.gShadowRect.data[_17319].zw - vec2(_17420));
                            _20229 = _17428;
                            _20230 = -1.0;
                            _20231 = _17386;
                            vec2 _17431 = _17381.xy;
                            _19349 = _17431;
                            _19350 = DeferredShadows_1.gShadowParams.x;
                            _19351 = _17338;
                            _19352 = DeferredShadows_1.gShadowParams.z;
                            _19353 = -1.0;
                            _20250 = _17428;
                            _20251 = -1.0;
                            _20252 = _17386;
                            _19376 = _17431;
                            _19377 = DeferredShadows_1.gShadowParams.x;
                            _19378 = _17338;
                            _19379 = DeferredShadows_1.gShadowParams.z;
                            _19380 = -1.0;
                        }
                        do
                        {
                            if (_19353 >= 0.0)
                            {
                                _18025 = _19353;
                                break;
                            }
                            do
                            {
                                if (_19351 == 1)
                                {
                                    float _18052 = _19352 * _19350;
                                    float _18053 = _18052 * 0.5;
                                    float _18054 = _18052 * (-0.5);
                                    do
                                    {
                                        vec2 _18150 = clamp(_19349 + vec2(_18054), _20229.xy, _20229.zw);
                                        if (_20230 < 0.0)
                                        {
                                            _18143 = texture(tex8, vec3(_18150, _20231));
                                            break;
                                        }
                                        _18143 = texture(tex9, vec4(vec3(_18150, _20230), _20231));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18172 = clamp(_19349 + vec2(_18053, _18054), _20229.xy, _20229.zw);
                                        if (_20230 < 0.0)
                                        {
                                            _18165 = texture(tex8, vec3(_18172, _20231));
                                            break;
                                        }
                                        _18165 = texture(tex9, vec4(vec3(_18172, _20230), _20231));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18194 = clamp(_19349 + vec2(_18054, _18053), _20229.xy, _20229.zw);
                                        if (_20230 < 0.0)
                                        {
                                            _18187 = texture(tex8, vec3(_18194, _20231));
                                            break;
                                        }
                                        _18187 = texture(tex9, vec4(vec3(_18194, _20230), _20231));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18216 = clamp(_19349 + vec2(_18053), _20229.xy, _20229.zw);
                                        if (_20230 < 0.0)
                                        {
                                            _18209 = texture(tex8, vec3(_18216, _20231));
                                            break;
                                        }
                                        _18209 = texture(tex9, vec4(vec3(_18216, _20230), _20231));
                                        break;
                                    } while(false);
                                    _18042 = (((_18143 + _18165) + _18187) + _18209) * 0.25;
                                    break;
                                }
                                if (_19351 == 2)
                                {
                                    int _18044 = -1;
                                    float _18045 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18044 <= 1))
                                        {
                                            break;
                                        }
                                        int _18046 = -1;
                                        for (;;)
                                        {
                                            if (!(_18046 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18238 = clamp(_19349 + (vec2(float(_18046), float(_18044)) * (_19352 * _19350)), _20229.xy, _20229.zw);
                                                if (_20230 < 0.0)
                                                {
                                                    _18231 = texture(tex8, vec3(_18238, _20231));
                                                    break;
                                                }
                                                _18231 = texture(tex9, vec4(vec3(_18238, _20230), _20231));
                                                break;
                                            } while(false);
                                            _18046++;
                                            _18045 += _18231;
                                            continue;
                                        }
                                        _18044++;
                                        continue;
                                    }
                                    _18042 = _18045 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19351 >= 3)
                                {
                                    _18043 = _19351 <= 5;
                                }
                                else
                                {
                                    _18043 = false;
                                }
                                if (_18043)
                                {
                                    int _18125 = 3 + (2 * (_19351 - 3));
                                    vec2 _18264 = (_19349 / vec2(_19350)) + vec2(0.5);
                                    vec2 _18265 = floor(_18264);
                                    vec2 _18266 = _18264 - _18265;
                                    vec2 _18269 = (_18265 - vec2(0.5)) * _19350;
                                    float _18270 = _18266.x;
                                    if (_18125 == 3)
                                    {
                                        float _18385 = 2.0 * _18270;
                                        float _18386 = 3.0 - _18385;
                                        float _18387 = 1.0 + _18385;
                                        _18252 = vec4(_18386, _18387, 0.0, 0.0);
                                        _18253 = vec4(((2.0 - _18270) / _18386) - 1.0, (_18270 / _18387) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18125 == 5)
                                        {
                                            float _18370 = 3.0 * _18270;
                                            float _18371 = 4.0 - _18370;
                                            float _18372 = 1.0 + _18370;
                                            _18252 = vec4(_18371, 7.0, _18372, 0.0);
                                            _18253 = vec4(((3.0 - (2.0 * _18270)) / _18371) - 2.0, (3.0 + _18270) * 0.14285714924335479736328125, (_18270 / _18372) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18344 = 5.0 * _18270;
                                            float _18345 = _18344 - 6.0;
                                            float _18346 = 11.0 * _18270;
                                            float _18347 = _18346 - 28.0;
                                            float _18349 = (-17.0) - _18346;
                                            float _18351 = (-1.0) - _18344;
                                            _18252 = vec4(_18345, _18347, _18349, _18351);
                                            float _18353 = 4.0 * _18270;
                                            _18253 = vec4(((_18353 - 5.0) / _18345) - 3.0, ((_18353 - 16.0) / _18347) - 1.0, (((-5.0) - (7.0 * _18270)) / _18349) + 1.0, ((-_18270) / _18351) + 3.0);
                                        }
                                    }
                                    float _18272 = _18266.y;
                                    if (_18125 == 3)
                                    {
                                        float _18442 = 2.0 * _18272;
                                        float _18443 = 3.0 - _18442;
                                        float _18444 = 1.0 + _18442;
                                        _18254 = vec4(_18443, _18444, 0.0, 0.0);
                                        _18255 = vec4(((2.0 - _18272) / _18443) - 1.0, (_18272 / _18444) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18125 == 5)
                                        {
                                            float _18427 = 3.0 * _18272;
                                            float _18428 = 4.0 - _18427;
                                            float _18429 = 1.0 + _18427;
                                            _18254 = vec4(_18428, 7.0, _18429, 0.0);
                                            _18255 = vec4(((3.0 - (2.0 * _18272)) / _18428) - 2.0, (3.0 + _18272) * 0.14285714924335479736328125, (_18272 / _18429) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18401 = 5.0 * _18272;
                                            float _18402 = _18401 - 6.0;
                                            float _18403 = 11.0 * _18272;
                                            float _18404 = _18403 - 28.0;
                                            float _18406 = (-17.0) - _18403;
                                            float _18408 = (-1.0) - _18401;
                                            _18254 = vec4(_18402, _18404, _18406, _18408);
                                            float _18410 = 4.0 * _18272;
                                            _18255 = vec4(((_18410 - 5.0) / _18402) - 3.0, ((_18410 - 16.0) / _18404) - 1.0, (((-5.0) - (7.0 * _18272)) / _18406) + 1.0, ((-_18272) / _18408) + 3.0);
                                        }
                                    }
                                    int _18275 = (_18125 / 2) + 1;
                                    int _18256 = 0;
                                    float _18257 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18256 < 4))
                                        {
                                            break;
                                        }
                                        if (_18256 >= _18275)
                                        {
                                            break;
                                        }
                                        int _18258 = 0;
                                        for (;;)
                                        {
                                            if (!(_18258 < 4))
                                            {
                                                break;
                                            }
                                            if (_18258 >= _18275)
                                            {
                                                break;
                                            }
                                            int _18300 = _18258;
                                            do
                                            {
                                                vec2 _18461 = clamp(_18269 + (vec2(_18253[_18300], _18255[_18256]) * _19350), _20229.xy, _20229.zw);
                                                if (_20230 < 0.0)
                                                {
                                                    _18454 = texture(tex8, vec3(_18461, _20231));
                                                    break;
                                                }
                                                _18454 = texture(tex9, vec4(vec3(_18461, _20230), _20231));
                                                break;
                                            } while(false);
                                            _18258++;
                                            _18257 += ((_18252[_18300] * _18254[_18256]) * _18454);
                                            continue;
                                        }
                                        _18256++;
                                        continue;
                                    }
                                    _18042 = _18257 / (dot(_18252, vec4(1.0)) * dot(_18254, vec4(1.0)));
                                    break;
                                }
                                if (_19351 == 6)
                                {
                                    int _18135 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18136 = _19352 * _19350;
                                    float _18480 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18475 = 0;
                                    float _18476 = 0.0;
                                    float _18481 = float(_18135);
                                    for (;;)
                                    {
                                        if (!(_18475 < 32))
                                        {
                                            break;
                                        }
                                        if (_18475 >= _18135)
                                        {
                                            break;
                                        }
                                        float _18502 = (float(_18475) * 2.3999631404876708984375) + _18480;
                                        do
                                        {
                                            vec2 _18535 = clamp(_19349 + (vec2(cos(_18502), sin(_18502)) * (sqrt((float(_18475) + 0.5) / _18481) * _18136)), _20229.xy, _20229.zw);
                                            if (_20230 < 0.0)
                                            {
                                                _18528 = texture(tex8, vec3(_18535, _20231));
                                                break;
                                            }
                                            _18528 = texture(tex9, vec4(vec3(_18535, _20230), _20231));
                                            break;
                                        } while(false);
                                        _18475++;
                                        _18476 += _18528;
                                        continue;
                                    }
                                    _18042 = _18476 / _18481;
                                    break;
                                }
                                do
                                {
                                    vec2 _18557 = clamp(_19349, _20229.xy, _20229.zw);
                                    if (_20230 < 0.0)
                                    {
                                        _18550 = texture(tex8, vec3(_18557, _20231));
                                        break;
                                    }
                                    _18550 = texture(tex9, vec4(vec3(_18557, _20230), _20231));
                                    break;
                                } while(false);
                                _18042 = _18550;
                                break;
                            } while(false);
                            _18025 = _18042;
                            break;
                        } while(false);
                        if (_17309 > 0.0)
                        {
                            do
                            {
                                if (_19380 >= 0.0)
                                {
                                    _18572 = _19380;
                                    break;
                                }
                                do
                                {
                                    if (_19378 == 1)
                                    {
                                        float _18599 = _19379 * _19377;
                                        float _18600 = _18599 * 0.5;
                                        float _18601 = _18599 * (-0.5);
                                        do
                                        {
                                            vec2 _18697 = clamp(_19376 + vec2(_18601), _20250.xy, _20250.zw);
                                            if (_20251 < 0.0)
                                            {
                                                _18690 = texture(tex8, vec3(_18697, _20252));
                                                break;
                                            }
                                            _18690 = texture(tex9, vec4(vec3(_18697, _20251), _20252));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18719 = clamp(_19376 + vec2(_18600, _18601), _20250.xy, _20250.zw);
                                            if (_20251 < 0.0)
                                            {
                                                _18712 = texture(tex8, vec3(_18719, _20252));
                                                break;
                                            }
                                            _18712 = texture(tex9, vec4(vec3(_18719, _20251), _20252));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18741 = clamp(_19376 + vec2(_18601, _18600), _20250.xy, _20250.zw);
                                            if (_20251 < 0.0)
                                            {
                                                _18734 = texture(tex8, vec3(_18741, _20252));
                                                break;
                                            }
                                            _18734 = texture(tex9, vec4(vec3(_18741, _20251), _20252));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18763 = clamp(_19376 + vec2(_18600), _20250.xy, _20250.zw);
                                            if (_20251 < 0.0)
                                            {
                                                _18756 = texture(tex8, vec3(_18763, _20252));
                                                break;
                                            }
                                            _18756 = texture(tex9, vec4(vec3(_18763, _20251), _20252));
                                            break;
                                        } while(false);
                                        _18589 = (((_18690 + _18712) + _18734) + _18756) * 0.25;
                                        break;
                                    }
                                    if (_19378 == 2)
                                    {
                                        int _18591 = -1;
                                        float _18592 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18591 <= 1))
                                            {
                                                break;
                                            }
                                            int _18593 = -1;
                                            for (;;)
                                            {
                                                if (!(_18593 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18785 = clamp(_19376 + (vec2(float(_18593), float(_18591)) * (_19379 * _19377)), _20250.xy, _20250.zw);
                                                    if (_20251 < 0.0)
                                                    {
                                                        _18778 = texture(tex8, vec3(_18785, _20252));
                                                        break;
                                                    }
                                                    _18778 = texture(tex9, vec4(vec3(_18785, _20251), _20252));
                                                    break;
                                                } while(false);
                                                _18593++;
                                                _18592 += _18778;
                                                continue;
                                            }
                                            _18591++;
                                            continue;
                                        }
                                        _18589 = _18592 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19378 >= 3)
                                    {
                                        _18590 = _19378 <= 5;
                                    }
                                    else
                                    {
                                        _18590 = false;
                                    }
                                    if (_18590)
                                    {
                                        int _18672 = 3 + (2 * (_19378 - 3));
                                        vec2 _18811 = (_19376 / vec2(_19377)) + vec2(0.5);
                                        vec2 _18812 = floor(_18811);
                                        vec2 _18813 = _18811 - _18812;
                                        vec2 _18816 = (_18812 - vec2(0.5)) * _19377;
                                        float _18817 = _18813.x;
                                        if (_18672 == 3)
                                        {
                                            float _18932 = 2.0 * _18817;
                                            float _18933 = 3.0 - _18932;
                                            float _18934 = 1.0 + _18932;
                                            _18799 = vec4(_18933, _18934, 0.0, 0.0);
                                            _18800 = vec4(((2.0 - _18817) / _18933) - 1.0, (_18817 / _18934) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18672 == 5)
                                            {
                                                float _18917 = 3.0 * _18817;
                                                float _18918 = 4.0 - _18917;
                                                float _18919 = 1.0 + _18917;
                                                _18799 = vec4(_18918, 7.0, _18919, 0.0);
                                                _18800 = vec4(((3.0 - (2.0 * _18817)) / _18918) - 2.0, (3.0 + _18817) * 0.14285714924335479736328125, (_18817 / _18919) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18891 = 5.0 * _18817;
                                                float _18892 = _18891 - 6.0;
                                                float _18893 = 11.0 * _18817;
                                                float _18894 = _18893 - 28.0;
                                                float _18896 = (-17.0) - _18893;
                                                float _18898 = (-1.0) - _18891;
                                                _18799 = vec4(_18892, _18894, _18896, _18898);
                                                float _18900 = 4.0 * _18817;
                                                _18800 = vec4(((_18900 - 5.0) / _18892) - 3.0, ((_18900 - 16.0) / _18894) - 1.0, (((-5.0) - (7.0 * _18817)) / _18896) + 1.0, ((-_18817) / _18898) + 3.0);
                                            }
                                        }
                                        float _18819 = _18813.y;
                                        if (_18672 == 3)
                                        {
                                            float _18989 = 2.0 * _18819;
                                            float _18990 = 3.0 - _18989;
                                            float _18991 = 1.0 + _18989;
                                            _18801 = vec4(_18990, _18991, 0.0, 0.0);
                                            _18802 = vec4(((2.0 - _18819) / _18990) - 1.0, (_18819 / _18991) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18672 == 5)
                                            {
                                                float _18974 = 3.0 * _18819;
                                                float _18975 = 4.0 - _18974;
                                                float _18976 = 1.0 + _18974;
                                                _18801 = vec4(_18975, 7.0, _18976, 0.0);
                                                _18802 = vec4(((3.0 - (2.0 * _18819)) / _18975) - 2.0, (3.0 + _18819) * 0.14285714924335479736328125, (_18819 / _18976) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18948 = 5.0 * _18819;
                                                float _18949 = _18948 - 6.0;
                                                float _18950 = 11.0 * _18819;
                                                float _18951 = _18950 - 28.0;
                                                float _18953 = (-17.0) - _18950;
                                                float _18955 = (-1.0) - _18948;
                                                _18801 = vec4(_18949, _18951, _18953, _18955);
                                                float _18957 = 4.0 * _18819;
                                                _18802 = vec4(((_18957 - 5.0) / _18949) - 3.0, ((_18957 - 16.0) / _18951) - 1.0, (((-5.0) - (7.0 * _18819)) / _18953) + 1.0, ((-_18819) / _18955) + 3.0);
                                            }
                                        }
                                        int _18822 = (_18672 / 2) + 1;
                                        int _18803 = 0;
                                        float _18804 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18803 < 4))
                                            {
                                                break;
                                            }
                                            if (_18803 >= _18822)
                                            {
                                                break;
                                            }
                                            int _18805 = 0;
                                            for (;;)
                                            {
                                                if (!(_18805 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18805 >= _18822)
                                                {
                                                    break;
                                                }
                                                int _18847 = _18805;
                                                do
                                                {
                                                    vec2 _19008 = clamp(_18816 + (vec2(_18800[_18847], _18802[_18803]) * _19377), _20250.xy, _20250.zw);
                                                    if (_20251 < 0.0)
                                                    {
                                                        _19001 = texture(tex8, vec3(_19008, _20252));
                                                        break;
                                                    }
                                                    _19001 = texture(tex9, vec4(vec3(_19008, _20251), _20252));
                                                    break;
                                                } while(false);
                                                _18805++;
                                                _18804 += ((_18799[_18847] * _18801[_18803]) * _19001);
                                                continue;
                                            }
                                            _18803++;
                                            continue;
                                        }
                                        _18589 = _18804 / (dot(_18799, vec4(1.0)) * dot(_18801, vec4(1.0)));
                                        break;
                                    }
                                    if (_19378 == 6)
                                    {
                                        int _18682 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18683 = _19379 * _19377;
                                        float _19027 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19022 = 0;
                                        float _19023 = 0.0;
                                        float _19028 = float(_18682);
                                        for (;;)
                                        {
                                            if (!(_19022 < 32))
                                            {
                                                break;
                                            }
                                            if (_19022 >= _18682)
                                            {
                                                break;
                                            }
                                            float _19049 = (float(_19022) * 2.3999631404876708984375) + _19027;
                                            do
                                            {
                                                vec2 _19082 = clamp(_19376 + (vec2(cos(_19049), sin(_19049)) * (sqrt((float(_19022) + 0.5) / _19028) * _18683)), _20250.xy, _20250.zw);
                                                if (_20251 < 0.0)
                                                {
                                                    _19075 = texture(tex8, vec3(_19082, _20252));
                                                    break;
                                                }
                                                _19075 = texture(tex9, vec4(vec3(_19082, _20251), _20252));
                                                break;
                                            } while(false);
                                            _19022++;
                                            _19023 += _19075;
                                            continue;
                                        }
                                        _18589 = _19023 / _19028;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19104 = clamp(_19376, _20250.xy, _20250.zw);
                                        if (_20251 < 0.0)
                                        {
                                            _19097 = texture(tex8, vec3(_19104, _20252));
                                            break;
                                        }
                                        _19097 = texture(tex9, vec4(vec3(_19104, _20251), _20252));
                                        break;
                                    } while(false);
                                    _18589 = _19097;
                                    break;
                                } while(false);
                                _18572 = _18589;
                                break;
                            } while(false);
                            _17311 = mix(_18025, _18572, _17309);
                        }
                        else
                        {
                            _17311 = _18025;
                        }
                        _17306 = mix(1.0, _17311, SceneLights_1.gObjectLights.data[_16892].shadow.y);
                        break;
                    } while(false);
                    _16893 = _17306;
                }
                else
                {
                    _16893 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16892].shadow.x + 0.5) - 1) == 16)
                {
                    _16891 = _16893;
                }
                do
                {
                    int _19126 = int(SceneLights_1.gObjectLights.data[_16892].color.w);
                    if (_19126 == 3)
                    {
                        _19121 = -SceneLights_1.gObjectLights.data[_16892].direction.xyz;
                        _19119 = 0.0;
                        _19120 = 1.0;
                    }
                    else
                    {
                        vec3 _19131 = SceneLights_1.gObjectLights.data[_16892].position.xyz - vView.xyz;
                        float _19133 = max(length(_19131), 9.9999999747524270787835121154785e-07);
                        if (_19133 >= SceneLights_1.gObjectLights.data[_16892].position.w)
                        {
                            break;
                        }
                        vec3 _19139 = _19131 / vec3(_19133);
                        float _19140 = _19133 / SceneLights_1.gObjectLights.data[_16892].position.w;
                        float _19145 = clamp(1.0 - (((_19140 * _19140) * _19140) * _19140), 0.0, 1.0);
                        float _19157 = (_19145 * _19145) / max((SceneLights_1.gObjectLights.data[_16892].attenuation.x + (SceneLights_1.gObjectLights.data[_16892].attenuation.y * _19133)) + ((SceneLights_1.gObjectLights.data[_16892].attenuation.z * _19133) * _19133), 9.9999999747524270787835121154785e-07);
                        if (_19126 == 2)
                        {
                            float _19199 = dot(-_19139, SceneLights_1.gObjectLights.data[_16892].direction.xyz);
                            if (_19199 <= SceneLights_1.gObjectLights.data[_16892].spot.y)
                            {
                                break;
                            }
                            if (_19199 < SceneLights_1.gObjectLights.data[_16892].spot.x)
                            {
                                _19120 = _19157 * pow(max((_19199 - SceneLights_1.gObjectLights.data[_16892].spot.y) / max(SceneLights_1.gObjectLights.data[_16892].spot.x - SceneLights_1.gObjectLights.data[_16892].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16892].direction.w);
                            }
                            else
                            {
                                _19120 = _19157;
                            }
                            _19119 = 0.0;
                        }
                        else
                        {
                            if (_19126 == 4)
                            {
                                vec3 _19164 = -_19131;
                                float _19167 = dot(_19164, SceneLights_1.gObjectLights.data[_16892].direction.xyz);
                                if (_19167 <= SceneLights_1.gObjectLights.data[_16892].attenuation.w)
                                {
                                    break;
                                }
                                float _19179 = sqrt(SceneLights_1.gObjectLights.data[_16892].attenuation.w * 0.5);
                                if (_19179 > 0.0)
                                {
                                    _19119 = smoothstep(SceneLights_1.gObjectLights.data[_16892].attenuation.w, SceneLights_1.gObjectLights.data[_16892].attenuation.w + _19179, _19167);
                                }
                                else
                                {
                                    _19119 = 1.0;
                                }
                                float _19187 = dot(_19164, cross(SceneLights_1.gObjectLights.data[_16892].direction.xyz, SceneLights_1.gObjectLights.data[_16892].up.xyz) * SceneLights_1.gObjectLights.data[_16892].up.w) / _19167;
                                float _19189 = dot(_19164, SceneLights_1.gObjectLights.data[_16892].up.xyz) / _19167;
                                float _19270 = SceneLights_1.gObjectLights.data[_16892].beam.y + (SceneLights_1.gObjectLights.data[_16892].beam.w * clamp(_19187 / SceneLights_1.gObjectLights.data[_16892].shape.z, 0.0, 1.0));
                                float _19276 = 1.0 - smoothstep(_19270 - SceneLights_1.gObjectLights.data[_16892].spot.w, _19270 + SceneLights_1.gObjectLights.data[_16892].spot.w, _19189);
                                float _19279 = -_19189;
                                float _19287 = SceneLights_1.gObjectLights.data[_16892].spot.y / max(abs(_19189 - SceneLights_1.gObjectLights.data[_16892].spot.x), SceneLights_1.gObjectLights.data[_16892].spot.y);
                                float _19191 = _19119;
                                _19119 = max(0.0, SceneLights_1.gObjectLights.data[_16892].direction.w);
                                _19120 = _19157 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16892].shape.x, SceneLights_1.gObjectLights.data[_16892].beam.x, abs(_19187))) * _19276) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16892].shape.y, SceneLights_1.gObjectLights.data[_16892].beam.z, _19279))) * mix(SceneLights_1.gObjectLights.data[_16892].shape.w, 1.0, _19287 * _19287), SceneLights_1.gObjectLights.data[_16892].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16892].halo.y, abs(_19187))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16892].halo.y, _19279))) * _19276)) * _19191);
                            }
                            else
                            {
                                _19119 = 0.0;
                                _19120 = _19157;
                            }
                        }
                        _19121 = _19139;
                    }
                    float _19225 = _19120 * _16893;
                    float _19227 = dot(_5361, _19121);
                    float _19232 = (_19227 + _19119) / (1.0 + _19119);
                    if (_19232 <= 0.0)
                    {
                        break;
                    }
                    _16889 += ((SceneLights_1.gObjectLights.data[_16892].color.xyz * _19232) * _19225);
                    if (_19227 <= 0.0)
                    {
                        break;
                    }
                    _16890 += ((SceneLights_1.gObjectLights.data[_16892].color.xyz * pow(max(dot(_5361, normalize(_19121 + _16938)), 0.0), _16942)) * _19225);
                    break;
                } while(false);
                _16892++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16893 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16893 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16887 = max(_17290 - (_17245 * ((1.0 - _16891) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16888 = _20219 * (1.0 - ((1.0 - _16891) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16887 = _17290;
                _16888 = _20219;
            }
            _16887 = (_16887 + (max(_17200 - _17245, vec3(0.0)) * min(_16889, vec3(1.0)))) + min(_16890 * _16893, vec3(1.0));
        }
        else
        {
            _16888 = _20219;
            _16887 = _17200;
        }
        vec3 _19311 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19313 = _19311 * vec3(0.077399380505084991455078125);
        vec3 _19318 = pow((_19311 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19306;
        if (_19311.x <= 0.040449999272823333740234375)
        {
            _19306 = _19313.x;
        }
        else
        {
            _19306 = _19318.x;
        }
        float _19307;
        if (_19311.y <= 0.040449999272823333740234375)
        {
            _19307 = _19313.y;
        }
        else
        {
            _19307 = _19318.y;
        }
        float _19308;
        if (_19311.z <= 0.040449999272823333740234375)
        {
            _19308 = _19313.z;
        }
        else
        {
            _19308 = _19318.z;
        }
        _16886 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19306, _19307, _19308), _16887 + _16888, vec3(_17046)), _20216.w);
        break;
    } while(false);
    rhi_FragColor = _16886;
}

