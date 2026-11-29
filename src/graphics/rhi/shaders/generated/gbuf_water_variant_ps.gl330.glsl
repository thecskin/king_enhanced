#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_SURFACE=2), не править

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
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;

void main()
{
    bool _13029 = false;
    bool _12822 = false;
    bool _12117 = false;
    bool _10300 = false;
    bool _10093 = false;
    bool _9388 = false;
    bool _7571 = false;
    bool _7364 = false;
    bool _6659 = false;
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _4003;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _4003 = vDiffuse;
    }
    else
    {
        _4003 = SceneMaterial_1.gMatDiffuse;
    }
    bool _4038 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _4268 = dFdx(vView.xyz);
    vec3 _4271 = dFdy(vView.xyz);
    vec3 _4043 = cross(_4268, _4271);
    bool _4044 = STAGES > 0;
    vec4 _4021;
    if (_4044)
    {
        if (S0_TEX != 0)
        {
            vec2 _4272;
            if (S0_UV == 1)
            {
                _4272 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _4272 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _4272 = vUv3;
                    }
                    else
                    {
                        _4272 = vUv0;
                    }
                }
            }
            _4021 = texture(tex0, _4272);
        }
        else
        {
            _4021 = vec4(1.0);
        }
    }
    else
    {
        _4021 = vec4(1.0);
    }
    bool _4056 = STAGES > 1;
    vec4 _4022;
    vec2 _4023;
    if (_4056)
    {
        if (S1_TEX != 0)
        {
            vec2 _4292;
            if (S1_UV == 1)
            {
                _4292 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _4292 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _4292 = vUv3;
                    }
                    else
                    {
                        _4292 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _4312;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _4331 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _4334 = cos(_4331) * SceneMaterial_1.gStageBump.data[0].x;
                        float _4336 = sin(_4331) * SceneMaterial_1.gStageBump.data[0].x;
                        _4312 = vec4(_4334, _4336, -_4336, _4334);
                    }
                    else
                    {
                        _4312 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _4348 = ((_4021.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4350 = _4348.x;
                    float _4353 = _4348.y;
                    _4023 = _4292 + vec2((_4312.x * _4350) + (_4312.z * _4353), (_4312.y * _4350) + (_4312.w * _4353));
                }
                else
                {
                    _4023 = _4292;
                }
            }
            else
            {
                _4023 = _4292;
            }
            _4022 = texture(tex1, _4023);
        }
        else
        {
            _4022 = vec4(1.0);
        }
    }
    else
    {
        _4022 = vec4(1.0);
    }
    bool _4081 = STAGES > 2;
    vec4 _4024;
    if (_4081)
    {
        if (S2_TEX != 0)
        {
            vec2 _4362;
            if (S2_UV == 1)
            {
                _4362 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _4362 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _4362 = vUv3;
                    }
                    else
                    {
                        _4362 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _4382;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _4401 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _4404 = cos(_4401) * SceneMaterial_1.gStageBump.data[1].x;
                        float _4406 = sin(_4401) * SceneMaterial_1.gStageBump.data[1].x;
                        _4382 = vec4(_4404, _4406, -_4406, _4404);
                    }
                    else
                    {
                        _4382 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _4418 = ((_4022.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4420 = _4418.x;
                    float _4423 = _4418.y;
                    _4023 = _4362 + vec2((_4382.x * _4420) + (_4382.z * _4423), (_4382.y * _4420) + (_4382.w * _4423));
                }
                else
                {
                    _4023 = _4362;
                }
            }
            else
            {
                _4023 = _4362;
            }
            _4024 = texture(tex2, _4023);
        }
        else
        {
            _4024 = vec4(1.0);
        }
    }
    else
    {
        _4024 = vec4(1.0);
    }
    bool _4106 = STAGES > 3;
    vec4 _4025;
    if (_4106)
    {
        if (S3_TEX != 0)
        {
            vec2 _4432;
            if (S3_UV == 1)
            {
                _4432 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _4432 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _4432 = vUv3;
                    }
                    else
                    {
                        _4432 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _4452;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _4471 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _4474 = cos(_4471) * SceneMaterial_1.gStageBump.data[2].x;
                        float _4476 = sin(_4471) * SceneMaterial_1.gStageBump.data[2].x;
                        _4452 = vec4(_4474, _4476, -_4476, _4474);
                    }
                    else
                    {
                        _4452 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _4488 = ((_4024.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4490 = _4488.x;
                    float _4493 = _4488.y;
                    _4023 = _4432 + vec2((_4452.x * _4490) + (_4452.z * _4493), (_4452.y * _4490) + (_4452.w * _4493));
                }
                else
                {
                    _4023 = _4432;
                }
            }
            else
            {
                _4023 = _4432;
            }
            _4025 = texture(tex3, _4023);
        }
        else
        {
            _4025 = vec4(1.0);
        }
    }
    else
    {
        _4025 = vec4(1.0);
    }
    if (_4044)
    {
        if (S0_TEX == 2)
        {
            if (_4021.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4056)
    {
        if (S1_TEX == 2)
        {
            if (_4022.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4081)
    {
        if (S2_TEX == 2)
        {
            if (_4024.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4106)
    {
        if (S3_TEX == 2)
        {
            if (_4025.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _4026;
    if (_4038)
    {
        _4026 = S0_COLOR_OP != 22;
    }
    else
    {
        _4026 = false;
    }
    vec4 _4502;
    if (_4026)
    {
        vec3 _4551 = clamp(_4021.xyz, vec3(0.0), vec3(1.0));
        vec3 _4519 = _4551 * 12.9200000762939453125;
        vec3 _4523 = (pow(_4551, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4513;
        if (_4551.x <= 0.003130800090730190277099609375)
        {
            _4513 = _4519.x;
        }
        else
        {
            _4513 = _4523.x;
        }
        float _4514;
        if (_4551.y <= 0.003130800090730190277099609375)
        {
            _4514 = _4519.y;
        }
        else
        {
            _4514 = _4523.y;
        }
        float _4515;
        if (_4551.z <= 0.003130800090730190277099609375)
        {
            _4515 = _4519.z;
        }
        else
        {
            _4515 = _4523.z;
        }
        _4502 = vec4(vec3(_4513, _4514, _4515), _4021.w);
    }
    else
    {
        _4502 = _4021;
    }
    bool _4552;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4552 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _4552 = false;
    }
    vec4 _4553;
    if (_4552)
    {
        _4553 = vec4(0.0, 0.0, 0.0, _4502.w);
    }
    else
    {
        _4553 = _4502;
    }
    if (_4038)
    {
        _4026 = S1_COLOR_OP != 22;
    }
    else
    {
        _4026 = false;
    }
    vec4 _4580;
    if (_4026)
    {
        vec3 _4629 = clamp(_4022.xyz, vec3(0.0), vec3(1.0));
        vec3 _4597 = _4629 * 12.9200000762939453125;
        vec3 _4601 = (pow(_4629, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4591;
        if (_4629.x <= 0.003130800090730190277099609375)
        {
            _4591 = _4597.x;
        }
        else
        {
            _4591 = _4601.x;
        }
        float _4592;
        if (_4629.y <= 0.003130800090730190277099609375)
        {
            _4592 = _4597.y;
        }
        else
        {
            _4592 = _4601.y;
        }
        float _4593;
        if (_4629.z <= 0.003130800090730190277099609375)
        {
            _4593 = _4597.z;
        }
        else
        {
            _4593 = _4601.z;
        }
        _4580 = vec4(vec3(_4591, _4592, _4593), _4022.w);
    }
    else
    {
        _4580 = _4022;
    }
    bool _4630;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4630 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _4630 = false;
    }
    vec4 _4631;
    if (_4630)
    {
        _4631 = vec4(0.0, 0.0, 0.0, _4580.w);
    }
    else
    {
        _4631 = _4580;
    }
    vec4 _4027 = _4631;
    if (_4038)
    {
        _4026 = S2_COLOR_OP != 22;
    }
    else
    {
        _4026 = false;
    }
    vec4 _4658;
    if (_4026)
    {
        vec3 _4707 = clamp(_4024.xyz, vec3(0.0), vec3(1.0));
        vec3 _4675 = _4707 * 12.9200000762939453125;
        vec3 _4679 = (pow(_4707, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4669;
        if (_4707.x <= 0.003130800090730190277099609375)
        {
            _4669 = _4675.x;
        }
        else
        {
            _4669 = _4679.x;
        }
        float _4670;
        if (_4707.y <= 0.003130800090730190277099609375)
        {
            _4670 = _4675.y;
        }
        else
        {
            _4670 = _4679.y;
        }
        float _4671;
        if (_4707.z <= 0.003130800090730190277099609375)
        {
            _4671 = _4675.z;
        }
        else
        {
            _4671 = _4679.z;
        }
        _4658 = vec4(vec3(_4669, _4670, _4671), _4024.w);
    }
    else
    {
        _4658 = _4024;
    }
    bool _4708;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4708 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _4708 = false;
    }
    vec4 _4709;
    if (_4708)
    {
        _4709 = vec4(0.0, 0.0, 0.0, _4658.w);
    }
    else
    {
        _4709 = _4658;
    }
    vec4 _4028 = _4709;
    vec4 _4736;
    if (_4038)
    {
        vec3 _4785 = clamp(_4025.xyz, vec3(0.0), vec3(1.0));
        vec3 _4753 = _4785 * 12.9200000762939453125;
        vec3 _4757 = (pow(_4785, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4747;
        if (_4785.x <= 0.003130800090730190277099609375)
        {
            _4747 = _4753.x;
        }
        else
        {
            _4747 = _4757.x;
        }
        float _4748;
        if (_4785.y <= 0.003130800090730190277099609375)
        {
            _4748 = _4753.y;
        }
        else
        {
            _4748 = _4757.y;
        }
        float _4749;
        if (_4785.z <= 0.003130800090730190277099609375)
        {
            _4749 = _4753.z;
        }
        else
        {
            _4749 = _4757.z;
        }
        _4736 = vec4(vec3(_4747, _4748, _4749), _4025.w);
    }
    else
    {
        _4736 = _4025;
    }
    bool _4786;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4786 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _4786 = false;
    }
    vec4 _4787;
    if (_4786)
    {
        _4787 = vec4(0.0, 0.0, 0.0, _4736.w);
    }
    else
    {
        _4787 = _4736;
    }
    vec4 _4029 = _4787;
    if (_4056)
    {
        _4026 = S1_TEX != 0;
    }
    else
    {
        _4026 = false;
    }
    if (_4026)
    {
        _4026 = S1_COLOR_OP != 22;
    }
    else
    {
        _4026 = false;
    }
    if (_4026)
    {
        _4026 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _4026 = false;
    }
    if (_4026)
    {
        vec4 _4815;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _4815 = _4022;
                break;
            }
            bool _4828 = _4022.w > 0.5;
            vec3 _4816;
            if (_4828)
            {
                _4816 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
            }
            else
            {
                _4816 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
            }
            vec3 _4848 = _4816;
            vec3 _4849 = _4022.xyz * _4848;
            float _4855 = max(max(_4849.x, _4849.y), max(_4849.z, 0.001000000047497451305389404296875));
            vec3 _4862 = _4849 * ((0.800000011920928955078125 * (1.0 - exp(_4855 * (-1.25)))) / _4855);
            if (!_4828)
            {
                _4816 = _4862 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _4022.w) * (1.0 - dot(_4553.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _4816 = _4862;
            }
            _4815 = vec4(_4816 * SceneEnvironment_1.gDialTint.w, _4022.w);
            break;
        } while(false);
        _4027 = _4815;
    }
    vec3 _4030 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _4905 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _4890;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _4973;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _4992 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _4995 = cos(_4992) * SceneMaterial_1.gStageBump.data[0].x;
                    float _4997 = sin(_4992) * SceneMaterial_1.gStageBump.data[0].x;
                    _4973 = vec4(_4995, _4997, -_4997, _4995);
                }
                else
                {
                    _4973 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _5009 = ((_4021.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5011 = _5009.x;
                float _5014 = _5009.y;
                _4890 = vec2((_4973.x * _5011) + (_4973.z * _5014), (_4973.y * _5011) + (_4973.w * _5014));
            }
            else
            {
                _4890 = vec2(0.0);
            }
        }
        else
        {
            _4890 = vec2(0.0);
        }
        vec2 _4891;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _5023;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _5042 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _5045 = cos(_5042) * SceneMaterial_1.gStageBump.data[1].x;
                    float _5047 = sin(_5042) * SceneMaterial_1.gStageBump.data[1].x;
                    _5023 = vec4(_5045, _5047, -_5047, _5045);
                }
                else
                {
                    _5023 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _5059 = ((_4022.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5061 = _5059.x;
                float _5064 = _5059.y;
                _4891 = vec2((_5023.x * _5061) + (_5023.z * _5064), (_5023.y * _5061) + (_5023.w * _5064));
            }
            else
            {
                _4891 = vec2(0.0);
            }
        }
        else
        {
            _4891 = vec2(0.0);
        }
        vec2 _4892;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _5073;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _5092 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _5095 = cos(_5092) * SceneMaterial_1.gStageBump.data[2].x;
                    float _5097 = sin(_5092) * SceneMaterial_1.gStageBump.data[2].x;
                    _5073 = vec4(_5095, _5097, -_5097, _5095);
                }
                else
                {
                    _5073 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _5109 = ((_4024.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _5111 = _5109.x;
                float _5114 = _5109.y;
                _4892 = vec2((_5073.x * _5111) + (_5073.z * _5114), (_5073.y * _5111) + (_5073.w * _5114));
            }
            else
            {
                _4892 = vec2(0.0);
            }
        }
        else
        {
            _4892 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_4905 == 1)
                {
                    vec3 _5123;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _5123 = vNormal.xyz;
                    }
                    else
                    {
                        _5123 = _4043;
                    }
                    if (dot(_5123, vView.xyz) > 0.0)
                    {
                        _5123 = -_5123;
                    }
                    vec3 _5327 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5364 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5368 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5372 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5373 = cross(_5368, _5372);
                    vec3 _5382 = vec3(dot(_5327, _5373), dot(_5327, cross(_5372, _5364)), dot(_5327, cross(_5364, _5368))) / vec3(dot(_5364, _5373));
                    vec3 _5148 = -vView.xyz;
                    vec3 _5473 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5477 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5481 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5482 = cross(_5477, _5481);
                    vec3 _5150 = normalize(vec3(dot(_5148, _5482), dot(_5148, cross(_5481, _5473)), dot(_5148, cross(_5473, _5477))) / vec3(dot(_5473, _5482)));
                    vec3 _5582 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5586 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5590 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5591 = cross(_5586, _5590);
                    vec3 _5153 = normalize(vec3(dot(_5123, _5591), dot(_5123, cross(_5590, _5582)), dot(_5123, cross(_5582, _5586))) / vec3(dot(_5582, _5591)));
                    vec3 _5158 = normalize(vec3(_5153.xy * 0.00999999977648258209228515625, _5153.z));
                    vec3 _5124;
                    if (abs(_5158.z) < 0.89999997615814208984375)
                    {
                        _5124 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _5124 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _5167 = normalize(cross(_5124, _5158));
                    vec2 _5171 = _4890 * SceneWater_1.gWaterParams.x;
                    vec3 _5179 = normalize((_5158 + (_5167 * _5171.x)) + (cross(_5158, _5167) * _5171.y));
                    vec3 _5181 = reflect(-_5150, _5179);
                    float _5182 = dot(_5181, _5158);
                    vec3 _5125;
                    if (_5182 < 0.0)
                    {
                        _5125 = normalize(_5181 - (_5158 * (2.0 * _5182)));
                    }
                    else
                    {
                        _5125 = _5181;
                    }
                    float _5690 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _5712 = vec4(_5382, 1.0);
                    vec3 _5720 = vec3(dot(_5712, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_5712, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_5712, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _5759 = _5720 + (vec3(dot(_5158, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_5158, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_5158, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5720.z))));
                    vec3 _5206 = normalize(vec3(dot(_5125, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_5125, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_5125, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _5797 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16581;
                    float _16582;
                    float _16583;
                    float _16584;
                    float _16585;
                    do
                    {
                        vec2 _16617 = vec2(0.0);
                        float _16618 = 0.0;
                        float _16619 = 0.0;
                        float _16620 = 0.0;
                        float _16621 = 0.0;
                        bool _5819;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _5819 = true;
                        }
                        else
                        {
                            _5819 = _5690 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_5819)
                        {
                            _5819 = true;
                        }
                        else
                        {
                            _5819 = _5759.z <= 0.0500000007450580596923828125;
                        }
                        if (_5819)
                        {
                            _16581 = _16617;
                            _16582 = _16618;
                            _16583 = _16619;
                            _16584 = _16620;
                            _16585 = _16621;
                            break;
                        }
                        float _5874 = _5206.z;
                        float _5820;
                        if (_5874 < 0.0)
                        {
                            _5820 = min(SceneWater_1.gWaterSsr.params.z, (_5759.z - 0.0500000007450580596923828125) / (-_5874));
                        }
                        else
                        {
                            _5820 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_5820 <= 0.0)
                        {
                            _16581 = _16617;
                            _16582 = _16618;
                            _16583 = _16619;
                            _16584 = _16620;
                            _16585 = _16621;
                            break;
                        }
                        vec3 _5891 = _5759 + (_5206 * _5820);
                        float _6180 = _5759.z;
                        vec3 _6201 = vec3((((vec2(((_5759.x * SceneWater_1.gWaterSsr.projection.x) / _6180) + SceneWater_1.gWaterSsr.projection.z, -(((_5759.y * SceneWater_1.gWaterSsr.projection.y) / _6180) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6180);
                        float _6208 = _5891.z;
                        vec3 _6229 = vec3((((vec2(((_5891.x * SceneWater_1.gWaterSsr.projection.x) / _6208) + SceneWater_1.gWaterSsr.projection.z, -(((_5891.y * SceneWater_1.gWaterSsr.projection.y) / _6208) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6208);
                        vec2 _5901 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5903 = _6201.xy;
                        vec2 _5904 = _6229.xy - _5903;
                        float _5905 = length(_5904);
                        float _6233 = _5904.x;
                        float _6230;
                        if (_6233 > 0.0)
                        {
                            _6230 = min(1.0, (_5901.x - _6201.x) / _6233);
                        }
                        else
                        {
                            if (_6233 < 0.0)
                            {
                                _6230 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _6201.x) / _6233);
                            }
                            else
                            {
                                _6230 = 1.0;
                            }
                        }
                        float _6252 = _5904.y;
                        if (_6252 > 0.0)
                        {
                            _6230 = min(_6230, (_5901.y - _6201.y) / _6252);
                        }
                        else
                        {
                            if (_6252 < 0.0)
                            {
                                _6230 = min(_6230, (SceneWater_1.gWaterSsr.viewport.y - _6201.y) / _6252);
                            }
                        }
                        float _6273 = max(_6230, 0.0);
                        if ((_5905 * _6273) < 1.5)
                        {
                            _16581 = _16617;
                            _16582 = _16618;
                            _16583 = _16619;
                            _16584 = _16620;
                            _16585 = _16621;
                            break;
                        }
                        int _5914 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _5823 = -1.0;
                        _5819 = true;
                        bool _5821 = false;
                        float _5824 = _5759.z;
                        float _5825 = 0.0;
                        bool _5822 = true;
                        float _5826 = 0.0;
                        int _5827 = 0;
                        int _5828 = 0;
                        float _5916 = _6201.z;
                        float _5921 = float(_5914);
                        float _5925 = _6229.z - _5916;
                        float _5829;
                        float _5830;
                        bool _5831;
                        bool _5832;
                        bool _5833;
                        bool _5834;
                        bool _5835;
                        bool _5836;
                        bool _5837;
                        bool _5841;
                        float _5842;
                        float _5843;
                        for (;;)
                        {
                            if (!(_5827 < 128))
                            {
                                _5829 = -1.0;
                                break;
                            }
                            if (_5828 >= _5914)
                            {
                                _5829 = -1.0;
                                break;
                            }
                            float _5944 = (((float(_5828) + 1.0) - _5797) / _5921) * _6273;
                            float _5946 = 1.0 / mix(_5916, _6229.z, _5944);
                            float _5949 = (_5823 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5819)
                            {
                                _5831 = !_5821;
                            }
                            else
                            {
                                _5831 = false;
                            }
                            if (_5831)
                            {
                                _5832 = _5823 > 0.0;
                            }
                            else
                            {
                                _5832 = false;
                            }
                            if (_5832)
                            {
                                _5833 = _5824 < _5949;
                            }
                            else
                            {
                                _5833 = false;
                            }
                            if (_5833)
                            {
                                _5834 = _5949 < _5946;
                            }
                            else
                            {
                                _5834 = false;
                            }
                            if (_5834)
                            {
                                float _5979 = ((1.0 / _5949) - _5916) / _5925;
                                if (_5979 > _5825)
                                {
                                    _5835 = _5979 < _5944;
                                }
                                else
                                {
                                    _5835 = false;
                                }
                                if (_5835)
                                {
                                    _5829 = _5979;
                                    _5830 = _5949;
                                }
                                else
                                {
                                    _5829 = _5944;
                                    _5830 = _5946;
                                }
                            }
                            else
                            {
                                _5835 = _5834;
                                _5829 = _5944;
                                _5830 = _5946;
                            }
                            if (!_5835)
                            {
                                _5828++;
                            }
                            if ((_5829 * _5905) >= 1.5)
                            {
                                float _6001 = _5829;
                                vec2 _6003 = mix(_5903, _6229.xy, vec2(_6001));
                                vec4 _6283 = texelFetch(tex11, ivec2(int(_6003.x), int(_6003.y)), 0);
                                float _6285 = _6283.w;
                                float _6006 = _5830 - _6285;
                                if (_6006 > 0.0)
                                {
                                    _5836 = _5819;
                                }
                                else
                                {
                                    _5836 = false;
                                }
                                if (_5836)
                                {
                                    _5837 = _6006 < (SceneWater_1.gWaterSsr.params.y + abs(_5830 - _5824));
                                }
                                else
                                {
                                    _5837 = false;
                                }
                                if (_5837)
                                {
                                    float _5838 = _5825;
                                    float _5839 = _5829;
                                    int _5840 = 0;
                                    for (;;)
                                    {
                                        if (!(_5840 < 5))
                                        {
                                            break;
                                        }
                                        float _6037 = (_5838 + _5839) * 0.5;
                                        vec2 _6041 = mix(_5903, _6229.xy, vec2(_6037));
                                        if ((1.0 / mix(_5916, _6229.z, _6037)) > texelFetch(tex11, ivec2(int(_6041.x), int(_6041.y)), 0).w)
                                        {
                                            _5842 = _5838;
                                            _5843 = _6037;
                                        }
                                        else
                                        {
                                            _5842 = _6037;
                                            _5843 = _5839;
                                        }
                                        _5838 = _5842;
                                        _5839 = _5843;
                                        _5840++;
                                        continue;
                                    }
                                    float _6059 = 1.0 / mix(_5916, _6229.z, _5838);
                                    float _6062 = 1.0 / mix(_5916, _6229.z, _5839);
                                    vec2 _6067 = mix(_5903, _6229.xy, vec2(_5839));
                                    if ((_6062 - texelFetch(tex11, ivec2(int(_6067.x), int(_6067.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_6062 - _6059)))
                                    {
                                        vec2 _6313 = mix(_5903, _6229.xy, vec2(_5838)) - vec2(0.5);
                                        vec2 _6314 = floor(_6313);
                                        vec2 _6315 = _6313 - _6314;
                                        vec2 _6317 = _6314 + vec2(0.5);
                                        vec2 _6319 = _6314 + vec2(1.5, 0.5);
                                        float _6321 = _6315.x;
                                        vec2 _6323 = _6314 + vec2(0.5, 1.5);
                                        vec2 _6325 = _6314 + vec2(1.5);
                                        float _6077 = _6059 - mix(mix(texelFetch(tex11, ivec2(int(_6317.x), int(_6317.y)), 0).w, texelFetch(tex11, ivec2(int(_6319.x), int(_6319.y)), 0).w, _6321), mix(texelFetch(tex11, ivec2(int(_6323.x), int(_6323.y)), 0).w, texelFetch(tex11, ivec2(int(_6325.x), int(_6325.y)), 0).w, _6321), _6315.y);
                                        vec2 _6381 = mix(_5903, _6229.xy, vec2(_5839)) - vec2(0.5);
                                        vec2 _6382 = floor(_6381);
                                        vec2 _6383 = _6381 - _6382;
                                        vec2 _6385 = _6382 + vec2(0.5);
                                        vec2 _6387 = _6382 + vec2(1.5, 0.5);
                                        float _6389 = _6383.x;
                                        vec2 _6391 = _6382 + vec2(0.5, 1.5);
                                        vec2 _6393 = _6382 + vec2(1.5);
                                        float _6082 = _6062 - mix(mix(texelFetch(tex11, ivec2(int(_6385.x), int(_6385.y)), 0).w, texelFetch(tex11, ivec2(int(_6387.x), int(_6387.y)), 0).w, _6389), mix(texelFetch(tex11, ivec2(int(_6391.x), int(_6391.y)), 0).w, texelFetch(tex11, ivec2(int(_6393.x), int(_6393.y)), 0).w, _6389), _6383.y);
                                        if (_6082 > _6077)
                                        {
                                            _5823 = max(_5838 + ((_5839 - _5838) * clamp((-_6077) / (_6082 - _6077), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5823 = _5839;
                                        }
                                        _5829 = _5823;
                                        break;
                                    }
                                }
                                bool _6102 = _6006 <= 0.0;
                                if (_5822)
                                {
                                    _5841 = _6102;
                                }
                                else
                                {
                                    _5841 = false;
                                }
                                _5822 = _5841;
                                _5823 = _6285;
                                _5819 = _6102;
                            }
                            if (_5822)
                            {
                                _5826 = _5829;
                            }
                            _5821 = _5835;
                            _5824 = _5830;
                            _5825 = _5829;
                            _5827++;
                            continue;
                        }
                        if (_5829 < 0.0)
                        {
                            float _6452 = _5759.z;
                            float _6453 = _5891.z - _6452;
                            float _6446;
                            if (abs(_6453) > 9.9999997473787516355514526367188e-05)
                            {
                                _6446 = clamp(((1.0 / mix(_5916, _6229.z, _5826)) - _6452) / _6453, 0.0, 1.0);
                            }
                            else
                            {
                                _6446 = _5826;
                            }
                            float _6463 = _6446 * _5820;
                            _16621 = _6463;
                            _16581 = _16617;
                            _16582 = _16618;
                            _16583 = _16619;
                            _16584 = _16620;
                            _16585 = _6463;
                            break;
                        }
                        vec2 _16646 = mix(_5903, _6229.xy, vec2(_5829));
                        float _16647 = 1.0 / mix(_5916, _6229.z, _5829);
                        float _6470 = _5759.z;
                        float _6471 = _5891.z - _6470;
                        float _6464;
                        if (abs(_6471) > 9.9999997473787516355514526367188e-05)
                        {
                            _6464 = clamp(((1.0 / mix(_5916, _6229.z, _5829)) - _6470) / _6471, 0.0, 1.0);
                        }
                        else
                        {
                            _6464 = _5829;
                        }
                        float _6481 = _6464 * _5820;
                        float _16648 = _6481;
                        float _16650 = _6481;
                        vec2 _6148 = min(_16646 - SceneWater_1.gWaterSsr.viewport.xy, _5901 - _16646) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _5830 = clamp(min(_6148.x, _6148.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5830 = 1.0;
                        }
                        _16581 = _16646;
                        _16582 = _16647;
                        _16583 = _16648;
                        _16584 = ((_5830 * clamp((_5874 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16648 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _5690));
                        _16585 = _16650;
                        break;
                    } while(false);
                    vec3 _16547;
                    bool _16548;
                    do
                    {
                        vec3 _16560 = _5125;
                        bool _16561 = false;
                        if (_16583 > 0.0)
                        {
                            vec3 _6495 = (_5382 + (_5125 * _16583)) - SceneWater_1.gWaterProbe.xyz;
                            float _6496 = length(_6495);
                            if (_6496 > 0.5)
                            {
                                vec3 _6500 = _6495 / vec3(_6496);
                                _16560 = _6500;
                                _16547 = _6500;
                                _16548 = _16561;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _6528;
                            do
                            {
                                vec3 _6529 = _5382;
                                int _6538 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_6538 == 1)
                                {
                                    vec3 _6548 = _6529;
                                    vec2 _6554 = abs(_6548.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _6559 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_6554.x, _6554.y));
                                    if (_6559 <= 0.0)
                                    {
                                        _6528 = _5125;
                                        break;
                                    }
                                    vec3 _6564 = _6529;
                                    _6564.z = clamp(_6564.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _6529 = _6564;
                                    float _6530;
                                    if (abs(_5125.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6530 = _5125.x;
                                    }
                                    else
                                    {
                                        _6530 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6531;
                                    if (abs(_5125.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6531 = _5125.y;
                                    }
                                    else
                                    {
                                        _6531 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6532;
                                    if (abs(_5125.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6532 = _5125.z;
                                    }
                                    else
                                    {
                                        _6532 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6589 = _6530;
                                    vec3 _6592 = vec3(_6589, _6531, _6532);
                                    vec3 _6599 = max((SceneWater_1.gWaterBoxMax.xyz - _6529) / _6592, (SceneWater_1.gWaterBoxMin.xyz - _6529) / _6592);
                                    float _6604 = min(_6599.x, min(_6599.y, _6599.z));
                                    if (_6604 <= 0.0)
                                    {
                                        _6528 = _5125;
                                        break;
                                    }
                                    vec3 _6612 = normalize((_6529 + (_5125 * _6604)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_5125.z > 0.0)
                                    {
                                        _6530 = _6559 * clamp((_6612.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6530 = _6559;
                                    }
                                    _6528 = normalize(mix(_5125, _6612, vec3(_6530)));
                                    break;
                                }
                                if (_6538 == 2)
                                {
                                    vec3 _6636;
                                    do
                                    {
                                        vec3 _6640 = _6529 - SceneWater_1.gWaterProbe.xyz;
                                        float _6641 = dot(_6640, _5125);
                                        float _6644 = dot(_6640, _6640) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_6644 >= 0.0)
                                        {
                                            _6636 = _5125;
                                            break;
                                        }
                                        _6636 = normalize(_6640 + (_5125 * ((-_6641) + sqrt(max((_6641 * _6641) - _6644, 0.0)))));
                                        break;
                                    } while(false);
                                    _6528 = _6636;
                                    break;
                                }
                                _6528 = _5125;
                                break;
                            } while(false);
                            _16560 = _6528;
                            _16547 = _6528;
                            _16548 = _16561;
                            break;
                        }
                        _6659 = false;
                        vec3 _6485;
                        bool _6660;
                        do
                        {
                            _6485 = _5125;
                            float _6810 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _6674 = _5382 - SceneWater_1.gWaterProbe.xyz;
                            float _6676 = max(length(_6674), 0.5);
                            float _6661;
                            if (length(_6674) > 0.5)
                            {
                                _6661 = length(_6674) - textureLod(tex10, vec3(_6674.xzy), 0.0).w;
                            }
                            else
                            {
                                _6661 = -1.0;
                            }
                            float _6662;
                            if (_16585 > 0.0)
                            {
                                vec3 _6688 = _6674 + (_5125 * _16585);
                                vec3 _6841 = vec3(_6688.xzy);
                                vec3 _6843;
                                do
                                {
                                    vec3 _6847 = abs(_6841);
                                    float _6848 = _6847.x;
                                    float _6849 = _6847.y;
                                    float _6852 = max(_6848, max(_6849, _6847.z));
                                    vec3 _6854 = _6841 / vec3(_6852);
                                    vec3 _6869 = (((min(floor(((_6854 * 0.5) + vec3(0.5)) * _6810), vec3(_6810 - 1.0)) + vec3(0.5)) / vec3(_6810)) * 2.0) - vec3(1.0);
                                    if (_6848 >= _6852)
                                    {
                                        _6843 = vec3(_6854.x, _6869.yz);
                                        break;
                                    }
                                    if (_6849 >= _6852)
                                    {
                                        _6843 = vec3(_6869.x, _6854.y, _6869.z);
                                        break;
                                    }
                                    _6843 = vec3(_6869.xy, _6854.z);
                                    break;
                                } while(false);
                                _6661 = _16585;
                                _6662 = length(_6688) - textureLod(tex10, _6843, 0.0).w;
                            }
                            else
                            {
                                float _6685 = _6661;
                                _6661 = 0.0;
                                _6662 = _6685;
                            }
                            int _6663 = 1;
                            bool _6664;
                            float _6669;
                            vec3 _6907;
                            vec3 _6971;
                            for (;;)
                            {
                                bool _6693_ladder_break = false;
                                do
                                {
                                    if (!(_6663 <= 12))
                                    {
                                        _6693_ladder_break = true;
                                        break;
                                    }
                                    float _6702 = float(_6663) * 0.07916666567325592041015625;
                                    float _6705 = (_6676 * _6702) / (1.0 - _6702);
                                    if (_6705 <= _6661)
                                    {
                                        break;
                                    }
                                    vec3 _6711 = _6674 + (_5125 * _6705);
                                    vec3 _6905 = vec3(_6711.xzy);
                                    do
                                    {
                                        vec3 _6911 = abs(_6905);
                                        float _6912 = _6911.x;
                                        float _6913 = _6911.y;
                                        float _6916 = max(_6912, max(_6913, _6911.z));
                                        vec3 _6918 = _6905 / vec3(_6916);
                                        vec3 _6933 = (((min(floor(((_6918 * 0.5) + vec3(0.5)) * _6810), vec3(_6810 - 1.0)) + vec3(0.5)) / vec3(_6810)) * 2.0) - vec3(1.0);
                                        if (_6912 >= _6916)
                                        {
                                            _6907 = vec3(_6918.x, _6933.yz);
                                            break;
                                        }
                                        if (_6913 >= _6916)
                                        {
                                            _6907 = vec3(_6933.x, _6918.y, _6933.z);
                                            break;
                                        }
                                        _6907 = vec3(_6933.xy, _6918.z);
                                        break;
                                    } while(false);
                                    float _6899 = length(_6711) - textureLod(tex10, _6907, 0.0).w;
                                    if (_6899 >= 0.0)
                                    {
                                        _6664 = _6662 < 0.0;
                                    }
                                    else
                                    {
                                        _6664 = false;
                                    }
                                    if (_6664)
                                    {
                                        float _6665 = _6661;
                                        float _6666 = _6705;
                                        float _6667 = _6899;
                                        int _6668 = 0;
                                        for (;;)
                                        {
                                            if (!(_6668 < 5))
                                            {
                                                break;
                                            }
                                            float _6731 = _6666;
                                            float _6733 = (_6665 + _6731) * 0.5;
                                            vec3 _6735 = _6674 + (_5125 * _6733);
                                            vec3 _6969 = vec3(_6735.xzy);
                                            do
                                            {
                                                vec3 _6975 = abs(_6969);
                                                float _6976 = _6975.x;
                                                float _6977 = _6975.y;
                                                float _6980 = max(_6976, max(_6977, _6975.z));
                                                vec3 _6982 = _6969 / vec3(_6980);
                                                vec3 _6997 = (((min(floor(((_6982 * 0.5) + vec3(0.5)) * _6810), vec3(_6810 - 1.0)) + vec3(0.5)) / vec3(_6810)) * 2.0) - vec3(1.0);
                                                if (_6976 >= _6980)
                                                {
                                                    _6971 = vec3(_6982.x, _6997.yz);
                                                    break;
                                                }
                                                if (_6977 >= _6980)
                                                {
                                                    _6971 = vec3(_6997.x, _6982.y, _6997.z);
                                                    break;
                                                }
                                                _6971 = vec3(_6997.xy, _6982.z);
                                                break;
                                            } while(false);
                                            float _6963 = length(_6735) - textureLod(tex10, _6971, 0.0).w;
                                            if (_6963 >= 0.0)
                                            {
                                                _6666 = _6733;
                                                _6667 = _6963;
                                            }
                                            else
                                            {
                                                _6665 = _6733;
                                            }
                                            _6668++;
                                            continue;
                                        }
                                        vec3 _6749 = _6674 + (_5125 * _6666);
                                        if (_6667 <= ((0.5 + ((length(_6749) * 12.0) / _6810)) + (_6666 - _6665)))
                                        {
                                            vec3 _6764 = _6674 + (_5125 * _6665);
                                            float _7026 = length(_6764) - textureLod(tex10, vec3(_6764.xzy), 0.0).w;
                                            float _7041 = length(_6749) - textureLod(tex10, vec3(_6749.xzy), 0.0).w;
                                            if (_7041 > _7026)
                                            {
                                                _6669 = max(_6665 + ((_6666 - _6665) * clamp((-_7026) / (_7041 - _7026), -1.0, 2.0)), 0.5 * _6666);
                                            }
                                            else
                                            {
                                                _6669 = _6666;
                                            }
                                            _6485 = _6674 + (_5125 * _6669);
                                            _6659 = true;
                                            _6660 = true;
                                            _6693_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _6661 = _6705;
                                    _6662 = _6899;
                                    break;
                                } while(false);
                                if (_6693_ladder_break)
                                {
                                    break;
                                }
                                _6663++;
                                continue;
                            }
                            if (_6659)
                            {
                                break;
                            }
                            _6659 = true;
                            _6660 = false;
                            break;
                        } while(false);
                        if (_6660)
                        {
                            vec3 _6515 = normalize(_6485);
                            _16560 = _6515;
                            _16547 = _6515;
                            _16548 = _16561;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16561 = true;
                            vec3 _7049;
                            do
                            {
                                vec3 _7053 = _5382 - SceneWater_1.gWaterFarProbe.xyz;
                                float _7054 = dot(_7053, _5125);
                                float _7057 = dot(_7053, _7053) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_7057 >= 0.0)
                                {
                                    _7049 = _5125;
                                    break;
                                }
                                _7049 = normalize(_7053 + (_5125 * ((-_7054) + sqrt(max((_7054 * _7054) - _7057, 0.0)))));
                                break;
                            } while(false);
                            _16560 = _7049;
                        }
                        _16547 = _16560;
                        _16548 = _16561;
                        break;
                    } while(false);
                    vec3 _7077 = vec3(_16547.xzy);
                    float _7092 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _7094;
                    do
                    {
                        if (_16548)
                        {
                            _7094 = textureLod(tex14, _7077, _7092);
                            break;
                        }
                        _7094 = textureLod(tex10, _7077, _7092);
                        break;
                    } while(false);
                    vec3 _5126;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _7114 = vec2(max(_5690, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16520 = _5125;
                        vec3 _16521 = _5158;
                        vec2 _16524 = _7114 * _7114;
                        vec3 _7121 = _5158 - (_5125 * dot(_5158, _5125));
                        float _7122 = length(_7121);
                        vec3 _7109;
                        if (_7122 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_5125.z) < 0.89999997615814208984375)
                            {
                                _7109 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _7109 = vec3(1.0, 0.0, 0.0);
                            }
                            _7109 = normalize(cross(cross(_5125, _7109), _5125));
                        }
                        else
                        {
                            _7109 = _7121 / vec3(_7122);
                        }
                        vec3 _7143 = cross(_5125, _7109);
                        int _5127 = 0;
                        _5126 = _7094.xyz;
                        vec3 _7153;
                        bool _7154;
                        vec3 _7155;
                        for (;;)
                        {
                            if (!(_5127 < 32))
                            {
                                break;
                            }
                            if (_5127 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _7160 = SceneWater_1.gWaterLights.data[_5127].xyz - _5382;
                                float _7161 = length(_7160);
                                if (_7161 < 0.00999999977648258209228515625)
                                {
                                    _7153 = vec3(0.0);
                                    break;
                                }
                                vec3 _7166 = _7160 / vec3(_7161);
                                float _7168 = dot(_7166, _16520);
                                float _7172 = clamp(dot(_7166, _16521) * 20.0, 0.0, 1.0);
                                if (_7168 < 0.001000000047497451305389404296875)
                                {
                                    _7154 = true;
                                }
                                else
                                {
                                    _7154 = _7172 <= 0.0;
                                }
                                if (_7154)
                                {
                                    _7153 = vec3(0.0);
                                    break;
                                }
                                float _7184 = atan(SceneWater_1.gWaterLights.data[_5127].w / max(_7161, 5.0));
                                float _7185 = _7184 * _7184;
                                vec2 _7188 = _16524 + vec2(_7185);
                                vec2 _7195 = vec2(dot(_7166, _7143), dot(_7166, _7109)) / vec2(_7168);
                                float _7196 = _7195.x;
                                float _7198 = _7188.x;
                                float _7201 = _7195.y;
                                float _7203 = _7188.y;
                                float _7205 = (1.0 + ((_7196 * _7196) / _7198)) + ((_7201 * _7201) / _7203);
                                vec3 _7216 = SceneWater_1.gWaterLightColors.data[_5127].xyz * ((_7185 * _7172) / (((((sqrt(_7198 * _7203) * _7205) * _7205) * _7168) * _7168) * _7168));
                                if (max(_7216.x, max(_7216.y, _7216.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _7153 = vec3(0.0);
                                    break;
                                }
                                vec3 _7225 = SceneWater_1.gWaterLights.data[_5127].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _7226 = length(_7225);
                                if (_7226 > 0.00999999977648258209228515625)
                                {
                                    _7155 = _7216 * clamp(((textureLod(tex10, vec3((_7225 / vec3(_7226)).xzy), 0.0).w - _7226) / max(SceneWater_1.gWaterLightColors.data[_5127].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _7155 = _7216;
                                }
                                _7153 = _7155;
                                break;
                            } while(false);
                            _5127++;
                            _5126 += _7153;
                            continue;
                        }
                    }
                    else
                    {
                        _5126 = _7094.xyz;
                    }
                    vec4 _7273;
                    do
                    {
                        if (_16584 <= 0.0)
                        {
                            _7273 = vec4(0.0);
                            break;
                        }
                        float _7290 = ((_5690 * SceneWater_1.gWaterSsr.fade.y) * _16583) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16582, 0.0500000007450580596923828125)));
                        vec3 _7274;
                        if (false)
                        {
                            float _7306 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _7315 = clamp(log2(max(max(_7290, _7290 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _7275 = 0;
                            _7274 = vec3(0.0);
                            vec3 _7572;
                            float _7727;
                            float _7744;
                            float _7761;
                            for (;;)
                            {
                                if (!(_7275 < 4))
                                {
                                    break;
                                }
                                vec2 _7336 = vec2(_16581.x, clamp(_16581.y + ((((float(_7275) + _5797) * 0.5) - 1.0) * _7290), SceneWater_1.gWaterSsr.viewport.y, _7306));
                                _7571 = false;
                                do
                                {
                                    float _7585 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16582, 0.0500000007450580596923828125)));
                                    vec2 _7588 = _7336 / SceneWater_1.gWaterSsr.target.xy;
                                    int _7573 = 0;
                                    float _7574 = _7315;
                                    float _7575 = 1.0;
                                    vec3 _7576 = vec3(0.0);
                                    vec2 _7590 = _7336 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_7573 < 8))
                                        {
                                            break;
                                        }
                                        if (_7574 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _7604 = _7574;
                                        vec4 _7605 = textureLod(tex11, _7588, _7604);
                                        float _7732 = (0.25 + (0.0500000007450580596923828125 * _16582)) + (exp2(_7604) * _7585);
                                        float _7734 = abs(_7605.w - _16582);
                                        if (_7734 < (2.0 * _7732))
                                        {
                                            _7727 = clamp(2.0 - (_7734 / _7732), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7727 = 0.0;
                                        }
                                        float _7612 = _7575;
                                        float _7613 = _7727 * _7612;
                                        vec3 _7617 = _7576 + (_7605.xyz * _7613);
                                        float _7619 = _7612 - _7613;
                                        if (_7619 <= 0.001000000047497451305389404296875)
                                        {
                                            _7571 = true;
                                            _7572 = _7617;
                                            break;
                                        }
                                        _7573++;
                                        _7574 -= 1.0;
                                        _7575 = _7619;
                                        _7576 = _7617;
                                        continue;
                                    }
                                    if (_7571)
                                    {
                                        break;
                                    }
                                    vec4 _7634 = textureLod(tex11, _7588, 0.0);
                                    vec4 _7577 = _7634;
                                    float _7749 = (0.25 + (0.0500000007450580596923828125 * _16582)) + _7585;
                                    float _7751 = abs(_7634.w - _16582);
                                    if (_7751 < (2.0 * _7749))
                                    {
                                        _7744 = clamp(2.0 - (_7751 / _7749), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7744 = 0.0;
                                    }
                                    if (_7744 < 1.0)
                                    {
                                        vec2 _7640 = floor(_7590);
                                        vec2 _7641 = _7590 - _7640;
                                        int _7578 = 0;
                                        vec3 _7580 = vec3(0.0);
                                        float _7579 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7578 < 4))
                                            {
                                                break;
                                            }
                                            int _7650 = _7578;
                                            vec2 _7656 = vec2(float(_7650 & 1), float(_7650 >> 1));
                                            vec2 _7659 = (_7640 + _7656) + vec2(0.5);
                                            vec4 _7667 = texelFetch(tex11, ivec2(int(_7659.x), int(_7659.y)), 0);
                                            vec2 _7671 = mix(vec2(1.0) - _7641, _7641, _7656);
                                            float _7766 = (0.25 + (0.0500000007450580596923828125 * _16582)) + _7585;
                                            float _7768 = abs(_7667.w - _16582);
                                            if (_7768 < (2.0 * _7766))
                                            {
                                                _7761 = clamp(2.0 - (_7768 / _7766), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _7761 = 0.0;
                                            }
                                            float _7677 = (_7671.x * _7671.y) * _7761;
                                            _7578++;
                                            _7580 += (_7667.xyz * _7677);
                                            _7579 += _7677;
                                            continue;
                                        }
                                        if (_7579 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _7697 = _7577;
                                            vec3 _7700 = mix(_7580 / vec3(_7579), _7697.xyz, vec3(_7744));
                                            vec4 _16887 = _7697;
                                            _16887.x = _7700.x;
                                            _16887.y = _7700.y;
                                            _16887.z = _7700.z;
                                            _7577 = _16887;
                                        }
                                    }
                                    _7571 = true;
                                    _7572 = _7576 + (_7577.xyz * _7575);
                                    break;
                                } while(false);
                                _7275++;
                                _7274 += _7572;
                                continue;
                            }
                            _7274 *= vec3(0.25);
                        }
                        else
                        {
                            _7364 = false;
                            vec3 _7365;
                            do
                            {
                                float _7378 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16582, 0.0500000007450580596923828125)));
                                vec2 _7381 = _16581 / SceneWater_1.gWaterSsr.target.xy;
                                int _7366 = 0;
                                float _7367 = clamp(log2(max(_7290, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _7368 = 1.0;
                                vec3 _7369 = vec3(0.0);
                                vec2 _7383 = _16581 - vec2(0.5);
                                float _7520;
                                for (;;)
                                {
                                    if (!(_7366 < 8))
                                    {
                                        break;
                                    }
                                    if (_7367 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _7397 = _7367;
                                    vec4 _7398 = textureLod(tex11, _7381, _7397);
                                    float _7525 = (0.25 + (0.0500000007450580596923828125 * _16582)) + (exp2(_7397) * _7378);
                                    float _7527 = abs(_7398.w - _16582);
                                    if (_7527 < (2.0 * _7525))
                                    {
                                        _7520 = clamp(2.0 - (_7527 / _7525), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7520 = 0.0;
                                    }
                                    float _7405 = _7368;
                                    float _7406 = _7520 * _7405;
                                    vec3 _7410 = _7369 + (_7398.xyz * _7406);
                                    float _7412 = _7405 - _7406;
                                    if (_7412 <= 0.001000000047497451305389404296875)
                                    {
                                        _7364 = true;
                                        _7365 = _7410;
                                        break;
                                    }
                                    _7366++;
                                    _7367 -= 1.0;
                                    _7368 = _7412;
                                    _7369 = _7410;
                                    continue;
                                }
                                if (_7364)
                                {
                                    break;
                                }
                                vec4 _7427 = textureLod(tex11, _7381, 0.0);
                                vec4 _7370 = _7427;
                                float _7542 = (0.25 + (0.0500000007450580596923828125 * _16582)) + _7378;
                                float _7544 = abs(_7427.w - _16582);
                                float _7537;
                                if (_7544 < (2.0 * _7542))
                                {
                                    _7537 = clamp(2.0 - (_7544 / _7542), 0.0, 1.0);
                                }
                                else
                                {
                                    _7537 = 0.0;
                                }
                                if (_7537 < 1.0)
                                {
                                    vec2 _7433 = floor(_7383);
                                    vec2 _7434 = _7383 - _7433;
                                    int _7371 = 0;
                                    vec3 _7373 = vec3(0.0);
                                    float _7372 = 0.0;
                                    float _7554;
                                    for (;;)
                                    {
                                        if (!(_7371 < 4))
                                        {
                                            break;
                                        }
                                        int _7443 = _7371;
                                        vec2 _7449 = vec2(float(_7443 & 1), float(_7443 >> 1));
                                        vec2 _7452 = (_7433 + _7449) + vec2(0.5);
                                        vec4 _7460 = texelFetch(tex11, ivec2(int(_7452.x), int(_7452.y)), 0);
                                        vec2 _7464 = mix(vec2(1.0) - _7434, _7434, _7449);
                                        float _7559 = (0.25 + (0.0500000007450580596923828125 * _16582)) + _7378;
                                        float _7561 = abs(_7460.w - _16582);
                                        if (_7561 < (2.0 * _7559))
                                        {
                                            _7554 = clamp(2.0 - (_7561 / _7559), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7554 = 0.0;
                                        }
                                        float _7470 = (_7464.x * _7464.y) * _7554;
                                        _7371++;
                                        _7373 += (_7460.xyz * _7470);
                                        _7372 += _7470;
                                        continue;
                                    }
                                    if (_7372 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _7490 = _7370;
                                        vec3 _7493 = mix(_7373 / vec3(_7372), _7490.xyz, vec3(_7537));
                                        vec4 _16881 = _7490;
                                        _16881.x = _7493.x;
                                        _16881.y = _7493.y;
                                        _16881.z = _7493.z;
                                        _7370 = _16881;
                                    }
                                }
                                _7364 = true;
                                _7365 = _7369 + (_7370.xyz * _7368);
                                break;
                            } while(false);
                            _7274 = _7365;
                        }
                        _7273 = vec4(_7274, _16584);
                        break;
                    } while(false);
                    vec3 _7797;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _7797 = _7273.xyz * _7273.w;
                            break;
                        }
                        _7797 = mix(_5126, _7273.xyz, vec3(_7273.w));
                        break;
                    } while(false);
                    float _5289 = 1.0 - clamp(dot(_5179, _5150), 0.0, 1.0);
                    float _5290 = _5289 * _5289;
                    float _5128;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _5128 = 1.0;
                    }
                    else
                    {
                        _5128 = _4027.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _5290) * _5290) * _5289), SceneWater_1.gWaterParams.y);
                    }
                    _4030 = max(_7797 - vec3(1.0), vec3(0.0)) * _5128;
                    vec3 _7853 = clamp(_7797, vec3(0.0), vec3(1.0));
                    vec3 _7821 = _7853 * 12.9200000762939453125;
                    vec3 _7825 = (pow(_7853, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _7815;
                    if (_7853.x <= 0.003130800090730190277099609375)
                    {
                        _7815 = _7821.x;
                    }
                    else
                    {
                        _7815 = _7825.x;
                    }
                    float _7816;
                    if (_7853.y <= 0.003130800090730190277099609375)
                    {
                        _7816 = _7821.y;
                    }
                    else
                    {
                        _7816 = _7825.y;
                    }
                    float _7817;
                    if (_7853.z <= 0.003130800090730190277099609375)
                    {
                        _7817 = _7821.z;
                    }
                    else
                    {
                        _7817 = _7825.z;
                    }
                    _4027 = vec4(vec3(_7815, _7816, _7817), _5128);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_4905 == 2)
                {
                    vec3 _7854;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _7854 = vNormal.xyz;
                    }
                    else
                    {
                        _7854 = _4043;
                    }
                    if (dot(_7854, vView.xyz) > 0.0)
                    {
                        _7854 = -_7854;
                    }
                    vec3 _8058 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8094 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8098 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8102 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8103 = cross(_8098, _8102);
                    vec3 _8112 = vec3(dot(_8058, _8103), dot(_8058, cross(_8102, _8094)), dot(_8058, cross(_8094, _8098))) / vec3(dot(_8094, _8103));
                    vec3 _7879 = -vView.xyz;
                    vec3 _8203 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8207 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8211 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8212 = cross(_8207, _8211);
                    vec3 _7881 = normalize(vec3(dot(_7879, _8212), dot(_7879, cross(_8211, _8203)), dot(_7879, cross(_8203, _8207))) / vec3(dot(_8203, _8212)));
                    vec3 _8312 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8316 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8320 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8321 = cross(_8316, _8320);
                    vec3 _7884 = normalize(vec3(dot(_7854, _8321), dot(_7854, cross(_8320, _8312)), dot(_7854, cross(_8312, _8316))) / vec3(dot(_8312, _8321)));
                    vec3 _7889 = normalize(vec3(_7884.xy * 0.00999999977648258209228515625, _7884.z));
                    vec3 _7855;
                    if (abs(_7889.z) < 0.89999997615814208984375)
                    {
                        _7855 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _7855 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7898 = normalize(cross(_7855, _7889));
                    vec2 _7902 = _4891 * SceneWater_1.gWaterParams.x;
                    vec3 _7910 = normalize((_7889 + (_7898 * _7902.x)) + (cross(_7889, _7898) * _7902.y));
                    vec3 _7912 = reflect(-_7881, _7910);
                    float _7913 = dot(_7912, _7889);
                    vec3 _7856;
                    if (_7913 < 0.0)
                    {
                        _7856 = normalize(_7912 - (_7889 * (2.0 * _7913)));
                    }
                    else
                    {
                        _7856 = _7912;
                    }
                    float _8420 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _8441 = vec4(_8112, 1.0);
                    vec3 _8449 = vec3(dot(_8441, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_8441, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_8441, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _8488 = _8449 + (vec3(dot(_7889, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7889, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7889, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_8449.z))));
                    vec3 _7937 = normalize(vec3(dot(_7856, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7856, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7856, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _8526 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16323;
                    float _16324;
                    float _16325;
                    float _16326;
                    float _16327;
                    do
                    {
                        vec2 _16359 = vec2(0.0);
                        float _16360 = 0.0;
                        float _16361 = 0.0;
                        float _16362 = 0.0;
                        float _16363 = 0.0;
                        bool _8548;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _8548 = true;
                        }
                        else
                        {
                            _8548 = _8420 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_8548)
                        {
                            _8548 = true;
                        }
                        else
                        {
                            _8548 = _8488.z <= 0.0500000007450580596923828125;
                        }
                        if (_8548)
                        {
                            _16323 = _16359;
                            _16324 = _16360;
                            _16325 = _16361;
                            _16326 = _16362;
                            _16327 = _16363;
                            break;
                        }
                        float _8603 = _7937.z;
                        float _8549;
                        if (_8603 < 0.0)
                        {
                            _8549 = min(SceneWater_1.gWaterSsr.params.z, (_8488.z - 0.0500000007450580596923828125) / (-_8603));
                        }
                        else
                        {
                            _8549 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_8549 <= 0.0)
                        {
                            _16323 = _16359;
                            _16324 = _16360;
                            _16325 = _16361;
                            _16326 = _16362;
                            _16327 = _16363;
                            break;
                        }
                        vec3 _8620 = _8488 + (_7937 * _8549);
                        float _8909 = _8488.z;
                        vec3 _8930 = vec3((((vec2(((_8488.x * SceneWater_1.gWaterSsr.projection.x) / _8909) + SceneWater_1.gWaterSsr.projection.z, -(((_8488.y * SceneWater_1.gWaterSsr.projection.y) / _8909) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8909);
                        float _8937 = _8620.z;
                        vec3 _8958 = vec3((((vec2(((_8620.x * SceneWater_1.gWaterSsr.projection.x) / _8937) + SceneWater_1.gWaterSsr.projection.z, -(((_8620.y * SceneWater_1.gWaterSsr.projection.y) / _8937) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8937);
                        vec2 _8630 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _8632 = _8930.xy;
                        vec2 _8633 = _8958.xy - _8632;
                        float _8634 = length(_8633);
                        float _8962 = _8633.x;
                        float _8959;
                        if (_8962 > 0.0)
                        {
                            _8959 = min(1.0, (_8630.x - _8930.x) / _8962);
                        }
                        else
                        {
                            if (_8962 < 0.0)
                            {
                                _8959 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _8930.x) / _8962);
                            }
                            else
                            {
                                _8959 = 1.0;
                            }
                        }
                        float _8981 = _8633.y;
                        if (_8981 > 0.0)
                        {
                            _8959 = min(_8959, (_8630.y - _8930.y) / _8981);
                        }
                        else
                        {
                            if (_8981 < 0.0)
                            {
                                _8959 = min(_8959, (SceneWater_1.gWaterSsr.viewport.y - _8930.y) / _8981);
                            }
                        }
                        float _9002 = max(_8959, 0.0);
                        if ((_8634 * _9002) < 1.5)
                        {
                            _16323 = _16359;
                            _16324 = _16360;
                            _16325 = _16361;
                            _16326 = _16362;
                            _16327 = _16363;
                            break;
                        }
                        int _8643 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _8552 = -1.0;
                        _8548 = true;
                        bool _8550 = false;
                        float _8553 = _8488.z;
                        float _8554 = 0.0;
                        bool _8551 = true;
                        float _8555 = 0.0;
                        int _8556 = 0;
                        int _8557 = 0;
                        float _8645 = _8930.z;
                        float _8650 = float(_8643);
                        float _8654 = _8958.z - _8645;
                        float _8558;
                        float _8559;
                        bool _8560;
                        bool _8561;
                        bool _8562;
                        bool _8563;
                        bool _8564;
                        bool _8565;
                        bool _8566;
                        bool _8570;
                        float _8571;
                        float _8572;
                        for (;;)
                        {
                            if (!(_8556 < 128))
                            {
                                _8558 = -1.0;
                                break;
                            }
                            if (_8557 >= _8643)
                            {
                                _8558 = -1.0;
                                break;
                            }
                            float _8673 = (((float(_8557) + 1.0) - _8526) / _8650) * _9002;
                            float _8675 = 1.0 / mix(_8645, _8958.z, _8673);
                            float _8678 = (_8552 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_8548)
                            {
                                _8560 = !_8550;
                            }
                            else
                            {
                                _8560 = false;
                            }
                            if (_8560)
                            {
                                _8561 = _8552 > 0.0;
                            }
                            else
                            {
                                _8561 = false;
                            }
                            if (_8561)
                            {
                                _8562 = _8553 < _8678;
                            }
                            else
                            {
                                _8562 = false;
                            }
                            if (_8562)
                            {
                                _8563 = _8678 < _8675;
                            }
                            else
                            {
                                _8563 = false;
                            }
                            if (_8563)
                            {
                                float _8708 = ((1.0 / _8678) - _8645) / _8654;
                                if (_8708 > _8554)
                                {
                                    _8564 = _8708 < _8673;
                                }
                                else
                                {
                                    _8564 = false;
                                }
                                if (_8564)
                                {
                                    _8558 = _8708;
                                    _8559 = _8678;
                                }
                                else
                                {
                                    _8558 = _8673;
                                    _8559 = _8675;
                                }
                            }
                            else
                            {
                                _8564 = _8563;
                                _8558 = _8673;
                                _8559 = _8675;
                            }
                            if (!_8564)
                            {
                                _8557++;
                            }
                            if ((_8558 * _8634) >= 1.5)
                            {
                                float _8730 = _8558;
                                vec2 _8732 = mix(_8632, _8958.xy, vec2(_8730));
                                vec4 _9012 = texelFetch(tex11, ivec2(int(_8732.x), int(_8732.y)), 0);
                                float _9014 = _9012.w;
                                float _8735 = _8559 - _9014;
                                if (_8735 > 0.0)
                                {
                                    _8565 = _8548;
                                }
                                else
                                {
                                    _8565 = false;
                                }
                                if (_8565)
                                {
                                    _8566 = _8735 < (SceneWater_1.gWaterSsr.params.y + abs(_8559 - _8553));
                                }
                                else
                                {
                                    _8566 = false;
                                }
                                if (_8566)
                                {
                                    float _8567 = _8554;
                                    float _8568 = _8558;
                                    int _8569 = 0;
                                    for (;;)
                                    {
                                        if (!(_8569 < 5))
                                        {
                                            break;
                                        }
                                        float _8766 = (_8567 + _8568) * 0.5;
                                        vec2 _8770 = mix(_8632, _8958.xy, vec2(_8766));
                                        if ((1.0 / mix(_8645, _8958.z, _8766)) > texelFetch(tex11, ivec2(int(_8770.x), int(_8770.y)), 0).w)
                                        {
                                            _8571 = _8567;
                                            _8572 = _8766;
                                        }
                                        else
                                        {
                                            _8571 = _8766;
                                            _8572 = _8568;
                                        }
                                        _8567 = _8571;
                                        _8568 = _8572;
                                        _8569++;
                                        continue;
                                    }
                                    float _8788 = 1.0 / mix(_8645, _8958.z, _8567);
                                    float _8791 = 1.0 / mix(_8645, _8958.z, _8568);
                                    vec2 _8796 = mix(_8632, _8958.xy, vec2(_8568));
                                    if ((_8791 - texelFetch(tex11, ivec2(int(_8796.x), int(_8796.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_8791 - _8788)))
                                    {
                                        vec2 _9042 = mix(_8632, _8958.xy, vec2(_8567)) - vec2(0.5);
                                        vec2 _9043 = floor(_9042);
                                        vec2 _9044 = _9042 - _9043;
                                        vec2 _9046 = _9043 + vec2(0.5);
                                        vec2 _9048 = _9043 + vec2(1.5, 0.5);
                                        float _9050 = _9044.x;
                                        vec2 _9052 = _9043 + vec2(0.5, 1.5);
                                        vec2 _9054 = _9043 + vec2(1.5);
                                        float _8806 = _8788 - mix(mix(texelFetch(tex11, ivec2(int(_9046.x), int(_9046.y)), 0).w, texelFetch(tex11, ivec2(int(_9048.x), int(_9048.y)), 0).w, _9050), mix(texelFetch(tex11, ivec2(int(_9052.x), int(_9052.y)), 0).w, texelFetch(tex11, ivec2(int(_9054.x), int(_9054.y)), 0).w, _9050), _9044.y);
                                        vec2 _9110 = mix(_8632, _8958.xy, vec2(_8568)) - vec2(0.5);
                                        vec2 _9111 = floor(_9110);
                                        vec2 _9112 = _9110 - _9111;
                                        vec2 _9114 = _9111 + vec2(0.5);
                                        vec2 _9116 = _9111 + vec2(1.5, 0.5);
                                        float _9118 = _9112.x;
                                        vec2 _9120 = _9111 + vec2(0.5, 1.5);
                                        vec2 _9122 = _9111 + vec2(1.5);
                                        float _8811 = _8791 - mix(mix(texelFetch(tex11, ivec2(int(_9114.x), int(_9114.y)), 0).w, texelFetch(tex11, ivec2(int(_9116.x), int(_9116.y)), 0).w, _9118), mix(texelFetch(tex11, ivec2(int(_9120.x), int(_9120.y)), 0).w, texelFetch(tex11, ivec2(int(_9122.x), int(_9122.y)), 0).w, _9118), _9112.y);
                                        if (_8811 > _8806)
                                        {
                                            _8552 = max(_8567 + ((_8568 - _8567) * clamp((-_8806) / (_8811 - _8806), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _8552 = _8568;
                                        }
                                        _8558 = _8552;
                                        break;
                                    }
                                }
                                bool _8831 = _8735 <= 0.0;
                                if (_8551)
                                {
                                    _8570 = _8831;
                                }
                                else
                                {
                                    _8570 = false;
                                }
                                _8551 = _8570;
                                _8552 = _9014;
                                _8548 = _8831;
                            }
                            if (_8551)
                            {
                                _8555 = _8558;
                            }
                            _8550 = _8564;
                            _8553 = _8559;
                            _8554 = _8558;
                            _8556++;
                            continue;
                        }
                        if (_8558 < 0.0)
                        {
                            float _9181 = _8488.z;
                            float _9182 = _8620.z - _9181;
                            float _9175;
                            if (abs(_9182) > 9.9999997473787516355514526367188e-05)
                            {
                                _9175 = clamp(((1.0 / mix(_8645, _8958.z, _8555)) - _9181) / _9182, 0.0, 1.0);
                            }
                            else
                            {
                                _9175 = _8555;
                            }
                            float _9192 = _9175 * _8549;
                            _16363 = _9192;
                            _16323 = _16359;
                            _16324 = _16360;
                            _16325 = _16361;
                            _16326 = _16362;
                            _16327 = _9192;
                            break;
                        }
                        vec2 _16388 = mix(_8632, _8958.xy, vec2(_8558));
                        float _16389 = 1.0 / mix(_8645, _8958.z, _8558);
                        float _9199 = _8488.z;
                        float _9200 = _8620.z - _9199;
                        float _9193;
                        if (abs(_9200) > 9.9999997473787516355514526367188e-05)
                        {
                            _9193 = clamp(((1.0 / mix(_8645, _8958.z, _8558)) - _9199) / _9200, 0.0, 1.0);
                        }
                        else
                        {
                            _9193 = _8558;
                        }
                        float _9210 = _9193 * _8549;
                        float _16390 = _9210;
                        float _16392 = _9210;
                        vec2 _8877 = min(_16388 - SceneWater_1.gWaterSsr.viewport.xy, _8630 - _16388) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _8559 = clamp(min(_8877.x, _8877.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _8559 = 1.0;
                        }
                        _16323 = _16388;
                        _16324 = _16389;
                        _16325 = _16390;
                        _16326 = ((_8559 * clamp((_8603 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16390 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _8420));
                        _16327 = _16392;
                        break;
                    } while(false);
                    vec3 _16289;
                    bool _16290;
                    do
                    {
                        vec3 _16302 = _7856;
                        bool _16303 = false;
                        if (_16325 > 0.0)
                        {
                            vec3 _9224 = (_8112 + (_7856 * _16325)) - SceneWater_1.gWaterProbe.xyz;
                            float _9225 = length(_9224);
                            if (_9225 > 0.5)
                            {
                                vec3 _9229 = _9224 / vec3(_9225);
                                _16302 = _9229;
                                _16289 = _9229;
                                _16290 = _16303;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _9257;
                            do
                            {
                                vec3 _9258 = _8112;
                                int _9267 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_9267 == 1)
                                {
                                    vec3 _9277 = _9258;
                                    vec2 _9283 = abs(_9277.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _9288 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_9283.x, _9283.y));
                                    if (_9288 <= 0.0)
                                    {
                                        _9257 = _7856;
                                        break;
                                    }
                                    vec3 _9293 = _9258;
                                    _9293.z = clamp(_9293.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _9258 = _9293;
                                    float _9259;
                                    if (abs(_7856.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9259 = _7856.x;
                                    }
                                    else
                                    {
                                        _9259 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9260;
                                    if (abs(_7856.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9260 = _7856.y;
                                    }
                                    else
                                    {
                                        _9260 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9261;
                                    if (abs(_7856.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9261 = _7856.z;
                                    }
                                    else
                                    {
                                        _9261 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9318 = _9259;
                                    vec3 _9321 = vec3(_9318, _9260, _9261);
                                    vec3 _9328 = max((SceneWater_1.gWaterBoxMax.xyz - _9258) / _9321, (SceneWater_1.gWaterBoxMin.xyz - _9258) / _9321);
                                    float _9333 = min(_9328.x, min(_9328.y, _9328.z));
                                    if (_9333 <= 0.0)
                                    {
                                        _9257 = _7856;
                                        break;
                                    }
                                    vec3 _9341 = normalize((_9258 + (_7856 * _9333)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_7856.z > 0.0)
                                    {
                                        _9259 = _9288 * clamp((_9341.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9259 = _9288;
                                    }
                                    _9257 = normalize(mix(_7856, _9341, vec3(_9259)));
                                    break;
                                }
                                if (_9267 == 2)
                                {
                                    vec3 _9365;
                                    do
                                    {
                                        vec3 _9369 = _9258 - SceneWater_1.gWaterProbe.xyz;
                                        float _9370 = dot(_9369, _7856);
                                        float _9373 = dot(_9369, _9369) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_9373 >= 0.0)
                                        {
                                            _9365 = _7856;
                                            break;
                                        }
                                        _9365 = normalize(_9369 + (_7856 * ((-_9370) + sqrt(max((_9370 * _9370) - _9373, 0.0)))));
                                        break;
                                    } while(false);
                                    _9257 = _9365;
                                    break;
                                }
                                _9257 = _7856;
                                break;
                            } while(false);
                            _16302 = _9257;
                            _16289 = _9257;
                            _16290 = _16303;
                            break;
                        }
                        _9388 = false;
                        vec3 _9214;
                        bool _9389;
                        do
                        {
                            _9214 = _7856;
                            float _9539 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _9403 = _8112 - SceneWater_1.gWaterProbe.xyz;
                            float _9405 = max(length(_9403), 0.5);
                            float _9390;
                            if (length(_9403) > 0.5)
                            {
                                _9390 = length(_9403) - textureLod(tex10, vec3(_9403.xzy), 0.0).w;
                            }
                            else
                            {
                                _9390 = -1.0;
                            }
                            float _9391;
                            if (_16327 > 0.0)
                            {
                                vec3 _9417 = _9403 + (_7856 * _16327);
                                vec3 _9570 = vec3(_9417.xzy);
                                vec3 _9572;
                                do
                                {
                                    vec3 _9576 = abs(_9570);
                                    float _9577 = _9576.x;
                                    float _9578 = _9576.y;
                                    float _9581 = max(_9577, max(_9578, _9576.z));
                                    vec3 _9583 = _9570 / vec3(_9581);
                                    vec3 _9598 = (((min(floor(((_9583 * 0.5) + vec3(0.5)) * _9539), vec3(_9539 - 1.0)) + vec3(0.5)) / vec3(_9539)) * 2.0) - vec3(1.0);
                                    if (_9577 >= _9581)
                                    {
                                        _9572 = vec3(_9583.x, _9598.yz);
                                        break;
                                    }
                                    if (_9578 >= _9581)
                                    {
                                        _9572 = vec3(_9598.x, _9583.y, _9598.z);
                                        break;
                                    }
                                    _9572 = vec3(_9598.xy, _9583.z);
                                    break;
                                } while(false);
                                _9390 = _16327;
                                _9391 = length(_9417) - textureLod(tex10, _9572, 0.0).w;
                            }
                            else
                            {
                                float _9414 = _9390;
                                _9390 = 0.0;
                                _9391 = _9414;
                            }
                            int _9392 = 1;
                            bool _9393;
                            float _9398;
                            vec3 _9636;
                            vec3 _9700;
                            for (;;)
                            {
                                bool _9422_ladder_break = false;
                                do
                                {
                                    if (!(_9392 <= 12))
                                    {
                                        _9422_ladder_break = true;
                                        break;
                                    }
                                    float _9431 = float(_9392) * 0.07916666567325592041015625;
                                    float _9434 = (_9405 * _9431) / (1.0 - _9431);
                                    if (_9434 <= _9390)
                                    {
                                        break;
                                    }
                                    vec3 _9440 = _9403 + (_7856 * _9434);
                                    vec3 _9634 = vec3(_9440.xzy);
                                    do
                                    {
                                        vec3 _9640 = abs(_9634);
                                        float _9641 = _9640.x;
                                        float _9642 = _9640.y;
                                        float _9645 = max(_9641, max(_9642, _9640.z));
                                        vec3 _9647 = _9634 / vec3(_9645);
                                        vec3 _9662 = (((min(floor(((_9647 * 0.5) + vec3(0.5)) * _9539), vec3(_9539 - 1.0)) + vec3(0.5)) / vec3(_9539)) * 2.0) - vec3(1.0);
                                        if (_9641 >= _9645)
                                        {
                                            _9636 = vec3(_9647.x, _9662.yz);
                                            break;
                                        }
                                        if (_9642 >= _9645)
                                        {
                                            _9636 = vec3(_9662.x, _9647.y, _9662.z);
                                            break;
                                        }
                                        _9636 = vec3(_9662.xy, _9647.z);
                                        break;
                                    } while(false);
                                    float _9628 = length(_9440) - textureLod(tex10, _9636, 0.0).w;
                                    if (_9628 >= 0.0)
                                    {
                                        _9393 = _9391 < 0.0;
                                    }
                                    else
                                    {
                                        _9393 = false;
                                    }
                                    if (_9393)
                                    {
                                        float _9394 = _9390;
                                        float _9395 = _9434;
                                        float _9396 = _9628;
                                        int _9397 = 0;
                                        for (;;)
                                        {
                                            if (!(_9397 < 5))
                                            {
                                                break;
                                            }
                                            float _9460 = _9395;
                                            float _9462 = (_9394 + _9460) * 0.5;
                                            vec3 _9464 = _9403 + (_7856 * _9462);
                                            vec3 _9698 = vec3(_9464.xzy);
                                            do
                                            {
                                                vec3 _9704 = abs(_9698);
                                                float _9705 = _9704.x;
                                                float _9706 = _9704.y;
                                                float _9709 = max(_9705, max(_9706, _9704.z));
                                                vec3 _9711 = _9698 / vec3(_9709);
                                                vec3 _9726 = (((min(floor(((_9711 * 0.5) + vec3(0.5)) * _9539), vec3(_9539 - 1.0)) + vec3(0.5)) / vec3(_9539)) * 2.0) - vec3(1.0);
                                                if (_9705 >= _9709)
                                                {
                                                    _9700 = vec3(_9711.x, _9726.yz);
                                                    break;
                                                }
                                                if (_9706 >= _9709)
                                                {
                                                    _9700 = vec3(_9726.x, _9711.y, _9726.z);
                                                    break;
                                                }
                                                _9700 = vec3(_9726.xy, _9711.z);
                                                break;
                                            } while(false);
                                            float _9692 = length(_9464) - textureLod(tex10, _9700, 0.0).w;
                                            if (_9692 >= 0.0)
                                            {
                                                _9395 = _9462;
                                                _9396 = _9692;
                                            }
                                            else
                                            {
                                                _9394 = _9462;
                                            }
                                            _9397++;
                                            continue;
                                        }
                                        vec3 _9478 = _9403 + (_7856 * _9395);
                                        if (_9396 <= ((0.5 + ((length(_9478) * 12.0) / _9539)) + (_9395 - _9394)))
                                        {
                                            vec3 _9493 = _9403 + (_7856 * _9394);
                                            float _9755 = length(_9493) - textureLod(tex10, vec3(_9493.xzy), 0.0).w;
                                            float _9770 = length(_9478) - textureLod(tex10, vec3(_9478.xzy), 0.0).w;
                                            if (_9770 > _9755)
                                            {
                                                _9398 = max(_9394 + ((_9395 - _9394) * clamp((-_9755) / (_9770 - _9755), -1.0, 2.0)), 0.5 * _9395);
                                            }
                                            else
                                            {
                                                _9398 = _9395;
                                            }
                                            _9214 = _9403 + (_7856 * _9398);
                                            _9388 = true;
                                            _9389 = true;
                                            _9422_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _9390 = _9434;
                                    _9391 = _9628;
                                    break;
                                } while(false);
                                if (_9422_ladder_break)
                                {
                                    break;
                                }
                                _9392++;
                                continue;
                            }
                            if (_9388)
                            {
                                break;
                            }
                            _9388 = true;
                            _9389 = false;
                            break;
                        } while(false);
                        if (_9389)
                        {
                            vec3 _9244 = normalize(_9214);
                            _16302 = _9244;
                            _16289 = _9244;
                            _16290 = _16303;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16303 = true;
                            vec3 _9778;
                            do
                            {
                                vec3 _9782 = _8112 - SceneWater_1.gWaterFarProbe.xyz;
                                float _9783 = dot(_9782, _7856);
                                float _9786 = dot(_9782, _9782) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_9786 >= 0.0)
                                {
                                    _9778 = _7856;
                                    break;
                                }
                                _9778 = normalize(_9782 + (_7856 * ((-_9783) + sqrt(max((_9783 * _9783) - _9786, 0.0)))));
                                break;
                            } while(false);
                            _16302 = _9778;
                        }
                        _16289 = _16302;
                        _16290 = _16303;
                        break;
                    } while(false);
                    vec3 _9806 = vec3(_16289.xzy);
                    float _9821 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _9823;
                    do
                    {
                        if (_16290)
                        {
                            _9823 = textureLod(tex14, _9806, _9821);
                            break;
                        }
                        _9823 = textureLod(tex10, _9806, _9821);
                        break;
                    } while(false);
                    vec3 _7857;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _9843 = vec2(max(_8420, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16262 = _7856;
                        vec3 _16263 = _7889;
                        vec2 _16266 = _9843 * _9843;
                        vec3 _9850 = _7889 - (_7856 * dot(_7889, _7856));
                        float _9851 = length(_9850);
                        vec3 _9838;
                        if (_9851 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_7856.z) < 0.89999997615814208984375)
                            {
                                _9838 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _9838 = vec3(1.0, 0.0, 0.0);
                            }
                            _9838 = normalize(cross(cross(_7856, _9838), _7856));
                        }
                        else
                        {
                            _9838 = _9850 / vec3(_9851);
                        }
                        vec3 _9872 = cross(_7856, _9838);
                        int _7858 = 0;
                        _7857 = _9823.xyz;
                        vec3 _9882;
                        bool _9883;
                        vec3 _9884;
                        for (;;)
                        {
                            if (!(_7858 < 32))
                            {
                                break;
                            }
                            if (_7858 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _9889 = SceneWater_1.gWaterLights.data[_7858].xyz - _8112;
                                float _9890 = length(_9889);
                                if (_9890 < 0.00999999977648258209228515625)
                                {
                                    _9882 = vec3(0.0);
                                    break;
                                }
                                vec3 _9895 = _9889 / vec3(_9890);
                                float _9897 = dot(_9895, _16262);
                                float _9901 = clamp(dot(_9895, _16263) * 20.0, 0.0, 1.0);
                                if (_9897 < 0.001000000047497451305389404296875)
                                {
                                    _9883 = true;
                                }
                                else
                                {
                                    _9883 = _9901 <= 0.0;
                                }
                                if (_9883)
                                {
                                    _9882 = vec3(0.0);
                                    break;
                                }
                                float _9913 = atan(SceneWater_1.gWaterLights.data[_7858].w / max(_9890, 5.0));
                                float _9914 = _9913 * _9913;
                                vec2 _9917 = _16266 + vec2(_9914);
                                vec2 _9924 = vec2(dot(_9895, _9872), dot(_9895, _9838)) / vec2(_9897);
                                float _9925 = _9924.x;
                                float _9927 = _9917.x;
                                float _9930 = _9924.y;
                                float _9932 = _9917.y;
                                float _9934 = (1.0 + ((_9925 * _9925) / _9927)) + ((_9930 * _9930) / _9932);
                                vec3 _9945 = SceneWater_1.gWaterLightColors.data[_7858].xyz * ((_9914 * _9901) / (((((sqrt(_9927 * _9932) * _9934) * _9934) * _9897) * _9897) * _9897));
                                if (max(_9945.x, max(_9945.y, _9945.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _9882 = vec3(0.0);
                                    break;
                                }
                                vec3 _9954 = SceneWater_1.gWaterLights.data[_7858].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _9955 = length(_9954);
                                if (_9955 > 0.00999999977648258209228515625)
                                {
                                    _9884 = _9945 * clamp(((textureLod(tex10, vec3((_9954 / vec3(_9955)).xzy), 0.0).w - _9955) / max(SceneWater_1.gWaterLightColors.data[_7858].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _9884 = _9945;
                                }
                                _9882 = _9884;
                                break;
                            } while(false);
                            _7858++;
                            _7857 += _9882;
                            continue;
                        }
                    }
                    else
                    {
                        _7857 = _9823.xyz;
                    }
                    vec4 _10002;
                    do
                    {
                        if (_16326 <= 0.0)
                        {
                            _10002 = vec4(0.0);
                            break;
                        }
                        float _10019 = ((_8420 * SceneWater_1.gWaterSsr.fade.y) * _16325) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16324, 0.0500000007450580596923828125)));
                        vec3 _10003;
                        if (false)
                        {
                            float _10035 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _10044 = clamp(log2(max(max(_10019, _10019 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _10004 = 0;
                            _10003 = vec3(0.0);
                            vec3 _10301;
                            float _10456;
                            float _10473;
                            float _10490;
                            for (;;)
                            {
                                if (!(_10004 < 4))
                                {
                                    break;
                                }
                                vec2 _10065 = vec2(_16323.x, clamp(_16323.y + ((((float(_10004) + _8526) * 0.5) - 1.0) * _10019), SceneWater_1.gWaterSsr.viewport.y, _10035));
                                _10300 = false;
                                do
                                {
                                    float _10314 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16324, 0.0500000007450580596923828125)));
                                    vec2 _10317 = _10065 / SceneWater_1.gWaterSsr.target.xy;
                                    int _10302 = 0;
                                    float _10303 = _10044;
                                    float _10304 = 1.0;
                                    vec3 _10305 = vec3(0.0);
                                    vec2 _10319 = _10065 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_10302 < 8))
                                        {
                                            break;
                                        }
                                        if (_10303 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _10333 = _10303;
                                        vec4 _10334 = textureLod(tex11, _10317, _10333);
                                        float _10461 = (0.25 + (0.0500000007450580596923828125 * _16324)) + (exp2(_10333) * _10314);
                                        float _10463 = abs(_10334.w - _16324);
                                        if (_10463 < (2.0 * _10461))
                                        {
                                            _10456 = clamp(2.0 - (_10463 / _10461), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10456 = 0.0;
                                        }
                                        float _10341 = _10304;
                                        float _10342 = _10456 * _10341;
                                        vec3 _10346 = _10305 + (_10334.xyz * _10342);
                                        float _10348 = _10341 - _10342;
                                        if (_10348 <= 0.001000000047497451305389404296875)
                                        {
                                            _10300 = true;
                                            _10301 = _10346;
                                            break;
                                        }
                                        _10302++;
                                        _10303 -= 1.0;
                                        _10304 = _10348;
                                        _10305 = _10346;
                                        continue;
                                    }
                                    if (_10300)
                                    {
                                        break;
                                    }
                                    vec4 _10363 = textureLod(tex11, _10317, 0.0);
                                    vec4 _10306 = _10363;
                                    float _10478 = (0.25 + (0.0500000007450580596923828125 * _16324)) + _10314;
                                    float _10480 = abs(_10363.w - _16324);
                                    if (_10480 < (2.0 * _10478))
                                    {
                                        _10473 = clamp(2.0 - (_10480 / _10478), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10473 = 0.0;
                                    }
                                    if (_10473 < 1.0)
                                    {
                                        vec2 _10369 = floor(_10319);
                                        vec2 _10370 = _10319 - _10369;
                                        int _10307 = 0;
                                        vec3 _10309 = vec3(0.0);
                                        float _10308 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_10307 < 4))
                                            {
                                                break;
                                            }
                                            int _10379 = _10307;
                                            vec2 _10385 = vec2(float(_10379 & 1), float(_10379 >> 1));
                                            vec2 _10388 = (_10369 + _10385) + vec2(0.5);
                                            vec4 _10396 = texelFetch(tex11, ivec2(int(_10388.x), int(_10388.y)), 0);
                                            vec2 _10400 = mix(vec2(1.0) - _10370, _10370, _10385);
                                            float _10495 = (0.25 + (0.0500000007450580596923828125 * _16324)) + _10314;
                                            float _10497 = abs(_10396.w - _16324);
                                            if (_10497 < (2.0 * _10495))
                                            {
                                                _10490 = clamp(2.0 - (_10497 / _10495), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _10490 = 0.0;
                                            }
                                            float _10406 = (_10400.x * _10400.y) * _10490;
                                            _10307++;
                                            _10309 += (_10396.xyz * _10406);
                                            _10308 += _10406;
                                            continue;
                                        }
                                        if (_10308 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _10426 = _10306;
                                            vec3 _10429 = mix(_10309 / vec3(_10308), _10426.xyz, vec3(_10473));
                                            vec4 _16901 = _10426;
                                            _16901.x = _10429.x;
                                            _16901.y = _10429.y;
                                            _16901.z = _10429.z;
                                            _10306 = _16901;
                                        }
                                    }
                                    _10300 = true;
                                    _10301 = _10305 + (_10306.xyz * _10304);
                                    break;
                                } while(false);
                                _10004++;
                                _10003 += _10301;
                                continue;
                            }
                            _10003 *= vec3(0.25);
                        }
                        else
                        {
                            _10093 = false;
                            vec3 _10094;
                            do
                            {
                                float _10107 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16324, 0.0500000007450580596923828125)));
                                vec2 _10110 = _16323 / SceneWater_1.gWaterSsr.target.xy;
                                int _10095 = 0;
                                float _10096 = clamp(log2(max(_10019, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _10097 = 1.0;
                                vec3 _10098 = vec3(0.0);
                                vec2 _10112 = _16323 - vec2(0.5);
                                float _10249;
                                for (;;)
                                {
                                    if (!(_10095 < 8))
                                    {
                                        break;
                                    }
                                    if (_10096 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _10126 = _10096;
                                    vec4 _10127 = textureLod(tex11, _10110, _10126);
                                    float _10254 = (0.25 + (0.0500000007450580596923828125 * _16324)) + (exp2(_10126) * _10107);
                                    float _10256 = abs(_10127.w - _16324);
                                    if (_10256 < (2.0 * _10254))
                                    {
                                        _10249 = clamp(2.0 - (_10256 / _10254), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10249 = 0.0;
                                    }
                                    float _10134 = _10097;
                                    float _10135 = _10249 * _10134;
                                    vec3 _10139 = _10098 + (_10127.xyz * _10135);
                                    float _10141 = _10134 - _10135;
                                    if (_10141 <= 0.001000000047497451305389404296875)
                                    {
                                        _10093 = true;
                                        _10094 = _10139;
                                        break;
                                    }
                                    _10095++;
                                    _10096 -= 1.0;
                                    _10097 = _10141;
                                    _10098 = _10139;
                                    continue;
                                }
                                if (_10093)
                                {
                                    break;
                                }
                                vec4 _10156 = textureLod(tex11, _10110, 0.0);
                                vec4 _10099 = _10156;
                                float _10271 = (0.25 + (0.0500000007450580596923828125 * _16324)) + _10107;
                                float _10273 = abs(_10156.w - _16324);
                                float _10266;
                                if (_10273 < (2.0 * _10271))
                                {
                                    _10266 = clamp(2.0 - (_10273 / _10271), 0.0, 1.0);
                                }
                                else
                                {
                                    _10266 = 0.0;
                                }
                                if (_10266 < 1.0)
                                {
                                    vec2 _10162 = floor(_10112);
                                    vec2 _10163 = _10112 - _10162;
                                    int _10100 = 0;
                                    vec3 _10102 = vec3(0.0);
                                    float _10101 = 0.0;
                                    float _10283;
                                    for (;;)
                                    {
                                        if (!(_10100 < 4))
                                        {
                                            break;
                                        }
                                        int _10172 = _10100;
                                        vec2 _10178 = vec2(float(_10172 & 1), float(_10172 >> 1));
                                        vec2 _10181 = (_10162 + _10178) + vec2(0.5);
                                        vec4 _10189 = texelFetch(tex11, ivec2(int(_10181.x), int(_10181.y)), 0);
                                        vec2 _10193 = mix(vec2(1.0) - _10163, _10163, _10178);
                                        float _10288 = (0.25 + (0.0500000007450580596923828125 * _16324)) + _10107;
                                        float _10290 = abs(_10189.w - _16324);
                                        if (_10290 < (2.0 * _10288))
                                        {
                                            _10283 = clamp(2.0 - (_10290 / _10288), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10283 = 0.0;
                                        }
                                        float _10199 = (_10193.x * _10193.y) * _10283;
                                        _10100++;
                                        _10102 += (_10189.xyz * _10199);
                                        _10101 += _10199;
                                        continue;
                                    }
                                    if (_10101 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _10219 = _10099;
                                        vec3 _10222 = mix(_10102 / vec3(_10101), _10219.xyz, vec3(_10266));
                                        vec4 _16895 = _10219;
                                        _16895.x = _10222.x;
                                        _16895.y = _10222.y;
                                        _16895.z = _10222.z;
                                        _10099 = _16895;
                                    }
                                }
                                _10093 = true;
                                _10094 = _10098 + (_10099.xyz * _10097);
                                break;
                            } while(false);
                            _10003 = _10094;
                        }
                        _10002 = vec4(_10003, _16326);
                        break;
                    } while(false);
                    vec3 _10526;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _10526 = _10002.xyz * _10002.w;
                            break;
                        }
                        _10526 = mix(_7857, _10002.xyz, vec3(_10002.w));
                        break;
                    } while(false);
                    float _8020 = 1.0 - clamp(dot(_7910, _7881), 0.0, 1.0);
                    float _8021 = _8020 * _8020;
                    float _7859;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _7859 = 1.0;
                    }
                    else
                    {
                        _7859 = _4028.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _8021) * _8021) * _8020), SceneWater_1.gWaterParams.y);
                    }
                    _4030 = max(_10526 - vec3(1.0), vec3(0.0)) * _7859;
                    vec3 _10582 = clamp(_10526, vec3(0.0), vec3(1.0));
                    vec3 _10550 = _10582 * 12.9200000762939453125;
                    vec3 _10554 = (pow(_10582, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _10544;
                    if (_10582.x <= 0.003130800090730190277099609375)
                    {
                        _10544 = _10550.x;
                    }
                    else
                    {
                        _10544 = _10554.x;
                    }
                    float _10545;
                    if (_10582.y <= 0.003130800090730190277099609375)
                    {
                        _10545 = _10550.y;
                    }
                    else
                    {
                        _10545 = _10554.y;
                    }
                    float _10546;
                    if (_10582.z <= 0.003130800090730190277099609375)
                    {
                        _10546 = _10550.z;
                    }
                    else
                    {
                        _10546 = _10554.z;
                    }
                    _4028 = vec4(vec3(_10544, _10545, _10546), _7859);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_4905 == 3)
                {
                    vec3 _10583;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _10583 = vNormal.xyz;
                    }
                    else
                    {
                        _10583 = _4043;
                    }
                    if (dot(_10583, vView.xyz) > 0.0)
                    {
                        _10583 = -_10583;
                    }
                    vec3 _10787 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10823 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10827 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10831 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10832 = cross(_10827, _10831);
                    vec3 _10841 = vec3(dot(_10787, _10832), dot(_10787, cross(_10831, _10823)), dot(_10787, cross(_10823, _10827))) / vec3(dot(_10823, _10832));
                    vec3 _10608 = -vView.xyz;
                    vec3 _10932 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10936 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10940 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10941 = cross(_10936, _10940);
                    vec3 _10610 = normalize(vec3(dot(_10608, _10941), dot(_10608, cross(_10940, _10932)), dot(_10608, cross(_10932, _10936))) / vec3(dot(_10932, _10941)));
                    vec3 _11041 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11045 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11049 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _11050 = cross(_11045, _11049);
                    vec3 _10613 = normalize(vec3(dot(_10583, _11050), dot(_10583, cross(_11049, _11041)), dot(_10583, cross(_11041, _11045))) / vec3(dot(_11041, _11050)));
                    vec3 _10618 = normalize(vec3(_10613.xy * 0.00999999977648258209228515625, _10613.z));
                    vec3 _10584;
                    if (abs(_10618.z) < 0.89999997615814208984375)
                    {
                        _10584 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _10584 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _10627 = normalize(cross(_10584, _10618));
                    vec2 _10631 = _4892 * SceneWater_1.gWaterParams.x;
                    vec3 _10639 = normalize((_10618 + (_10627 * _10631.x)) + (cross(_10618, _10627) * _10631.y));
                    vec3 _10641 = reflect(-_10610, _10639);
                    float _10642 = dot(_10641, _10618);
                    vec3 _10585;
                    if (_10642 < 0.0)
                    {
                        _10585 = normalize(_10641 - (_10618 * (2.0 * _10642)));
                    }
                    else
                    {
                        _10585 = _10641;
                    }
                    float _11149 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _11170 = vec4(_10841, 1.0);
                    vec3 _11178 = vec3(dot(_11170, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_11170, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_11170, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _11217 = _11178 + (vec3(dot(_10618, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10618, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10618, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_11178.z))));
                    vec3 _10666 = normalize(vec3(dot(_10585, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10585, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10585, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _11255 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16065;
                    float _16066;
                    float _16067;
                    float _16068;
                    float _16069;
                    do
                    {
                        vec2 _16101 = vec2(0.0);
                        float _16102 = 0.0;
                        float _16103 = 0.0;
                        float _16104 = 0.0;
                        float _16105 = 0.0;
                        bool _11277;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _11277 = true;
                        }
                        else
                        {
                            _11277 = _11149 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_11277)
                        {
                            _11277 = true;
                        }
                        else
                        {
                            _11277 = _11217.z <= 0.0500000007450580596923828125;
                        }
                        if (_11277)
                        {
                            _16065 = _16101;
                            _16066 = _16102;
                            _16067 = _16103;
                            _16068 = _16104;
                            _16069 = _16105;
                            break;
                        }
                        float _11332 = _10666.z;
                        float _11278;
                        if (_11332 < 0.0)
                        {
                            _11278 = min(SceneWater_1.gWaterSsr.params.z, (_11217.z - 0.0500000007450580596923828125) / (-_11332));
                        }
                        else
                        {
                            _11278 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_11278 <= 0.0)
                        {
                            _16065 = _16101;
                            _16066 = _16102;
                            _16067 = _16103;
                            _16068 = _16104;
                            _16069 = _16105;
                            break;
                        }
                        vec3 _11349 = _11217 + (_10666 * _11278);
                        float _11638 = _11217.z;
                        vec3 _11659 = vec3((((vec2(((_11217.x * SceneWater_1.gWaterSsr.projection.x) / _11638) + SceneWater_1.gWaterSsr.projection.z, -(((_11217.y * SceneWater_1.gWaterSsr.projection.y) / _11638) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11638);
                        float _11666 = _11349.z;
                        vec3 _11687 = vec3((((vec2(((_11349.x * SceneWater_1.gWaterSsr.projection.x) / _11666) + SceneWater_1.gWaterSsr.projection.z, -(((_11349.y * SceneWater_1.gWaterSsr.projection.y) / _11666) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11666);
                        vec2 _11359 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _11361 = _11659.xy;
                        vec2 _11362 = _11687.xy - _11361;
                        float _11363 = length(_11362);
                        float _11691 = _11362.x;
                        float _11688;
                        if (_11691 > 0.0)
                        {
                            _11688 = min(1.0, (_11359.x - _11659.x) / _11691);
                        }
                        else
                        {
                            if (_11691 < 0.0)
                            {
                                _11688 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _11659.x) / _11691);
                            }
                            else
                            {
                                _11688 = 1.0;
                            }
                        }
                        float _11710 = _11362.y;
                        if (_11710 > 0.0)
                        {
                            _11688 = min(_11688, (_11359.y - _11659.y) / _11710);
                        }
                        else
                        {
                            if (_11710 < 0.0)
                            {
                                _11688 = min(_11688, (SceneWater_1.gWaterSsr.viewport.y - _11659.y) / _11710);
                            }
                        }
                        float _11731 = max(_11688, 0.0);
                        if ((_11363 * _11731) < 1.5)
                        {
                            _16065 = _16101;
                            _16066 = _16102;
                            _16067 = _16103;
                            _16068 = _16104;
                            _16069 = _16105;
                            break;
                        }
                        int _11372 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _11281 = -1.0;
                        _11277 = true;
                        bool _11279 = false;
                        float _11282 = _11217.z;
                        float _11283 = 0.0;
                        bool _11280 = true;
                        float _11284 = 0.0;
                        int _11285 = 0;
                        int _11286 = 0;
                        float _11374 = _11659.z;
                        float _11379 = float(_11372);
                        float _11383 = _11687.z - _11374;
                        float _11287;
                        float _11288;
                        bool _11289;
                        bool _11290;
                        bool _11291;
                        bool _11292;
                        bool _11293;
                        bool _11294;
                        bool _11295;
                        bool _11299;
                        float _11300;
                        float _11301;
                        for (;;)
                        {
                            if (!(_11285 < 128))
                            {
                                _11287 = -1.0;
                                break;
                            }
                            if (_11286 >= _11372)
                            {
                                _11287 = -1.0;
                                break;
                            }
                            float _11402 = (((float(_11286) + 1.0) - _11255) / _11379) * _11731;
                            float _11404 = 1.0 / mix(_11374, _11687.z, _11402);
                            float _11407 = (_11281 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_11277)
                            {
                                _11289 = !_11279;
                            }
                            else
                            {
                                _11289 = false;
                            }
                            if (_11289)
                            {
                                _11290 = _11281 > 0.0;
                            }
                            else
                            {
                                _11290 = false;
                            }
                            if (_11290)
                            {
                                _11291 = _11282 < _11407;
                            }
                            else
                            {
                                _11291 = false;
                            }
                            if (_11291)
                            {
                                _11292 = _11407 < _11404;
                            }
                            else
                            {
                                _11292 = false;
                            }
                            if (_11292)
                            {
                                float _11437 = ((1.0 / _11407) - _11374) / _11383;
                                if (_11437 > _11283)
                                {
                                    _11293 = _11437 < _11402;
                                }
                                else
                                {
                                    _11293 = false;
                                }
                                if (_11293)
                                {
                                    _11287 = _11437;
                                    _11288 = _11407;
                                }
                                else
                                {
                                    _11287 = _11402;
                                    _11288 = _11404;
                                }
                            }
                            else
                            {
                                _11293 = _11292;
                                _11287 = _11402;
                                _11288 = _11404;
                            }
                            if (!_11293)
                            {
                                _11286++;
                            }
                            if ((_11287 * _11363) >= 1.5)
                            {
                                float _11459 = _11287;
                                vec2 _11461 = mix(_11361, _11687.xy, vec2(_11459));
                                vec4 _11741 = texelFetch(tex11, ivec2(int(_11461.x), int(_11461.y)), 0);
                                float _11743 = _11741.w;
                                float _11464 = _11288 - _11743;
                                if (_11464 > 0.0)
                                {
                                    _11294 = _11277;
                                }
                                else
                                {
                                    _11294 = false;
                                }
                                if (_11294)
                                {
                                    _11295 = _11464 < (SceneWater_1.gWaterSsr.params.y + abs(_11288 - _11282));
                                }
                                else
                                {
                                    _11295 = false;
                                }
                                if (_11295)
                                {
                                    float _11296 = _11283;
                                    float _11297 = _11287;
                                    int _11298 = 0;
                                    for (;;)
                                    {
                                        if (!(_11298 < 5))
                                        {
                                            break;
                                        }
                                        float _11495 = (_11296 + _11297) * 0.5;
                                        vec2 _11499 = mix(_11361, _11687.xy, vec2(_11495));
                                        if ((1.0 / mix(_11374, _11687.z, _11495)) > texelFetch(tex11, ivec2(int(_11499.x), int(_11499.y)), 0).w)
                                        {
                                            _11300 = _11296;
                                            _11301 = _11495;
                                        }
                                        else
                                        {
                                            _11300 = _11495;
                                            _11301 = _11297;
                                        }
                                        _11296 = _11300;
                                        _11297 = _11301;
                                        _11298++;
                                        continue;
                                    }
                                    float _11517 = 1.0 / mix(_11374, _11687.z, _11296);
                                    float _11520 = 1.0 / mix(_11374, _11687.z, _11297);
                                    vec2 _11525 = mix(_11361, _11687.xy, vec2(_11297));
                                    if ((_11520 - texelFetch(tex11, ivec2(int(_11525.x), int(_11525.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_11520 - _11517)))
                                    {
                                        vec2 _11771 = mix(_11361, _11687.xy, vec2(_11296)) - vec2(0.5);
                                        vec2 _11772 = floor(_11771);
                                        vec2 _11773 = _11771 - _11772;
                                        vec2 _11775 = _11772 + vec2(0.5);
                                        vec2 _11777 = _11772 + vec2(1.5, 0.5);
                                        float _11779 = _11773.x;
                                        vec2 _11781 = _11772 + vec2(0.5, 1.5);
                                        vec2 _11783 = _11772 + vec2(1.5);
                                        float _11535 = _11517 - mix(mix(texelFetch(tex11, ivec2(int(_11775.x), int(_11775.y)), 0).w, texelFetch(tex11, ivec2(int(_11777.x), int(_11777.y)), 0).w, _11779), mix(texelFetch(tex11, ivec2(int(_11781.x), int(_11781.y)), 0).w, texelFetch(tex11, ivec2(int(_11783.x), int(_11783.y)), 0).w, _11779), _11773.y);
                                        vec2 _11839 = mix(_11361, _11687.xy, vec2(_11297)) - vec2(0.5);
                                        vec2 _11840 = floor(_11839);
                                        vec2 _11841 = _11839 - _11840;
                                        vec2 _11843 = _11840 + vec2(0.5);
                                        vec2 _11845 = _11840 + vec2(1.5, 0.5);
                                        float _11847 = _11841.x;
                                        vec2 _11849 = _11840 + vec2(0.5, 1.5);
                                        vec2 _11851 = _11840 + vec2(1.5);
                                        float _11540 = _11520 - mix(mix(texelFetch(tex11, ivec2(int(_11843.x), int(_11843.y)), 0).w, texelFetch(tex11, ivec2(int(_11845.x), int(_11845.y)), 0).w, _11847), mix(texelFetch(tex11, ivec2(int(_11849.x), int(_11849.y)), 0).w, texelFetch(tex11, ivec2(int(_11851.x), int(_11851.y)), 0).w, _11847), _11841.y);
                                        if (_11540 > _11535)
                                        {
                                            _11281 = max(_11296 + ((_11297 - _11296) * clamp((-_11535) / (_11540 - _11535), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _11281 = _11297;
                                        }
                                        _11287 = _11281;
                                        break;
                                    }
                                }
                                bool _11560 = _11464 <= 0.0;
                                if (_11280)
                                {
                                    _11299 = _11560;
                                }
                                else
                                {
                                    _11299 = false;
                                }
                                _11280 = _11299;
                                _11281 = _11743;
                                _11277 = _11560;
                            }
                            if (_11280)
                            {
                                _11284 = _11287;
                            }
                            _11279 = _11293;
                            _11282 = _11288;
                            _11283 = _11287;
                            _11285++;
                            continue;
                        }
                        if (_11287 < 0.0)
                        {
                            float _11910 = _11217.z;
                            float _11911 = _11349.z - _11910;
                            float _11904;
                            if (abs(_11911) > 9.9999997473787516355514526367188e-05)
                            {
                                _11904 = clamp(((1.0 / mix(_11374, _11687.z, _11284)) - _11910) / _11911, 0.0, 1.0);
                            }
                            else
                            {
                                _11904 = _11284;
                            }
                            float _11921 = _11904 * _11278;
                            _16105 = _11921;
                            _16065 = _16101;
                            _16066 = _16102;
                            _16067 = _16103;
                            _16068 = _16104;
                            _16069 = _11921;
                            break;
                        }
                        vec2 _16130 = mix(_11361, _11687.xy, vec2(_11287));
                        float _16131 = 1.0 / mix(_11374, _11687.z, _11287);
                        float _11928 = _11217.z;
                        float _11929 = _11349.z - _11928;
                        float _11922;
                        if (abs(_11929) > 9.9999997473787516355514526367188e-05)
                        {
                            _11922 = clamp(((1.0 / mix(_11374, _11687.z, _11287)) - _11928) / _11929, 0.0, 1.0);
                        }
                        else
                        {
                            _11922 = _11287;
                        }
                        float _11939 = _11922 * _11278;
                        float _16132 = _11939;
                        float _16134 = _11939;
                        vec2 _11606 = min(_16130 - SceneWater_1.gWaterSsr.viewport.xy, _11359 - _16130) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _11288 = clamp(min(_11606.x, _11606.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _11288 = 1.0;
                        }
                        _16065 = _16130;
                        _16066 = _16131;
                        _16067 = _16132;
                        _16068 = ((_11288 * clamp((_11332 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16132 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _11149));
                        _16069 = _16134;
                        break;
                    } while(false);
                    vec3 _16031;
                    bool _16032;
                    do
                    {
                        vec3 _16044 = _10585;
                        bool _16045 = false;
                        if (_16067 > 0.0)
                        {
                            vec3 _11953 = (_10841 + (_10585 * _16067)) - SceneWater_1.gWaterProbe.xyz;
                            float _11954 = length(_11953);
                            if (_11954 > 0.5)
                            {
                                vec3 _11958 = _11953 / vec3(_11954);
                                _16044 = _11958;
                                _16031 = _11958;
                                _16032 = _16045;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _11986;
                            do
                            {
                                vec3 _11987 = _10841;
                                int _11996 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_11996 == 1)
                                {
                                    vec3 _12006 = _11987;
                                    vec2 _12012 = abs(_12006.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _12017 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_12012.x, _12012.y));
                                    if (_12017 <= 0.0)
                                    {
                                        _11986 = _10585;
                                        break;
                                    }
                                    vec3 _12022 = _11987;
                                    _12022.z = clamp(_12022.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _11987 = _12022;
                                    float _11988;
                                    if (abs(_10585.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11988 = _10585.x;
                                    }
                                    else
                                    {
                                        _11988 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11989;
                                    if (abs(_10585.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11989 = _10585.y;
                                    }
                                    else
                                    {
                                        _11989 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11990;
                                    if (abs(_10585.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11990 = _10585.z;
                                    }
                                    else
                                    {
                                        _11990 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _12047 = _11988;
                                    vec3 _12050 = vec3(_12047, _11989, _11990);
                                    vec3 _12057 = max((SceneWater_1.gWaterBoxMax.xyz - _11987) / _12050, (SceneWater_1.gWaterBoxMin.xyz - _11987) / _12050);
                                    float _12062 = min(_12057.x, min(_12057.y, _12057.z));
                                    if (_12062 <= 0.0)
                                    {
                                        _11986 = _10585;
                                        break;
                                    }
                                    vec3 _12070 = normalize((_11987 + (_10585 * _12062)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_10585.z > 0.0)
                                    {
                                        _11988 = _12017 * clamp((_12070.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11988 = _12017;
                                    }
                                    _11986 = normalize(mix(_10585, _12070, vec3(_11988)));
                                    break;
                                }
                                if (_11996 == 2)
                                {
                                    vec3 _12094;
                                    do
                                    {
                                        vec3 _12098 = _11987 - SceneWater_1.gWaterProbe.xyz;
                                        float _12099 = dot(_12098, _10585);
                                        float _12102 = dot(_12098, _12098) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_12102 >= 0.0)
                                        {
                                            _12094 = _10585;
                                            break;
                                        }
                                        _12094 = normalize(_12098 + (_10585 * ((-_12099) + sqrt(max((_12099 * _12099) - _12102, 0.0)))));
                                        break;
                                    } while(false);
                                    _11986 = _12094;
                                    break;
                                }
                                _11986 = _10585;
                                break;
                            } while(false);
                            _16044 = _11986;
                            _16031 = _11986;
                            _16032 = _16045;
                            break;
                        }
                        _12117 = false;
                        vec3 _11943;
                        bool _12118;
                        do
                        {
                            _11943 = _10585;
                            float _12268 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _12132 = _10841 - SceneWater_1.gWaterProbe.xyz;
                            float _12134 = max(length(_12132), 0.5);
                            float _12119;
                            if (length(_12132) > 0.5)
                            {
                                _12119 = length(_12132) - textureLod(tex10, vec3(_12132.xzy), 0.0).w;
                            }
                            else
                            {
                                _12119 = -1.0;
                            }
                            float _12120;
                            if (_16069 > 0.0)
                            {
                                vec3 _12146 = _12132 + (_10585 * _16069);
                                vec3 _12299 = vec3(_12146.xzy);
                                vec3 _12301;
                                do
                                {
                                    vec3 _12305 = abs(_12299);
                                    float _12306 = _12305.x;
                                    float _12307 = _12305.y;
                                    float _12310 = max(_12306, max(_12307, _12305.z));
                                    vec3 _12312 = _12299 / vec3(_12310);
                                    vec3 _12327 = (((min(floor(((_12312 * 0.5) + vec3(0.5)) * _12268), vec3(_12268 - 1.0)) + vec3(0.5)) / vec3(_12268)) * 2.0) - vec3(1.0);
                                    if (_12306 >= _12310)
                                    {
                                        _12301 = vec3(_12312.x, _12327.yz);
                                        break;
                                    }
                                    if (_12307 >= _12310)
                                    {
                                        _12301 = vec3(_12327.x, _12312.y, _12327.z);
                                        break;
                                    }
                                    _12301 = vec3(_12327.xy, _12312.z);
                                    break;
                                } while(false);
                                _12119 = _16069;
                                _12120 = length(_12146) - textureLod(tex10, _12301, 0.0).w;
                            }
                            else
                            {
                                float _12143 = _12119;
                                _12119 = 0.0;
                                _12120 = _12143;
                            }
                            int _12121 = 1;
                            bool _12122;
                            float _12127;
                            vec3 _12365;
                            vec3 _12429;
                            for (;;)
                            {
                                bool _12151_ladder_break = false;
                                do
                                {
                                    if (!(_12121 <= 12))
                                    {
                                        _12151_ladder_break = true;
                                        break;
                                    }
                                    float _12160 = float(_12121) * 0.07916666567325592041015625;
                                    float _12163 = (_12134 * _12160) / (1.0 - _12160);
                                    if (_12163 <= _12119)
                                    {
                                        break;
                                    }
                                    vec3 _12169 = _12132 + (_10585 * _12163);
                                    vec3 _12363 = vec3(_12169.xzy);
                                    do
                                    {
                                        vec3 _12369 = abs(_12363);
                                        float _12370 = _12369.x;
                                        float _12371 = _12369.y;
                                        float _12374 = max(_12370, max(_12371, _12369.z));
                                        vec3 _12376 = _12363 / vec3(_12374);
                                        vec3 _12391 = (((min(floor(((_12376 * 0.5) + vec3(0.5)) * _12268), vec3(_12268 - 1.0)) + vec3(0.5)) / vec3(_12268)) * 2.0) - vec3(1.0);
                                        if (_12370 >= _12374)
                                        {
                                            _12365 = vec3(_12376.x, _12391.yz);
                                            break;
                                        }
                                        if (_12371 >= _12374)
                                        {
                                            _12365 = vec3(_12391.x, _12376.y, _12391.z);
                                            break;
                                        }
                                        _12365 = vec3(_12391.xy, _12376.z);
                                        break;
                                    } while(false);
                                    float _12357 = length(_12169) - textureLod(tex10, _12365, 0.0).w;
                                    if (_12357 >= 0.0)
                                    {
                                        _12122 = _12120 < 0.0;
                                    }
                                    else
                                    {
                                        _12122 = false;
                                    }
                                    if (_12122)
                                    {
                                        float _12123 = _12119;
                                        float _12124 = _12163;
                                        float _12125 = _12357;
                                        int _12126 = 0;
                                        for (;;)
                                        {
                                            if (!(_12126 < 5))
                                            {
                                                break;
                                            }
                                            float _12189 = _12124;
                                            float _12191 = (_12123 + _12189) * 0.5;
                                            vec3 _12193 = _12132 + (_10585 * _12191);
                                            vec3 _12427 = vec3(_12193.xzy);
                                            do
                                            {
                                                vec3 _12433 = abs(_12427);
                                                float _12434 = _12433.x;
                                                float _12435 = _12433.y;
                                                float _12438 = max(_12434, max(_12435, _12433.z));
                                                vec3 _12440 = _12427 / vec3(_12438);
                                                vec3 _12455 = (((min(floor(((_12440 * 0.5) + vec3(0.5)) * _12268), vec3(_12268 - 1.0)) + vec3(0.5)) / vec3(_12268)) * 2.0) - vec3(1.0);
                                                if (_12434 >= _12438)
                                                {
                                                    _12429 = vec3(_12440.x, _12455.yz);
                                                    break;
                                                }
                                                if (_12435 >= _12438)
                                                {
                                                    _12429 = vec3(_12455.x, _12440.y, _12455.z);
                                                    break;
                                                }
                                                _12429 = vec3(_12455.xy, _12440.z);
                                                break;
                                            } while(false);
                                            float _12421 = length(_12193) - textureLod(tex10, _12429, 0.0).w;
                                            if (_12421 >= 0.0)
                                            {
                                                _12124 = _12191;
                                                _12125 = _12421;
                                            }
                                            else
                                            {
                                                _12123 = _12191;
                                            }
                                            _12126++;
                                            continue;
                                        }
                                        vec3 _12207 = _12132 + (_10585 * _12124);
                                        if (_12125 <= ((0.5 + ((length(_12207) * 12.0) / _12268)) + (_12124 - _12123)))
                                        {
                                            vec3 _12222 = _12132 + (_10585 * _12123);
                                            float _12484 = length(_12222) - textureLod(tex10, vec3(_12222.xzy), 0.0).w;
                                            float _12499 = length(_12207) - textureLod(tex10, vec3(_12207.xzy), 0.0).w;
                                            if (_12499 > _12484)
                                            {
                                                _12127 = max(_12123 + ((_12124 - _12123) * clamp((-_12484) / (_12499 - _12484), -1.0, 2.0)), 0.5 * _12124);
                                            }
                                            else
                                            {
                                                _12127 = _12124;
                                            }
                                            _11943 = _12132 + (_10585 * _12127);
                                            _12117 = true;
                                            _12118 = true;
                                            _12151_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _12119 = _12163;
                                    _12120 = _12357;
                                    break;
                                } while(false);
                                if (_12151_ladder_break)
                                {
                                    break;
                                }
                                _12121++;
                                continue;
                            }
                            if (_12117)
                            {
                                break;
                            }
                            _12117 = true;
                            _12118 = false;
                            break;
                        } while(false);
                        if (_12118)
                        {
                            vec3 _11973 = normalize(_11943);
                            _16044 = _11973;
                            _16031 = _11973;
                            _16032 = _16045;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16045 = true;
                            vec3 _12507;
                            do
                            {
                                vec3 _12511 = _10841 - SceneWater_1.gWaterFarProbe.xyz;
                                float _12512 = dot(_12511, _10585);
                                float _12515 = dot(_12511, _12511) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_12515 >= 0.0)
                                {
                                    _12507 = _10585;
                                    break;
                                }
                                _12507 = normalize(_12511 + (_10585 * ((-_12512) + sqrt(max((_12512 * _12512) - _12515, 0.0)))));
                                break;
                            } while(false);
                            _16044 = _12507;
                        }
                        _16031 = _16044;
                        _16032 = _16045;
                        break;
                    } while(false);
                    vec3 _12535 = vec3(_16031.xzy);
                    float _12550 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _12552;
                    do
                    {
                        if (_16032)
                        {
                            _12552 = textureLod(tex14, _12535, _12550);
                            break;
                        }
                        _12552 = textureLod(tex10, _12535, _12550);
                        break;
                    } while(false);
                    vec3 _10586;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _12572 = vec2(max(_11149, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16004 = _10585;
                        vec3 _16005 = _10618;
                        vec2 _16008 = _12572 * _12572;
                        vec3 _12579 = _10618 - (_10585 * dot(_10618, _10585));
                        float _12580 = length(_12579);
                        vec3 _12567;
                        if (_12580 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_10585.z) < 0.89999997615814208984375)
                            {
                                _12567 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _12567 = vec3(1.0, 0.0, 0.0);
                            }
                            _12567 = normalize(cross(cross(_10585, _12567), _10585));
                        }
                        else
                        {
                            _12567 = _12579 / vec3(_12580);
                        }
                        vec3 _12601 = cross(_10585, _12567);
                        int _10587 = 0;
                        _10586 = _12552.xyz;
                        vec3 _12611;
                        bool _12612;
                        vec3 _12613;
                        for (;;)
                        {
                            if (!(_10587 < 32))
                            {
                                break;
                            }
                            if (_10587 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _12618 = SceneWater_1.gWaterLights.data[_10587].xyz - _10841;
                                float _12619 = length(_12618);
                                if (_12619 < 0.00999999977648258209228515625)
                                {
                                    _12611 = vec3(0.0);
                                    break;
                                }
                                vec3 _12624 = _12618 / vec3(_12619);
                                float _12626 = dot(_12624, _16004);
                                float _12630 = clamp(dot(_12624, _16005) * 20.0, 0.0, 1.0);
                                if (_12626 < 0.001000000047497451305389404296875)
                                {
                                    _12612 = true;
                                }
                                else
                                {
                                    _12612 = _12630 <= 0.0;
                                }
                                if (_12612)
                                {
                                    _12611 = vec3(0.0);
                                    break;
                                }
                                float _12642 = atan(SceneWater_1.gWaterLights.data[_10587].w / max(_12619, 5.0));
                                float _12643 = _12642 * _12642;
                                vec2 _12646 = _16008 + vec2(_12643);
                                vec2 _12653 = vec2(dot(_12624, _12601), dot(_12624, _12567)) / vec2(_12626);
                                float _12654 = _12653.x;
                                float _12656 = _12646.x;
                                float _12659 = _12653.y;
                                float _12661 = _12646.y;
                                float _12663 = (1.0 + ((_12654 * _12654) / _12656)) + ((_12659 * _12659) / _12661);
                                vec3 _12674 = SceneWater_1.gWaterLightColors.data[_10587].xyz * ((_12643 * _12630) / (((((sqrt(_12656 * _12661) * _12663) * _12663) * _12626) * _12626) * _12626));
                                if (max(_12674.x, max(_12674.y, _12674.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _12611 = vec3(0.0);
                                    break;
                                }
                                vec3 _12683 = SceneWater_1.gWaterLights.data[_10587].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _12684 = length(_12683);
                                if (_12684 > 0.00999999977648258209228515625)
                                {
                                    _12613 = _12674 * clamp(((textureLod(tex10, vec3((_12683 / vec3(_12684)).xzy), 0.0).w - _12684) / max(SceneWater_1.gWaterLightColors.data[_10587].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _12613 = _12674;
                                }
                                _12611 = _12613;
                                break;
                            } while(false);
                            _10587++;
                            _10586 += _12611;
                            continue;
                        }
                    }
                    else
                    {
                        _10586 = _12552.xyz;
                    }
                    vec4 _12731;
                    do
                    {
                        if (_16068 <= 0.0)
                        {
                            _12731 = vec4(0.0);
                            break;
                        }
                        float _12748 = ((_11149 * SceneWater_1.gWaterSsr.fade.y) * _16067) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16066, 0.0500000007450580596923828125)));
                        vec3 _12732;
                        if (false)
                        {
                            float _12764 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _12773 = clamp(log2(max(max(_12748, _12748 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _12733 = 0;
                            _12732 = vec3(0.0);
                            vec3 _13030;
                            float _13185;
                            float _13202;
                            float _13219;
                            for (;;)
                            {
                                if (!(_12733 < 4))
                                {
                                    break;
                                }
                                vec2 _12794 = vec2(_16065.x, clamp(_16065.y + ((((float(_12733) + _11255) * 0.5) - 1.0) * _12748), SceneWater_1.gWaterSsr.viewport.y, _12764));
                                _13029 = false;
                                do
                                {
                                    float _13043 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16066, 0.0500000007450580596923828125)));
                                    vec2 _13046 = _12794 / SceneWater_1.gWaterSsr.target.xy;
                                    int _13031 = 0;
                                    float _13032 = _12773;
                                    float _13033 = 1.0;
                                    vec3 _13034 = vec3(0.0);
                                    vec2 _13048 = _12794 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_13031 < 8))
                                        {
                                            break;
                                        }
                                        if (_13032 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _13062 = _13032;
                                        vec4 _13063 = textureLod(tex11, _13046, _13062);
                                        float _13190 = (0.25 + (0.0500000007450580596923828125 * _16066)) + (exp2(_13062) * _13043);
                                        float _13192 = abs(_13063.w - _16066);
                                        if (_13192 < (2.0 * _13190))
                                        {
                                            _13185 = clamp(2.0 - (_13192 / _13190), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _13185 = 0.0;
                                        }
                                        float _13070 = _13033;
                                        float _13071 = _13185 * _13070;
                                        vec3 _13075 = _13034 + (_13063.xyz * _13071);
                                        float _13077 = _13070 - _13071;
                                        if (_13077 <= 0.001000000047497451305389404296875)
                                        {
                                            _13029 = true;
                                            _13030 = _13075;
                                            break;
                                        }
                                        _13031++;
                                        _13032 -= 1.0;
                                        _13033 = _13077;
                                        _13034 = _13075;
                                        continue;
                                    }
                                    if (_13029)
                                    {
                                        break;
                                    }
                                    vec4 _13092 = textureLod(tex11, _13046, 0.0);
                                    vec4 _13035 = _13092;
                                    float _13207 = (0.25 + (0.0500000007450580596923828125 * _16066)) + _13043;
                                    float _13209 = abs(_13092.w - _16066);
                                    if (_13209 < (2.0 * _13207))
                                    {
                                        _13202 = clamp(2.0 - (_13209 / _13207), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13202 = 0.0;
                                    }
                                    if (_13202 < 1.0)
                                    {
                                        vec2 _13098 = floor(_13048);
                                        vec2 _13099 = _13048 - _13098;
                                        int _13036 = 0;
                                        vec3 _13038 = vec3(0.0);
                                        float _13037 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_13036 < 4))
                                            {
                                                break;
                                            }
                                            int _13108 = _13036;
                                            vec2 _13114 = vec2(float(_13108 & 1), float(_13108 >> 1));
                                            vec2 _13117 = (_13098 + _13114) + vec2(0.5);
                                            vec4 _13125 = texelFetch(tex11, ivec2(int(_13117.x), int(_13117.y)), 0);
                                            vec2 _13129 = mix(vec2(1.0) - _13099, _13099, _13114);
                                            float _13224 = (0.25 + (0.0500000007450580596923828125 * _16066)) + _13043;
                                            float _13226 = abs(_13125.w - _16066);
                                            if (_13226 < (2.0 * _13224))
                                            {
                                                _13219 = clamp(2.0 - (_13226 / _13224), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _13219 = 0.0;
                                            }
                                            float _13135 = (_13129.x * _13129.y) * _13219;
                                            _13036++;
                                            _13038 += (_13125.xyz * _13135);
                                            _13037 += _13135;
                                            continue;
                                        }
                                        if (_13037 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _13155 = _13035;
                                            vec3 _13158 = mix(_13038 / vec3(_13037), _13155.xyz, vec3(_13202));
                                            vec4 _16915 = _13155;
                                            _16915.x = _13158.x;
                                            _16915.y = _13158.y;
                                            _16915.z = _13158.z;
                                            _13035 = _16915;
                                        }
                                    }
                                    _13029 = true;
                                    _13030 = _13034 + (_13035.xyz * _13033);
                                    break;
                                } while(false);
                                _12733++;
                                _12732 += _13030;
                                continue;
                            }
                            _12732 *= vec3(0.25);
                        }
                        else
                        {
                            _12822 = false;
                            vec3 _12823;
                            do
                            {
                                float _12836 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16066, 0.0500000007450580596923828125)));
                                vec2 _12839 = _16065 / SceneWater_1.gWaterSsr.target.xy;
                                int _12824 = 0;
                                float _12825 = clamp(log2(max(_12748, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _12826 = 1.0;
                                vec3 _12827 = vec3(0.0);
                                vec2 _12841 = _16065 - vec2(0.5);
                                float _12978;
                                for (;;)
                                {
                                    if (!(_12824 < 8))
                                    {
                                        break;
                                    }
                                    if (_12825 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _12855 = _12825;
                                    vec4 _12856 = textureLod(tex11, _12839, _12855);
                                    float _12983 = (0.25 + (0.0500000007450580596923828125 * _16066)) + (exp2(_12855) * _12836);
                                    float _12985 = abs(_12856.w - _16066);
                                    if (_12985 < (2.0 * _12983))
                                    {
                                        _12978 = clamp(2.0 - (_12985 / _12983), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12978 = 0.0;
                                    }
                                    float _12863 = _12826;
                                    float _12864 = _12978 * _12863;
                                    vec3 _12868 = _12827 + (_12856.xyz * _12864);
                                    float _12870 = _12863 - _12864;
                                    if (_12870 <= 0.001000000047497451305389404296875)
                                    {
                                        _12822 = true;
                                        _12823 = _12868;
                                        break;
                                    }
                                    _12824++;
                                    _12825 -= 1.0;
                                    _12826 = _12870;
                                    _12827 = _12868;
                                    continue;
                                }
                                if (_12822)
                                {
                                    break;
                                }
                                vec4 _12885 = textureLod(tex11, _12839, 0.0);
                                vec4 _12828 = _12885;
                                float _13000 = (0.25 + (0.0500000007450580596923828125 * _16066)) + _12836;
                                float _13002 = abs(_12885.w - _16066);
                                float _12995;
                                if (_13002 < (2.0 * _13000))
                                {
                                    _12995 = clamp(2.0 - (_13002 / _13000), 0.0, 1.0);
                                }
                                else
                                {
                                    _12995 = 0.0;
                                }
                                if (_12995 < 1.0)
                                {
                                    vec2 _12891 = floor(_12841);
                                    vec2 _12892 = _12841 - _12891;
                                    int _12829 = 0;
                                    vec3 _12831 = vec3(0.0);
                                    float _12830 = 0.0;
                                    float _13012;
                                    for (;;)
                                    {
                                        if (!(_12829 < 4))
                                        {
                                            break;
                                        }
                                        int _12901 = _12829;
                                        vec2 _12907 = vec2(float(_12901 & 1), float(_12901 >> 1));
                                        vec2 _12910 = (_12891 + _12907) + vec2(0.5);
                                        vec4 _12918 = texelFetch(tex11, ivec2(int(_12910.x), int(_12910.y)), 0);
                                        vec2 _12922 = mix(vec2(1.0) - _12892, _12892, _12907);
                                        float _13017 = (0.25 + (0.0500000007450580596923828125 * _16066)) + _12836;
                                        float _13019 = abs(_12918.w - _16066);
                                        if (_13019 < (2.0 * _13017))
                                        {
                                            _13012 = clamp(2.0 - (_13019 / _13017), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _13012 = 0.0;
                                        }
                                        float _12928 = (_12922.x * _12922.y) * _13012;
                                        _12829++;
                                        _12831 += (_12918.xyz * _12928);
                                        _12830 += _12928;
                                        continue;
                                    }
                                    if (_12830 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _12948 = _12828;
                                        vec3 _12951 = mix(_12831 / vec3(_12830), _12948.xyz, vec3(_12995));
                                        vec4 _16909 = _12948;
                                        _16909.x = _12951.x;
                                        _16909.y = _12951.y;
                                        _16909.z = _12951.z;
                                        _12828 = _16909;
                                    }
                                }
                                _12822 = true;
                                _12823 = _12827 + (_12828.xyz * _12826);
                                break;
                            } while(false);
                            _12732 = _12823;
                        }
                        _12731 = vec4(_12732, _16068);
                        break;
                    } while(false);
                    vec3 _13255;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _13255 = _12731.xyz * _12731.w;
                            break;
                        }
                        _13255 = mix(_10586, _12731.xyz, vec3(_12731.w));
                        break;
                    } while(false);
                    float _10749 = 1.0 - clamp(dot(_10639, _10610), 0.0, 1.0);
                    float _10750 = _10749 * _10749;
                    float _10588;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _10588 = 1.0;
                    }
                    else
                    {
                        _10588 = _4029.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _10750) * _10750) * _10749), SceneWater_1.gWaterParams.y);
                    }
                    _4030 = max(_13255 - vec3(1.0), vec3(0.0)) * _10588;
                    vec3 _13311 = clamp(_13255, vec3(0.0), vec3(1.0));
                    vec3 _13279 = _13311 * 12.9200000762939453125;
                    vec3 _13283 = (pow(_13311, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _13273;
                    if (_13311.x <= 0.003130800090730190277099609375)
                    {
                        _13273 = _13279.x;
                    }
                    else
                    {
                        _13273 = _13283.x;
                    }
                    float _13274;
                    if (_13311.y <= 0.003130800090730190277099609375)
                    {
                        _13274 = _13279.y;
                    }
                    else
                    {
                        _13274 = _13283.y;
                    }
                    float _13275;
                    if (_13311.z <= 0.003130800090730190277099609375)
                    {
                        _13275 = _13279.z;
                    }
                    else
                    {
                        _13275 = _13283.z;
                    }
                    _4029 = vec4(vec3(_13273, _13274, _13275), _10588);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _4021 = _4003;
    }
    else
    {
        _4021 = vDiffuse;
    }
    vec4 _13312;
    if (STAGES > 0)
    {
        int _13352 = S0_COLOR_ARG1 & 15;
        vec4 _13349;
        if (_13352 == 0)
        {
            _13349 = _4021;
        }
        else
        {
            if (_13352 == 2)
            {
                _13349 = _4553;
            }
            else
            {
                if (_13352 == 3)
                {
                    _13349 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13349 = _4021;
                }
            }
        }
        int _13369 = S0_COLOR_ARG2 & 15;
        vec4 _13366;
        if (_13369 == 0)
        {
            _13366 = _4021;
        }
        else
        {
            if (_13369 == 2)
            {
                _13366 = _4553;
            }
            else
            {
                if (_13369 == 3)
                {
                    _13366 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13366 = _4021;
                }
            }
        }
        vec4 _13383;
        if (S0_COLOR_OP == 2)
        {
            _13383 = _13349;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _13383 = _13366;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _13383 = _13349 * _13366;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _13383 = (_13349 * _13366) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _13383 = _13349 + _13366;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _13383 = mix(_13366, _13349, vec4(_4553.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _13383 = mix(_13366, _13349, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _13383 = mix(_13366, _13349, vec4(_4021.w));
                                    }
                                    else
                                    {
                                        _13383 = _4021;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13435 = S0_ALPHA_ARG1 & 15;
        vec4 _13432;
        if (_13435 == 0)
        {
            _13432 = _4021;
        }
        else
        {
            if (_13435 == 2)
            {
                _13432 = _4553;
            }
            else
            {
                if (_13435 == 3)
                {
                    _13432 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13432 = _4021;
                }
            }
        }
        int _13452 = S0_ALPHA_ARG2 & 15;
        vec4 _13449;
        if (_13452 == 0)
        {
            _13449 = _4021;
        }
        else
        {
            if (_13452 == 2)
            {
                _13449 = _4553;
            }
            else
            {
                if (_13452 == 3)
                {
                    _13449 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13449 = _4021;
                }
            }
        }
        vec4 _13466;
        if (S0_ALPHA_OP == 2)
        {
            _13466 = _13432;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _13466 = _13449;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _13466 = _13432 * _13449;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _13466 = (_13432 * _13449) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _13466 = _13432 + _13449;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _13466 = mix(_13449, _13432, vec4(_4553.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _13466 = mix(_13449, _13432, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _13466 = mix(_13449, _13432, vec4(_4021.w));
                                    }
                                    else
                                    {
                                        _13466 = _4021;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13312 = vec4(_13383.xyz, _13466.w);
    }
    else
    {
        _13312 = _4021;
    }
    if (STAGES > 1)
    {
        int _13529 = S1_COLOR_ARG1 & 15;
        vec4 _13526;
        if (_13529 == 0)
        {
            _13526 = _4021;
        }
        else
        {
            if (_13529 == 2)
            {
                _13526 = _4027;
            }
            else
            {
                if (_13529 == 3)
                {
                    _13526 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13526 = _13312;
                }
            }
        }
        int _13546 = S1_COLOR_ARG2 & 15;
        vec4 _13543;
        if (_13546 == 0)
        {
            _13543 = _4021;
        }
        else
        {
            if (_13546 == 2)
            {
                _13543 = _4027;
            }
            else
            {
                if (_13546 == 3)
                {
                    _13543 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13543 = _13312;
                }
            }
        }
        vec4 _13560;
        if (S1_COLOR_OP == 2)
        {
            _13560 = _13526;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _13560 = _13543;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _13560 = _13526 * _13543;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _13560 = (_13526 * _13543) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _13560 = _13526 + _13543;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _13560 = mix(_13543, _13526, vec4(_4027.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _13560 = mix(_13543, _13526, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _13560 = mix(_13543, _13526, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13560 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13612 = S1_ALPHA_ARG1 & 15;
        vec4 _13609;
        if (_13612 == 0)
        {
            _13609 = _4021;
        }
        else
        {
            if (_13612 == 2)
            {
                _13609 = _4027;
            }
            else
            {
                if (_13612 == 3)
                {
                    _13609 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13609 = _13312;
                }
            }
        }
        int _13629 = S1_ALPHA_ARG2 & 15;
        vec4 _13626;
        if (_13629 == 0)
        {
            _13626 = _4021;
        }
        else
        {
            if (_13629 == 2)
            {
                _13626 = _4027;
            }
            else
            {
                if (_13629 == 3)
                {
                    _13626 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13626 = _13312;
                }
            }
        }
        vec4 _13643;
        if (S1_ALPHA_OP == 2)
        {
            _13643 = _13609;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _13643 = _13626;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _13643 = _13609 * _13626;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _13643 = (_13609 * _13626) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _13643 = _13609 + _13626;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _13643 = mix(_13626, _13609, vec4(_4027.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _13643 = mix(_13626, _13609, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _13643 = mix(_13626, _13609, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13643 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13312 = vec4(_13560.xyz, _13643.w);
    }
    if (STAGES > 2)
    {
        int _13706 = S2_COLOR_ARG1 & 15;
        vec4 _13703;
        if (_13706 == 0)
        {
            _13703 = _4021;
        }
        else
        {
            if (_13706 == 2)
            {
                _13703 = _4028;
            }
            else
            {
                if (_13706 == 3)
                {
                    _13703 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13703 = _13312;
                }
            }
        }
        int _13723 = S2_COLOR_ARG2 & 15;
        vec4 _13720;
        if (_13723 == 0)
        {
            _13720 = _4021;
        }
        else
        {
            if (_13723 == 2)
            {
                _13720 = _4028;
            }
            else
            {
                if (_13723 == 3)
                {
                    _13720 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13720 = _13312;
                }
            }
        }
        vec4 _13737;
        if (S2_COLOR_OP == 2)
        {
            _13737 = _13703;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _13737 = _13720;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _13737 = _13703 * _13720;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _13737 = (_13703 * _13720) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _13737 = _13703 + _13720;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _13737 = mix(_13720, _13703, vec4(_4028.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _13737 = mix(_13720, _13703, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _13737 = mix(_13720, _13703, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13737 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13789 = S2_ALPHA_ARG1 & 15;
        vec4 _13786;
        if (_13789 == 0)
        {
            _13786 = _4021;
        }
        else
        {
            if (_13789 == 2)
            {
                _13786 = _4028;
            }
            else
            {
                if (_13789 == 3)
                {
                    _13786 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13786 = _13312;
                }
            }
        }
        int _13806 = S2_ALPHA_ARG2 & 15;
        vec4 _13803;
        if (_13806 == 0)
        {
            _13803 = _4021;
        }
        else
        {
            if (_13806 == 2)
            {
                _13803 = _4028;
            }
            else
            {
                if (_13806 == 3)
                {
                    _13803 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13803 = _13312;
                }
            }
        }
        vec4 _13820;
        if (S2_ALPHA_OP == 2)
        {
            _13820 = _13786;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _13820 = _13803;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _13820 = _13786 * _13803;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _13820 = (_13786 * _13803) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _13820 = _13786 + _13803;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _13820 = mix(_13803, _13786, vec4(_4028.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _13820 = mix(_13803, _13786, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _13820 = mix(_13803, _13786, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13820 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13312 = vec4(_13737.xyz, _13820.w);
    }
    if (STAGES > 3)
    {
        int _13883 = S3_COLOR_ARG1 & 15;
        vec4 _13880;
        if (_13883 == 0)
        {
            _13880 = _4021;
        }
        else
        {
            if (_13883 == 2)
            {
                _13880 = _4029;
            }
            else
            {
                if (_13883 == 3)
                {
                    _13880 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13880 = _13312;
                }
            }
        }
        int _13900 = S3_COLOR_ARG2 & 15;
        vec4 _13897;
        if (_13900 == 0)
        {
            _13897 = _4021;
        }
        else
        {
            if (_13900 == 2)
            {
                _13897 = _4029;
            }
            else
            {
                if (_13900 == 3)
                {
                    _13897 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13897 = _13312;
                }
            }
        }
        vec4 _13914;
        if (S3_COLOR_OP == 2)
        {
            _13914 = _13880;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _13914 = _13897;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _13914 = _13880 * _13897;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _13914 = (_13880 * _13897) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _13914 = _13880 + _13897;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _13914 = mix(_13897, _13880, vec4(_4029.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _13914 = mix(_13897, _13880, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _13914 = mix(_13897, _13880, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13914 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13966 = S3_ALPHA_ARG1 & 15;
        vec4 _13963;
        if (_13966 == 0)
        {
            _13963 = _4021;
        }
        else
        {
            if (_13966 == 2)
            {
                _13963 = _4029;
            }
            else
            {
                if (_13966 == 3)
                {
                    _13963 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13963 = _13312;
                }
            }
        }
        int _13983 = S3_ALPHA_ARG2 & 15;
        vec4 _13980;
        if (_13983 == 0)
        {
            _13980 = _4021;
        }
        else
        {
            if (_13983 == 2)
            {
                _13980 = _4029;
            }
            else
            {
                if (_13983 == 3)
                {
                    _13980 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13980 = _13312;
                }
            }
        }
        vec4 _13997;
        if (S3_ALPHA_OP == 2)
        {
            _13997 = _13963;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _13997 = _13980;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _13997 = _13963 * _13980;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _13997 = (_13963 * _13980) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _13997 = _13963 + _13980;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _13997 = mix(_13980, _13963, vec4(_4029.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _13997 = mix(_13980, _13963, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _13997 = mix(_13980, _13963, vec4(_13312.w));
                                    }
                                    else
                                    {
                                        _13997 = _13312;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13312 = vec4(_13914.xyz, _13997.w);
    }
    vec4 _16741 = _13312;
    vec4 _16742 = _13312;
    vec4 _16743 = _13312;
    vec3 _16744 = _4030;
    if (lit)
    {
        vec4 _4242 = vec4(0.0, 0.0, 0.0, _4003.w);
        vec4 _14046;
        if (STAGES > 0)
        {
            int _14086 = S0_COLOR_ARG1 & 15;
            vec4 _14083;
            if (_14086 == 0)
            {
                _14083 = _4242;
            }
            else
            {
                if (_14086 == 2)
                {
                    _14083 = _4553;
                }
                else
                {
                    if (_14086 == 3)
                    {
                        _14083 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14083 = _4242;
                    }
                }
            }
            int _14103 = S0_COLOR_ARG2 & 15;
            vec4 _14100;
            if (_14103 == 0)
            {
                _14100 = _4242;
            }
            else
            {
                if (_14103 == 2)
                {
                    _14100 = _4553;
                }
                else
                {
                    if (_14103 == 3)
                    {
                        _14100 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14100 = _4242;
                    }
                }
            }
            vec4 _14117;
            if (S0_COLOR_OP == 2)
            {
                _14117 = _14083;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14117 = _14100;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14117 = _14083 * _14100;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14117 = (_14083 * _14100) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14117 = _14083 + _14100;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14117 = mix(_14100, _14083, vec4(_4553.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14117 = mix(_14100, _14083, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14117 = mix(_14100, _14083, vec4(_4003.w));
                                        }
                                        else
                                        {
                                            _14117 = _4242;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14169 = S0_ALPHA_ARG1 & 15;
            vec4 _14166;
            if (_14169 == 0)
            {
                _14166 = _4242;
            }
            else
            {
                if (_14169 == 2)
                {
                    _14166 = _4553;
                }
                else
                {
                    if (_14169 == 3)
                    {
                        _14166 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14166 = _4242;
                    }
                }
            }
            int _14186 = S0_ALPHA_ARG2 & 15;
            vec4 _14183;
            if (_14186 == 0)
            {
                _14183 = _4242;
            }
            else
            {
                if (_14186 == 2)
                {
                    _14183 = _4553;
                }
                else
                {
                    if (_14186 == 3)
                    {
                        _14183 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14183 = _4242;
                    }
                }
            }
            vec4 _14200;
            if (S0_ALPHA_OP == 2)
            {
                _14200 = _14166;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14200 = _14183;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14200 = _14166 * _14183;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14200 = (_14166 * _14183) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14200 = _14166 + _14183;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14200 = mix(_14183, _14166, vec4(_4553.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14200 = mix(_14183, _14166, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14200 = mix(_14183, _14166, vec4(_4003.w));
                                        }
                                        else
                                        {
                                            _14200 = _4242;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14046 = vec4(_14117.xyz, _14200.w);
        }
        else
        {
            _14046 = _4242;
        }
        if (STAGES > 1)
        {
            int _14263 = S1_COLOR_ARG1 & 15;
            vec4 _14260;
            if (_14263 == 0)
            {
                _14260 = _4242;
            }
            else
            {
                if (_14263 == 2)
                {
                    _14260 = _4027;
                }
                else
                {
                    if (_14263 == 3)
                    {
                        _14260 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14260 = _14046;
                    }
                }
            }
            int _14280 = S1_COLOR_ARG2 & 15;
            vec4 _14277;
            if (_14280 == 0)
            {
                _14277 = _4242;
            }
            else
            {
                if (_14280 == 2)
                {
                    _14277 = _4027;
                }
                else
                {
                    if (_14280 == 3)
                    {
                        _14277 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14277 = _14046;
                    }
                }
            }
            vec4 _14294;
            if (S1_COLOR_OP == 2)
            {
                _14294 = _14260;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14294 = _14277;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14294 = _14260 * _14277;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14294 = (_14260 * _14277) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14294 = _14260 + _14277;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14294 = mix(_14277, _14260, vec4(_4027.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14294 = mix(_14277, _14260, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14294 = mix(_14277, _14260, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14294 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14346 = S1_ALPHA_ARG1 & 15;
            vec4 _14343;
            if (_14346 == 0)
            {
                _14343 = _4242;
            }
            else
            {
                if (_14346 == 2)
                {
                    _14343 = _4027;
                }
                else
                {
                    if (_14346 == 3)
                    {
                        _14343 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14343 = _14046;
                    }
                }
            }
            int _14363 = S1_ALPHA_ARG2 & 15;
            vec4 _14360;
            if (_14363 == 0)
            {
                _14360 = _4242;
            }
            else
            {
                if (_14363 == 2)
                {
                    _14360 = _4027;
                }
                else
                {
                    if (_14363 == 3)
                    {
                        _14360 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14360 = _14046;
                    }
                }
            }
            vec4 _14377;
            if (S1_ALPHA_OP == 2)
            {
                _14377 = _14343;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14377 = _14360;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14377 = _14343 * _14360;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14377 = (_14343 * _14360) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14377 = _14343 + _14360;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14377 = mix(_14360, _14343, vec4(_4027.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14377 = mix(_14360, _14343, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14377 = mix(_14360, _14343, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14377 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14046 = vec4(_14294.xyz, _14377.w);
        }
        if (STAGES > 2)
        {
            int _14440 = S2_COLOR_ARG1 & 15;
            vec4 _14437;
            if (_14440 == 0)
            {
                _14437 = _4242;
            }
            else
            {
                if (_14440 == 2)
                {
                    _14437 = _4028;
                }
                else
                {
                    if (_14440 == 3)
                    {
                        _14437 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14437 = _14046;
                    }
                }
            }
            int _14457 = S2_COLOR_ARG2 & 15;
            vec4 _14454;
            if (_14457 == 0)
            {
                _14454 = _4242;
            }
            else
            {
                if (_14457 == 2)
                {
                    _14454 = _4028;
                }
                else
                {
                    if (_14457 == 3)
                    {
                        _14454 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14454 = _14046;
                    }
                }
            }
            vec4 _14471;
            if (S2_COLOR_OP == 2)
            {
                _14471 = _14437;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _14471 = _14454;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _14471 = _14437 * _14454;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _14471 = (_14437 * _14454) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _14471 = _14437 + _14454;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _14471 = mix(_14454, _14437, vec4(_4028.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _14471 = mix(_14454, _14437, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _14471 = mix(_14454, _14437, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14471 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14523 = S2_ALPHA_ARG1 & 15;
            vec4 _14520;
            if (_14523 == 0)
            {
                _14520 = _4242;
            }
            else
            {
                if (_14523 == 2)
                {
                    _14520 = _4028;
                }
                else
                {
                    if (_14523 == 3)
                    {
                        _14520 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14520 = _14046;
                    }
                }
            }
            int _14540 = S2_ALPHA_ARG2 & 15;
            vec4 _14537;
            if (_14540 == 0)
            {
                _14537 = _4242;
            }
            else
            {
                if (_14540 == 2)
                {
                    _14537 = _4028;
                }
                else
                {
                    if (_14540 == 3)
                    {
                        _14537 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14537 = _14046;
                    }
                }
            }
            vec4 _14554;
            if (S2_ALPHA_OP == 2)
            {
                _14554 = _14520;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _14554 = _14537;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _14554 = _14520 * _14537;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _14554 = (_14520 * _14537) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _14554 = _14520 + _14537;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _14554 = mix(_14537, _14520, vec4(_4028.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _14554 = mix(_14537, _14520, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _14554 = mix(_14537, _14520, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14554 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14046 = vec4(_14471.xyz, _14554.w);
        }
        if (STAGES > 3)
        {
            int _14617 = S3_COLOR_ARG1 & 15;
            vec4 _14614;
            if (_14617 == 0)
            {
                _14614 = _4242;
            }
            else
            {
                if (_14617 == 2)
                {
                    _14614 = _4029;
                }
                else
                {
                    if (_14617 == 3)
                    {
                        _14614 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14614 = _14046;
                    }
                }
            }
            int _14634 = S3_COLOR_ARG2 & 15;
            vec4 _14631;
            if (_14634 == 0)
            {
                _14631 = _4242;
            }
            else
            {
                if (_14634 == 2)
                {
                    _14631 = _4029;
                }
                else
                {
                    if (_14634 == 3)
                    {
                        _14631 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14631 = _14046;
                    }
                }
            }
            vec4 _14648;
            if (S3_COLOR_OP == 2)
            {
                _14648 = _14614;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _14648 = _14631;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _14648 = _14614 * _14631;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _14648 = (_14614 * _14631) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _14648 = _14614 + _14631;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _14648 = mix(_14631, _14614, vec4(_4029.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _14648 = mix(_14631, _14614, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _14648 = mix(_14631, _14614, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14648 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14700 = S3_ALPHA_ARG1 & 15;
            vec4 _14697;
            if (_14700 == 0)
            {
                _14697 = _4242;
            }
            else
            {
                if (_14700 == 2)
                {
                    _14697 = _4029;
                }
                else
                {
                    if (_14700 == 3)
                    {
                        _14697 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14697 = _14046;
                    }
                }
            }
            int _14717 = S3_ALPHA_ARG2 & 15;
            vec4 _14714;
            if (_14717 == 0)
            {
                _14714 = _4242;
            }
            else
            {
                if (_14717 == 2)
                {
                    _14714 = _4029;
                }
                else
                {
                    if (_14717 == 3)
                    {
                        _14714 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14714 = _14046;
                    }
                }
            }
            vec4 _14731;
            if (S3_ALPHA_OP == 2)
            {
                _14731 = _14697;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _14731 = _14714;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _14731 = _14697 * _14714;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _14731 = (_14697 * _14714) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _14731 = _14697 + _14714;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _14731 = mix(_14714, _14697, vec4(_4029.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _14731 = mix(_14714, _14697, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _14731 = mix(_14714, _14697, vec4(_14046.w));
                                        }
                                        else
                                        {
                                            _14731 = _14046;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14046 = vec4(_14648.xyz, _14731.w);
        }
        _16742 = _14046;
        vec4 _14781;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _14781 = vec4(clamp(_4003.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _4003.w);
                break;
            }
            _14781 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _4003.w);
            break;
        } while(false);
        vec4 _14825;
        if (STAGES > 0)
        {
            int _14865 = S0_COLOR_ARG1 & 15;
            vec4 _14862;
            if (_14865 == 0)
            {
                _14862 = _14781;
            }
            else
            {
                if (_14865 == 2)
                {
                    _14862 = _4553;
                }
                else
                {
                    if (_14865 == 3)
                    {
                        _14862 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14862 = _14781;
                    }
                }
            }
            int _14882 = S0_COLOR_ARG2 & 15;
            vec4 _14879;
            if (_14882 == 0)
            {
                _14879 = _14781;
            }
            else
            {
                if (_14882 == 2)
                {
                    _14879 = _4553;
                }
                else
                {
                    if (_14882 == 3)
                    {
                        _14879 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14879 = _14781;
                    }
                }
            }
            vec4 _14896;
            if (S0_COLOR_OP == 2)
            {
                _14896 = _14862;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14896 = _14879;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14896 = _14862 * _14879;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14896 = (_14862 * _14879) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14896 = _14862 + _14879;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14896 = mix(_14879, _14862, vec4(_4553.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14896 = mix(_14879, _14862, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14896 = mix(_14879, _14862, vec4(_14781.w));
                                        }
                                        else
                                        {
                                            _14896 = _14781;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14948 = S0_ALPHA_ARG1 & 15;
            vec4 _14945;
            if (_14948 == 0)
            {
                _14945 = _14781;
            }
            else
            {
                if (_14948 == 2)
                {
                    _14945 = _4553;
                }
                else
                {
                    if (_14948 == 3)
                    {
                        _14945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14945 = _14781;
                    }
                }
            }
            int _14965 = S0_ALPHA_ARG2 & 15;
            vec4 _14962;
            if (_14965 == 0)
            {
                _14962 = _14781;
            }
            else
            {
                if (_14965 == 2)
                {
                    _14962 = _4553;
                }
                else
                {
                    if (_14965 == 3)
                    {
                        _14962 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14962 = _14781;
                    }
                }
            }
            vec4 _14979;
            if (S0_ALPHA_OP == 2)
            {
                _14979 = _14945;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14979 = _14962;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14979 = _14945 * _14962;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14979 = (_14945 * _14962) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14979 = _14945 + _14962;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14979 = mix(_14962, _14945, vec4(_4553.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14979 = mix(_14962, _14945, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14979 = mix(_14962, _14945, vec4(_14781.w));
                                        }
                                        else
                                        {
                                            _14979 = _14781;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14825 = vec4(_14896.xyz, _14979.w);
        }
        else
        {
            _14825 = _14781;
        }
        if (STAGES > 1)
        {
            int _15042 = S1_COLOR_ARG1 & 15;
            vec4 _15039;
            if (_15042 == 0)
            {
                _15039 = _14781;
            }
            else
            {
                if (_15042 == 2)
                {
                    _15039 = _4027;
                }
                else
                {
                    if (_15042 == 3)
                    {
                        _15039 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15039 = _14825;
                    }
                }
            }
            int _15059 = S1_COLOR_ARG2 & 15;
            vec4 _15056;
            if (_15059 == 0)
            {
                _15056 = _14781;
            }
            else
            {
                if (_15059 == 2)
                {
                    _15056 = _4027;
                }
                else
                {
                    if (_15059 == 3)
                    {
                        _15056 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15056 = _14825;
                    }
                }
            }
            vec4 _15073;
            if (S1_COLOR_OP == 2)
            {
                _15073 = _15039;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15073 = _15056;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15073 = _15039 * _15056;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15073 = (_15039 * _15056) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15073 = _15039 + _15056;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15073 = mix(_15056, _15039, vec4(_4027.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15073 = mix(_15056, _15039, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15073 = mix(_15056, _15039, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15073 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15125 = S1_ALPHA_ARG1 & 15;
            vec4 _15122;
            if (_15125 == 0)
            {
                _15122 = _14781;
            }
            else
            {
                if (_15125 == 2)
                {
                    _15122 = _4027;
                }
                else
                {
                    if (_15125 == 3)
                    {
                        _15122 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15122 = _14825;
                    }
                }
            }
            int _15142 = S1_ALPHA_ARG2 & 15;
            vec4 _15139;
            if (_15142 == 0)
            {
                _15139 = _14781;
            }
            else
            {
                if (_15142 == 2)
                {
                    _15139 = _4027;
                }
                else
                {
                    if (_15142 == 3)
                    {
                        _15139 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15139 = _14825;
                    }
                }
            }
            vec4 _15156;
            if (S1_ALPHA_OP == 2)
            {
                _15156 = _15122;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15156 = _15139;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15156 = _15122 * _15139;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15156 = (_15122 * _15139) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15156 = _15122 + _15139;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15156 = mix(_15139, _15122, vec4(_4027.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15156 = mix(_15139, _15122, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15156 = mix(_15139, _15122, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15156 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14825 = vec4(_15073.xyz, _15156.w);
        }
        if (STAGES > 2)
        {
            int _15219 = S2_COLOR_ARG1 & 15;
            vec4 _15216;
            if (_15219 == 0)
            {
                _15216 = _14781;
            }
            else
            {
                if (_15219 == 2)
                {
                    _15216 = _4028;
                }
                else
                {
                    if (_15219 == 3)
                    {
                        _15216 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15216 = _14825;
                    }
                }
            }
            int _15236 = S2_COLOR_ARG2 & 15;
            vec4 _15233;
            if (_15236 == 0)
            {
                _15233 = _14781;
            }
            else
            {
                if (_15236 == 2)
                {
                    _15233 = _4028;
                }
                else
                {
                    if (_15236 == 3)
                    {
                        _15233 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15233 = _14825;
                    }
                }
            }
            vec4 _15250;
            if (S2_COLOR_OP == 2)
            {
                _15250 = _15216;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15250 = _15233;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15250 = _15216 * _15233;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15250 = (_15216 * _15233) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15250 = _15216 + _15233;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15250 = mix(_15233, _15216, vec4(_4028.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15250 = mix(_15233, _15216, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15250 = mix(_15233, _15216, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15250 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15302 = S2_ALPHA_ARG1 & 15;
            vec4 _15299;
            if (_15302 == 0)
            {
                _15299 = _14781;
            }
            else
            {
                if (_15302 == 2)
                {
                    _15299 = _4028;
                }
                else
                {
                    if (_15302 == 3)
                    {
                        _15299 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15299 = _14825;
                    }
                }
            }
            int _15319 = S2_ALPHA_ARG2 & 15;
            vec4 _15316;
            if (_15319 == 0)
            {
                _15316 = _14781;
            }
            else
            {
                if (_15319 == 2)
                {
                    _15316 = _4028;
                }
                else
                {
                    if (_15319 == 3)
                    {
                        _15316 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15316 = _14825;
                    }
                }
            }
            vec4 _15333;
            if (S2_ALPHA_OP == 2)
            {
                _15333 = _15299;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15333 = _15316;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15333 = _15299 * _15316;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15333 = (_15299 * _15316) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15333 = _15299 + _15316;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15333 = mix(_15316, _15299, vec4(_4028.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15333 = mix(_15316, _15299, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15333 = mix(_15316, _15299, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15333 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14825 = vec4(_15250.xyz, _15333.w);
        }
        if (STAGES > 3)
        {
            int _15396 = S3_COLOR_ARG1 & 15;
            vec4 _15393;
            if (_15396 == 0)
            {
                _15393 = _14781;
            }
            else
            {
                if (_15396 == 2)
                {
                    _15393 = _4029;
                }
                else
                {
                    if (_15396 == 3)
                    {
                        _15393 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15393 = _14825;
                    }
                }
            }
            int _15413 = S3_COLOR_ARG2 & 15;
            vec4 _15410;
            if (_15413 == 0)
            {
                _15410 = _14781;
            }
            else
            {
                if (_15413 == 2)
                {
                    _15410 = _4029;
                }
                else
                {
                    if (_15413 == 3)
                    {
                        _15410 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15410 = _14825;
                    }
                }
            }
            vec4 _15427;
            if (S3_COLOR_OP == 2)
            {
                _15427 = _15393;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15427 = _15410;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15427 = _15393 * _15410;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15427 = (_15393 * _15410) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15427 = _15393 + _15410;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15427 = mix(_15410, _15393, vec4(_4029.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15427 = mix(_15410, _15393, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15427 = mix(_15410, _15393, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15427 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15479 = S3_ALPHA_ARG1 & 15;
            vec4 _15476;
            if (_15479 == 0)
            {
                _15476 = _14781;
            }
            else
            {
                if (_15479 == 2)
                {
                    _15476 = _4029;
                }
                else
                {
                    if (_15479 == 3)
                    {
                        _15476 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15476 = _14825;
                    }
                }
            }
            int _15496 = S3_ALPHA_ARG2 & 15;
            vec4 _15493;
            if (_15496 == 0)
            {
                _15493 = _14781;
            }
            else
            {
                if (_15496 == 2)
                {
                    _15493 = _4029;
                }
                else
                {
                    if (_15496 == 3)
                    {
                        _15493 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15493 = _14825;
                    }
                }
            }
            vec4 _15510;
            if (S3_ALPHA_OP == 2)
            {
                _15510 = _15476;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _15510 = _15493;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _15510 = _15476 * _15493;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _15510 = (_15476 * _15493) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _15510 = _15476 + _15493;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _15510 = mix(_15493, _15476, vec4(_4029.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _15510 = mix(_15493, _15476, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _15510 = mix(_15493, _15476, vec4(_14825.w));
                                        }
                                        else
                                        {
                                            _15510 = _14825;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14825 = vec4(_15427.xyz, _15510.w);
        }
        _16743 = _14825;
    }
    if (ALPHA_TEST != 0)
    {
        if (_16741.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _16750 = _16741;
    vec4 _16751 = _16742;
    vec4 _16752 = _16743;
    vec3 _16753 = _16744;
    vec3 _15559;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _15620 = length(vNormal.xyz);
        vec3 _15617;
        if (_15620 > 9.9999999747524270787835121154785e-07)
        {
            _15617 = vNormal.xyz / vec3(_15620);
        }
        else
        {
            _15617 = vec3(0.0, 0.0, -1.0);
        }
        _15559 = _15617;
    }
    else
    {
        vec3 _15613 = dFdx(vView.xyz);
        vec3 _15616 = dFdy(vView.xyz);
        vec3 _15588 = normalize(cross(_15613, _15616));
        vec3 _15582;
        if (dot(_15588, vView.xyz) > 0.0)
        {
            _15582 = -_15588;
        }
        else
        {
            _15582 = _15588;
        }
        float _15595 = length(vNormal.xyz);
        if (_15595 > 9.9999999747524270787835121154785e-07)
        {
            _15582 = vNormal.xyz / vec3(_15595);
        }
        else
        {
            _15582 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_15582, _15582) < (-0.89999997615814208984375))
        {
            _15582 = -_15582;
        }
        _15559 = _15582;
    }
    vec3 _15629;
    if (lit)
    {
        vec3 _15730 = clamp(_16750.xyz, vec3(0.0), vec3(1.0));
        vec3 _15736 = abs(_15730);
        vec3 _15738 = _15736 * vec3(0.077399380505084991455078125);
        vec3 _15743 = pow((_15736 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15731;
        if (_15736.x <= 0.040449999272823333740234375)
        {
            _15731 = _15738.x;
        }
        else
        {
            _15731 = _15743.x;
        }
        float _15732;
        if (_15736.y <= 0.040449999272823333740234375)
        {
            _15732 = _15738.y;
        }
        else
        {
            _15732 = _15743.y;
        }
        float _15733;
        if (_15736.z <= 0.040449999272823333740234375)
        {
            _15733 = _15738.z;
        }
        else
        {
            _15733 = _15743.z;
        }
        vec3 _15775 = clamp(_16751.xyz, vec3(0.0), vec3(1.0));
        vec3 _15781 = abs(_15775);
        vec3 _15783 = _15781 * vec3(0.077399380505084991455078125);
        vec3 _15788 = pow((_15781 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15776;
        if (_15781.x <= 0.040449999272823333740234375)
        {
            _15776 = _15783.x;
        }
        else
        {
            _15776 = _15788.x;
        }
        float _15777;
        if (_15781.y <= 0.040449999272823333740234375)
        {
            _15777 = _15783.y;
        }
        else
        {
            _15777 = _15788.y;
        }
        float _15778;
        if (_15781.z <= 0.040449999272823333740234375)
        {
            _15778 = _15783.z;
        }
        else
        {
            _15778 = _15788.z;
        }
        _15629 = max((vec3(ivec3(sign(_15730))) * vec3(_15731, _15732, _15733)) - (vec3(ivec3(sign(_15775))) * vec3(_15776, _15777, _15778)), vec3(0.0));
    }
    else
    {
        _15629 = vec3(0.0);
    }
    bool _15824 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _15630;
    if (lit)
    {
        _15630 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _15630 = false;
    }
    float _15631;
    if (_15630)
    {
        _15631 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _15631 = 0.0;
    }
    if (_15824)
    {
        _15631 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _15943 = vec4(_15629, _15631);
    int _15632;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _15632 = 3;
        }
        else
        {
            _15632 = 1;
        }
    }
    else
    {
        _15632 = 0;
    }
    vec3 _15846 = _15559 / vec3((abs(_15559.x) + abs(_15559.y)) + abs(_15559.z));
    vec2 _15832;
    if (_15846.z < 0.0)
    {
        float _15833;
        if (_15846.x >= 0.0)
        {
            _15833 = 1.0;
        }
        else
        {
            _15833 = -1.0;
        }
        float _15834;
        if (_15846.y >= 0.0)
        {
            _15834 = 1.0;
        }
        else
        {
            _15834 = -1.0;
        }
        _15832 = (vec2(1.0) - abs(_15846.yx)) * vec2(_15833, _15834);
    }
    else
    {
        _15832 = _15846.xy;
    }
    if (lit)
    {
        int _15695 = _15632;
        if (_15824)
        {
            _15632 = 1024;
        }
        else
        {
            _15632 = 0;
        }
        _15631 = float((_15695 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _15632);
    }
    else
    {
        _15631 = 0.0;
    }
    vec4 _15944 = vec4((_15832 * 0.5) + vec2(0.5), (-1.0) - clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _15631);
    float _15875;
    if (vView.w != 0.0)
    {
        _15875 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _15875 = 1.0;
    }
    vec4 _15945 = vec4(SceneEnvironment_1.gFogColor.xyz, _15875);
    vec3 _15900 = clamp(_16752.xyz, vec3(0.0), vec3(1.0));
    vec3 _15906 = abs(_15900);
    vec3 _15908 = _15906 * vec3(0.077399380505084991455078125);
    vec3 _15913 = pow((_15906 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _15901;
    if (_15906.x <= 0.040449999272823333740234375)
    {
        _15901 = _15908.x;
    }
    else
    {
        _15901 = _15913.x;
    }
    float _15902;
    if (_15906.y <= 0.040449999272823333740234375)
    {
        _15902 = _15908.y;
    }
    else
    {
        _15902 = _15913.y;
    }
    float _15903;
    if (_15906.z <= 0.040449999272823333740234375)
    {
        _15903 = _15908.z;
    }
    else
    {
        _15903 = _15913.z;
    }
    vec4 _15717 = vec4(vec3(ivec3(sign(_15900))) * vec3(_15901, _15902, _15903), 1.0);
    vec3 _15720 = _15717.xyz + _16753;
    vec4 _16921 = _15717;
    _16921.x = _15720.x;
    _16921.y = _15720.y;
    _16921.z = _15720.z;
    rhi_FragColor = _15943;
    rhi_FragColor1 = _15944;
    rhi_FragColor2 = _15945;
    rhi_FragColor3 = _16921;
}

