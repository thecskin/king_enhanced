#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_MOTION=1 SCENE_SURFACE=2), не править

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

uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex2;
uniform sampler2D tex3;
uniform sampler2D tex11;
uniform samplerCube tex10;
uniform samplerCube tex14;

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
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;
layout(location = 4) out vec4 rhi_FragColor4;

void main()
{
    bool _13069 = false;
    bool _12862 = false;
    bool _12157 = false;
    bool _10340 = false;
    bool _10133 = false;
    bool _9428 = false;
    bool _7611 = false;
    bool _7404 = false;
    bool _6699 = false;
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _4044;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _4044 = vDiffuse;
    }
    else
    {
        _4044 = SceneMaterial_1.gMatDiffuse;
    }
    bool _4079 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _4309 = dFdx(vView.xyz);
    vec3 _4312 = dFdy(vView.xyz);
    vec3 _4084 = cross(_4309, _4312);
    bool _4085 = STAGES > 0;
    vec4 _4062;
    if (_4085)
    {
        if (S0_TEX != 0)
        {
            vec2 _4313;
            if (S0_UV == 1)
            {
                _4313 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _4313 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _4313 = vUv3;
                    }
                    else
                    {
                        _4313 = vUv0;
                    }
                }
            }
            _4062 = texture(tex0, _4313);
        }
        else
        {
            _4062 = vec4(1.0);
        }
    }
    else
    {
        _4062 = vec4(1.0);
    }
    bool _4097 = STAGES > 1;
    vec4 _4063;
    vec2 _4064;
    if (_4097)
    {
        if (S1_TEX != 0)
        {
            vec2 _4333;
            if (S1_UV == 1)
            {
                _4333 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _4333 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _4333 = vUv3;
                    }
                    else
                    {
                        _4333 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _4353;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _4372 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _4375 = cos(_4372) * SceneMaterial_1.gStageBump.data[0].x;
                        float _4377 = sin(_4372) * SceneMaterial_1.gStageBump.data[0].x;
                        _4353 = vec4(_4375, _4377, -_4377, _4375);
                    }
                    else
                    {
                        _4353 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _4389 = ((_4062.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4391 = _4389.x;
                    float _4394 = _4389.y;
                    _4064 = _4333 + vec2((_4353.x * _4391) + (_4353.z * _4394), (_4353.y * _4391) + (_4353.w * _4394));
                }
                else
                {
                    _4064 = _4333;
                }
            }
            else
            {
                _4064 = _4333;
            }
            _4063 = texture(tex1, _4064);
        }
        else
        {
            _4063 = vec4(1.0);
        }
    }
    else
    {
        _4063 = vec4(1.0);
    }
    bool _4122 = STAGES > 2;
    vec4 _4065;
    if (_4122)
    {
        if (S2_TEX != 0)
        {
            vec2 _4403;
            if (S2_UV == 1)
            {
                _4403 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _4403 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _4403 = vUv3;
                    }
                    else
                    {
                        _4403 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _4423;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _4442 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _4445 = cos(_4442) * SceneMaterial_1.gStageBump.data[1].x;
                        float _4447 = sin(_4442) * SceneMaterial_1.gStageBump.data[1].x;
                        _4423 = vec4(_4445, _4447, -_4447, _4445);
                    }
                    else
                    {
                        _4423 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _4459 = ((_4063.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4461 = _4459.x;
                    float _4464 = _4459.y;
                    _4064 = _4403 + vec2((_4423.x * _4461) + (_4423.z * _4464), (_4423.y * _4461) + (_4423.w * _4464));
                }
                else
                {
                    _4064 = _4403;
                }
            }
            else
            {
                _4064 = _4403;
            }
            _4065 = texture(tex2, _4064);
        }
        else
        {
            _4065 = vec4(1.0);
        }
    }
    else
    {
        _4065 = vec4(1.0);
    }
    bool _4147 = STAGES > 3;
    vec4 _4066;
    if (_4147)
    {
        if (S3_TEX != 0)
        {
            vec2 _4473;
            if (S3_UV == 1)
            {
                _4473 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _4473 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _4473 = vUv3;
                    }
                    else
                    {
                        _4473 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _4493;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _4512 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _4515 = cos(_4512) * SceneMaterial_1.gStageBump.data[2].x;
                        float _4517 = sin(_4512) * SceneMaterial_1.gStageBump.data[2].x;
                        _4493 = vec4(_4515, _4517, -_4517, _4515);
                    }
                    else
                    {
                        _4493 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _4529 = ((_4065.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4531 = _4529.x;
                    float _4534 = _4529.y;
                    _4064 = _4473 + vec2((_4493.x * _4531) + (_4493.z * _4534), (_4493.y * _4531) + (_4493.w * _4534));
                }
                else
                {
                    _4064 = _4473;
                }
            }
            else
            {
                _4064 = _4473;
            }
            _4066 = texture(tex3, _4064);
        }
        else
        {
            _4066 = vec4(1.0);
        }
    }
    else
    {
        _4066 = vec4(1.0);
    }
    if (_4085)
    {
        if (S0_TEX == 2)
        {
            if (_4062.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4097)
    {
        if (S1_TEX == 2)
        {
            if (_4063.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4122)
    {
        if (S2_TEX == 2)
        {
            if (_4065.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4147)
    {
        if (S3_TEX == 2)
        {
            if (_4066.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _4067;
    if (_4079)
    {
        _4067 = S0_COLOR_OP != 22;
    }
    else
    {
        _4067 = false;
    }
    vec4 _4543;
    if (_4067)
    {
        vec3 _4592 = clamp(_4062.xyz, vec3(0.0), vec3(1.0));
        vec3 _4560 = _4592 * 12.9200000762939453125;
        vec3 _4564 = (pow(_4592, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4554;
        if (_4592.x <= 0.003130800090730190277099609375)
        {
            _4554 = _4560.x;
        }
        else
        {
            _4554 = _4564.x;
        }
        float _4555;
        if (_4592.y <= 0.003130800090730190277099609375)
        {
            _4555 = _4560.y;
        }
        else
        {
            _4555 = _4564.y;
        }
        float _4556;
        if (_4592.z <= 0.003130800090730190277099609375)
        {
            _4556 = _4560.z;
        }
        else
        {
            _4556 = _4564.z;
        }
        _4543 = vec4(vec3(_4554, _4555, _4556), _4062.w);
    }
    else
    {
        _4543 = _4062;
    }
    bool _4593;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4593 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _4593 = false;
    }
    vec4 _4594;
    if (_4593)
    {
        _4594 = vec4(0.0, 0.0, 0.0, _4543.w);
    }
    else
    {
        _4594 = _4543;
    }
    if (_4079)
    {
        _4067 = S1_COLOR_OP != 22;
    }
    else
    {
        _4067 = false;
    }
    vec4 _4621;
    if (_4067)
    {
        vec3 _4670 = clamp(_4063.xyz, vec3(0.0), vec3(1.0));
        vec3 _4638 = _4670 * 12.9200000762939453125;
        vec3 _4642 = (pow(_4670, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4632;
        if (_4670.x <= 0.003130800090730190277099609375)
        {
            _4632 = _4638.x;
        }
        else
        {
            _4632 = _4642.x;
        }
        float _4633;
        if (_4670.y <= 0.003130800090730190277099609375)
        {
            _4633 = _4638.y;
        }
        else
        {
            _4633 = _4642.y;
        }
        float _4634;
        if (_4670.z <= 0.003130800090730190277099609375)
        {
            _4634 = _4638.z;
        }
        else
        {
            _4634 = _4642.z;
        }
        _4621 = vec4(vec3(_4632, _4633, _4634), _4063.w);
    }
    else
    {
        _4621 = _4063;
    }
    bool _4671;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4671 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _4671 = false;
    }
    vec4 _4672;
    if (_4671)
    {
        _4672 = vec4(0.0, 0.0, 0.0, _4621.w);
    }
    else
    {
        _4672 = _4621;
    }
    vec4 _4068 = _4672;
    if (_4079)
    {
        _4067 = S2_COLOR_OP != 22;
    }
    else
    {
        _4067 = false;
    }
    vec4 _4699;
    if (_4067)
    {
        vec3 _4748 = clamp(_4065.xyz, vec3(0.0), vec3(1.0));
        vec3 _4716 = _4748 * 12.9200000762939453125;
        vec3 _4720 = (pow(_4748, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4710;
        if (_4748.x <= 0.003130800090730190277099609375)
        {
            _4710 = _4716.x;
        }
        else
        {
            _4710 = _4720.x;
        }
        float _4711;
        if (_4748.y <= 0.003130800090730190277099609375)
        {
            _4711 = _4716.y;
        }
        else
        {
            _4711 = _4720.y;
        }
        float _4712;
        if (_4748.z <= 0.003130800090730190277099609375)
        {
            _4712 = _4716.z;
        }
        else
        {
            _4712 = _4720.z;
        }
        _4699 = vec4(vec3(_4710, _4711, _4712), _4065.w);
    }
    else
    {
        _4699 = _4065;
    }
    bool _4749;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4749 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _4749 = false;
    }
    vec4 _4750;
    if (_4749)
    {
        _4750 = vec4(0.0, 0.0, 0.0, _4699.w);
    }
    else
    {
        _4750 = _4699;
    }
    vec4 _4069 = _4750;
    vec4 _4777;
    if (_4079)
    {
        vec3 _4826 = clamp(_4066.xyz, vec3(0.0), vec3(1.0));
        vec3 _4794 = _4826 * 12.9200000762939453125;
        vec3 _4798 = (pow(_4826, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4788;
        if (_4826.x <= 0.003130800090730190277099609375)
        {
            _4788 = _4794.x;
        }
        else
        {
            _4788 = _4798.x;
        }
        float _4789;
        if (_4826.y <= 0.003130800090730190277099609375)
        {
            _4789 = _4794.y;
        }
        else
        {
            _4789 = _4798.y;
        }
        float _4790;
        if (_4826.z <= 0.003130800090730190277099609375)
        {
            _4790 = _4794.z;
        }
        else
        {
            _4790 = _4798.z;
        }
        _4777 = vec4(vec3(_4788, _4789, _4790), _4066.w);
    }
    else
    {
        _4777 = _4066;
    }
    bool _4827;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4827 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _4827 = false;
    }
    vec4 _4828;
    if (_4827)
    {
        _4828 = vec4(0.0, 0.0, 0.0, _4777.w);
    }
    else
    {
        _4828 = _4777;
    }
    vec4 _4070 = _4828;
    if (_4097)
    {
        _4067 = S1_TEX != 0;
    }
    else
    {
        _4067 = false;
    }
    if (_4067)
    {
        _4067 = S1_COLOR_OP != 22;
    }
    else
    {
        _4067 = false;
    }
    if (_4067)
    {
        _4067 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _4067 = false;
    }
    if (_4067)
    {
        vec4 _4856;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _4856 = _4063;
                break;
            }
            bool _4869 = _4063.w > 0.5;
            vec3 _4857;
            if (_4869)
            {
                _4857 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _4857 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _4889 = _4857;
            vec3 _4890 = _4063.xyz * _4889;
            float _4896 = max(max(_4890.x, _4890.y), max(_4890.z, 0.001000000047497451305389404296875));
            vec3 _4903 = _4890 * ((0.800000011920928955078125 * (1.0 - exp(_4896 * (-1.25)))) / _4896);
            if (!_4869)
            {
                _4857 = _4903 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _4063.w) * (1.0 - dot(_4594.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _4857 = _4903;
            }
            _4856 = vec4(_4857 * SceneEnvironment_1.gDialTint.w, _4063.w);
            break;
        } while(false);
        _4068 = _4856;
    }
    vec3 _4071 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _4945 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _4930;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _5013;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _5032 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _5035 = cos(_5032) * SceneMaterial_1.gStageBump.data[0].x;
                    float _5037 = sin(_5032) * SceneMaterial_1.gStageBump.data[0].x;
                    _5013 = vec4(_5035, _5037, -_5037, _5035);
                }
                else
                {
                    _5013 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _5049 = ((_4062.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5051 = _5049.x;
                float _5054 = _5049.y;
                _4930 = vec2((_5013.x * _5051) + (_5013.z * _5054), (_5013.y * _5051) + (_5013.w * _5054));
            }
            else
            {
                _4930 = vec2(0.0);
            }
        }
        else
        {
            _4930 = vec2(0.0);
        }
        vec2 _4931;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _5063;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _5082 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _5085 = cos(_5082) * SceneMaterial_1.gStageBump.data[1].x;
                    float _5087 = sin(_5082) * SceneMaterial_1.gStageBump.data[1].x;
                    _5063 = vec4(_5085, _5087, -_5087, _5085);
                }
                else
                {
                    _5063 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _5099 = ((_4063.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5101 = _5099.x;
                float _5104 = _5099.y;
                _4931 = vec2((_5063.x * _5101) + (_5063.z * _5104), (_5063.y * _5101) + (_5063.w * _5104));
            }
            else
            {
                _4931 = vec2(0.0);
            }
        }
        else
        {
            _4931 = vec2(0.0);
        }
        vec2 _4932;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _5113;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _5132 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _5135 = cos(_5132) * SceneMaterial_1.gStageBump.data[2].x;
                    float _5137 = sin(_5132) * SceneMaterial_1.gStageBump.data[2].x;
                    _5113 = vec4(_5135, _5137, -_5137, _5135);
                }
                else
                {
                    _5113 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _5149 = ((_4065.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5151 = _5149.x;
                float _5154 = _5149.y;
                _4932 = vec2((_5113.x * _5151) + (_5113.z * _5154), (_5113.y * _5151) + (_5113.w * _5154));
            }
            else
            {
                _4932 = vec2(0.0);
            }
        }
        else
        {
            _4932 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_4945 == 1)
                {
                    vec3 _5163;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _5163 = vNormal.xyz;
                    }
                    else
                    {
                        _5163 = _4084;
                    }
                    if (dot(_5163, vView.xyz) > 0.0)
                    {
                        _5163 = -_5163;
                    }
                    vec3 _5367 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5404 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5408 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5412 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5413 = cross(_5408, _5412);
                    vec3 _5422 = vec3(dot(_5367, _5413), dot(_5367, cross(_5412, _5404)), dot(_5367, cross(_5404, _5408))) / vec3(dot(_5404, _5413));
                    vec3 _5188 = -vView.xyz;
                    vec3 _5513 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5517 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5521 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5522 = cross(_5517, _5521);
                    vec3 _5190 = normalize(vec3(dot(_5188, _5522), dot(_5188, cross(_5521, _5513)), dot(_5188, cross(_5513, _5517))) / vec3(dot(_5513, _5522)));
                    vec3 _5622 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5626 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5630 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5631 = cross(_5626, _5630);
                    vec3 _5193 = normalize(vec3(dot(_5163, _5631), dot(_5163, cross(_5630, _5622)), dot(_5163, cross(_5622, _5626))) / vec3(dot(_5622, _5631)));
                    vec3 _5198 = normalize(vec3(_5193.xy * 0.00999999977648258209228515625, _5193.z));
                    vec3 _5164;
                    if (abs(_5198.z) < 0.89999997615814208984375)
                    {
                        _5164 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _5164 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _5207 = normalize(cross(_5164, _5198));
                    vec2 _5211 = _4930 * SceneWater_1.gWaterParams.x;
                    vec3 _5219 = normalize((_5198 + (_5207 * _5211.x)) + (cross(_5198, _5207) * _5211.y));
                    vec3 _5221 = reflect(-_5190, _5219);
                    float _5222 = dot(_5221, _5198);
                    vec3 _5165;
                    if (_5222 < 0.0)
                    {
                        _5165 = normalize(_5221 - (_5198 * (2.0 * _5222)));
                    }
                    else
                    {
                        _5165 = _5221;
                    }
                    float _5730 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _5752 = vec4(_5422, 1.0);
                    vec3 _5760 = vec3(dot(_5752, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_5752, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_5752, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _5799 = _5760 + (vec3(dot(_5198, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_5198, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_5198, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5760.z))));
                    vec3 _5246 = normalize(vec3(dot(_5165, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_5165, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_5165, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _5837 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16653;
                    float _16654;
                    float _16655;
                    float _16656;
                    float _16657;
                    do
                    {
                        vec2 _16689 = vec2(0.0);
                        float _16690 = 0.0;
                        float _16691 = 0.0;
                        float _16692 = 0.0;
                        float _16693 = 0.0;
                        bool _5859;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _5859 = true;
                        }
                        else
                        {
                            _5859 = _5730 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_5859)
                        {
                            _5859 = true;
                        }
                        else
                        {
                            _5859 = _5799.z <= 0.0500000007450580596923828125;
                        }
                        if (_5859)
                        {
                            _16653 = _16689;
                            _16654 = _16690;
                            _16655 = _16691;
                            _16656 = _16692;
                            _16657 = _16693;
                            break;
                        }
                        float _5914 = _5246.z;
                        float _5860;
                        if (_5914 < 0.0)
                        {
                            _5860 = min(SceneWater_1.gWaterSsr.params.z, (_5799.z - 0.0500000007450580596923828125) / (-_5914));
                        }
                        else
                        {
                            _5860 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_5860 <= 0.0)
                        {
                            _16653 = _16689;
                            _16654 = _16690;
                            _16655 = _16691;
                            _16656 = _16692;
                            _16657 = _16693;
                            break;
                        }
                        vec3 _5931 = _5799 + (_5246 * _5860);
                        float _6220 = _5799.z;
                        vec3 _6241 = vec3((((vec2(((_5799.x * SceneWater_1.gWaterSsr.projection.x) / _6220) + SceneWater_1.gWaterSsr.projection.z, -(((_5799.y * SceneWater_1.gWaterSsr.projection.y) / _6220) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6220);
                        float _6248 = _5931.z;
                        vec3 _6269 = vec3((((vec2(((_5931.x * SceneWater_1.gWaterSsr.projection.x) / _6248) + SceneWater_1.gWaterSsr.projection.z, -(((_5931.y * SceneWater_1.gWaterSsr.projection.y) / _6248) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6248);
                        vec2 _5941 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5943 = _6241.xy;
                        vec2 _5944 = _6269.xy - _5943;
                        float _5945 = length(_5944);
                        float _6273 = _5944.x;
                        float _6270;
                        if (_6273 > 0.0)
                        {
                            _6270 = min(1.0, (_5941.x - _6241.x) / _6273);
                        }
                        else
                        {
                            if (_6273 < 0.0)
                            {
                                _6270 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _6241.x) / _6273);
                            }
                            else
                            {
                                _6270 = 1.0;
                            }
                        }
                        float _6292 = _5944.y;
                        if (_6292 > 0.0)
                        {
                            _6270 = min(_6270, (_5941.y - _6241.y) / _6292);
                        }
                        else
                        {
                            if (_6292 < 0.0)
                            {
                                _6270 = min(_6270, (SceneWater_1.gWaterSsr.viewport.y - _6241.y) / _6292);
                            }
                        }
                        float _6313 = max(_6270, 0.0);
                        if ((_5945 * _6313) < 1.5)
                        {
                            _16653 = _16689;
                            _16654 = _16690;
                            _16655 = _16691;
                            _16656 = _16692;
                            _16657 = _16693;
                            break;
                        }
                        int _5954 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _5863 = -1.0;
                        _5859 = true;
                        bool _5861 = false;
                        float _5864 = _5799.z;
                        float _5865 = 0.0;
                        bool _5862 = true;
                        float _5866 = 0.0;
                        int _5867 = 0;
                        int _5868 = 0;
                        float _5956 = _6241.z;
                        float _5961 = float(_5954);
                        float _5965 = _6269.z - _5956;
                        float _5869;
                        float _5870;
                        bool _5871;
                        bool _5872;
                        bool _5873;
                        bool _5874;
                        bool _5875;
                        bool _5876;
                        bool _5877;
                        bool _5881;
                        float _5882;
                        float _5883;
                        for (;;)
                        {
                            if (!(_5867 < 128))
                            {
                                _5869 = -1.0;
                                break;
                            }
                            if (_5868 >= _5954)
                            {
                                _5869 = -1.0;
                                break;
                            }
                            float _5984 = (((float(_5868) + 1.0) - _5837) / _5961) * _6313;
                            float _5986 = 1.0 / mix(_5956, _6269.z, _5984);
                            float _5989 = (_5863 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5859)
                            {
                                _5871 = !_5861;
                            }
                            else
                            {
                                _5871 = false;
                            }
                            if (_5871)
                            {
                                _5872 = _5863 > 0.0;
                            }
                            else
                            {
                                _5872 = false;
                            }
                            if (_5872)
                            {
                                _5873 = _5864 < _5989;
                            }
                            else
                            {
                                _5873 = false;
                            }
                            if (_5873)
                            {
                                _5874 = _5989 < _5986;
                            }
                            else
                            {
                                _5874 = false;
                            }
                            if (_5874)
                            {
                                float _6019 = ((1.0 / _5989) - _5956) / _5965;
                                if (_6019 > _5865)
                                {
                                    _5875 = _6019 < _5984;
                                }
                                else
                                {
                                    _5875 = false;
                                }
                                if (_5875)
                                {
                                    _5869 = _6019;
                                    _5870 = _5989;
                                }
                                else
                                {
                                    _5869 = _5984;
                                    _5870 = _5986;
                                }
                            }
                            else
                            {
                                _5875 = _5874;
                                _5869 = _5984;
                                _5870 = _5986;
                            }
                            if (!_5875)
                            {
                                _5868++;
                            }
                            if ((_5869 * _5945) >= 1.5)
                            {
                                float _6041 = _5869;
                                vec2 _6043 = mix(_5943, _6269.xy, vec2(_6041));
                                vec4 _6323 = texelFetch(tex11, ivec2(int(_6043.x), int(_6043.y)), 0);
                                float _6325 = _6323.w;
                                float _6046 = _5870 - _6325;
                                if (_6046 > 0.0)
                                {
                                    _5876 = _5859;
                                }
                                else
                                {
                                    _5876 = false;
                                }
                                if (_5876)
                                {
                                    _5877 = _6046 < (SceneWater_1.gWaterSsr.params.y + abs(_5870 - _5864));
                                }
                                else
                                {
                                    _5877 = false;
                                }
                                if (_5877)
                                {
                                    float _5878 = _5865;
                                    float _5879 = _5869;
                                    int _5880 = 0;
                                    for (;;)
                                    {
                                        if (!(_5880 < 5))
                                        {
                                            break;
                                        }
                                        float _6077 = (_5878 + _5879) * 0.5;
                                        vec2 _6081 = mix(_5943, _6269.xy, vec2(_6077));
                                        if ((1.0 / mix(_5956, _6269.z, _6077)) > texelFetch(tex11, ivec2(int(_6081.x), int(_6081.y)), 0).w)
                                        {
                                            _5882 = _5878;
                                            _5883 = _6077;
                                        }
                                        else
                                        {
                                            _5882 = _6077;
                                            _5883 = _5879;
                                        }
                                        _5878 = _5882;
                                        _5879 = _5883;
                                        _5880++;
                                        continue;
                                    }
                                    float _6099 = 1.0 / mix(_5956, _6269.z, _5878);
                                    float _6102 = 1.0 / mix(_5956, _6269.z, _5879);
                                    vec2 _6107 = mix(_5943, _6269.xy, vec2(_5879));
                                    if ((_6102 - texelFetch(tex11, ivec2(int(_6107.x), int(_6107.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_6102 - _6099)))
                                    {
                                        vec2 _6353 = mix(_5943, _6269.xy, vec2(_5878)) - vec2(0.5);
                                        vec2 _6354 = floor(_6353);
                                        vec2 _6355 = _6353 - _6354;
                                        vec2 _6357 = _6354 + vec2(0.5);
                                        vec2 _6359 = _6354 + vec2(1.5, 0.5);
                                        float _6361 = _6355.x;
                                        vec2 _6363 = _6354 + vec2(0.5, 1.5);
                                        vec2 _6365 = _6354 + vec2(1.5);
                                        float _6117 = _6099 - mix(mix(texelFetch(tex11, ivec2(int(_6357.x), int(_6357.y)), 0).w, texelFetch(tex11, ivec2(int(_6359.x), int(_6359.y)), 0).w, _6361), mix(texelFetch(tex11, ivec2(int(_6363.x), int(_6363.y)), 0).w, texelFetch(tex11, ivec2(int(_6365.x), int(_6365.y)), 0).w, _6361), _6355.y);
                                        vec2 _6421 = mix(_5943, _6269.xy, vec2(_5879)) - vec2(0.5);
                                        vec2 _6422 = floor(_6421);
                                        vec2 _6423 = _6421 - _6422;
                                        vec2 _6425 = _6422 + vec2(0.5);
                                        vec2 _6427 = _6422 + vec2(1.5, 0.5);
                                        float _6429 = _6423.x;
                                        vec2 _6431 = _6422 + vec2(0.5, 1.5);
                                        vec2 _6433 = _6422 + vec2(1.5);
                                        float _6122 = _6102 - mix(mix(texelFetch(tex11, ivec2(int(_6425.x), int(_6425.y)), 0).w, texelFetch(tex11, ivec2(int(_6427.x), int(_6427.y)), 0).w, _6429), mix(texelFetch(tex11, ivec2(int(_6431.x), int(_6431.y)), 0).w, texelFetch(tex11, ivec2(int(_6433.x), int(_6433.y)), 0).w, _6429), _6423.y);
                                        if (_6122 > _6117)
                                        {
                                            _5863 = max(_5878 + ((_5879 - _5878) * clamp((-_6117) / (_6122 - _6117), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5863 = _5879;
                                        }
                                        _5869 = _5863;
                                        break;
                                    }
                                }
                                bool _6142 = _6046 <= 0.0;
                                if (_5862)
                                {
                                    _5881 = _6142;
                                }
                                else
                                {
                                    _5881 = false;
                                }
                                _5862 = _5881;
                                _5863 = _6325;
                                _5859 = _6142;
                            }
                            if (_5862)
                            {
                                _5866 = _5869;
                            }
                            _5861 = _5875;
                            _5864 = _5870;
                            _5865 = _5869;
                            _5867++;
                            continue;
                        }
                        if (_5869 < 0.0)
                        {
                            float _6492 = _5799.z;
                            float _6493 = _5931.z - _6492;
                            float _6486;
                            if (abs(_6493) > 9.9999997473787516355514526367188e-05)
                            {
                                _6486 = clamp(((1.0 / mix(_5956, _6269.z, _5866)) - _6492) / _6493, 0.0, 1.0);
                            }
                            else
                            {
                                _6486 = _5866;
                            }
                            float _6503 = _6486 * _5860;
                            _16693 = _6503;
                            _16653 = _16689;
                            _16654 = _16690;
                            _16655 = _16691;
                            _16656 = _16692;
                            _16657 = _6503;
                            break;
                        }
                        vec2 _16718 = mix(_5943, _6269.xy, vec2(_5869));
                        float _16719 = 1.0 / mix(_5956, _6269.z, _5869);
                        float _6510 = _5799.z;
                        float _6511 = _5931.z - _6510;
                        float _6504;
                        if (abs(_6511) > 9.9999997473787516355514526367188e-05)
                        {
                            _6504 = clamp(((1.0 / mix(_5956, _6269.z, _5869)) - _6510) / _6511, 0.0, 1.0);
                        }
                        else
                        {
                            _6504 = _5869;
                        }
                        float _6521 = _6504 * _5860;
                        float _16720 = _6521;
                        float _16722 = _6521;
                        vec2 _6188 = min(_16718 - SceneWater_1.gWaterSsr.viewport.xy, _5941 - _16718) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _5870 = clamp(min(_6188.x, _6188.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5870 = 1.0;
                        }
                        _16653 = _16718;
                        _16654 = _16719;
                        _16655 = _16720;
                        _16656 = ((_5870 * clamp((_5914 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16720 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _5730));
                        _16657 = _16722;
                        break;
                    } while(false);
                    vec3 _16619;
                    bool _16620;
                    do
                    {
                        vec3 _16632 = _5165;
                        bool _16633 = false;
                        if (_16655 > 0.0)
                        {
                            vec3 _6535 = (_5422 + (_5165 * _16655)) - SceneWater_1.gWaterProbe.xyz;
                            float _6536 = length(_6535);
                            if (_6536 > 0.5)
                            {
                                vec3 _6540 = _6535 / vec3(_6536);
                                _16632 = _6540;
                                _16619 = _6540;
                                _16620 = _16633;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _6568;
                            do
                            {
                                vec3 _6569 = _5422;
                                int _6578 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_6578 == 1)
                                {
                                    vec3 _6588 = _6569;
                                    vec2 _6594 = abs(_6588.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _6599 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_6594.x, _6594.y));
                                    if (_6599 <= 0.0)
                                    {
                                        _6568 = _5165;
                                        break;
                                    }
                                    vec3 _6604 = _6569;
                                    _6604.z = clamp(_6604.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _6569 = _6604;
                                    float _6570;
                                    if (abs(_5165.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6570 = _5165.x;
                                    }
                                    else
                                    {
                                        _6570 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6571;
                                    if (abs(_5165.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6571 = _5165.y;
                                    }
                                    else
                                    {
                                        _6571 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6572;
                                    if (abs(_5165.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6572 = _5165.z;
                                    }
                                    else
                                    {
                                        _6572 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6629 = _6570;
                                    vec3 _6632 = vec3(_6629, _6571, _6572);
                                    vec3 _6639 = max((SceneWater_1.gWaterBoxMax.xyz - _6569) / _6632, (SceneWater_1.gWaterBoxMin.xyz - _6569) / _6632);
                                    float _6644 = min(_6639.x, min(_6639.y, _6639.z));
                                    if (_6644 <= 0.0)
                                    {
                                        _6568 = _5165;
                                        break;
                                    }
                                    vec3 _6652 = normalize((_6569 + (_5165 * _6644)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_5165.z > 0.0)
                                    {
                                        _6570 = _6599 * clamp((_6652.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6570 = _6599;
                                    }
                                    _6568 = normalize(mix(_5165, _6652, vec3(_6570)));
                                    break;
                                }
                                if (_6578 == 2)
                                {
                                    vec3 _6676;
                                    do
                                    {
                                        vec3 _6680 = _6569 - SceneWater_1.gWaterProbe.xyz;
                                        float _6681 = dot(_6680, _5165);
                                        float _6684 = dot(_6680, _6680) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_6684 >= 0.0)
                                        {
                                            _6676 = _5165;
                                            break;
                                        }
                                        _6676 = normalize(_6680 + (_5165 * ((-_6681) + sqrt(max((_6681 * _6681) - _6684, 0.0)))));
                                        break;
                                    } while(false);
                                    _6568 = _6676;
                                    break;
                                }
                                _6568 = _5165;
                                break;
                            } while(false);
                            _16632 = _6568;
                            _16619 = _6568;
                            _16620 = _16633;
                            break;
                        }
                        _6699 = false;
                        vec3 _6525;
                        bool _6700;
                        do
                        {
                            _6525 = _5165;
                            float _6850 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _6714 = _5422 - SceneWater_1.gWaterProbe.xyz;
                            float _6716 = max(length(_6714), 0.5);
                            float _6701;
                            if (length(_6714) > 0.5)
                            {
                                _6701 = length(_6714) - textureLod(tex10, vec3(_6714.xzy), 0.0).w;
                            }
                            else
                            {
                                _6701 = -1.0;
                            }
                            float _6702;
                            if (_16657 > 0.0)
                            {
                                vec3 _6728 = _6714 + (_5165 * _16657);
                                vec3 _6881 = vec3(_6728.xzy);
                                vec3 _6883;
                                do
                                {
                                    vec3 _6887 = abs(_6881);
                                    float _6888 = _6887.x;
                                    float _6889 = _6887.y;
                                    float _6892 = max(_6888, max(_6889, _6887.z));
                                    vec3 _6894 = _6881 / vec3(_6892);
                                    vec3 _6909 = (((min(floor(((_6894 * 0.5) + vec3(0.5)) * _6850), vec3(_6850 - 1.0)) + vec3(0.5)) / vec3(_6850)) * 2.0) - vec3(1.0);
                                    if (_6888 >= _6892)
                                    {
                                        _6883 = vec3(_6894.x, _6909.yz);
                                        break;
                                    }
                                    if (_6889 >= _6892)
                                    {
                                        _6883 = vec3(_6909.x, _6894.y, _6909.z);
                                        break;
                                    }
                                    _6883 = vec3(_6909.xy, _6894.z);
                                    break;
                                } while(false);
                                _6701 = _16657;
                                _6702 = length(_6728) - textureLod(tex10, _6883, 0.0).w;
                            }
                            else
                            {
                                float _6725 = _6701;
                                _6701 = 0.0;
                                _6702 = _6725;
                            }
                            int _6703 = 1;
                            bool _6704;
                            float _6709;
                            vec3 _6947;
                            vec3 _7011;
                            for (;;)
                            {
                                bool _6733_ladder_break = false;
                                do
                                {
                                    if (!(_6703 <= 12))
                                    {
                                        _6733_ladder_break = true;
                                        break;
                                    }
                                    float _6742 = float(_6703) * 0.07916666567325592041015625;
                                    float _6745 = (_6716 * _6742) / (1.0 - _6742);
                                    if (_6745 <= _6701)
                                    {
                                        break;
                                    }
                                    vec3 _6751 = _6714 + (_5165 * _6745);
                                    vec3 _6945 = vec3(_6751.xzy);
                                    do
                                    {
                                        vec3 _6951 = abs(_6945);
                                        float _6952 = _6951.x;
                                        float _6953 = _6951.y;
                                        float _6956 = max(_6952, max(_6953, _6951.z));
                                        vec3 _6958 = _6945 / vec3(_6956);
                                        vec3 _6973 = (((min(floor(((_6958 * 0.5) + vec3(0.5)) * _6850), vec3(_6850 - 1.0)) + vec3(0.5)) / vec3(_6850)) * 2.0) - vec3(1.0);
                                        if (_6952 >= _6956)
                                        {
                                            _6947 = vec3(_6958.x, _6973.yz);
                                            break;
                                        }
                                        if (_6953 >= _6956)
                                        {
                                            _6947 = vec3(_6973.x, _6958.y, _6973.z);
                                            break;
                                        }
                                        _6947 = vec3(_6973.xy, _6958.z);
                                        break;
                                    } while(false);
                                    float _6939 = length(_6751) - textureLod(tex10, _6947, 0.0).w;
                                    if (_6939 >= 0.0)
                                    {
                                        _6704 = _6702 < 0.0;
                                    }
                                    else
                                    {
                                        _6704 = false;
                                    }
                                    if (_6704)
                                    {
                                        float _6705 = _6701;
                                        float _6706 = _6745;
                                        float _6707 = _6939;
                                        int _6708 = 0;
                                        for (;;)
                                        {
                                            if (!(_6708 < 5))
                                            {
                                                break;
                                            }
                                            float _6771 = _6706;
                                            float _6773 = (_6705 + _6771) * 0.5;
                                            vec3 _6775 = _6714 + (_5165 * _6773);
                                            vec3 _7009 = vec3(_6775.xzy);
                                            do
                                            {
                                                vec3 _7015 = abs(_7009);
                                                float _7016 = _7015.x;
                                                float _7017 = _7015.y;
                                                float _7020 = max(_7016, max(_7017, _7015.z));
                                                vec3 _7022 = _7009 / vec3(_7020);
                                                vec3 _7037 = (((min(floor(((_7022 * 0.5) + vec3(0.5)) * _6850), vec3(_6850 - 1.0)) + vec3(0.5)) / vec3(_6850)) * 2.0) - vec3(1.0);
                                                if (_7016 >= _7020)
                                                {
                                                    _7011 = vec3(_7022.x, _7037.yz);
                                                    break;
                                                }
                                                if (_7017 >= _7020)
                                                {
                                                    _7011 = vec3(_7037.x, _7022.y, _7037.z);
                                                    break;
                                                }
                                                _7011 = vec3(_7037.xy, _7022.z);
                                                break;
                                            } while(false);
                                            float _7003 = length(_6775) - textureLod(tex10, _7011, 0.0).w;
                                            if (_7003 >= 0.0)
                                            {
                                                _6706 = _6773;
                                                _6707 = _7003;
                                            }
                                            else
                                            {
                                                _6705 = _6773;
                                            }
                                            _6708++;
                                            continue;
                                        }
                                        vec3 _6789 = _6714 + (_5165 * _6706);
                                        if (_6707 <= ((0.5 + ((length(_6789) * 12.0) / _6850)) + (_6706 - _6705)))
                                        {
                                            vec3 _6804 = _6714 + (_5165 * _6705);
                                            float _7066 = length(_6804) - textureLod(tex10, vec3(_6804.xzy), 0.0).w;
                                            float _7081 = length(_6789) - textureLod(tex10, vec3(_6789.xzy), 0.0).w;
                                            if (_7081 > _7066)
                                            {
                                                _6709 = max(_6705 + ((_6706 - _6705) * clamp((-_7066) / (_7081 - _7066), -1.0, 2.0)), 0.5 * _6706);
                                            }
                                            else
                                            {
                                                _6709 = _6706;
                                            }
                                            _6525 = _6714 + (_5165 * _6709);
                                            _6699 = true;
                                            _6700 = true;
                                            _6733_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _6701 = _6745;
                                    _6702 = _6939;
                                    break;
                                } while(false);
                                if (_6733_ladder_break)
                                {
                                    break;
                                }
                                _6703++;
                                continue;
                            }
                            if (_6699)
                            {
                                break;
                            }
                            _6699 = true;
                            _6700 = false;
                            break;
                        } while(false);
                        if (_6700)
                        {
                            vec3 _6555 = normalize(_6525);
                            _16632 = _6555;
                            _16619 = _6555;
                            _16620 = _16633;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16633 = true;
                            vec3 _7089;
                            do
                            {
                                vec3 _7093 = _5422 - SceneWater_1.gWaterFarProbe.xyz;
                                float _7094 = dot(_7093, _5165);
                                float _7097 = dot(_7093, _7093) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_7097 >= 0.0)
                                {
                                    _7089 = _5165;
                                    break;
                                }
                                _7089 = normalize(_7093 + (_5165 * ((-_7094) + sqrt(max((_7094 * _7094) - _7097, 0.0)))));
                                break;
                            } while(false);
                            _16632 = _7089;
                        }
                        _16619 = _16632;
                        _16620 = _16633;
                        break;
                    } while(false);
                    vec3 _7117 = vec3(_16619.xzy);
                    float _7132 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _7134;
                    do
                    {
                        if (_16620)
                        {
                            _7134 = textureLod(tex14, _7117, _7132);
                            break;
                        }
                        _7134 = textureLod(tex10, _7117, _7132);
                        break;
                    } while(false);
                    vec3 _5166;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _7154 = vec2(max(_5730, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16592 = _5165;
                        vec3 _16593 = _5198;
                        vec2 _16596 = _7154 * _7154;
                        vec3 _7161 = _5198 - (_5165 * dot(_5198, _5165));
                        float _7162 = length(_7161);
                        vec3 _7149;
                        if (_7162 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_5165.z) < 0.89999997615814208984375)
                            {
                                _7149 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _7149 = vec3(1.0, 0.0, 0.0);
                            }
                            _7149 = normalize(cross(cross(_5165, _7149), _5165));
                        }
                        else
                        {
                            _7149 = _7161 / vec3(_7162);
                        }
                        vec3 _7183 = cross(_5165, _7149);
                        int _5167 = 0;
                        _5166 = _7134.xyz;
                        vec3 _7193;
                        bool _7194;
                        vec3 _7195;
                        for (;;)
                        {
                            if (!(_5167 < 32))
                            {
                                break;
                            }
                            if (_5167 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _7200 = SceneWater_1.gWaterLights.data[_5167].xyz - _5422;
                                float _7201 = length(_7200);
                                if (_7201 < 0.00999999977648258209228515625)
                                {
                                    _7193 = vec3(0.0);
                                    break;
                                }
                                vec3 _7206 = _7200 / vec3(_7201);
                                float _7208 = dot(_7206, _16592);
                                float _7212 = clamp(dot(_7206, _16593) * 20.0, 0.0, 1.0);
                                if (_7208 < 0.001000000047497451305389404296875)
                                {
                                    _7194 = true;
                                }
                                else
                                {
                                    _7194 = _7212 <= 0.0;
                                }
                                if (_7194)
                                {
                                    _7193 = vec3(0.0);
                                    break;
                                }
                                float _7224 = atan(SceneWater_1.gWaterLights.data[_5167].w / max(_7201, 5.0));
                                float _7225 = _7224 * _7224;
                                vec2 _7228 = _16596 + vec2(_7225);
                                vec2 _7235 = vec2(dot(_7206, _7183), dot(_7206, _7149)) / vec2(_7208);
                                float _7236 = _7235.x;
                                float _7238 = _7228.x;
                                float _7241 = _7235.y;
                                float _7243 = _7228.y;
                                float _7245 = (1.0 + ((_7236 * _7236) / _7238)) + ((_7241 * _7241) / _7243);
                                vec3 _7256 = SceneWater_1.gWaterLightColors.data[_5167].xyz * ((_7225 * _7212) / (((((sqrt(_7238 * _7243) * _7245) * _7245) * _7208) * _7208) * _7208));
                                if (max(_7256.x, max(_7256.y, _7256.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _7193 = vec3(0.0);
                                    break;
                                }
                                vec3 _7265 = SceneWater_1.gWaterLights.data[_5167].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _7266 = length(_7265);
                                if (_7266 > 0.00999999977648258209228515625)
                                {
                                    _7195 = _7256 * clamp(((textureLod(tex10, vec3((_7265 / vec3(_7266)).xzy), 0.0).w - _7266) / max(SceneWater_1.gWaterLightColors.data[_5167].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _7195 = _7256;
                                }
                                _7193 = _7195;
                                break;
                            } while(false);
                            _5167++;
                            _5166 += _7193;
                            continue;
                        }
                    }
                    else
                    {
                        _5166 = _7134.xyz;
                    }
                    vec4 _7313;
                    do
                    {
                        if (_16656 <= 0.0)
                        {
                            _7313 = vec4(0.0);
                            break;
                        }
                        float _7330 = ((_5730 * SceneWater_1.gWaterSsr.fade.y) * _16655) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16654, 0.0500000007450580596923828125)));
                        vec3 _7314;
                        if (false)
                        {
                            float _7346 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _7355 = clamp(log2(max(max(_7330, _7330 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _7315 = 0;
                            _7314 = vec3(0.0);
                            vec3 _7612;
                            float _7767;
                            float _7784;
                            float _7801;
                            for (;;)
                            {
                                if (!(_7315 < 4))
                                {
                                    break;
                                }
                                vec2 _7376 = vec2(_16653.x, clamp(_16653.y + ((((float(_7315) + _5837) * 0.5) - 1.0) * _7330), SceneWater_1.gWaterSsr.viewport.y, _7346));
                                _7611 = false;
                                do
                                {
                                    float _7625 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16654, 0.0500000007450580596923828125)));
                                    vec2 _7628 = _7376 / SceneWater_1.gWaterSsr.target.xy;
                                    int _7613 = 0;
                                    float _7614 = _7355;
                                    float _7615 = 1.0;
                                    vec3 _7616 = vec3(0.0);
                                    vec2 _7630 = _7376 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_7613 < 8))
                                        {
                                            break;
                                        }
                                        if (_7614 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _7644 = _7614;
                                        vec4 _7645 = textureLod(tex11, _7628, _7644);
                                        float _7772 = (0.25 + (0.0500000007450580596923828125 * _16654)) + (exp2(_7644) * _7625);
                                        float _7774 = abs(_7645.w - _16654);
                                        if (_7774 < (2.0 * _7772))
                                        {
                                            _7767 = clamp(2.0 - (_7774 / _7772), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7767 = 0.0;
                                        }
                                        float _7652 = _7615;
                                        float _7653 = _7767 * _7652;
                                        vec3 _7657 = _7616 + (_7645.xyz * _7653);
                                        float _7659 = _7652 - _7653;
                                        if (_7659 <= 0.001000000047497451305389404296875)
                                        {
                                            _7611 = true;
                                            _7612 = _7657;
                                            break;
                                        }
                                        _7613++;
                                        _7614 -= 1.0;
                                        _7615 = _7659;
                                        _7616 = _7657;
                                        continue;
                                    }
                                    if (_7611)
                                    {
                                        break;
                                    }
                                    vec4 _7674 = textureLod(tex11, _7628, 0.0);
                                    vec4 _7617 = _7674;
                                    float _7789 = (0.25 + (0.0500000007450580596923828125 * _16654)) + _7625;
                                    float _7791 = abs(_7674.w - _16654);
                                    if (_7791 < (2.0 * _7789))
                                    {
                                        _7784 = clamp(2.0 - (_7791 / _7789), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7784 = 0.0;
                                    }
                                    if (_7784 < 1.0)
                                    {
                                        vec2 _7680 = floor(_7630);
                                        vec2 _7681 = _7630 - _7680;
                                        int _7618 = 0;
                                        vec3 _7620 = vec3(0.0);
                                        float _7619 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7618 < 4))
                                            {
                                                break;
                                            }
                                            int _7690 = _7618;
                                            vec2 _7696 = vec2(float(_7690 & 1), float(_7690 >> 1));
                                            vec2 _7699 = (_7680 + _7696) + vec2(0.5);
                                            vec4 _7707 = texelFetch(tex11, ivec2(int(_7699.x), int(_7699.y)), 0);
                                            vec2 _7711 = mix(vec2(1.0) - _7681, _7681, _7696);
                                            float _7806 = (0.25 + (0.0500000007450580596923828125 * _16654)) + _7625;
                                            float _7808 = abs(_7707.w - _16654);
                                            if (_7808 < (2.0 * _7806))
                                            {
                                                _7801 = clamp(2.0 - (_7808 / _7806), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _7801 = 0.0;
                                            }
                                            float _7717 = (_7711.x * _7711.y) * _7801;
                                            _7618++;
                                            _7620 += (_7707.xyz * _7717);
                                            _7619 += _7717;
                                            continue;
                                        }
                                        if (_7619 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _7737 = _7617;
                                            vec3 _7740 = mix(_7620 / vec3(_7619), _7737.xyz, vec3(_7784));
                                            vec4 _16959 = _7737;
                                            _16959.x = _7740.x;
                                            _16959.y = _7740.y;
                                            _16959.z = _7740.z;
                                            _7617 = _16959;
                                        }
                                    }
                                    _7611 = true;
                                    _7612 = _7616 + (_7617.xyz * _7615);
                                    break;
                                } while(false);
                                _7315++;
                                _7314 += _7612;
                                continue;
                            }
                            _7314 *= vec3(0.25);
                        }
                        else
                        {
                            _7404 = false;
                            vec3 _7405;
                            do
                            {
                                float _7418 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16654, 0.0500000007450580596923828125)));
                                vec2 _7421 = _16653 / SceneWater_1.gWaterSsr.target.xy;
                                int _7406 = 0;
                                float _7407 = clamp(log2(max(_7330, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _7408 = 1.0;
                                vec3 _7409 = vec3(0.0);
                                vec2 _7423 = _16653 - vec2(0.5);
                                float _7560;
                                for (;;)
                                {
                                    if (!(_7406 < 8))
                                    {
                                        break;
                                    }
                                    if (_7407 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _7437 = _7407;
                                    vec4 _7438 = textureLod(tex11, _7421, _7437);
                                    float _7565 = (0.25 + (0.0500000007450580596923828125 * _16654)) + (exp2(_7437) * _7418);
                                    float _7567 = abs(_7438.w - _16654);
                                    if (_7567 < (2.0 * _7565))
                                    {
                                        _7560 = clamp(2.0 - (_7567 / _7565), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7560 = 0.0;
                                    }
                                    float _7445 = _7408;
                                    float _7446 = _7560 * _7445;
                                    vec3 _7450 = _7409 + (_7438.xyz * _7446);
                                    float _7452 = _7445 - _7446;
                                    if (_7452 <= 0.001000000047497451305389404296875)
                                    {
                                        _7404 = true;
                                        _7405 = _7450;
                                        break;
                                    }
                                    _7406++;
                                    _7407 -= 1.0;
                                    _7408 = _7452;
                                    _7409 = _7450;
                                    continue;
                                }
                                if (_7404)
                                {
                                    break;
                                }
                                vec4 _7467 = textureLod(tex11, _7421, 0.0);
                                vec4 _7410 = _7467;
                                float _7582 = (0.25 + (0.0500000007450580596923828125 * _16654)) + _7418;
                                float _7584 = abs(_7467.w - _16654);
                                float _7577;
                                if (_7584 < (2.0 * _7582))
                                {
                                    _7577 = clamp(2.0 - (_7584 / _7582), 0.0, 1.0);
                                }
                                else
                                {
                                    _7577 = 0.0;
                                }
                                if (_7577 < 1.0)
                                {
                                    vec2 _7473 = floor(_7423);
                                    vec2 _7474 = _7423 - _7473;
                                    int _7411 = 0;
                                    vec3 _7413 = vec3(0.0);
                                    float _7412 = 0.0;
                                    float _7594;
                                    for (;;)
                                    {
                                        if (!(_7411 < 4))
                                        {
                                            break;
                                        }
                                        int _7483 = _7411;
                                        vec2 _7489 = vec2(float(_7483 & 1), float(_7483 >> 1));
                                        vec2 _7492 = (_7473 + _7489) + vec2(0.5);
                                        vec4 _7500 = texelFetch(tex11, ivec2(int(_7492.x), int(_7492.y)), 0);
                                        vec2 _7504 = mix(vec2(1.0) - _7474, _7474, _7489);
                                        float _7599 = (0.25 + (0.0500000007450580596923828125 * _16654)) + _7418;
                                        float _7601 = abs(_7500.w - _16654);
                                        if (_7601 < (2.0 * _7599))
                                        {
                                            _7594 = clamp(2.0 - (_7601 / _7599), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7594 = 0.0;
                                        }
                                        float _7510 = (_7504.x * _7504.y) * _7594;
                                        _7411++;
                                        _7413 += (_7500.xyz * _7510);
                                        _7412 += _7510;
                                        continue;
                                    }
                                    if (_7412 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _7530 = _7410;
                                        vec3 _7533 = mix(_7413 / vec3(_7412), _7530.xyz, vec3(_7577));
                                        vec4 _16953 = _7530;
                                        _16953.x = _7533.x;
                                        _16953.y = _7533.y;
                                        _16953.z = _7533.z;
                                        _7410 = _16953;
                                    }
                                }
                                _7404 = true;
                                _7405 = _7409 + (_7410.xyz * _7408);
                                break;
                            } while(false);
                            _7314 = _7405;
                        }
                        _7313 = vec4(_7314, _16656);
                        break;
                    } while(false);
                    vec3 _7837;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _7837 = _7313.xyz * _7313.w;
                            break;
                        }
                        _7837 = mix(_5166, _7313.xyz, vec3(_7313.w));
                        break;
                    } while(false);
                    float _5329 = 1.0 - clamp(dot(_5219, _5190), 0.0, 1.0);
                    float _5330 = _5329 * _5329;
                    float _5168;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _5168 = 1.0;
                    }
                    else
                    {
                        _5168 = _4068.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _5330) * _5330) * _5329), SceneWater_1.gWaterParams.y);
                    }
                    _4071 = max(_7837 - vec3(1.0), vec3(0.0)) * _5168;
                    vec3 _7893 = clamp(_7837, vec3(0.0), vec3(1.0));
                    vec3 _7861 = _7893 * 12.9200000762939453125;
                    vec3 _7865 = (pow(_7893, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _7855;
                    if (_7893.x <= 0.003130800090730190277099609375)
                    {
                        _7855 = _7861.x;
                    }
                    else
                    {
                        _7855 = _7865.x;
                    }
                    float _7856;
                    if (_7893.y <= 0.003130800090730190277099609375)
                    {
                        _7856 = _7861.y;
                    }
                    else
                    {
                        _7856 = _7865.y;
                    }
                    float _7857;
                    if (_7893.z <= 0.003130800090730190277099609375)
                    {
                        _7857 = _7861.z;
                    }
                    else
                    {
                        _7857 = _7865.z;
                    }
                    _4068 = vec4(vec3(_7855, _7856, _7857), _5168);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_4945 == 2)
                {
                    vec3 _7894;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _7894 = vNormal.xyz;
                    }
                    else
                    {
                        _7894 = _4084;
                    }
                    if (dot(_7894, vView.xyz) > 0.0)
                    {
                        _7894 = -_7894;
                    }
                    vec3 _8098 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8134 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8138 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8142 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8143 = cross(_8138, _8142);
                    vec3 _8152 = vec3(dot(_8098, _8143), dot(_8098, cross(_8142, _8134)), dot(_8098, cross(_8134, _8138))) / vec3(dot(_8134, _8143));
                    vec3 _7919 = -vView.xyz;
                    vec3 _8243 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8247 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8251 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8252 = cross(_8247, _8251);
                    vec3 _7921 = normalize(vec3(dot(_7919, _8252), dot(_7919, cross(_8251, _8243)), dot(_7919, cross(_8243, _8247))) / vec3(dot(_8243, _8252)));
                    vec3 _8352 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8356 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8360 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8361 = cross(_8356, _8360);
                    vec3 _7924 = normalize(vec3(dot(_7894, _8361), dot(_7894, cross(_8360, _8352)), dot(_7894, cross(_8352, _8356))) / vec3(dot(_8352, _8361)));
                    vec3 _7929 = normalize(vec3(_7924.xy * 0.00999999977648258209228515625, _7924.z));
                    vec3 _7895;
                    if (abs(_7929.z) < 0.89999997615814208984375)
                    {
                        _7895 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _7895 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7938 = normalize(cross(_7895, _7929));
                    vec2 _7942 = _4931 * SceneWater_1.gWaterParams.x;
                    vec3 _7950 = normalize((_7929 + (_7938 * _7942.x)) + (cross(_7929, _7938) * _7942.y));
                    vec3 _7952 = reflect(-_7921, _7950);
                    float _7953 = dot(_7952, _7929);
                    vec3 _7896;
                    if (_7953 < 0.0)
                    {
                        _7896 = normalize(_7952 - (_7929 * (2.0 * _7953)));
                    }
                    else
                    {
                        _7896 = _7952;
                    }
                    float _8460 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _8481 = vec4(_8152, 1.0);
                    vec3 _8489 = vec3(dot(_8481, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_8481, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_8481, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _8528 = _8489 + (vec3(dot(_7929, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7929, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7929, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_8489.z))));
                    vec3 _7977 = normalize(vec3(dot(_7896, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7896, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7896, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _8566 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16395;
                    float _16396;
                    float _16397;
                    float _16398;
                    float _16399;
                    do
                    {
                        vec2 _16431 = vec2(0.0);
                        float _16432 = 0.0;
                        float _16433 = 0.0;
                        float _16434 = 0.0;
                        float _16435 = 0.0;
                        bool _8588;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _8588 = true;
                        }
                        else
                        {
                            _8588 = _8460 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_8588)
                        {
                            _8588 = true;
                        }
                        else
                        {
                            _8588 = _8528.z <= 0.0500000007450580596923828125;
                        }
                        if (_8588)
                        {
                            _16395 = _16431;
                            _16396 = _16432;
                            _16397 = _16433;
                            _16398 = _16434;
                            _16399 = _16435;
                            break;
                        }
                        float _8643 = _7977.z;
                        float _8589;
                        if (_8643 < 0.0)
                        {
                            _8589 = min(SceneWater_1.gWaterSsr.params.z, (_8528.z - 0.0500000007450580596923828125) / (-_8643));
                        }
                        else
                        {
                            _8589 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_8589 <= 0.0)
                        {
                            _16395 = _16431;
                            _16396 = _16432;
                            _16397 = _16433;
                            _16398 = _16434;
                            _16399 = _16435;
                            break;
                        }
                        vec3 _8660 = _8528 + (_7977 * _8589);
                        float _8949 = _8528.z;
                        vec3 _8970 = vec3((((vec2(((_8528.x * SceneWater_1.gWaterSsr.projection.x) / _8949) + SceneWater_1.gWaterSsr.projection.z, -(((_8528.y * SceneWater_1.gWaterSsr.projection.y) / _8949) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8949);
                        float _8977 = _8660.z;
                        vec3 _8998 = vec3((((vec2(((_8660.x * SceneWater_1.gWaterSsr.projection.x) / _8977) + SceneWater_1.gWaterSsr.projection.z, -(((_8660.y * SceneWater_1.gWaterSsr.projection.y) / _8977) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8977);
                        vec2 _8670 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _8672 = _8970.xy;
                        vec2 _8673 = _8998.xy - _8672;
                        float _8674 = length(_8673);
                        float _9002 = _8673.x;
                        float _8999;
                        if (_9002 > 0.0)
                        {
                            _8999 = min(1.0, (_8670.x - _8970.x) / _9002);
                        }
                        else
                        {
                            if (_9002 < 0.0)
                            {
                                _8999 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _8970.x) / _9002);
                            }
                            else
                            {
                                _8999 = 1.0;
                            }
                        }
                        float _9021 = _8673.y;
                        if (_9021 > 0.0)
                        {
                            _8999 = min(_8999, (_8670.y - _8970.y) / _9021);
                        }
                        else
                        {
                            if (_9021 < 0.0)
                            {
                                _8999 = min(_8999, (SceneWater_1.gWaterSsr.viewport.y - _8970.y) / _9021);
                            }
                        }
                        float _9042 = max(_8999, 0.0);
                        if ((_8674 * _9042) < 1.5)
                        {
                            _16395 = _16431;
                            _16396 = _16432;
                            _16397 = _16433;
                            _16398 = _16434;
                            _16399 = _16435;
                            break;
                        }
                        int _8683 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _8592 = -1.0;
                        _8588 = true;
                        bool _8590 = false;
                        float _8593 = _8528.z;
                        float _8594 = 0.0;
                        bool _8591 = true;
                        float _8595 = 0.0;
                        int _8596 = 0;
                        int _8597 = 0;
                        float _8685 = _8970.z;
                        float _8690 = float(_8683);
                        float _8694 = _8998.z - _8685;
                        float _8598;
                        float _8599;
                        bool _8600;
                        bool _8601;
                        bool _8602;
                        bool _8603;
                        bool _8604;
                        bool _8605;
                        bool _8606;
                        bool _8610;
                        float _8611;
                        float _8612;
                        for (;;)
                        {
                            if (!(_8596 < 128))
                            {
                                _8598 = -1.0;
                                break;
                            }
                            if (_8597 >= _8683)
                            {
                                _8598 = -1.0;
                                break;
                            }
                            float _8713 = (((float(_8597) + 1.0) - _8566) / _8690) * _9042;
                            float _8715 = 1.0 / mix(_8685, _8998.z, _8713);
                            float _8718 = (_8592 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_8588)
                            {
                                _8600 = !_8590;
                            }
                            else
                            {
                                _8600 = false;
                            }
                            if (_8600)
                            {
                                _8601 = _8592 > 0.0;
                            }
                            else
                            {
                                _8601 = false;
                            }
                            if (_8601)
                            {
                                _8602 = _8593 < _8718;
                            }
                            else
                            {
                                _8602 = false;
                            }
                            if (_8602)
                            {
                                _8603 = _8718 < _8715;
                            }
                            else
                            {
                                _8603 = false;
                            }
                            if (_8603)
                            {
                                float _8748 = ((1.0 / _8718) - _8685) / _8694;
                                if (_8748 > _8594)
                                {
                                    _8604 = _8748 < _8713;
                                }
                                else
                                {
                                    _8604 = false;
                                }
                                if (_8604)
                                {
                                    _8598 = _8748;
                                    _8599 = _8718;
                                }
                                else
                                {
                                    _8598 = _8713;
                                    _8599 = _8715;
                                }
                            }
                            else
                            {
                                _8604 = _8603;
                                _8598 = _8713;
                                _8599 = _8715;
                            }
                            if (!_8604)
                            {
                                _8597++;
                            }
                            if ((_8598 * _8674) >= 1.5)
                            {
                                float _8770 = _8598;
                                vec2 _8772 = mix(_8672, _8998.xy, vec2(_8770));
                                vec4 _9052 = texelFetch(tex11, ivec2(int(_8772.x), int(_8772.y)), 0);
                                float _9054 = _9052.w;
                                float _8775 = _8599 - _9054;
                                if (_8775 > 0.0)
                                {
                                    _8605 = _8588;
                                }
                                else
                                {
                                    _8605 = false;
                                }
                                if (_8605)
                                {
                                    _8606 = _8775 < (SceneWater_1.gWaterSsr.params.y + abs(_8599 - _8593));
                                }
                                else
                                {
                                    _8606 = false;
                                }
                                if (_8606)
                                {
                                    float _8607 = _8594;
                                    float _8608 = _8598;
                                    int _8609 = 0;
                                    for (;;)
                                    {
                                        if (!(_8609 < 5))
                                        {
                                            break;
                                        }
                                        float _8806 = (_8607 + _8608) * 0.5;
                                        vec2 _8810 = mix(_8672, _8998.xy, vec2(_8806));
                                        if ((1.0 / mix(_8685, _8998.z, _8806)) > texelFetch(tex11, ivec2(int(_8810.x), int(_8810.y)), 0).w)
                                        {
                                            _8611 = _8607;
                                            _8612 = _8806;
                                        }
                                        else
                                        {
                                            _8611 = _8806;
                                            _8612 = _8608;
                                        }
                                        _8607 = _8611;
                                        _8608 = _8612;
                                        _8609++;
                                        continue;
                                    }
                                    float _8828 = 1.0 / mix(_8685, _8998.z, _8607);
                                    float _8831 = 1.0 / mix(_8685, _8998.z, _8608);
                                    vec2 _8836 = mix(_8672, _8998.xy, vec2(_8608));
                                    if ((_8831 - texelFetch(tex11, ivec2(int(_8836.x), int(_8836.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_8831 - _8828)))
                                    {
                                        vec2 _9082 = mix(_8672, _8998.xy, vec2(_8607)) - vec2(0.5);
                                        vec2 _9083 = floor(_9082);
                                        vec2 _9084 = _9082 - _9083;
                                        vec2 _9086 = _9083 + vec2(0.5);
                                        vec2 _9088 = _9083 + vec2(1.5, 0.5);
                                        float _9090 = _9084.x;
                                        vec2 _9092 = _9083 + vec2(0.5, 1.5);
                                        vec2 _9094 = _9083 + vec2(1.5);
                                        float _8846 = _8828 - mix(mix(texelFetch(tex11, ivec2(int(_9086.x), int(_9086.y)), 0).w, texelFetch(tex11, ivec2(int(_9088.x), int(_9088.y)), 0).w, _9090), mix(texelFetch(tex11, ivec2(int(_9092.x), int(_9092.y)), 0).w, texelFetch(tex11, ivec2(int(_9094.x), int(_9094.y)), 0).w, _9090), _9084.y);
                                        vec2 _9150 = mix(_8672, _8998.xy, vec2(_8608)) - vec2(0.5);
                                        vec2 _9151 = floor(_9150);
                                        vec2 _9152 = _9150 - _9151;
                                        vec2 _9154 = _9151 + vec2(0.5);
                                        vec2 _9156 = _9151 + vec2(1.5, 0.5);
                                        float _9158 = _9152.x;
                                        vec2 _9160 = _9151 + vec2(0.5, 1.5);
                                        vec2 _9162 = _9151 + vec2(1.5);
                                        float _8851 = _8831 - mix(mix(texelFetch(tex11, ivec2(int(_9154.x), int(_9154.y)), 0).w, texelFetch(tex11, ivec2(int(_9156.x), int(_9156.y)), 0).w, _9158), mix(texelFetch(tex11, ivec2(int(_9160.x), int(_9160.y)), 0).w, texelFetch(tex11, ivec2(int(_9162.x), int(_9162.y)), 0).w, _9158), _9152.y);
                                        if (_8851 > _8846)
                                        {
                                            _8592 = max(_8607 + ((_8608 - _8607) * clamp((-_8846) / (_8851 - _8846), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _8592 = _8608;
                                        }
                                        _8598 = _8592;
                                        break;
                                    }
                                }
                                bool _8871 = _8775 <= 0.0;
                                if (_8591)
                                {
                                    _8610 = _8871;
                                }
                                else
                                {
                                    _8610 = false;
                                }
                                _8591 = _8610;
                                _8592 = _9054;
                                _8588 = _8871;
                            }
                            if (_8591)
                            {
                                _8595 = _8598;
                            }
                            _8590 = _8604;
                            _8593 = _8599;
                            _8594 = _8598;
                            _8596++;
                            continue;
                        }
                        if (_8598 < 0.0)
                        {
                            float _9221 = _8528.z;
                            float _9222 = _8660.z - _9221;
                            float _9215;
                            if (abs(_9222) > 9.9999997473787516355514526367188e-05)
                            {
                                _9215 = clamp(((1.0 / mix(_8685, _8998.z, _8595)) - _9221) / _9222, 0.0, 1.0);
                            }
                            else
                            {
                                _9215 = _8595;
                            }
                            float _9232 = _9215 * _8589;
                            _16435 = _9232;
                            _16395 = _16431;
                            _16396 = _16432;
                            _16397 = _16433;
                            _16398 = _16434;
                            _16399 = _9232;
                            break;
                        }
                        vec2 _16460 = mix(_8672, _8998.xy, vec2(_8598));
                        float _16461 = 1.0 / mix(_8685, _8998.z, _8598);
                        float _9239 = _8528.z;
                        float _9240 = _8660.z - _9239;
                        float _9233;
                        if (abs(_9240) > 9.9999997473787516355514526367188e-05)
                        {
                            _9233 = clamp(((1.0 / mix(_8685, _8998.z, _8598)) - _9239) / _9240, 0.0, 1.0);
                        }
                        else
                        {
                            _9233 = _8598;
                        }
                        float _9250 = _9233 * _8589;
                        float _16462 = _9250;
                        float _16464 = _9250;
                        vec2 _8917 = min(_16460 - SceneWater_1.gWaterSsr.viewport.xy, _8670 - _16460) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _8599 = clamp(min(_8917.x, _8917.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _8599 = 1.0;
                        }
                        _16395 = _16460;
                        _16396 = _16461;
                        _16397 = _16462;
                        _16398 = ((_8599 * clamp((_8643 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16462 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _8460));
                        _16399 = _16464;
                        break;
                    } while(false);
                    vec3 _16361;
                    bool _16362;
                    do
                    {
                        vec3 _16374 = _7896;
                        bool _16375 = false;
                        if (_16397 > 0.0)
                        {
                            vec3 _9264 = (_8152 + (_7896 * _16397)) - SceneWater_1.gWaterProbe.xyz;
                            float _9265 = length(_9264);
                            if (_9265 > 0.5)
                            {
                                vec3 _9269 = _9264 / vec3(_9265);
                                _16374 = _9269;
                                _16361 = _9269;
                                _16362 = _16375;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _9297;
                            do
                            {
                                vec3 _9298 = _8152;
                                int _9307 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_9307 == 1)
                                {
                                    vec3 _9317 = _9298;
                                    vec2 _9323 = abs(_9317.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _9328 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_9323.x, _9323.y));
                                    if (_9328 <= 0.0)
                                    {
                                        _9297 = _7896;
                                        break;
                                    }
                                    vec3 _9333 = _9298;
                                    _9333.z = clamp(_9333.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _9298 = _9333;
                                    float _9299;
                                    if (abs(_7896.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9299 = _7896.x;
                                    }
                                    else
                                    {
                                        _9299 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9300;
                                    if (abs(_7896.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9300 = _7896.y;
                                    }
                                    else
                                    {
                                        _9300 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9301;
                                    if (abs(_7896.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9301 = _7896.z;
                                    }
                                    else
                                    {
                                        _9301 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9358 = _9299;
                                    vec3 _9361 = vec3(_9358, _9300, _9301);
                                    vec3 _9368 = max((SceneWater_1.gWaterBoxMax.xyz - _9298) / _9361, (SceneWater_1.gWaterBoxMin.xyz - _9298) / _9361);
                                    float _9373 = min(_9368.x, min(_9368.y, _9368.z));
                                    if (_9373 <= 0.0)
                                    {
                                        _9297 = _7896;
                                        break;
                                    }
                                    vec3 _9381 = normalize((_9298 + (_7896 * _9373)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_7896.z > 0.0)
                                    {
                                        _9299 = _9328 * clamp((_9381.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9299 = _9328;
                                    }
                                    _9297 = normalize(mix(_7896, _9381, vec3(_9299)));
                                    break;
                                }
                                if (_9307 == 2)
                                {
                                    vec3 _9405;
                                    do
                                    {
                                        vec3 _9409 = _9298 - SceneWater_1.gWaterProbe.xyz;
                                        float _9410 = dot(_9409, _7896);
                                        float _9413 = dot(_9409, _9409) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_9413 >= 0.0)
                                        {
                                            _9405 = _7896;
                                            break;
                                        }
                                        _9405 = normalize(_9409 + (_7896 * ((-_9410) + sqrt(max((_9410 * _9410) - _9413, 0.0)))));
                                        break;
                                    } while(false);
                                    _9297 = _9405;
                                    break;
                                }
                                _9297 = _7896;
                                break;
                            } while(false);
                            _16374 = _9297;
                            _16361 = _9297;
                            _16362 = _16375;
                            break;
                        }
                        _9428 = false;
                        vec3 _9254;
                        bool _9429;
                        do
                        {
                            _9254 = _7896;
                            float _9579 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _9443 = _8152 - SceneWater_1.gWaterProbe.xyz;
                            float _9445 = max(length(_9443), 0.5);
                            float _9430;
                            if (length(_9443) > 0.5)
                            {
                                _9430 = length(_9443) - textureLod(tex10, vec3(_9443.xzy), 0.0).w;
                            }
                            else
                            {
                                _9430 = -1.0;
                            }
                            float _9431;
                            if (_16399 > 0.0)
                            {
                                vec3 _9457 = _9443 + (_7896 * _16399);
                                vec3 _9610 = vec3(_9457.xzy);
                                vec3 _9612;
                                do
                                {
                                    vec3 _9616 = abs(_9610);
                                    float _9617 = _9616.x;
                                    float _9618 = _9616.y;
                                    float _9621 = max(_9617, max(_9618, _9616.z));
                                    vec3 _9623 = _9610 / vec3(_9621);
                                    vec3 _9638 = (((min(floor(((_9623 * 0.5) + vec3(0.5)) * _9579), vec3(_9579 - 1.0)) + vec3(0.5)) / vec3(_9579)) * 2.0) - vec3(1.0);
                                    if (_9617 >= _9621)
                                    {
                                        _9612 = vec3(_9623.x, _9638.yz);
                                        break;
                                    }
                                    if (_9618 >= _9621)
                                    {
                                        _9612 = vec3(_9638.x, _9623.y, _9638.z);
                                        break;
                                    }
                                    _9612 = vec3(_9638.xy, _9623.z);
                                    break;
                                } while(false);
                                _9430 = _16399;
                                _9431 = length(_9457) - textureLod(tex10, _9612, 0.0).w;
                            }
                            else
                            {
                                float _9454 = _9430;
                                _9430 = 0.0;
                                _9431 = _9454;
                            }
                            int _9432 = 1;
                            bool _9433;
                            float _9438;
                            vec3 _9676;
                            vec3 _9740;
                            for (;;)
                            {
                                bool _9462_ladder_break = false;
                                do
                                {
                                    if (!(_9432 <= 12))
                                    {
                                        _9462_ladder_break = true;
                                        break;
                                    }
                                    float _9471 = float(_9432) * 0.07916666567325592041015625;
                                    float _9474 = (_9445 * _9471) / (1.0 - _9471);
                                    if (_9474 <= _9430)
                                    {
                                        break;
                                    }
                                    vec3 _9480 = _9443 + (_7896 * _9474);
                                    vec3 _9674 = vec3(_9480.xzy);
                                    do
                                    {
                                        vec3 _9680 = abs(_9674);
                                        float _9681 = _9680.x;
                                        float _9682 = _9680.y;
                                        float _9685 = max(_9681, max(_9682, _9680.z));
                                        vec3 _9687 = _9674 / vec3(_9685);
                                        vec3 _9702 = (((min(floor(((_9687 * 0.5) + vec3(0.5)) * _9579), vec3(_9579 - 1.0)) + vec3(0.5)) / vec3(_9579)) * 2.0) - vec3(1.0);
                                        if (_9681 >= _9685)
                                        {
                                            _9676 = vec3(_9687.x, _9702.yz);
                                            break;
                                        }
                                        if (_9682 >= _9685)
                                        {
                                            _9676 = vec3(_9702.x, _9687.y, _9702.z);
                                            break;
                                        }
                                        _9676 = vec3(_9702.xy, _9687.z);
                                        break;
                                    } while(false);
                                    float _9668 = length(_9480) - textureLod(tex10, _9676, 0.0).w;
                                    if (_9668 >= 0.0)
                                    {
                                        _9433 = _9431 < 0.0;
                                    }
                                    else
                                    {
                                        _9433 = false;
                                    }
                                    if (_9433)
                                    {
                                        float _9434 = _9430;
                                        float _9435 = _9474;
                                        float _9436 = _9668;
                                        int _9437 = 0;
                                        for (;;)
                                        {
                                            if (!(_9437 < 5))
                                            {
                                                break;
                                            }
                                            float _9500 = _9435;
                                            float _9502 = (_9434 + _9500) * 0.5;
                                            vec3 _9504 = _9443 + (_7896 * _9502);
                                            vec3 _9738 = vec3(_9504.xzy);
                                            do
                                            {
                                                vec3 _9744 = abs(_9738);
                                                float _9745 = _9744.x;
                                                float _9746 = _9744.y;
                                                float _9749 = max(_9745, max(_9746, _9744.z));
                                                vec3 _9751 = _9738 / vec3(_9749);
                                                vec3 _9766 = (((min(floor(((_9751 * 0.5) + vec3(0.5)) * _9579), vec3(_9579 - 1.0)) + vec3(0.5)) / vec3(_9579)) * 2.0) - vec3(1.0);
                                                if (_9745 >= _9749)
                                                {
                                                    _9740 = vec3(_9751.x, _9766.yz);
                                                    break;
                                                }
                                                if (_9746 >= _9749)
                                                {
                                                    _9740 = vec3(_9766.x, _9751.y, _9766.z);
                                                    break;
                                                }
                                                _9740 = vec3(_9766.xy, _9751.z);
                                                break;
                                            } while(false);
                                            float _9732 = length(_9504) - textureLod(tex10, _9740, 0.0).w;
                                            if (_9732 >= 0.0)
                                            {
                                                _9435 = _9502;
                                                _9436 = _9732;
                                            }
                                            else
                                            {
                                                _9434 = _9502;
                                            }
                                            _9437++;
                                            continue;
                                        }
                                        vec3 _9518 = _9443 + (_7896 * _9435);
                                        if (_9436 <= ((0.5 + ((length(_9518) * 12.0) / _9579)) + (_9435 - _9434)))
                                        {
                                            vec3 _9533 = _9443 + (_7896 * _9434);
                                            float _9795 = length(_9533) - textureLod(tex10, vec3(_9533.xzy), 0.0).w;
                                            float _9810 = length(_9518) - textureLod(tex10, vec3(_9518.xzy), 0.0).w;
                                            if (_9810 > _9795)
                                            {
                                                _9438 = max(_9434 + ((_9435 - _9434) * clamp((-_9795) / (_9810 - _9795), -1.0, 2.0)), 0.5 * _9435);
                                            }
                                            else
                                            {
                                                _9438 = _9435;
                                            }
                                            _9254 = _9443 + (_7896 * _9438);
                                            _9428 = true;
                                            _9429 = true;
                                            _9462_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _9430 = _9474;
                                    _9431 = _9668;
                                    break;
                                } while(false);
                                if (_9462_ladder_break)
                                {
                                    break;
                                }
                                _9432++;
                                continue;
                            }
                            if (_9428)
                            {
                                break;
                            }
                            _9428 = true;
                            _9429 = false;
                            break;
                        } while(false);
                        if (_9429)
                        {
                            vec3 _9284 = normalize(_9254);
                            _16374 = _9284;
                            _16361 = _9284;
                            _16362 = _16375;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16375 = true;
                            vec3 _9818;
                            do
                            {
                                vec3 _9822 = _8152 - SceneWater_1.gWaterFarProbe.xyz;
                                float _9823 = dot(_9822, _7896);
                                float _9826 = dot(_9822, _9822) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_9826 >= 0.0)
                                {
                                    _9818 = _7896;
                                    break;
                                }
                                _9818 = normalize(_9822 + (_7896 * ((-_9823) + sqrt(max((_9823 * _9823) - _9826, 0.0)))));
                                break;
                            } while(false);
                            _16374 = _9818;
                        }
                        _16361 = _16374;
                        _16362 = _16375;
                        break;
                    } while(false);
                    vec3 _9846 = vec3(_16361.xzy);
                    float _9861 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _9863;
                    do
                    {
                        if (_16362)
                        {
                            _9863 = textureLod(tex14, _9846, _9861);
                            break;
                        }
                        _9863 = textureLod(tex10, _9846, _9861);
                        break;
                    } while(false);
                    vec3 _7897;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _9883 = vec2(max(_8460, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16334 = _7896;
                        vec3 _16335 = _7929;
                        vec2 _16338 = _9883 * _9883;
                        vec3 _9890 = _7929 - (_7896 * dot(_7929, _7896));
                        float _9891 = length(_9890);
                        vec3 _9878;
                        if (_9891 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_7896.z) < 0.89999997615814208984375)
                            {
                                _9878 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _9878 = vec3(1.0, 0.0, 0.0);
                            }
                            _9878 = normalize(cross(cross(_7896, _9878), _7896));
                        }
                        else
                        {
                            _9878 = _9890 / vec3(_9891);
                        }
                        vec3 _9912 = cross(_7896, _9878);
                        int _7898 = 0;
                        _7897 = _9863.xyz;
                        vec3 _9922;
                        bool _9923;
                        vec3 _9924;
                        for (;;)
                        {
                            if (!(_7898 < 32))
                            {
                                break;
                            }
                            if (_7898 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _9929 = SceneWater_1.gWaterLights.data[_7898].xyz - _8152;
                                float _9930 = length(_9929);
                                if (_9930 < 0.00999999977648258209228515625)
                                {
                                    _9922 = vec3(0.0);
                                    break;
                                }
                                vec3 _9935 = _9929 / vec3(_9930);
                                float _9937 = dot(_9935, _16334);
                                float _9941 = clamp(dot(_9935, _16335) * 20.0, 0.0, 1.0);
                                if (_9937 < 0.001000000047497451305389404296875)
                                {
                                    _9923 = true;
                                }
                                else
                                {
                                    _9923 = _9941 <= 0.0;
                                }
                                if (_9923)
                                {
                                    _9922 = vec3(0.0);
                                    break;
                                }
                                float _9953 = atan(SceneWater_1.gWaterLights.data[_7898].w / max(_9930, 5.0));
                                float _9954 = _9953 * _9953;
                                vec2 _9957 = _16338 + vec2(_9954);
                                vec2 _9964 = vec2(dot(_9935, _9912), dot(_9935, _9878)) / vec2(_9937);
                                float _9965 = _9964.x;
                                float _9967 = _9957.x;
                                float _9970 = _9964.y;
                                float _9972 = _9957.y;
                                float _9974 = (1.0 + ((_9965 * _9965) / _9967)) + ((_9970 * _9970) / _9972);
                                vec3 _9985 = SceneWater_1.gWaterLightColors.data[_7898].xyz * ((_9954 * _9941) / (((((sqrt(_9967 * _9972) * _9974) * _9974) * _9937) * _9937) * _9937));
                                if (max(_9985.x, max(_9985.y, _9985.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _9922 = vec3(0.0);
                                    break;
                                }
                                vec3 _9994 = SceneWater_1.gWaterLights.data[_7898].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _9995 = length(_9994);
                                if (_9995 > 0.00999999977648258209228515625)
                                {
                                    _9924 = _9985 * clamp(((textureLod(tex10, vec3((_9994 / vec3(_9995)).xzy), 0.0).w - _9995) / max(SceneWater_1.gWaterLightColors.data[_7898].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _9924 = _9985;
                                }
                                _9922 = _9924;
                                break;
                            } while(false);
                            _7898++;
                            _7897 += _9922;
                            continue;
                        }
                    }
                    else
                    {
                        _7897 = _9863.xyz;
                    }
                    vec4 _10042;
                    do
                    {
                        if (_16398 <= 0.0)
                        {
                            _10042 = vec4(0.0);
                            break;
                        }
                        float _10059 = ((_8460 * SceneWater_1.gWaterSsr.fade.y) * _16397) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16396, 0.0500000007450580596923828125)));
                        vec3 _10043;
                        if (false)
                        {
                            float _10075 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _10084 = clamp(log2(max(max(_10059, _10059 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _10044 = 0;
                            _10043 = vec3(0.0);
                            vec3 _10341;
                            float _10496;
                            float _10513;
                            float _10530;
                            for (;;)
                            {
                                if (!(_10044 < 4))
                                {
                                    break;
                                }
                                vec2 _10105 = vec2(_16395.x, clamp(_16395.y + ((((float(_10044) + _8566) * 0.5) - 1.0) * _10059), SceneWater_1.gWaterSsr.viewport.y, _10075));
                                _10340 = false;
                                do
                                {
                                    float _10354 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16396, 0.0500000007450580596923828125)));
                                    vec2 _10357 = _10105 / SceneWater_1.gWaterSsr.target.xy;
                                    int _10342 = 0;
                                    float _10343 = _10084;
                                    float _10344 = 1.0;
                                    vec3 _10345 = vec3(0.0);
                                    vec2 _10359 = _10105 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_10342 < 8))
                                        {
                                            break;
                                        }
                                        if (_10343 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _10373 = _10343;
                                        vec4 _10374 = textureLod(tex11, _10357, _10373);
                                        float _10501 = (0.25 + (0.0500000007450580596923828125 * _16396)) + (exp2(_10373) * _10354);
                                        float _10503 = abs(_10374.w - _16396);
                                        if (_10503 < (2.0 * _10501))
                                        {
                                            _10496 = clamp(2.0 - (_10503 / _10501), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10496 = 0.0;
                                        }
                                        float _10381 = _10344;
                                        float _10382 = _10496 * _10381;
                                        vec3 _10386 = _10345 + (_10374.xyz * _10382);
                                        float _10388 = _10381 - _10382;
                                        if (_10388 <= 0.001000000047497451305389404296875)
                                        {
                                            _10340 = true;
                                            _10341 = _10386;
                                            break;
                                        }
                                        _10342++;
                                        _10343 -= 1.0;
                                        _10344 = _10388;
                                        _10345 = _10386;
                                        continue;
                                    }
                                    if (_10340)
                                    {
                                        break;
                                    }
                                    vec4 _10403 = textureLod(tex11, _10357, 0.0);
                                    vec4 _10346 = _10403;
                                    float _10518 = (0.25 + (0.0500000007450580596923828125 * _16396)) + _10354;
                                    float _10520 = abs(_10403.w - _16396);
                                    if (_10520 < (2.0 * _10518))
                                    {
                                        _10513 = clamp(2.0 - (_10520 / _10518), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10513 = 0.0;
                                    }
                                    if (_10513 < 1.0)
                                    {
                                        vec2 _10409 = floor(_10359);
                                        vec2 _10410 = _10359 - _10409;
                                        int _10347 = 0;
                                        vec3 _10349 = vec3(0.0);
                                        float _10348 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_10347 < 4))
                                            {
                                                break;
                                            }
                                            int _10419 = _10347;
                                            vec2 _10425 = vec2(float(_10419 & 1), float(_10419 >> 1));
                                            vec2 _10428 = (_10409 + _10425) + vec2(0.5);
                                            vec4 _10436 = texelFetch(tex11, ivec2(int(_10428.x), int(_10428.y)), 0);
                                            vec2 _10440 = mix(vec2(1.0) - _10410, _10410, _10425);
                                            float _10535 = (0.25 + (0.0500000007450580596923828125 * _16396)) + _10354;
                                            float _10537 = abs(_10436.w - _16396);
                                            if (_10537 < (2.0 * _10535))
                                            {
                                                _10530 = clamp(2.0 - (_10537 / _10535), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _10530 = 0.0;
                                            }
                                            float _10446 = (_10440.x * _10440.y) * _10530;
                                            _10347++;
                                            _10349 += (_10436.xyz * _10446);
                                            _10348 += _10446;
                                            continue;
                                        }
                                        if (_10348 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _10466 = _10346;
                                            vec3 _10469 = mix(_10349 / vec3(_10348), _10466.xyz, vec3(_10513));
                                            vec4 _16973 = _10466;
                                            _16973.x = _10469.x;
                                            _16973.y = _10469.y;
                                            _16973.z = _10469.z;
                                            _10346 = _16973;
                                        }
                                    }
                                    _10340 = true;
                                    _10341 = _10345 + (_10346.xyz * _10344);
                                    break;
                                } while(false);
                                _10044++;
                                _10043 += _10341;
                                continue;
                            }
                            _10043 *= vec3(0.25);
                        }
                        else
                        {
                            _10133 = false;
                            vec3 _10134;
                            do
                            {
                                float _10147 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16396, 0.0500000007450580596923828125)));
                                vec2 _10150 = _16395 / SceneWater_1.gWaterSsr.target.xy;
                                int _10135 = 0;
                                float _10136 = clamp(log2(max(_10059, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _10137 = 1.0;
                                vec3 _10138 = vec3(0.0);
                                vec2 _10152 = _16395 - vec2(0.5);
                                float _10289;
                                for (;;)
                                {
                                    if (!(_10135 < 8))
                                    {
                                        break;
                                    }
                                    if (_10136 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _10166 = _10136;
                                    vec4 _10167 = textureLod(tex11, _10150, _10166);
                                    float _10294 = (0.25 + (0.0500000007450580596923828125 * _16396)) + (exp2(_10166) * _10147);
                                    float _10296 = abs(_10167.w - _16396);
                                    if (_10296 < (2.0 * _10294))
                                    {
                                        _10289 = clamp(2.0 - (_10296 / _10294), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10289 = 0.0;
                                    }
                                    float _10174 = _10137;
                                    float _10175 = _10289 * _10174;
                                    vec3 _10179 = _10138 + (_10167.xyz * _10175);
                                    float _10181 = _10174 - _10175;
                                    if (_10181 <= 0.001000000047497451305389404296875)
                                    {
                                        _10133 = true;
                                        _10134 = _10179;
                                        break;
                                    }
                                    _10135++;
                                    _10136 -= 1.0;
                                    _10137 = _10181;
                                    _10138 = _10179;
                                    continue;
                                }
                                if (_10133)
                                {
                                    break;
                                }
                                vec4 _10196 = textureLod(tex11, _10150, 0.0);
                                vec4 _10139 = _10196;
                                float _10311 = (0.25 + (0.0500000007450580596923828125 * _16396)) + _10147;
                                float _10313 = abs(_10196.w - _16396);
                                float _10306;
                                if (_10313 < (2.0 * _10311))
                                {
                                    _10306 = clamp(2.0 - (_10313 / _10311), 0.0, 1.0);
                                }
                                else
                                {
                                    _10306 = 0.0;
                                }
                                if (_10306 < 1.0)
                                {
                                    vec2 _10202 = floor(_10152);
                                    vec2 _10203 = _10152 - _10202;
                                    int _10140 = 0;
                                    vec3 _10142 = vec3(0.0);
                                    float _10141 = 0.0;
                                    float _10323;
                                    for (;;)
                                    {
                                        if (!(_10140 < 4))
                                        {
                                            break;
                                        }
                                        int _10212 = _10140;
                                        vec2 _10218 = vec2(float(_10212 & 1), float(_10212 >> 1));
                                        vec2 _10221 = (_10202 + _10218) + vec2(0.5);
                                        vec4 _10229 = texelFetch(tex11, ivec2(int(_10221.x), int(_10221.y)), 0);
                                        vec2 _10233 = mix(vec2(1.0) - _10203, _10203, _10218);
                                        float _10328 = (0.25 + (0.0500000007450580596923828125 * _16396)) + _10147;
                                        float _10330 = abs(_10229.w - _16396);
                                        if (_10330 < (2.0 * _10328))
                                        {
                                            _10323 = clamp(2.0 - (_10330 / _10328), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10323 = 0.0;
                                        }
                                        float _10239 = (_10233.x * _10233.y) * _10323;
                                        _10140++;
                                        _10142 += (_10229.xyz * _10239);
                                        _10141 += _10239;
                                        continue;
                                    }
                                    if (_10141 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _10259 = _10139;
                                        vec3 _10262 = mix(_10142 / vec3(_10141), _10259.xyz, vec3(_10306));
                                        vec4 _16967 = _10259;
                                        _16967.x = _10262.x;
                                        _16967.y = _10262.y;
                                        _16967.z = _10262.z;
                                        _10139 = _16967;
                                    }
                                }
                                _10133 = true;
                                _10134 = _10138 + (_10139.xyz * _10137);
                                break;
                            } while(false);
                            _10043 = _10134;
                        }
                        _10042 = vec4(_10043, _16398);
                        break;
                    } while(false);
                    vec3 _10566;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _10566 = _10042.xyz * _10042.w;
                            break;
                        }
                        _10566 = mix(_7897, _10042.xyz, vec3(_10042.w));
                        break;
                    } while(false);
                    float _8060 = 1.0 - clamp(dot(_7950, _7921), 0.0, 1.0);
                    float _8061 = _8060 * _8060;
                    float _7899;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _7899 = 1.0;
                    }
                    else
                    {
                        _7899 = _4069.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _8061) * _8061) * _8060), SceneWater_1.gWaterParams.y);
                    }
                    _4071 = max(_10566 - vec3(1.0), vec3(0.0)) * _7899;
                    vec3 _10622 = clamp(_10566, vec3(0.0), vec3(1.0));
                    vec3 _10590 = _10622 * 12.9200000762939453125;
                    vec3 _10594 = (pow(_10622, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _10584;
                    if (_10622.x <= 0.003130800090730190277099609375)
                    {
                        _10584 = _10590.x;
                    }
                    else
                    {
                        _10584 = _10594.x;
                    }
                    float _10585;
                    if (_10622.y <= 0.003130800090730190277099609375)
                    {
                        _10585 = _10590.y;
                    }
                    else
                    {
                        _10585 = _10594.y;
                    }
                    float _10586;
                    if (_10622.z <= 0.003130800090730190277099609375)
                    {
                        _10586 = _10590.z;
                    }
                    else
                    {
                        _10586 = _10594.z;
                    }
                    _4069 = vec4(vec3(_10584, _10585, _10586), _7899);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_4945 == 3)
                {
                    vec3 _10623;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _10623 = vNormal.xyz;
                    }
                    else
                    {
                        _10623 = _4084;
                    }
                    if (dot(_10623, vView.xyz) > 0.0)
                    {
                        _10623 = -_10623;
                    }
                    vec3 _10827 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10863 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10867 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10871 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10872 = cross(_10867, _10871);
                    vec3 _10881 = vec3(dot(_10827, _10872), dot(_10827, cross(_10871, _10863)), dot(_10827, cross(_10863, _10867))) / vec3(dot(_10863, _10872));
                    vec3 _10648 = -vView.xyz;
                    vec3 _10972 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10976 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10980 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10981 = cross(_10976, _10980);
                    vec3 _10650 = normalize(vec3(dot(_10648, _10981), dot(_10648, cross(_10980, _10972)), dot(_10648, cross(_10972, _10976))) / vec3(dot(_10972, _10981)));
                    vec3 _11081 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11085 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11089 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11090 = cross(_11085, _11089);
                    vec3 _10653 = normalize(vec3(dot(_10623, _11090), dot(_10623, cross(_11089, _11081)), dot(_10623, cross(_11081, _11085))) / vec3(dot(_11081, _11090)));
                    vec3 _10658 = normalize(vec3(_10653.xy * 0.00999999977648258209228515625, _10653.z));
                    vec3 _10624;
                    if (abs(_10658.z) < 0.89999997615814208984375)
                    {
                        _10624 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _10624 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _10667 = normalize(cross(_10624, _10658));
                    vec2 _10671 = _4932 * SceneWater_1.gWaterParams.x;
                    vec3 _10679 = normalize((_10658 + (_10667 * _10671.x)) + (cross(_10658, _10667) * _10671.y));
                    vec3 _10681 = reflect(-_10650, _10679);
                    float _10682 = dot(_10681, _10658);
                    vec3 _10625;
                    if (_10682 < 0.0)
                    {
                        _10625 = normalize(_10681 - (_10658 * (2.0 * _10682)));
                    }
                    else
                    {
                        _10625 = _10681;
                    }
                    float _11189 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _11210 = vec4(_10881, 1.0);
                    vec3 _11218 = vec3(dot(_11210, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_11210, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_11210, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _11257 = _11218 + (vec3(dot(_10658, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10658, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10658, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_11218.z))));
                    vec3 _10706 = normalize(vec3(dot(_10625, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10625, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10625, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _11295 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16137;
                    float _16138;
                    float _16139;
                    float _16140;
                    float _16141;
                    do
                    {
                        vec2 _16173 = vec2(0.0);
                        float _16174 = 0.0;
                        float _16175 = 0.0;
                        float _16176 = 0.0;
                        float _16177 = 0.0;
                        bool _11317;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _11317 = true;
                        }
                        else
                        {
                            _11317 = _11189 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_11317)
                        {
                            _11317 = true;
                        }
                        else
                        {
                            _11317 = _11257.z <= 0.0500000007450580596923828125;
                        }
                        if (_11317)
                        {
                            _16137 = _16173;
                            _16138 = _16174;
                            _16139 = _16175;
                            _16140 = _16176;
                            _16141 = _16177;
                            break;
                        }
                        float _11372 = _10706.z;
                        float _11318;
                        if (_11372 < 0.0)
                        {
                            _11318 = min(SceneWater_1.gWaterSsr.params.z, (_11257.z - 0.0500000007450580596923828125) / (-_11372));
                        }
                        else
                        {
                            _11318 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_11318 <= 0.0)
                        {
                            _16137 = _16173;
                            _16138 = _16174;
                            _16139 = _16175;
                            _16140 = _16176;
                            _16141 = _16177;
                            break;
                        }
                        vec3 _11389 = _11257 + (_10706 * _11318);
                        float _11678 = _11257.z;
                        vec3 _11699 = vec3((((vec2(((_11257.x * SceneWater_1.gWaterSsr.projection.x) / _11678) + SceneWater_1.gWaterSsr.projection.z, -(((_11257.y * SceneWater_1.gWaterSsr.projection.y) / _11678) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11678);
                        float _11706 = _11389.z;
                        vec3 _11727 = vec3((((vec2(((_11389.x * SceneWater_1.gWaterSsr.projection.x) / _11706) + SceneWater_1.gWaterSsr.projection.z, -(((_11389.y * SceneWater_1.gWaterSsr.projection.y) / _11706) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11706);
                        vec2 _11399 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _11401 = _11699.xy;
                        vec2 _11402 = _11727.xy - _11401;
                        float _11403 = length(_11402);
                        float _11731 = _11402.x;
                        float _11728;
                        if (_11731 > 0.0)
                        {
                            _11728 = min(1.0, (_11399.x - _11699.x) / _11731);
                        }
                        else
                        {
                            if (_11731 < 0.0)
                            {
                                _11728 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _11699.x) / _11731);
                            }
                            else
                            {
                                _11728 = 1.0;
                            }
                        }
                        float _11750 = _11402.y;
                        if (_11750 > 0.0)
                        {
                            _11728 = min(_11728, (_11399.y - _11699.y) / _11750);
                        }
                        else
                        {
                            if (_11750 < 0.0)
                            {
                                _11728 = min(_11728, (SceneWater_1.gWaterSsr.viewport.y - _11699.y) / _11750);
                            }
                        }
                        float _11771 = max(_11728, 0.0);
                        if ((_11403 * _11771) < 1.5)
                        {
                            _16137 = _16173;
                            _16138 = _16174;
                            _16139 = _16175;
                            _16140 = _16176;
                            _16141 = _16177;
                            break;
                        }
                        int _11412 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _11321 = -1.0;
                        _11317 = true;
                        bool _11319 = false;
                        float _11322 = _11257.z;
                        float _11323 = 0.0;
                        bool _11320 = true;
                        float _11324 = 0.0;
                        int _11325 = 0;
                        int _11326 = 0;
                        float _11414 = _11699.z;
                        float _11419 = float(_11412);
                        float _11423 = _11727.z - _11414;
                        float _11327;
                        float _11328;
                        bool _11329;
                        bool _11330;
                        bool _11331;
                        bool _11332;
                        bool _11333;
                        bool _11334;
                        bool _11335;
                        bool _11339;
                        float _11340;
                        float _11341;
                        for (;;)
                        {
                            if (!(_11325 < 128))
                            {
                                _11327 = -1.0;
                                break;
                            }
                            if (_11326 >= _11412)
                            {
                                _11327 = -1.0;
                                break;
                            }
                            float _11442 = (((float(_11326) + 1.0) - _11295) / _11419) * _11771;
                            float _11444 = 1.0 / mix(_11414, _11727.z, _11442);
                            float _11447 = (_11321 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_11317)
                            {
                                _11329 = !_11319;
                            }
                            else
                            {
                                _11329 = false;
                            }
                            if (_11329)
                            {
                                _11330 = _11321 > 0.0;
                            }
                            else
                            {
                                _11330 = false;
                            }
                            if (_11330)
                            {
                                _11331 = _11322 < _11447;
                            }
                            else
                            {
                                _11331 = false;
                            }
                            if (_11331)
                            {
                                _11332 = _11447 < _11444;
                            }
                            else
                            {
                                _11332 = false;
                            }
                            if (_11332)
                            {
                                float _11477 = ((1.0 / _11447) - _11414) / _11423;
                                if (_11477 > _11323)
                                {
                                    _11333 = _11477 < _11442;
                                }
                                else
                                {
                                    _11333 = false;
                                }
                                if (_11333)
                                {
                                    _11327 = _11477;
                                    _11328 = _11447;
                                }
                                else
                                {
                                    _11327 = _11442;
                                    _11328 = _11444;
                                }
                            }
                            else
                            {
                                _11333 = _11332;
                                _11327 = _11442;
                                _11328 = _11444;
                            }
                            if (!_11333)
                            {
                                _11326++;
                            }
                            if ((_11327 * _11403) >= 1.5)
                            {
                                float _11499 = _11327;
                                vec2 _11501 = mix(_11401, _11727.xy, vec2(_11499));
                                vec4 _11781 = texelFetch(tex11, ivec2(int(_11501.x), int(_11501.y)), 0);
                                float _11783 = _11781.w;
                                float _11504 = _11328 - _11783;
                                if (_11504 > 0.0)
                                {
                                    _11334 = _11317;
                                }
                                else
                                {
                                    _11334 = false;
                                }
                                if (_11334)
                                {
                                    _11335 = _11504 < (SceneWater_1.gWaterSsr.params.y + abs(_11328 - _11322));
                                }
                                else
                                {
                                    _11335 = false;
                                }
                                if (_11335)
                                {
                                    float _11336 = _11323;
                                    float _11337 = _11327;
                                    int _11338 = 0;
                                    for (;;)
                                    {
                                        if (!(_11338 < 5))
                                        {
                                            break;
                                        }
                                        float _11535 = (_11336 + _11337) * 0.5;
                                        vec2 _11539 = mix(_11401, _11727.xy, vec2(_11535));
                                        if ((1.0 / mix(_11414, _11727.z, _11535)) > texelFetch(tex11, ivec2(int(_11539.x), int(_11539.y)), 0).w)
                                        {
                                            _11340 = _11336;
                                            _11341 = _11535;
                                        }
                                        else
                                        {
                                            _11340 = _11535;
                                            _11341 = _11337;
                                        }
                                        _11336 = _11340;
                                        _11337 = _11341;
                                        _11338++;
                                        continue;
                                    }
                                    float _11557 = 1.0 / mix(_11414, _11727.z, _11336);
                                    float _11560 = 1.0 / mix(_11414, _11727.z, _11337);
                                    vec2 _11565 = mix(_11401, _11727.xy, vec2(_11337));
                                    if ((_11560 - texelFetch(tex11, ivec2(int(_11565.x), int(_11565.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_11560 - _11557)))
                                    {
                                        vec2 _11811 = mix(_11401, _11727.xy, vec2(_11336)) - vec2(0.5);
                                        vec2 _11812 = floor(_11811);
                                        vec2 _11813 = _11811 - _11812;
                                        vec2 _11815 = _11812 + vec2(0.5);
                                        vec2 _11817 = _11812 + vec2(1.5, 0.5);
                                        float _11819 = _11813.x;
                                        vec2 _11821 = _11812 + vec2(0.5, 1.5);
                                        vec2 _11823 = _11812 + vec2(1.5);
                                        float _11575 = _11557 - mix(mix(texelFetch(tex11, ivec2(int(_11815.x), int(_11815.y)), 0).w, texelFetch(tex11, ivec2(int(_11817.x), int(_11817.y)), 0).w, _11819), mix(texelFetch(tex11, ivec2(int(_11821.x), int(_11821.y)), 0).w, texelFetch(tex11, ivec2(int(_11823.x), int(_11823.y)), 0).w, _11819), _11813.y);
                                        vec2 _11879 = mix(_11401, _11727.xy, vec2(_11337)) - vec2(0.5);
                                        vec2 _11880 = floor(_11879);
                                        vec2 _11881 = _11879 - _11880;
                                        vec2 _11883 = _11880 + vec2(0.5);
                                        vec2 _11885 = _11880 + vec2(1.5, 0.5);
                                        float _11887 = _11881.x;
                                        vec2 _11889 = _11880 + vec2(0.5, 1.5);
                                        vec2 _11891 = _11880 + vec2(1.5);
                                        float _11580 = _11560 - mix(mix(texelFetch(tex11, ivec2(int(_11883.x), int(_11883.y)), 0).w, texelFetch(tex11, ivec2(int(_11885.x), int(_11885.y)), 0).w, _11887), mix(texelFetch(tex11, ivec2(int(_11889.x), int(_11889.y)), 0).w, texelFetch(tex11, ivec2(int(_11891.x), int(_11891.y)), 0).w, _11887), _11881.y);
                                        if (_11580 > _11575)
                                        {
                                            _11321 = max(_11336 + ((_11337 - _11336) * clamp((-_11575) / (_11580 - _11575), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _11321 = _11337;
                                        }
                                        _11327 = _11321;
                                        break;
                                    }
                                }
                                bool _11600 = _11504 <= 0.0;
                                if (_11320)
                                {
                                    _11339 = _11600;
                                }
                                else
                                {
                                    _11339 = false;
                                }
                                _11320 = _11339;
                                _11321 = _11783;
                                _11317 = _11600;
                            }
                            if (_11320)
                            {
                                _11324 = _11327;
                            }
                            _11319 = _11333;
                            _11322 = _11328;
                            _11323 = _11327;
                            _11325++;
                            continue;
                        }
                        if (_11327 < 0.0)
                        {
                            float _11950 = _11257.z;
                            float _11951 = _11389.z - _11950;
                            float _11944;
                            if (abs(_11951) > 9.9999997473787516355514526367188e-05)
                            {
                                _11944 = clamp(((1.0 / mix(_11414, _11727.z, _11324)) - _11950) / _11951, 0.0, 1.0);
                            }
                            else
                            {
                                _11944 = _11324;
                            }
                            float _11961 = _11944 * _11318;
                            _16177 = _11961;
                            _16137 = _16173;
                            _16138 = _16174;
                            _16139 = _16175;
                            _16140 = _16176;
                            _16141 = _11961;
                            break;
                        }
                        vec2 _16202 = mix(_11401, _11727.xy, vec2(_11327));
                        float _16203 = 1.0 / mix(_11414, _11727.z, _11327);
                        float _11968 = _11257.z;
                        float _11969 = _11389.z - _11968;
                        float _11962;
                        if (abs(_11969) > 9.9999997473787516355514526367188e-05)
                        {
                            _11962 = clamp(((1.0 / mix(_11414, _11727.z, _11327)) - _11968) / _11969, 0.0, 1.0);
                        }
                        else
                        {
                            _11962 = _11327;
                        }
                        float _11979 = _11962 * _11318;
                        float _16204 = _11979;
                        float _16206 = _11979;
                        vec2 _11646 = min(_16202 - SceneWater_1.gWaterSsr.viewport.xy, _11399 - _16202) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _11328 = clamp(min(_11646.x, _11646.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _11328 = 1.0;
                        }
                        _16137 = _16202;
                        _16138 = _16203;
                        _16139 = _16204;
                        _16140 = ((_11328 * clamp((_11372 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16204 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _11189));
                        _16141 = _16206;
                        break;
                    } while(false);
                    vec3 _16103;
                    bool _16104;
                    do
                    {
                        vec3 _16116 = _10625;
                        bool _16117 = false;
                        if (_16139 > 0.0)
                        {
                            vec3 _11993 = (_10881 + (_10625 * _16139)) - SceneWater_1.gWaterProbe.xyz;
                            float _11994 = length(_11993);
                            if (_11994 > 0.5)
                            {
                                vec3 _11998 = _11993 / vec3(_11994);
                                _16116 = _11998;
                                _16103 = _11998;
                                _16104 = _16117;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _12026;
                            do
                            {
                                vec3 _12027 = _10881;
                                int _12036 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_12036 == 1)
                                {
                                    vec3 _12046 = _12027;
                                    vec2 _12052 = abs(_12046.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _12057 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_12052.x, _12052.y));
                                    if (_12057 <= 0.0)
                                    {
                                        _12026 = _10625;
                                        break;
                                    }
                                    vec3 _12062 = _12027;
                                    _12062.z = clamp(_12062.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _12027 = _12062;
                                    float _12028;
                                    if (abs(_10625.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _12028 = _10625.x;
                                    }
                                    else
                                    {
                                        _12028 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _12029;
                                    if (abs(_10625.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _12029 = _10625.y;
                                    }
                                    else
                                    {
                                        _12029 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _12030;
                                    if (abs(_10625.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _12030 = _10625.z;
                                    }
                                    else
                                    {
                                        _12030 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _12087 = _12028;
                                    vec3 _12090 = vec3(_12087, _12029, _12030);
                                    vec3 _12097 = max((SceneWater_1.gWaterBoxMax.xyz - _12027) / _12090, (SceneWater_1.gWaterBoxMin.xyz - _12027) / _12090);
                                    float _12102 = min(_12097.x, min(_12097.y, _12097.z));
                                    if (_12102 <= 0.0)
                                    {
                                        _12026 = _10625;
                                        break;
                                    }
                                    vec3 _12110 = normalize((_12027 + (_10625 * _12102)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_10625.z > 0.0)
                                    {
                                        _12028 = _12057 * clamp((_12110.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12028 = _12057;
                                    }
                                    _12026 = normalize(mix(_10625, _12110, vec3(_12028)));
                                    break;
                                }
                                if (_12036 == 2)
                                {
                                    vec3 _12134;
                                    do
                                    {
                                        vec3 _12138 = _12027 - SceneWater_1.gWaterProbe.xyz;
                                        float _12139 = dot(_12138, _10625);
                                        float _12142 = dot(_12138, _12138) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_12142 >= 0.0)
                                        {
                                            _12134 = _10625;
                                            break;
                                        }
                                        _12134 = normalize(_12138 + (_10625 * ((-_12139) + sqrt(max((_12139 * _12139) - _12142, 0.0)))));
                                        break;
                                    } while(false);
                                    _12026 = _12134;
                                    break;
                                }
                                _12026 = _10625;
                                break;
                            } while(false);
                            _16116 = _12026;
                            _16103 = _12026;
                            _16104 = _16117;
                            break;
                        }
                        _12157 = false;
                        vec3 _11983;
                        bool _12158;
                        do
                        {
                            _11983 = _10625;
                            float _12308 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _12172 = _10881 - SceneWater_1.gWaterProbe.xyz;
                            float _12174 = max(length(_12172), 0.5);
                            float _12159;
                            if (length(_12172) > 0.5)
                            {
                                _12159 = length(_12172) - textureLod(tex10, vec3(_12172.xzy), 0.0).w;
                            }
                            else
                            {
                                _12159 = -1.0;
                            }
                            float _12160;
                            if (_16141 > 0.0)
                            {
                                vec3 _12186 = _12172 + (_10625 * _16141);
                                vec3 _12339 = vec3(_12186.xzy);
                                vec3 _12341;
                                do
                                {
                                    vec3 _12345 = abs(_12339);
                                    float _12346 = _12345.x;
                                    float _12347 = _12345.y;
                                    float _12350 = max(_12346, max(_12347, _12345.z));
                                    vec3 _12352 = _12339 / vec3(_12350);
                                    vec3 _12367 = (((min(floor(((_12352 * 0.5) + vec3(0.5)) * _12308), vec3(_12308 - 1.0)) + vec3(0.5)) / vec3(_12308)) * 2.0) - vec3(1.0);
                                    if (_12346 >= _12350)
                                    {
                                        _12341 = vec3(_12352.x, _12367.yz);
                                        break;
                                    }
                                    if (_12347 >= _12350)
                                    {
                                        _12341 = vec3(_12367.x, _12352.y, _12367.z);
                                        break;
                                    }
                                    _12341 = vec3(_12367.xy, _12352.z);
                                    break;
                                } while(false);
                                _12159 = _16141;
                                _12160 = length(_12186) - textureLod(tex10, _12341, 0.0).w;
                            }
                            else
                            {
                                float _12183 = _12159;
                                _12159 = 0.0;
                                _12160 = _12183;
                            }
                            int _12161 = 1;
                            bool _12162;
                            float _12167;
                            vec3 _12405;
                            vec3 _12469;
                            for (;;)
                            {
                                bool _12191_ladder_break = false;
                                do
                                {
                                    if (!(_12161 <= 12))
                                    {
                                        _12191_ladder_break = true;
                                        break;
                                    }
                                    float _12200 = float(_12161) * 0.07916666567325592041015625;
                                    float _12203 = (_12174 * _12200) / (1.0 - _12200);
                                    if (_12203 <= _12159)
                                    {
                                        break;
                                    }
                                    vec3 _12209 = _12172 + (_10625 * _12203);
                                    vec3 _12403 = vec3(_12209.xzy);
                                    do
                                    {
                                        vec3 _12409 = abs(_12403);
                                        float _12410 = _12409.x;
                                        float _12411 = _12409.y;
                                        float _12414 = max(_12410, max(_12411, _12409.z));
                                        vec3 _12416 = _12403 / vec3(_12414);
                                        vec3 _12431 = (((min(floor(((_12416 * 0.5) + vec3(0.5)) * _12308), vec3(_12308 - 1.0)) + vec3(0.5)) / vec3(_12308)) * 2.0) - vec3(1.0);
                                        if (_12410 >= _12414)
                                        {
                                            _12405 = vec3(_12416.x, _12431.yz);
                                            break;
                                        }
                                        if (_12411 >= _12414)
                                        {
                                            _12405 = vec3(_12431.x, _12416.y, _12431.z);
                                            break;
                                        }
                                        _12405 = vec3(_12431.xy, _12416.z);
                                        break;
                                    } while(false);
                                    float _12397 = length(_12209) - textureLod(tex10, _12405, 0.0).w;
                                    if (_12397 >= 0.0)
                                    {
                                        _12162 = _12160 < 0.0;
                                    }
                                    else
                                    {
                                        _12162 = false;
                                    }
                                    if (_12162)
                                    {
                                        float _12163 = _12159;
                                        float _12164 = _12203;
                                        float _12165 = _12397;
                                        int _12166 = 0;
                                        for (;;)
                                        {
                                            if (!(_12166 < 5))
                                            {
                                                break;
                                            }
                                            float _12229 = _12164;
                                            float _12231 = (_12163 + _12229) * 0.5;
                                            vec3 _12233 = _12172 + (_10625 * _12231);
                                            vec3 _12467 = vec3(_12233.xzy);
                                            do
                                            {
                                                vec3 _12473 = abs(_12467);
                                                float _12474 = _12473.x;
                                                float _12475 = _12473.y;
                                                float _12478 = max(_12474, max(_12475, _12473.z));
                                                vec3 _12480 = _12467 / vec3(_12478);
                                                vec3 _12495 = (((min(floor(((_12480 * 0.5) + vec3(0.5)) * _12308), vec3(_12308 - 1.0)) + vec3(0.5)) / vec3(_12308)) * 2.0) - vec3(1.0);
                                                if (_12474 >= _12478)
                                                {
                                                    _12469 = vec3(_12480.x, _12495.yz);
                                                    break;
                                                }
                                                if (_12475 >= _12478)
                                                {
                                                    _12469 = vec3(_12495.x, _12480.y, _12495.z);
                                                    break;
                                                }
                                                _12469 = vec3(_12495.xy, _12480.z);
                                                break;
                                            } while(false);
                                            float _12461 = length(_12233) - textureLod(tex10, _12469, 0.0).w;
                                            if (_12461 >= 0.0)
                                            {
                                                _12164 = _12231;
                                                _12165 = _12461;
                                            }
                                            else
                                            {
                                                _12163 = _12231;
                                            }
                                            _12166++;
                                            continue;
                                        }
                                        vec3 _12247 = _12172 + (_10625 * _12164);
                                        if (_12165 <= ((0.5 + ((length(_12247) * 12.0) / _12308)) + (_12164 - _12163)))
                                        {
                                            vec3 _12262 = _12172 + (_10625 * _12163);
                                            float _12524 = length(_12262) - textureLod(tex10, vec3(_12262.xzy), 0.0).w;
                                            float _12539 = length(_12247) - textureLod(tex10, vec3(_12247.xzy), 0.0).w;
                                            if (_12539 > _12524)
                                            {
                                                _12167 = max(_12163 + ((_12164 - _12163) * clamp((-_12524) / (_12539 - _12524), -1.0, 2.0)), 0.5 * _12164);
                                            }
                                            else
                                            {
                                                _12167 = _12164;
                                            }
                                            _11983 = _12172 + (_10625 * _12167);
                                            _12157 = true;
                                            _12158 = true;
                                            _12191_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _12159 = _12203;
                                    _12160 = _12397;
                                    break;
                                } while(false);
                                if (_12191_ladder_break)
                                {
                                    break;
                                }
                                _12161++;
                                continue;
                            }
                            if (_12157)
                            {
                                break;
                            }
                            _12157 = true;
                            _12158 = false;
                            break;
                        } while(false);
                        if (_12158)
                        {
                            vec3 _12013 = normalize(_11983);
                            _16116 = _12013;
                            _16103 = _12013;
                            _16104 = _16117;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16117 = true;
                            vec3 _12547;
                            do
                            {
                                vec3 _12551 = _10881 - SceneWater_1.gWaterFarProbe.xyz;
                                float _12552 = dot(_12551, _10625);
                                float _12555 = dot(_12551, _12551) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_12555 >= 0.0)
                                {
                                    _12547 = _10625;
                                    break;
                                }
                                _12547 = normalize(_12551 + (_10625 * ((-_12552) + sqrt(max((_12552 * _12552) - _12555, 0.0)))));
                                break;
                            } while(false);
                            _16116 = _12547;
                        }
                        _16103 = _16116;
                        _16104 = _16117;
                        break;
                    } while(false);
                    vec3 _12575 = vec3(_16103.xzy);
                    float _12590 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _12592;
                    do
                    {
                        if (_16104)
                        {
                            _12592 = textureLod(tex14, _12575, _12590);
                            break;
                        }
                        _12592 = textureLod(tex10, _12575, _12590);
                        break;
                    } while(false);
                    vec3 _10626;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _12612 = vec2(max(_11189, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16076 = _10625;
                        vec3 _16077 = _10658;
                        vec2 _16080 = _12612 * _12612;
                        vec3 _12619 = _10658 - (_10625 * dot(_10658, _10625));
                        float _12620 = length(_12619);
                        vec3 _12607;
                        if (_12620 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_10625.z) < 0.89999997615814208984375)
                            {
                                _12607 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _12607 = vec3(1.0, 0.0, 0.0);
                            }
                            _12607 = normalize(cross(cross(_10625, _12607), _10625));
                        }
                        else
                        {
                            _12607 = _12619 / vec3(_12620);
                        }
                        vec3 _12641 = cross(_10625, _12607);
                        int _10627 = 0;
                        _10626 = _12592.xyz;
                        vec3 _12651;
                        bool _12652;
                        vec3 _12653;
                        for (;;)
                        {
                            if (!(_10627 < 32))
                            {
                                break;
                            }
                            if (_10627 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _12658 = SceneWater_1.gWaterLights.data[_10627].xyz - _10881;
                                float _12659 = length(_12658);
                                if (_12659 < 0.00999999977648258209228515625)
                                {
                                    _12651 = vec3(0.0);
                                    break;
                                }
                                vec3 _12664 = _12658 / vec3(_12659);
                                float _12666 = dot(_12664, _16076);
                                float _12670 = clamp(dot(_12664, _16077) * 20.0, 0.0, 1.0);
                                if (_12666 < 0.001000000047497451305389404296875)
                                {
                                    _12652 = true;
                                }
                                else
                                {
                                    _12652 = _12670 <= 0.0;
                                }
                                if (_12652)
                                {
                                    _12651 = vec3(0.0);
                                    break;
                                }
                                float _12682 = atan(SceneWater_1.gWaterLights.data[_10627].w / max(_12659, 5.0));
                                float _12683 = _12682 * _12682;
                                vec2 _12686 = _16080 + vec2(_12683);
                                vec2 _12693 = vec2(dot(_12664, _12641), dot(_12664, _12607)) / vec2(_12666);
                                float _12694 = _12693.x;
                                float _12696 = _12686.x;
                                float _12699 = _12693.y;
                                float _12701 = _12686.y;
                                float _12703 = (1.0 + ((_12694 * _12694) / _12696)) + ((_12699 * _12699) / _12701);
                                vec3 _12714 = SceneWater_1.gWaterLightColors.data[_10627].xyz * ((_12683 * _12670) / (((((sqrt(_12696 * _12701) * _12703) * _12703) * _12666) * _12666) * _12666));
                                if (max(_12714.x, max(_12714.y, _12714.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _12651 = vec3(0.0);
                                    break;
                                }
                                vec3 _12723 = SceneWater_1.gWaterLights.data[_10627].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _12724 = length(_12723);
                                if (_12724 > 0.00999999977648258209228515625)
                                {
                                    _12653 = _12714 * clamp(((textureLod(tex10, vec3((_12723 / vec3(_12724)).xzy), 0.0).w - _12724) / max(SceneWater_1.gWaterLightColors.data[_10627].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _12653 = _12714;
                                }
                                _12651 = _12653;
                                break;
                            } while(false);
                            _10627++;
                            _10626 += _12651;
                            continue;
                        }
                    }
                    else
                    {
                        _10626 = _12592.xyz;
                    }
                    vec4 _12771;
                    do
                    {
                        if (_16140 <= 0.0)
                        {
                            _12771 = vec4(0.0);
                            break;
                        }
                        float _12788 = ((_11189 * SceneWater_1.gWaterSsr.fade.y) * _16139) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16138, 0.0500000007450580596923828125)));
                        vec3 _12772;
                        if (false)
                        {
                            float _12804 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _12813 = clamp(log2(max(max(_12788, _12788 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _12773 = 0;
                            _12772 = vec3(0.0);
                            vec3 _13070;
                            float _13225;
                            float _13242;
                            float _13259;
                            for (;;)
                            {
                                if (!(_12773 < 4))
                                {
                                    break;
                                }
                                vec2 _12834 = vec2(_16137.x, clamp(_16137.y + ((((float(_12773) + _11295) * 0.5) - 1.0) * _12788), SceneWater_1.gWaterSsr.viewport.y, _12804));
                                _13069 = false;
                                do
                                {
                                    float _13083 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16138, 0.0500000007450580596923828125)));
                                    vec2 _13086 = _12834 / SceneWater_1.gWaterSsr.target.xy;
                                    int _13071 = 0;
                                    float _13072 = _12813;
                                    float _13073 = 1.0;
                                    vec3 _13074 = vec3(0.0);
                                    vec2 _13088 = _12834 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_13071 < 8))
                                        {
                                            break;
                                        }
                                        if (_13072 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _13102 = _13072;
                                        vec4 _13103 = textureLod(tex11, _13086, _13102);
                                        float _13230 = (0.25 + (0.0500000007450580596923828125 * _16138)) + (exp2(_13102) * _13083);
                                        float _13232 = abs(_13103.w - _16138);
                                        if (_13232 < (2.0 * _13230))
                                        {
                                            _13225 = clamp(2.0 - (_13232 / _13230), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _13225 = 0.0;
                                        }
                                        float _13110 = _13073;
                                        float _13111 = _13225 * _13110;
                                        vec3 _13115 = _13074 + (_13103.xyz * _13111);
                                        float _13117 = _13110 - _13111;
                                        if (_13117 <= 0.001000000047497451305389404296875)
                                        {
                                            _13069 = true;
                                            _13070 = _13115;
                                            break;
                                        }
                                        _13071++;
                                        _13072 -= 1.0;
                                        _13073 = _13117;
                                        _13074 = _13115;
                                        continue;
                                    }
                                    if (_13069)
                                    {
                                        break;
                                    }
                                    vec4 _13132 = textureLod(tex11, _13086, 0.0);
                                    vec4 _13075 = _13132;
                                    float _13247 = (0.25 + (0.0500000007450580596923828125 * _16138)) + _13083;
                                    float _13249 = abs(_13132.w - _16138);
                                    if (_13249 < (2.0 * _13247))
                                    {
                                        _13242 = clamp(2.0 - (_13249 / _13247), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13242 = 0.0;
                                    }
                                    if (_13242 < 1.0)
                                    {
                                        vec2 _13138 = floor(_13088);
                                        vec2 _13139 = _13088 - _13138;
                                        int _13076 = 0;
                                        vec3 _13078 = vec3(0.0);
                                        float _13077 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_13076 < 4))
                                            {
                                                break;
                                            }
                                            int _13148 = _13076;
                                            vec2 _13154 = vec2(float(_13148 & 1), float(_13148 >> 1));
                                            vec2 _13157 = (_13138 + _13154) + vec2(0.5);
                                            vec4 _13165 = texelFetch(tex11, ivec2(int(_13157.x), int(_13157.y)), 0);
                                            vec2 _13169 = mix(vec2(1.0) - _13139, _13139, _13154);
                                            float _13264 = (0.25 + (0.0500000007450580596923828125 * _16138)) + _13083;
                                            float _13266 = abs(_13165.w - _16138);
                                            if (_13266 < (2.0 * _13264))
                                            {
                                                _13259 = clamp(2.0 - (_13266 / _13264), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _13259 = 0.0;
                                            }
                                            float _13175 = (_13169.x * _13169.y) * _13259;
                                            _13076++;
                                            _13078 += (_13165.xyz * _13175);
                                            _13077 += _13175;
                                            continue;
                                        }
                                        if (_13077 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _13195 = _13075;
                                            vec3 _13198 = mix(_13078 / vec3(_13077), _13195.xyz, vec3(_13242));
                                            vec4 _16987 = _13195;
                                            _16987.x = _13198.x;
                                            _16987.y = _13198.y;
                                            _16987.z = _13198.z;
                                            _13075 = _16987;
                                        }
                                    }
                                    _13069 = true;
                                    _13070 = _13074 + (_13075.xyz * _13073);
                                    break;
                                } while(false);
                                _12773++;
                                _12772 += _13070;
                                continue;
                            }
                            _12772 *= vec3(0.25);
                        }
                        else
                        {
                            _12862 = false;
                            vec3 _12863;
                            do
                            {
                                float _12876 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16138, 0.0500000007450580596923828125)));
                                vec2 _12879 = _16137 / SceneWater_1.gWaterSsr.target.xy;
                                int _12864 = 0;
                                float _12865 = clamp(log2(max(_12788, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _12866 = 1.0;
                                vec3 _12867 = vec3(0.0);
                                vec2 _12881 = _16137 - vec2(0.5);
                                float _13018;
                                for (;;)
                                {
                                    if (!(_12864 < 8))
                                    {
                                        break;
                                    }
                                    if (_12865 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _12895 = _12865;
                                    vec4 _12896 = textureLod(tex11, _12879, _12895);
                                    float _13023 = (0.25 + (0.0500000007450580596923828125 * _16138)) + (exp2(_12895) * _12876);
                                    float _13025 = abs(_12896.w - _16138);
                                    if (_13025 < (2.0 * _13023))
                                    {
                                        _13018 = clamp(2.0 - (_13025 / _13023), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13018 = 0.0;
                                    }
                                    float _12903 = _12866;
                                    float _12904 = _13018 * _12903;
                                    vec3 _12908 = _12867 + (_12896.xyz * _12904);
                                    float _12910 = _12903 - _12904;
                                    if (_12910 <= 0.001000000047497451305389404296875)
                                    {
                                        _12862 = true;
                                        _12863 = _12908;
                                        break;
                                    }
                                    _12864++;
                                    _12865 -= 1.0;
                                    _12866 = _12910;
                                    _12867 = _12908;
                                    continue;
                                }
                                if (_12862)
                                {
                                    break;
                                }
                                vec4 _12925 = textureLod(tex11, _12879, 0.0);
                                vec4 _12868 = _12925;
                                float _13040 = (0.25 + (0.0500000007450580596923828125 * _16138)) + _12876;
                                float _13042 = abs(_12925.w - _16138);
                                float _13035;
                                if (_13042 < (2.0 * _13040))
                                {
                                    _13035 = clamp(2.0 - (_13042 / _13040), 0.0, 1.0);
                                }
                                else
                                {
                                    _13035 = 0.0;
                                }
                                if (_13035 < 1.0)
                                {
                                    vec2 _12931 = floor(_12881);
                                    vec2 _12932 = _12881 - _12931;
                                    int _12869 = 0;
                                    vec3 _12871 = vec3(0.0);
                                    float _12870 = 0.0;
                                    float _13052;
                                    for (;;)
                                    {
                                        if (!(_12869 < 4))
                                        {
                                            break;
                                        }
                                        int _12941 = _12869;
                                        vec2 _12947 = vec2(float(_12941 & 1), float(_12941 >> 1));
                                        vec2 _12950 = (_12931 + _12947) + vec2(0.5);
                                        vec4 _12958 = texelFetch(tex11, ivec2(int(_12950.x), int(_12950.y)), 0);
                                        vec2 _12962 = mix(vec2(1.0) - _12932, _12932, _12947);
                                        float _13057 = (0.25 + (0.0500000007450580596923828125 * _16138)) + _12876;
                                        float _13059 = abs(_12958.w - _16138);
                                        if (_13059 < (2.0 * _13057))
                                        {
                                            _13052 = clamp(2.0 - (_13059 / _13057), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _13052 = 0.0;
                                        }
                                        float _12968 = (_12962.x * _12962.y) * _13052;
                                        _12869++;
                                        _12871 += (_12958.xyz * _12968);
                                        _12870 += _12968;
                                        continue;
                                    }
                                    if (_12870 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _12988 = _12868;
                                        vec3 _12991 = mix(_12871 / vec3(_12870), _12988.xyz, vec3(_13035));
                                        vec4 _16981 = _12988;
                                        _16981.x = _12991.x;
                                        _16981.y = _12991.y;
                                        _16981.z = _12991.z;
                                        _12868 = _16981;
                                    }
                                }
                                _12862 = true;
                                _12863 = _12867 + (_12868.xyz * _12866);
                                break;
                            } while(false);
                            _12772 = _12863;
                        }
                        _12771 = vec4(_12772, _16140);
                        break;
                    } while(false);
                    vec3 _13295;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _13295 = _12771.xyz * _12771.w;
                            break;
                        }
                        _13295 = mix(_10626, _12771.xyz, vec3(_12771.w));
                        break;
                    } while(false);
                    float _10789 = 1.0 - clamp(dot(_10679, _10650), 0.0, 1.0);
                    float _10790 = _10789 * _10789;
                    float _10628;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _10628 = 1.0;
                    }
                    else
                    {
                        _10628 = _4070.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _10790) * _10790) * _10789), SceneWater_1.gWaterParams.y);
                    }
                    _4071 = max(_13295 - vec3(1.0), vec3(0.0)) * _10628;
                    vec3 _13351 = clamp(_13295, vec3(0.0), vec3(1.0));
                    vec3 _13319 = _13351 * 12.9200000762939453125;
                    vec3 _13323 = (pow(_13351, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _13313;
                    if (_13351.x <= 0.003130800090730190277099609375)
                    {
                        _13313 = _13319.x;
                    }
                    else
                    {
                        _13313 = _13323.x;
                    }
                    float _13314;
                    if (_13351.y <= 0.003130800090730190277099609375)
                    {
                        _13314 = _13319.y;
                    }
                    else
                    {
                        _13314 = _13323.y;
                    }
                    float _13315;
                    if (_13351.z <= 0.003130800090730190277099609375)
                    {
                        _13315 = _13319.z;
                    }
                    else
                    {
                        _13315 = _13323.z;
                    }
                    _4070 = vec4(vec3(_13313, _13314, _13315), _10628);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _4062 = _4044;
    }
    else
    {
        _4062 = vDiffuse;
    }
    vec4 _13352;
    if (STAGES > 0)
    {
        int _13392 = S0_COLOR_ARG1 & 15;
        vec4 _13389;
        if (_13392 == 0)
        {
            _13389 = _4062;
        }
        else
        {
            if (_13392 == 2)
            {
                _13389 = _4594;
            }
            else
            {
                if (_13392 == 3)
                {
                    _13389 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13389 = _4062;
                }
            }
        }
        int _13409 = S0_COLOR_ARG2 & 15;
        vec4 _13406;
        if (_13409 == 0)
        {
            _13406 = _4062;
        }
        else
        {
            if (_13409 == 2)
            {
                _13406 = _4594;
            }
            else
            {
                if (_13409 == 3)
                {
                    _13406 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13406 = _4062;
                }
            }
        }
        vec4 _13423;
        if (S0_COLOR_OP == 2)
        {
            _13423 = _13389;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _13423 = _13406;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _13423 = _13389 * _13406;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _13423 = (_13389 * _13406) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _13423 = _13389 + _13406;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _13423 = mix(_13406, _13389, vec4(_4594.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _13423 = mix(_13406, _13389, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _13423 = mix(_13406, _13389, vec4(_4062.w));
                                    }
                                    else
                                    {
                                        _13423 = _4062;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13475 = S0_ALPHA_ARG1 & 15;
        vec4 _13472;
        if (_13475 == 0)
        {
            _13472 = _4062;
        }
        else
        {
            if (_13475 == 2)
            {
                _13472 = _4594;
            }
            else
            {
                if (_13475 == 3)
                {
                    _13472 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13472 = _4062;
                }
            }
        }
        int _13492 = S0_ALPHA_ARG2 & 15;
        vec4 _13489;
        if (_13492 == 0)
        {
            _13489 = _4062;
        }
        else
        {
            if (_13492 == 2)
            {
                _13489 = _4594;
            }
            else
            {
                if (_13492 == 3)
                {
                    _13489 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13489 = _4062;
                }
            }
        }
        vec4 _13506;
        if (S0_ALPHA_OP == 2)
        {
            _13506 = _13472;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _13506 = _13489;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _13506 = _13472 * _13489;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _13506 = (_13472 * _13489) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _13506 = _13472 + _13489;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _13506 = mix(_13489, _13472, vec4(_4594.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _13506 = mix(_13489, _13472, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _13506 = mix(_13489, _13472, vec4(_4062.w));
                                    }
                                    else
                                    {
                                        _13506 = _4062;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13352 = vec4(_13423.xyz, _13506.w);
    }
    else
    {
        _13352 = _4062;
    }
    if (STAGES > 1)
    {
        int _13569 = S1_COLOR_ARG1 & 15;
        vec4 _13566;
        if (_13569 == 0)
        {
            _13566 = _4062;
        }
        else
        {
            if (_13569 == 2)
            {
                _13566 = _4068;
            }
            else
            {
                if (_13569 == 3)
                {
                    _13566 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13566 = _13352;
                }
            }
        }
        int _13586 = S1_COLOR_ARG2 & 15;
        vec4 _13583;
        if (_13586 == 0)
        {
            _13583 = _4062;
        }
        else
        {
            if (_13586 == 2)
            {
                _13583 = _4068;
            }
            else
            {
                if (_13586 == 3)
                {
                    _13583 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13583 = _13352;
                }
            }
        }
        vec4 _13600;
        if (S1_COLOR_OP == 2)
        {
            _13600 = _13566;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _13600 = _13583;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _13600 = _13566 * _13583;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _13600 = (_13566 * _13583) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _13600 = _13566 + _13583;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _13600 = mix(_13583, _13566, vec4(_4068.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _13600 = mix(_13583, _13566, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _13600 = mix(_13583, _13566, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _13600 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13652 = S1_ALPHA_ARG1 & 15;
        vec4 _13649;
        if (_13652 == 0)
        {
            _13649 = _4062;
        }
        else
        {
            if (_13652 == 2)
            {
                _13649 = _4068;
            }
            else
            {
                if (_13652 == 3)
                {
                    _13649 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13649 = _13352;
                }
            }
        }
        int _13669 = S1_ALPHA_ARG2 & 15;
        vec4 _13666;
        if (_13669 == 0)
        {
            _13666 = _4062;
        }
        else
        {
            if (_13669 == 2)
            {
                _13666 = _4068;
            }
            else
            {
                if (_13669 == 3)
                {
                    _13666 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13666 = _13352;
                }
            }
        }
        vec4 _13683;
        if (S1_ALPHA_OP == 2)
        {
            _13683 = _13649;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _13683 = _13666;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _13683 = _13649 * _13666;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _13683 = (_13649 * _13666) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _13683 = _13649 + _13666;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _13683 = mix(_13666, _13649, vec4(_4068.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _13683 = mix(_13666, _13649, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _13683 = mix(_13666, _13649, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _13683 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13352 = vec4(_13600.xyz, _13683.w);
    }
    if (STAGES > 2)
    {
        int _13746 = S2_COLOR_ARG1 & 15;
        vec4 _13743;
        if (_13746 == 0)
        {
            _13743 = _4062;
        }
        else
        {
            if (_13746 == 2)
            {
                _13743 = _4069;
            }
            else
            {
                if (_13746 == 3)
                {
                    _13743 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13743 = _13352;
                }
            }
        }
        int _13763 = S2_COLOR_ARG2 & 15;
        vec4 _13760;
        if (_13763 == 0)
        {
            _13760 = _4062;
        }
        else
        {
            if (_13763 == 2)
            {
                _13760 = _4069;
            }
            else
            {
                if (_13763 == 3)
                {
                    _13760 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13760 = _13352;
                }
            }
        }
        vec4 _13777;
        if (S2_COLOR_OP == 2)
        {
            _13777 = _13743;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _13777 = _13760;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _13777 = _13743 * _13760;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _13777 = (_13743 * _13760) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _13777 = _13743 + _13760;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _13777 = mix(_13760, _13743, vec4(_4069.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _13777 = mix(_13760, _13743, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _13777 = mix(_13760, _13743, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _13777 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13829 = S2_ALPHA_ARG1 & 15;
        vec4 _13826;
        if (_13829 == 0)
        {
            _13826 = _4062;
        }
        else
        {
            if (_13829 == 2)
            {
                _13826 = _4069;
            }
            else
            {
                if (_13829 == 3)
                {
                    _13826 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13826 = _13352;
                }
            }
        }
        int _13846 = S2_ALPHA_ARG2 & 15;
        vec4 _13843;
        if (_13846 == 0)
        {
            _13843 = _4062;
        }
        else
        {
            if (_13846 == 2)
            {
                _13843 = _4069;
            }
            else
            {
                if (_13846 == 3)
                {
                    _13843 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13843 = _13352;
                }
            }
        }
        vec4 _13860;
        if (S2_ALPHA_OP == 2)
        {
            _13860 = _13826;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _13860 = _13843;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _13860 = _13826 * _13843;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _13860 = (_13826 * _13843) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _13860 = _13826 + _13843;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _13860 = mix(_13843, _13826, vec4(_4069.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _13860 = mix(_13843, _13826, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _13860 = mix(_13843, _13826, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _13860 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13352 = vec4(_13777.xyz, _13860.w);
    }
    if (STAGES > 3)
    {
        int _13923 = S3_COLOR_ARG1 & 15;
        vec4 _13920;
        if (_13923 == 0)
        {
            _13920 = _4062;
        }
        else
        {
            if (_13923 == 2)
            {
                _13920 = _4070;
            }
            else
            {
                if (_13923 == 3)
                {
                    _13920 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13920 = _13352;
                }
            }
        }
        int _13940 = S3_COLOR_ARG2 & 15;
        vec4 _13937;
        if (_13940 == 0)
        {
            _13937 = _4062;
        }
        else
        {
            if (_13940 == 2)
            {
                _13937 = _4070;
            }
            else
            {
                if (_13940 == 3)
                {
                    _13937 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13937 = _13352;
                }
            }
        }
        vec4 _13954;
        if (S3_COLOR_OP == 2)
        {
            _13954 = _13920;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _13954 = _13937;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _13954 = _13920 * _13937;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _13954 = (_13920 * _13937) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _13954 = _13920 + _13937;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _13954 = mix(_13937, _13920, vec4(_4070.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _13954 = mix(_13937, _13920, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _13954 = mix(_13937, _13920, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _13954 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14006 = S3_ALPHA_ARG1 & 15;
        vec4 _14003;
        if (_14006 == 0)
        {
            _14003 = _4062;
        }
        else
        {
            if (_14006 == 2)
            {
                _14003 = _4070;
            }
            else
            {
                if (_14006 == 3)
                {
                    _14003 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14003 = _13352;
                }
            }
        }
        int _14023 = S3_ALPHA_ARG2 & 15;
        vec4 _14020;
        if (_14023 == 0)
        {
            _14020 = _4062;
        }
        else
        {
            if (_14023 == 2)
            {
                _14020 = _4070;
            }
            else
            {
                if (_14023 == 3)
                {
                    _14020 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14020 = _13352;
                }
            }
        }
        vec4 _14037;
        if (S3_ALPHA_OP == 2)
        {
            _14037 = _14003;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _14037 = _14020;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _14037 = _14003 * _14020;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _14037 = (_14003 * _14020) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _14037 = _14003 + _14020;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _14037 = mix(_14020, _14003, vec4(_4070.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _14037 = mix(_14020, _14003, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _14037 = mix(_14020, _14003, vec4(_13352.w));
                                    }
                                    else
                                    {
                                        _14037 = _13352;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13352 = vec4(_13954.xyz, _14037.w);
    }
    vec4 _16813 = _13352;
    vec4 _16814 = _13352;
    vec4 _16815 = _13352;
    vec3 _16816 = _4071;
    if (lit)
    {
        vec4 _4283 = vec4(0.0, 0.0, 0.0, _4044.w);
        vec4 _14086;
        if (STAGES > 0)
        {
            int _14126 = S0_COLOR_ARG1 & 15;
            vec4 _14123;
            if (_14126 == 0)
            {
                _14123 = _4283;
            }
            else
            {
                if (_14126 == 2)
                {
                    _14123 = _4594;
                }
                else
                {
                    if (_14126 == 3)
                    {
                        _14123 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14123 = _4283;
                    }
                }
            }
            int _14143 = S0_COLOR_ARG2 & 15;
            vec4 _14140;
            if (_14143 == 0)
            {
                _14140 = _4283;
            }
            else
            {
                if (_14143 == 2)
                {
                    _14140 = _4594;
                }
                else
                {
                    if (_14143 == 3)
                    {
                        _14140 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14140 = _4283;
                    }
                }
            }
            vec4 _14157;
            if (S0_COLOR_OP == 2)
            {
                _14157 = _14123;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14157 = _14140;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14157 = _14123 * _14140;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14157 = (_14123 * _14140) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14157 = _14123 + _14140;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14157 = mix(_14140, _14123, vec4(_4594.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14157 = mix(_14140, _14123, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14157 = mix(_14140, _14123, vec4(_4044.w));
                                        }
                                        else
                                        {
                                            _14157 = _4283;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14209 = S0_ALPHA_ARG1 & 15;
            vec4 _14206;
            if (_14209 == 0)
            {
                _14206 = _4283;
            }
            else
            {
                if (_14209 == 2)
                {
                    _14206 = _4594;
                }
                else
                {
                    if (_14209 == 3)
                    {
                        _14206 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14206 = _4283;
                    }
                }
            }
            int _14226 = S0_ALPHA_ARG2 & 15;
            vec4 _14223;
            if (_14226 == 0)
            {
                _14223 = _4283;
            }
            else
            {
                if (_14226 == 2)
                {
                    _14223 = _4594;
                }
                else
                {
                    if (_14226 == 3)
                    {
                        _14223 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14223 = _4283;
                    }
                }
            }
            vec4 _14240;
            if (S0_ALPHA_OP == 2)
            {
                _14240 = _14206;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14240 = _14223;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14240 = _14206 * _14223;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14240 = (_14206 * _14223) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14240 = _14206 + _14223;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14240 = mix(_14223, _14206, vec4(_4594.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14240 = mix(_14223, _14206, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14240 = mix(_14223, _14206, vec4(_4044.w));
                                        }
                                        else
                                        {
                                            _14240 = _4283;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14086 = vec4(_14157.xyz, _14240.w);
        }
        else
        {
            _14086 = _4283;
        }
        if (STAGES > 1)
        {
            int _14303 = S1_COLOR_ARG1 & 15;
            vec4 _14300;
            if (_14303 == 0)
            {
                _14300 = _4283;
            }
            else
            {
                if (_14303 == 2)
                {
                    _14300 = _4068;
                }
                else
                {
                    if (_14303 == 3)
                    {
                        _14300 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14300 = _14086;
                    }
                }
            }
            int _14320 = S1_COLOR_ARG2 & 15;
            vec4 _14317;
            if (_14320 == 0)
            {
                _14317 = _4283;
            }
            else
            {
                if (_14320 == 2)
                {
                    _14317 = _4068;
                }
                else
                {
                    if (_14320 == 3)
                    {
                        _14317 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14317 = _14086;
                    }
                }
            }
            vec4 _14334;
            if (S1_COLOR_OP == 2)
            {
                _14334 = _14300;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14334 = _14317;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14334 = _14300 * _14317;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14334 = (_14300 * _14317) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14334 = _14300 + _14317;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14334 = mix(_14317, _14300, vec4(_4068.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14334 = mix(_14317, _14300, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14334 = mix(_14317, _14300, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14334 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14386 = S1_ALPHA_ARG1 & 15;
            vec4 _14383;
            if (_14386 == 0)
            {
                _14383 = _4283;
            }
            else
            {
                if (_14386 == 2)
                {
                    _14383 = _4068;
                }
                else
                {
                    if (_14386 == 3)
                    {
                        _14383 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14383 = _14086;
                    }
                }
            }
            int _14403 = S1_ALPHA_ARG2 & 15;
            vec4 _14400;
            if (_14403 == 0)
            {
                _14400 = _4283;
            }
            else
            {
                if (_14403 == 2)
                {
                    _14400 = _4068;
                }
                else
                {
                    if (_14403 == 3)
                    {
                        _14400 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14400 = _14086;
                    }
                }
            }
            vec4 _14417;
            if (S1_ALPHA_OP == 2)
            {
                _14417 = _14383;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14417 = _14400;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14417 = _14383 * _14400;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14417 = (_14383 * _14400) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14417 = _14383 + _14400;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14417 = mix(_14400, _14383, vec4(_4068.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14417 = mix(_14400, _14383, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14417 = mix(_14400, _14383, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14417 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14086 = vec4(_14334.xyz, _14417.w);
        }
        if (STAGES > 2)
        {
            int _14480 = S2_COLOR_ARG1 & 15;
            vec4 _14477;
            if (_14480 == 0)
            {
                _14477 = _4283;
            }
            else
            {
                if (_14480 == 2)
                {
                    _14477 = _4069;
                }
                else
                {
                    if (_14480 == 3)
                    {
                        _14477 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14477 = _14086;
                    }
                }
            }
            int _14497 = S2_COLOR_ARG2 & 15;
            vec4 _14494;
            if (_14497 == 0)
            {
                _14494 = _4283;
            }
            else
            {
                if (_14497 == 2)
                {
                    _14494 = _4069;
                }
                else
                {
                    if (_14497 == 3)
                    {
                        _14494 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14494 = _14086;
                    }
                }
            }
            vec4 _14511;
            if (S2_COLOR_OP == 2)
            {
                _14511 = _14477;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _14511 = _14494;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _14511 = _14477 * _14494;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _14511 = (_14477 * _14494) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _14511 = _14477 + _14494;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _14511 = mix(_14494, _14477, vec4(_4069.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _14511 = mix(_14494, _14477, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _14511 = mix(_14494, _14477, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14511 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14563 = S2_ALPHA_ARG1 & 15;
            vec4 _14560;
            if (_14563 == 0)
            {
                _14560 = _4283;
            }
            else
            {
                if (_14563 == 2)
                {
                    _14560 = _4069;
                }
                else
                {
                    if (_14563 == 3)
                    {
                        _14560 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14560 = _14086;
                    }
                }
            }
            int _14580 = S2_ALPHA_ARG2 & 15;
            vec4 _14577;
            if (_14580 == 0)
            {
                _14577 = _4283;
            }
            else
            {
                if (_14580 == 2)
                {
                    _14577 = _4069;
                }
                else
                {
                    if (_14580 == 3)
                    {
                        _14577 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14577 = _14086;
                    }
                }
            }
            vec4 _14594;
            if (S2_ALPHA_OP == 2)
            {
                _14594 = _14560;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _14594 = _14577;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _14594 = _14560 * _14577;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _14594 = (_14560 * _14577) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _14594 = _14560 + _14577;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _14594 = mix(_14577, _14560, vec4(_4069.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _14594 = mix(_14577, _14560, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _14594 = mix(_14577, _14560, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14594 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14086 = vec4(_14511.xyz, _14594.w);
        }
        if (STAGES > 3)
        {
            int _14657 = S3_COLOR_ARG1 & 15;
            vec4 _14654;
            if (_14657 == 0)
            {
                _14654 = _4283;
            }
            else
            {
                if (_14657 == 2)
                {
                    _14654 = _4070;
                }
                else
                {
                    if (_14657 == 3)
                    {
                        _14654 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14654 = _14086;
                    }
                }
            }
            int _14674 = S3_COLOR_ARG2 & 15;
            vec4 _14671;
            if (_14674 == 0)
            {
                _14671 = _4283;
            }
            else
            {
                if (_14674 == 2)
                {
                    _14671 = _4070;
                }
                else
                {
                    if (_14674 == 3)
                    {
                        _14671 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14671 = _14086;
                    }
                }
            }
            vec4 _14688;
            if (S3_COLOR_OP == 2)
            {
                _14688 = _14654;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _14688 = _14671;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _14688 = _14654 * _14671;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _14688 = (_14654 * _14671) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _14688 = _14654 + _14671;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _14688 = mix(_14671, _14654, vec4(_4070.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _14688 = mix(_14671, _14654, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _14688 = mix(_14671, _14654, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14688 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14740 = S3_ALPHA_ARG1 & 15;
            vec4 _14737;
            if (_14740 == 0)
            {
                _14737 = _4283;
            }
            else
            {
                if (_14740 == 2)
                {
                    _14737 = _4070;
                }
                else
                {
                    if (_14740 == 3)
                    {
                        _14737 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14737 = _14086;
                    }
                }
            }
            int _14757 = S3_ALPHA_ARG2 & 15;
            vec4 _14754;
            if (_14757 == 0)
            {
                _14754 = _4283;
            }
            else
            {
                if (_14757 == 2)
                {
                    _14754 = _4070;
                }
                else
                {
                    if (_14757 == 3)
                    {
                        _14754 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14754 = _14086;
                    }
                }
            }
            vec4 _14771;
            if (S3_ALPHA_OP == 2)
            {
                _14771 = _14737;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _14771 = _14754;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _14771 = _14737 * _14754;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _14771 = (_14737 * _14754) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _14771 = _14737 + _14754;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _14771 = mix(_14754, _14737, vec4(_4070.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _14771 = mix(_14754, _14737, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _14771 = mix(_14754, _14737, vec4(_14086.w));
                                        }
                                        else
                                        {
                                            _14771 = _14086;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14086 = vec4(_14688.xyz, _14771.w);
        }
        _16814 = _14086;
        vec4 _14821;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _14821 = vec4(clamp(_4044.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _4044.w);
                break;
            }
            _14821 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _4044.w);
            break;
        } while(false);
        vec4 _14865;
        if (STAGES > 0)
        {
            int _14905 = S0_COLOR_ARG1 & 15;
            vec4 _14902;
            if (_14905 == 0)
            {
                _14902 = _14821;
            }
            else
            {
                if (_14905 == 2)
                {
                    _14902 = _4594;
                }
                else
                {
                    if (_14905 == 3)
                    {
                        _14902 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14902 = _14821;
                    }
                }
            }
            int _14922 = S0_COLOR_ARG2 & 15;
            vec4 _14919;
            if (_14922 == 0)
            {
                _14919 = _14821;
            }
            else
            {
                if (_14922 == 2)
                {
                    _14919 = _4594;
                }
                else
                {
                    if (_14922 == 3)
                    {
                        _14919 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14919 = _14821;
                    }
                }
            }
            vec4 _14936;
            if (S0_COLOR_OP == 2)
            {
                _14936 = _14902;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14936 = _14919;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14936 = _14902 * _14919;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14936 = (_14902 * _14919) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14936 = _14902 + _14919;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14936 = mix(_14919, _14902, vec4(_4594.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14936 = mix(_14919, _14902, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14936 = mix(_14919, _14902, vec4(_14821.w));
                                        }
                                        else
                                        {
                                            _14936 = _14821;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14988 = S0_ALPHA_ARG1 & 15;
            vec4 _14985;
            if (_14988 == 0)
            {
                _14985 = _14821;
            }
            else
            {
                if (_14988 == 2)
                {
                    _14985 = _4594;
                }
                else
                {
                    if (_14988 == 3)
                    {
                        _14985 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14985 = _14821;
                    }
                }
            }
            int _15005 = S0_ALPHA_ARG2 & 15;
            vec4 _15002;
            if (_15005 == 0)
            {
                _15002 = _14821;
            }
            else
            {
                if (_15005 == 2)
                {
                    _15002 = _4594;
                }
                else
                {
                    if (_15005 == 3)
                    {
                        _15002 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15002 = _14821;
                    }
                }
            }
            vec4 _15019;
            if (S0_ALPHA_OP == 2)
            {
                _15019 = _14985;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15019 = _15002;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15019 = _14985 * _15002;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15019 = (_14985 * _15002) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15019 = _14985 + _15002;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15019 = mix(_15002, _14985, vec4(_4594.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15019 = mix(_15002, _14985, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15019 = mix(_15002, _14985, vec4(_14821.w));
                                        }
                                        else
                                        {
                                            _15019 = _14821;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14865 = vec4(_14936.xyz, _15019.w);
        }
        else
        {
            _14865 = _14821;
        }
        if (STAGES > 1)
        {
            int _15082 = S1_COLOR_ARG1 & 15;
            vec4 _15079;
            if (_15082 == 0)
            {
                _15079 = _14821;
            }
            else
            {
                if (_15082 == 2)
                {
                    _15079 = _4068;
                }
                else
                {
                    if (_15082 == 3)
                    {
                        _15079 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15079 = _14865;
                    }
                }
            }
            int _15099 = S1_COLOR_ARG2 & 15;
            vec4 _15096;
            if (_15099 == 0)
            {
                _15096 = _14821;
            }
            else
            {
                if (_15099 == 2)
                {
                    _15096 = _4068;
                }
                else
                {
                    if (_15099 == 3)
                    {
                        _15096 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15096 = _14865;
                    }
                }
            }
            vec4 _15113;
            if (S1_COLOR_OP == 2)
            {
                _15113 = _15079;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15113 = _15096;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15113 = _15079 * _15096;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15113 = (_15079 * _15096) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15113 = _15079 + _15096;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15113 = mix(_15096, _15079, vec4(_4068.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15113 = mix(_15096, _15079, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15113 = mix(_15096, _15079, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15113 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15165 = S1_ALPHA_ARG1 & 15;
            vec4 _15162;
            if (_15165 == 0)
            {
                _15162 = _14821;
            }
            else
            {
                if (_15165 == 2)
                {
                    _15162 = _4068;
                }
                else
                {
                    if (_15165 == 3)
                    {
                        _15162 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15162 = _14865;
                    }
                }
            }
            int _15182 = S1_ALPHA_ARG2 & 15;
            vec4 _15179;
            if (_15182 == 0)
            {
                _15179 = _14821;
            }
            else
            {
                if (_15182 == 2)
                {
                    _15179 = _4068;
                }
                else
                {
                    if (_15182 == 3)
                    {
                        _15179 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15179 = _14865;
                    }
                }
            }
            vec4 _15196;
            if (S1_ALPHA_OP == 2)
            {
                _15196 = _15162;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15196 = _15179;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15196 = _15162 * _15179;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15196 = (_15162 * _15179) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15196 = _15162 + _15179;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15196 = mix(_15179, _15162, vec4(_4068.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15196 = mix(_15179, _15162, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15196 = mix(_15179, _15162, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15196 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14865 = vec4(_15113.xyz, _15196.w);
        }
        if (STAGES > 2)
        {
            int _15259 = S2_COLOR_ARG1 & 15;
            vec4 _15256;
            if (_15259 == 0)
            {
                _15256 = _14821;
            }
            else
            {
                if (_15259 == 2)
                {
                    _15256 = _4069;
                }
                else
                {
                    if (_15259 == 3)
                    {
                        _15256 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15256 = _14865;
                    }
                }
            }
            int _15276 = S2_COLOR_ARG2 & 15;
            vec4 _15273;
            if (_15276 == 0)
            {
                _15273 = _14821;
            }
            else
            {
                if (_15276 == 2)
                {
                    _15273 = _4069;
                }
                else
                {
                    if (_15276 == 3)
                    {
                        _15273 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15273 = _14865;
                    }
                }
            }
            vec4 _15290;
            if (S2_COLOR_OP == 2)
            {
                _15290 = _15256;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15290 = _15273;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15290 = _15256 * _15273;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15290 = (_15256 * _15273) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15290 = _15256 + _15273;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15290 = mix(_15273, _15256, vec4(_4069.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15290 = mix(_15273, _15256, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15290 = mix(_15273, _15256, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15290 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15342 = S2_ALPHA_ARG1 & 15;
            vec4 _15339;
            if (_15342 == 0)
            {
                _15339 = _14821;
            }
            else
            {
                if (_15342 == 2)
                {
                    _15339 = _4069;
                }
                else
                {
                    if (_15342 == 3)
                    {
                        _15339 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15339 = _14865;
                    }
                }
            }
            int _15359 = S2_ALPHA_ARG2 & 15;
            vec4 _15356;
            if (_15359 == 0)
            {
                _15356 = _14821;
            }
            else
            {
                if (_15359 == 2)
                {
                    _15356 = _4069;
                }
                else
                {
                    if (_15359 == 3)
                    {
                        _15356 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15356 = _14865;
                    }
                }
            }
            vec4 _15373;
            if (S2_ALPHA_OP == 2)
            {
                _15373 = _15339;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15373 = _15356;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15373 = _15339 * _15356;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15373 = (_15339 * _15356) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15373 = _15339 + _15356;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15373 = mix(_15356, _15339, vec4(_4069.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15373 = mix(_15356, _15339, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15373 = mix(_15356, _15339, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15373 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14865 = vec4(_15290.xyz, _15373.w);
        }
        if (STAGES > 3)
        {
            int _15436 = S3_COLOR_ARG1 & 15;
            vec4 _15433;
            if (_15436 == 0)
            {
                _15433 = _14821;
            }
            else
            {
                if (_15436 == 2)
                {
                    _15433 = _4070;
                }
                else
                {
                    if (_15436 == 3)
                    {
                        _15433 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15433 = _14865;
                    }
                }
            }
            int _15453 = S3_COLOR_ARG2 & 15;
            vec4 _15450;
            if (_15453 == 0)
            {
                _15450 = _14821;
            }
            else
            {
                if (_15453 == 2)
                {
                    _15450 = _4070;
                }
                else
                {
                    if (_15453 == 3)
                    {
                        _15450 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15450 = _14865;
                    }
                }
            }
            vec4 _15467;
            if (S3_COLOR_OP == 2)
            {
                _15467 = _15433;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15467 = _15450;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15467 = _15433 * _15450;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15467 = (_15433 * _15450) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15467 = _15433 + _15450;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15467 = mix(_15450, _15433, vec4(_4070.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15467 = mix(_15450, _15433, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15467 = mix(_15450, _15433, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15467 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15519 = S3_ALPHA_ARG1 & 15;
            vec4 _15516;
            if (_15519 == 0)
            {
                _15516 = _14821;
            }
            else
            {
                if (_15519 == 2)
                {
                    _15516 = _4070;
                }
                else
                {
                    if (_15519 == 3)
                    {
                        _15516 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15516 = _14865;
                    }
                }
            }
            int _15536 = S3_ALPHA_ARG2 & 15;
            vec4 _15533;
            if (_15536 == 0)
            {
                _15533 = _14821;
            }
            else
            {
                if (_15536 == 2)
                {
                    _15533 = _4070;
                }
                else
                {
                    if (_15536 == 3)
                    {
                        _15533 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15533 = _14865;
                    }
                }
            }
            vec4 _15550;
            if (S3_ALPHA_OP == 2)
            {
                _15550 = _15516;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _15550 = _15533;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _15550 = _15516 * _15533;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _15550 = (_15516 * _15533) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _15550 = _15516 + _15533;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _15550 = mix(_15533, _15516, vec4(_4070.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _15550 = mix(_15533, _15516, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _15550 = mix(_15533, _15516, vec4(_14865.w));
                                        }
                                        else
                                        {
                                            _15550 = _14865;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14865 = vec4(_15467.xyz, _15550.w);
        }
        _16815 = _14865;
    }
    if (ALPHA_TEST != 0)
    {
        if (_16813.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _16822 = _16813;
    vec4 _16823 = _16814;
    vec4 _16824 = _16815;
    vec3 _16825 = _16816;
    vec3 _15599;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _15660 = length(vNormal.xyz);
        vec3 _15657;
        if (_15660 > 9.9999999747524270787835121154785e-07)
        {
            _15657 = vNormal.xyz / vec3(_15660);
        }
        else
        {
            _15657 = vec3(0.0, 0.0, -1.0);
        }
        _15599 = _15657;
    }
    else
    {
        vec3 _15653 = dFdx(vView.xyz);
        vec3 _15656 = dFdy(vView.xyz);
        vec3 _15628 = normalize(cross(_15653, _15656));
        vec3 _15622;
        if (dot(_15628, vView.xyz) > 0.0)
        {
            _15622 = -_15628;
        }
        else
        {
            _15622 = _15628;
        }
        float _15635 = length(vNormal.xyz);
        if (_15635 > 9.9999999747524270787835121154785e-07)
        {
            _15622 = vNormal.xyz / vec3(_15635);
        }
        else
        {
            _15622 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_15622, _15622) < (-0.89999997615814208984375))
        {
            _15622 = -_15622;
        }
        _15599 = _15622;
    }
    vec3 _15669;
    if (lit)
    {
        vec3 _15774 = clamp(_16822.xyz, vec3(0.0), vec3(1.0));
        vec3 _15780 = abs(_15774);
        vec3 _15782 = _15780 * vec3(0.077399380505084991455078125);
        vec3 _15787 = pow((_15780 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15775;
        if (_15780.x <= 0.040449999272823333740234375)
        {
            _15775 = _15782.x;
        }
        else
        {
            _15775 = _15787.x;
        }
        float _15776;
        if (_15780.y <= 0.040449999272823333740234375)
        {
            _15776 = _15782.y;
        }
        else
        {
            _15776 = _15787.y;
        }
        float _15777;
        if (_15780.z <= 0.040449999272823333740234375)
        {
            _15777 = _15782.z;
        }
        else
        {
            _15777 = _15787.z;
        }
        vec3 _15819 = clamp(_16823.xyz, vec3(0.0), vec3(1.0));
        vec3 _15825 = abs(_15819);
        vec3 _15827 = _15825 * vec3(0.077399380505084991455078125);
        vec3 _15832 = pow((_15825 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15820;
        if (_15825.x <= 0.040449999272823333740234375)
        {
            _15820 = _15827.x;
        }
        else
        {
            _15820 = _15832.x;
        }
        float _15821;
        if (_15825.y <= 0.040449999272823333740234375)
        {
            _15821 = _15827.y;
        }
        else
        {
            _15821 = _15832.y;
        }
        float _15822;
        if (_15825.z <= 0.040449999272823333740234375)
        {
            _15822 = _15827.z;
        }
        else
        {
            _15822 = _15832.z;
        }
        _15669 = max((vec3(ivec3(sign(_15774))) * vec3(_15775, _15776, _15777)) - (vec3(ivec3(sign(_15819))) * vec3(_15820, _15821, _15822)), vec3(0.0));
    }
    else
    {
        _15669 = vec3(0.0);
    }
    bool _15868 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _15670;
    if (lit)
    {
        _15670 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _15670 = false;
    }
    float _15671;
    if (_15670)
    {
        _15671 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _15671 = 0.0;
    }
    if (_15868)
    {
        _15671 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _16010 = vec4(_15669, _15671);
    int _15672;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _15672 = 3;
        }
        else
        {
            _15672 = 1;
        }
    }
    else
    {
        _15672 = 0;
    }
    vec3 _15890 = _15599 / vec3((abs(_15599.x) + abs(_15599.y)) + abs(_15599.z));
    vec2 _15876;
    if (_15890.z < 0.0)
    {
        float _15877;
        if (_15890.x >= 0.0)
        {
            _15877 = 1.0;
        }
        else
        {
            _15877 = -1.0;
        }
        float _15878;
        if (_15890.y >= 0.0)
        {
            _15878 = 1.0;
        }
        else
        {
            _15878 = -1.0;
        }
        _15876 = (vec2(1.0) - abs(_15890.yx)) * vec2(_15877, _15878);
    }
    else
    {
        _15876 = _15890.xy;
    }
    if (lit)
    {
        int _15735 = _15672;
        if (_15868)
        {
            _15672 = 1024;
        }
        else
        {
            _15672 = 0;
        }
        _15671 = float((_15735 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _15672);
    }
    else
    {
        _15671 = 0.0;
    }
    vec4 _16011 = vec4((_15876 * 0.5) + vec2(0.5), (-1.0) - clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _15671);
    float _15919;
    if (vView.w != 0.0)
    {
        _15919 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _15919 = 1.0;
    }
    vec4 _16012 = vec4(SceneEnvironment_1.gFogColor.xyz, _15919);
    vec3 _15944 = clamp(_16824.xyz, vec3(0.0), vec3(1.0));
    vec3 _15950 = abs(_15944);
    vec3 _15952 = _15950 * vec3(0.077399380505084991455078125);
    vec3 _15957 = pow((_15950 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _15945;
    if (_15950.x <= 0.040449999272823333740234375)
    {
        _15945 = _15952.x;
    }
    else
    {
        _15945 = _15957.x;
    }
    float _15946;
    if (_15950.y <= 0.040449999272823333740234375)
    {
        _15946 = _15952.y;
    }
    else
    {
        _15946 = _15957.y;
    }
    float _15947;
    if (_15950.z <= 0.040449999272823333740234375)
    {
        _15947 = _15952.z;
    }
    else
    {
        _15947 = _15957.z;
    }
    vec4 _15757 = vec4(vec3(ivec3(sign(_15944))) * vec3(_15945, _15946, _15947), 1.0);
    vec3 _15760 = _15757.xyz + _16825;
    vec4 _16993 = _15757;
    _16993.x = _15760.x;
    _16993.y = _15760.y;
    _16993.z = _15760.z;
    rhi_FragColor = _16010;
    rhi_FragColor1 = _16011;
    rhi_FragColor2 = _16012;
    rhi_FragColor3 = _16993;
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

