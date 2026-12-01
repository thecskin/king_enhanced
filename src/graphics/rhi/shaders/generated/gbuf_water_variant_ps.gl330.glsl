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
    bool _12795 = false;
    bool _12588 = false;
    bool _11883 = false;
    bool _10066 = false;
    bool _9859 = false;
    bool _9154 = false;
    bool _7337 = false;
    bool _7130 = false;
    bool _6425 = false;
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _3867;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _3867 = vDiffuse;
    }
    else
    {
        _3867 = SceneMaterial_1.gMatDiffuse;
    }
    bool _3902 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _4109 = dFdx(vView.xyz);
    vec3 _4112 = dFdy(vView.xyz);
    vec3 _3907 = cross(_4109, _4112);
    bool _3908 = STAGES > 0;
    vec4 _3885;
    if (_3908)
    {
        if (S0_TEX != 0)
        {
            vec2 _4113;
            if (S0_UV == 1)
            {
                _4113 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _4113 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _4113 = vUv3;
                    }
                    else
                    {
                        _4113 = vUv0;
                    }
                }
            }
            _3885 = texture(tex0, _4113);
        }
        else
        {
            _3885 = vec4(1.0);
        }
    }
    else
    {
        _3885 = vec4(1.0);
    }
    bool _3920 = STAGES > 1;
    vec4 _3886;
    vec2 _3887;
    if (_3920)
    {
        if (S1_TEX != 0)
        {
            vec2 _4133;
            if (S1_UV == 1)
            {
                _4133 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _4133 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _4133 = vUv3;
                    }
                    else
                    {
                        _4133 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _4153;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _4172 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _4175 = cos(_4172) * SceneMaterial_1.gStageBump.data[0].x;
                        float _4177 = sin(_4172) * SceneMaterial_1.gStageBump.data[0].x;
                        _4153 = vec4(_4175, _4177, -_4177, _4175);
                    }
                    else
                    {
                        _4153 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _4189 = ((_3885.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4191 = _4189.x;
                    float _4194 = _4189.y;
                    _3887 = _4133 + vec2((_4153.x * _4191) + (_4153.z * _4194), (_4153.y * _4191) + (_4153.w * _4194));
                }
                else
                {
                    _3887 = _4133;
                }
            }
            else
            {
                _3887 = _4133;
            }
            _3886 = texture(tex1, _3887);
        }
        else
        {
            _3886 = vec4(1.0);
        }
    }
    else
    {
        _3886 = vec4(1.0);
    }
    bool _3945 = STAGES > 2;
    vec4 _3888;
    if (_3945)
    {
        if (S2_TEX != 0)
        {
            vec2 _4203;
            if (S2_UV == 1)
            {
                _4203 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _4203 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _4203 = vUv3;
                    }
                    else
                    {
                        _4203 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _4223;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _4242 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _4245 = cos(_4242) * SceneMaterial_1.gStageBump.data[1].x;
                        float _4247 = sin(_4242) * SceneMaterial_1.gStageBump.data[1].x;
                        _4223 = vec4(_4245, _4247, -_4247, _4245);
                    }
                    else
                    {
                        _4223 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _4259 = ((_3886.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4261 = _4259.x;
                    float _4264 = _4259.y;
                    _3887 = _4203 + vec2((_4223.x * _4261) + (_4223.z * _4264), (_4223.y * _4261) + (_4223.w * _4264));
                }
                else
                {
                    _3887 = _4203;
                }
            }
            else
            {
                _3887 = _4203;
            }
            _3888 = texture(tex2, _3887);
        }
        else
        {
            _3888 = vec4(1.0);
        }
    }
    else
    {
        _3888 = vec4(1.0);
    }
    bool _3970 = STAGES > 3;
    vec4 _3889;
    if (_3970)
    {
        if (S3_TEX != 0)
        {
            vec2 _4273;
            if (S3_UV == 1)
            {
                _4273 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _4273 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _4273 = vUv3;
                    }
                    else
                    {
                        _4273 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _4293;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _4312 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _4315 = cos(_4312) * SceneMaterial_1.gStageBump.data[2].x;
                        float _4317 = sin(_4312) * SceneMaterial_1.gStageBump.data[2].x;
                        _4293 = vec4(_4315, _4317, -_4317, _4315);
                    }
                    else
                    {
                        _4293 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _4329 = ((_3888.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4331 = _4329.x;
                    float _4334 = _4329.y;
                    _3887 = _4273 + vec2((_4293.x * _4331) + (_4293.z * _4334), (_4293.y * _4331) + (_4293.w * _4334));
                }
                else
                {
                    _3887 = _4273;
                }
            }
            else
            {
                _3887 = _4273;
            }
            _3889 = texture(tex3, _3887);
        }
        else
        {
            _3889 = vec4(1.0);
        }
    }
    else
    {
        _3889 = vec4(1.0);
    }
    if (_3908)
    {
        if (S0_TEX == 2)
        {
            if (_3885.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3920)
    {
        if (S1_TEX == 2)
        {
            if (_3886.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3945)
    {
        if (S2_TEX == 2)
        {
            if (_3888.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3970)
    {
        if (S3_TEX == 2)
        {
            if (_3889.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3890;
    if (_3902)
    {
        _3890 = S0_COLOR_OP != 22;
    }
    else
    {
        _3890 = false;
    }
    vec4 _4343;
    if (_3890)
    {
        vec3 _4392 = clamp(_3885.xyz, vec3(0.0), vec3(1.0));
        vec3 _4360 = _4392 * 12.9200000762939453125;
        vec3 _4364 = (pow(_4392, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4354;
        if (_4392.x <= 0.003130800090730190277099609375)
        {
            _4354 = _4360.x;
        }
        else
        {
            _4354 = _4364.x;
        }
        float _4355;
        if (_4392.y <= 0.003130800090730190277099609375)
        {
            _4355 = _4360.y;
        }
        else
        {
            _4355 = _4364.y;
        }
        float _4356;
        if (_4392.z <= 0.003130800090730190277099609375)
        {
            _4356 = _4360.z;
        }
        else
        {
            _4356 = _4364.z;
        }
        _4343 = vec4(vec3(_4354, _4355, _4356), _3885.w);
    }
    else
    {
        _4343 = _3885;
    }
    bool _4393;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4393 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _4393 = false;
    }
    vec4 _4394;
    if (_4393)
    {
        _4394 = vec4(0.0, 0.0, 0.0, _4343.w);
    }
    else
    {
        _4394 = _4343;
    }
    if (_3902)
    {
        _3890 = S1_COLOR_OP != 22;
    }
    else
    {
        _3890 = false;
    }
    vec4 _4421;
    if (_3890)
    {
        vec3 _4470 = clamp(_3886.xyz, vec3(0.0), vec3(1.0));
        vec3 _4438 = _4470 * 12.9200000762939453125;
        vec3 _4442 = (pow(_4470, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4432;
        if (_4470.x <= 0.003130800090730190277099609375)
        {
            _4432 = _4438.x;
        }
        else
        {
            _4432 = _4442.x;
        }
        float _4433;
        if (_4470.y <= 0.003130800090730190277099609375)
        {
            _4433 = _4438.y;
        }
        else
        {
            _4433 = _4442.y;
        }
        float _4434;
        if (_4470.z <= 0.003130800090730190277099609375)
        {
            _4434 = _4438.z;
        }
        else
        {
            _4434 = _4442.z;
        }
        _4421 = vec4(vec3(_4432, _4433, _4434), _3886.w);
    }
    else
    {
        _4421 = _3886;
    }
    bool _4471;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4471 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _4471 = false;
    }
    vec4 _4472;
    if (_4471)
    {
        _4472 = vec4(0.0, 0.0, 0.0, _4421.w);
    }
    else
    {
        _4472 = _4421;
    }
    vec4 _3891 = _4472;
    if (_3902)
    {
        _3890 = S2_COLOR_OP != 22;
    }
    else
    {
        _3890 = false;
    }
    vec4 _4499;
    if (_3890)
    {
        vec3 _4548 = clamp(_3888.xyz, vec3(0.0), vec3(1.0));
        vec3 _4516 = _4548 * 12.9200000762939453125;
        vec3 _4520 = (pow(_4548, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4510;
        if (_4548.x <= 0.003130800090730190277099609375)
        {
            _4510 = _4516.x;
        }
        else
        {
            _4510 = _4520.x;
        }
        float _4511;
        if (_4548.y <= 0.003130800090730190277099609375)
        {
            _4511 = _4516.y;
        }
        else
        {
            _4511 = _4520.y;
        }
        float _4512;
        if (_4548.z <= 0.003130800090730190277099609375)
        {
            _4512 = _4516.z;
        }
        else
        {
            _4512 = _4520.z;
        }
        _4499 = vec4(vec3(_4510, _4511, _4512), _3888.w);
    }
    else
    {
        _4499 = _3888;
    }
    bool _4549;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4549 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _4549 = false;
    }
    vec4 _4550;
    if (_4549)
    {
        _4550 = vec4(0.0, 0.0, 0.0, _4499.w);
    }
    else
    {
        _4550 = _4499;
    }
    vec4 _3892 = _4550;
    vec4 _4577;
    if (_3902)
    {
        vec3 _4626 = clamp(_3889.xyz, vec3(0.0), vec3(1.0));
        vec3 _4594 = _4626 * 12.9200000762939453125;
        vec3 _4598 = (pow(_4626, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4588;
        if (_4626.x <= 0.003130800090730190277099609375)
        {
            _4588 = _4594.x;
        }
        else
        {
            _4588 = _4598.x;
        }
        float _4589;
        if (_4626.y <= 0.003130800090730190277099609375)
        {
            _4589 = _4594.y;
        }
        else
        {
            _4589 = _4598.y;
        }
        float _4590;
        if (_4626.z <= 0.003130800090730190277099609375)
        {
            _4590 = _4594.z;
        }
        else
        {
            _4590 = _4598.z;
        }
        _4577 = vec4(vec3(_4588, _4589, _4590), _3889.w);
    }
    else
    {
        _4577 = _3889;
    }
    bool _4627;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4627 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _4627 = false;
    }
    vec4 _4628;
    if (_4627)
    {
        _4628 = vec4(0.0, 0.0, 0.0, _4577.w);
    }
    else
    {
        _4628 = _4577;
    }
    vec4 _3893 = _4628;
    vec3 _3894 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _4671 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _4656;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _4739;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _4758 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _4761 = cos(_4758) * SceneMaterial_1.gStageBump.data[0].x;
                    float _4763 = sin(_4758) * SceneMaterial_1.gStageBump.data[0].x;
                    _4739 = vec4(_4761, _4763, -_4763, _4761);
                }
                else
                {
                    _4739 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _4775 = ((_3885.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4777 = _4775.x;
                float _4780 = _4775.y;
                _4656 = vec2((_4739.x * _4777) + (_4739.z * _4780), (_4739.y * _4777) + (_4739.w * _4780));
            }
            else
            {
                _4656 = vec2(0.0);
            }
        }
        else
        {
            _4656 = vec2(0.0);
        }
        vec2 _4657;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _4789;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _4808 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _4811 = cos(_4808) * SceneMaterial_1.gStageBump.data[1].x;
                    float _4813 = sin(_4808) * SceneMaterial_1.gStageBump.data[1].x;
                    _4789 = vec4(_4811, _4813, -_4813, _4811);
                }
                else
                {
                    _4789 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _4825 = ((_3886.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4827 = _4825.x;
                float _4830 = _4825.y;
                _4657 = vec2((_4789.x * _4827) + (_4789.z * _4830), (_4789.y * _4827) + (_4789.w * _4830));
            }
            else
            {
                _4657 = vec2(0.0);
            }
        }
        else
        {
            _4657 = vec2(0.0);
        }
        vec2 _4658;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _4839;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _4858 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _4861 = cos(_4858) * SceneMaterial_1.gStageBump.data[2].x;
                    float _4863 = sin(_4858) * SceneMaterial_1.gStageBump.data[2].x;
                    _4839 = vec4(_4861, _4863, -_4863, _4861);
                }
                else
                {
                    _4839 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _4875 = ((_3888.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4877 = _4875.x;
                float _4880 = _4875.y;
                _4658 = vec2((_4839.x * _4877) + (_4839.z * _4880), (_4839.y * _4877) + (_4839.w * _4880));
            }
            else
            {
                _4658 = vec2(0.0);
            }
        }
        else
        {
            _4658 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_4671 == 1)
                {
                    vec3 _4889;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _4889 = vNormal.xyz;
                    }
                    else
                    {
                        _4889 = _3907;
                    }
                    if (dot(_4889, vView.xyz) > 0.0)
                    {
                        _4889 = -_4889;
                    }
                    vec3 _5093 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5130 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5134 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5138 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5139 = cross(_5134, _5138);
                    vec3 _5148 = vec3(dot(_5093, _5139), dot(_5093, cross(_5138, _5130)), dot(_5093, cross(_5130, _5134))) / vec3(dot(_5130, _5139));
                    vec3 _4914 = -vView.xyz;
                    vec3 _5239 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5243 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5247 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5248 = cross(_5243, _5247);
                    vec3 _4916 = normalize(vec3(dot(_4914, _5248), dot(_4914, cross(_5247, _5239)), dot(_4914, cross(_5239, _5243))) / vec3(dot(_5239, _5248)));
                    vec3 _5348 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5352 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5356 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5357 = cross(_5352, _5356);
                    vec3 _4919 = normalize(vec3(dot(_4889, _5357), dot(_4889, cross(_5356, _5348)), dot(_4889, cross(_5348, _5352))) / vec3(dot(_5348, _5357)));
                    vec3 _4924 = normalize(vec3(_4919.xy * 0.00999999977648258209228515625, _4919.z));
                    vec3 _4890;
                    if (abs(_4924.z) < 0.89999997615814208984375)
                    {
                        _4890 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _4890 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _4933 = normalize(cross(_4890, _4924));
                    vec2 _4937 = _4656 * SceneWater_1.gWaterParams.x;
                    vec3 _4945 = normalize((_4924 + (_4933 * _4937.x)) + (cross(_4924, _4933) * _4937.y));
                    vec3 _4947 = reflect(-_4916, _4945);
                    float _4948 = dot(_4947, _4924);
                    vec3 _4891;
                    if (_4948 < 0.0)
                    {
                        _4891 = normalize(_4947 - (_4924 * (2.0 * _4948)));
                    }
                    else
                    {
                        _4891 = _4947;
                    }
                    float _5456 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _5478 = vec4(_5148, 1.0);
                    vec3 _5486 = vec3(dot(_5478, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_5478, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_5478, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _5525 = _5486 + (vec3(dot(_4924, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4924, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4924, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5486.z))));
                    vec3 _4972 = normalize(vec3(dot(_4891, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4891, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4891, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _5563 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16347;
                    float _16348;
                    float _16349;
                    float _16350;
                    float _16351;
                    do
                    {
                        vec2 _16383 = vec2(0.0);
                        float _16384 = 0.0;
                        float _16385 = 0.0;
                        float _16386 = 0.0;
                        float _16387 = 0.0;
                        bool _5585;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _5585 = true;
                        }
                        else
                        {
                            _5585 = _5456 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_5585)
                        {
                            _5585 = true;
                        }
                        else
                        {
                            _5585 = _5525.z <= 0.0500000007450580596923828125;
                        }
                        if (_5585)
                        {
                            _16347 = _16383;
                            _16348 = _16384;
                            _16349 = _16385;
                            _16350 = _16386;
                            _16351 = _16387;
                            break;
                        }
                        float _5640 = _4972.z;
                        float _5586;
                        if (_5640 < 0.0)
                        {
                            _5586 = min(SceneWater_1.gWaterSsr.params.z, (_5525.z - 0.0500000007450580596923828125) / (-_5640));
                        }
                        else
                        {
                            _5586 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_5586 <= 0.0)
                        {
                            _16347 = _16383;
                            _16348 = _16384;
                            _16349 = _16385;
                            _16350 = _16386;
                            _16351 = _16387;
                            break;
                        }
                        vec3 _5657 = _5525 + (_4972 * _5586);
                        float _5946 = _5525.z;
                        vec3 _5967 = vec3((((vec2(((_5525.x * SceneWater_1.gWaterSsr.projection.x) / _5946) + SceneWater_1.gWaterSsr.projection.z, -(((_5525.y * SceneWater_1.gWaterSsr.projection.y) / _5946) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _5946);
                        float _5974 = _5657.z;
                        vec3 _5995 = vec3((((vec2(((_5657.x * SceneWater_1.gWaterSsr.projection.x) / _5974) + SceneWater_1.gWaterSsr.projection.z, -(((_5657.y * SceneWater_1.gWaterSsr.projection.y) / _5974) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _5974);
                        vec2 _5667 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5669 = _5967.xy;
                        vec2 _5670 = _5995.xy - _5669;
                        float _5671 = length(_5670);
                        float _5999 = _5670.x;
                        float _5996;
                        if (_5999 > 0.0)
                        {
                            _5996 = min(1.0, (_5667.x - _5967.x) / _5999);
                        }
                        else
                        {
                            if (_5999 < 0.0)
                            {
                                _5996 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _5967.x) / _5999);
                            }
                            else
                            {
                                _5996 = 1.0;
                            }
                        }
                        float _6018 = _5670.y;
                        if (_6018 > 0.0)
                        {
                            _5996 = min(_5996, (_5667.y - _5967.y) / _6018);
                        }
                        else
                        {
                            if (_6018 < 0.0)
                            {
                                _5996 = min(_5996, (SceneWater_1.gWaterSsr.viewport.y - _5967.y) / _6018);
                            }
                        }
                        float _6039 = max(_5996, 0.0);
                        if ((_5671 * _6039) < 1.5)
                        {
                            _16347 = _16383;
                            _16348 = _16384;
                            _16349 = _16385;
                            _16350 = _16386;
                            _16351 = _16387;
                            break;
                        }
                        int _5680 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _5589 = -1.0;
                        _5585 = true;
                        bool _5587 = false;
                        float _5590 = _5525.z;
                        float _5591 = 0.0;
                        bool _5588 = true;
                        float _5592 = 0.0;
                        int _5593 = 0;
                        int _5594 = 0;
                        float _5682 = _5967.z;
                        float _5687 = float(_5680);
                        float _5691 = _5995.z - _5682;
                        float _5595;
                        float _5596;
                        bool _5597;
                        bool _5598;
                        bool _5599;
                        bool _5600;
                        bool _5601;
                        bool _5602;
                        bool _5603;
                        bool _5607;
                        float _5608;
                        float _5609;
                        for (;;)
                        {
                            if (!(_5593 < 128))
                            {
                                _5595 = -1.0;
                                break;
                            }
                            if (_5594 >= _5680)
                            {
                                _5595 = -1.0;
                                break;
                            }
                            float _5710 = (((float(_5594) + 1.0) - _5563) / _5687) * _6039;
                            float _5712 = 1.0 / mix(_5682, _5995.z, _5710);
                            float _5715 = (_5589 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5585)
                            {
                                _5597 = !_5587;
                            }
                            else
                            {
                                _5597 = false;
                            }
                            if (_5597)
                            {
                                _5598 = _5589 > 0.0;
                            }
                            else
                            {
                                _5598 = false;
                            }
                            if (_5598)
                            {
                                _5599 = _5590 < _5715;
                            }
                            else
                            {
                                _5599 = false;
                            }
                            if (_5599)
                            {
                                _5600 = _5715 < _5712;
                            }
                            else
                            {
                                _5600 = false;
                            }
                            if (_5600)
                            {
                                float _5745 = ((1.0 / _5715) - _5682) / _5691;
                                if (_5745 > _5591)
                                {
                                    _5601 = _5745 < _5710;
                                }
                                else
                                {
                                    _5601 = false;
                                }
                                if (_5601)
                                {
                                    _5595 = _5745;
                                    _5596 = _5715;
                                }
                                else
                                {
                                    _5595 = _5710;
                                    _5596 = _5712;
                                }
                            }
                            else
                            {
                                _5601 = _5600;
                                _5595 = _5710;
                                _5596 = _5712;
                            }
                            if (!_5601)
                            {
                                _5594++;
                            }
                            if ((_5595 * _5671) >= 1.5)
                            {
                                float _5767 = _5595;
                                vec2 _5769 = mix(_5669, _5995.xy, vec2(_5767));
                                vec4 _6049 = texelFetch(tex11, ivec2(int(_5769.x), int(_5769.y)), 0);
                                float _6051 = _6049.w;
                                float _5772 = _5596 - _6051;
                                if (_5772 > 0.0)
                                {
                                    _5602 = _5585;
                                }
                                else
                                {
                                    _5602 = false;
                                }
                                if (_5602)
                                {
                                    _5603 = _5772 < (SceneWater_1.gWaterSsr.params.y + abs(_5596 - _5590));
                                }
                                else
                                {
                                    _5603 = false;
                                }
                                if (_5603)
                                {
                                    float _5604 = _5591;
                                    float _5605 = _5595;
                                    int _5606 = 0;
                                    for (;;)
                                    {
                                        if (!(_5606 < 5))
                                        {
                                            break;
                                        }
                                        float _5803 = (_5604 + _5605) * 0.5;
                                        vec2 _5807 = mix(_5669, _5995.xy, vec2(_5803));
                                        if ((1.0 / mix(_5682, _5995.z, _5803)) > texelFetch(tex11, ivec2(int(_5807.x), int(_5807.y)), 0).w)
                                        {
                                            _5608 = _5604;
                                            _5609 = _5803;
                                        }
                                        else
                                        {
                                            _5608 = _5803;
                                            _5609 = _5605;
                                        }
                                        _5604 = _5608;
                                        _5605 = _5609;
                                        _5606++;
                                        continue;
                                    }
                                    float _5825 = 1.0 / mix(_5682, _5995.z, _5604);
                                    float _5828 = 1.0 / mix(_5682, _5995.z, _5605);
                                    vec2 _5833 = mix(_5669, _5995.xy, vec2(_5605));
                                    if ((_5828 - texelFetch(tex11, ivec2(int(_5833.x), int(_5833.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_5828 - _5825)))
                                    {
                                        vec2 _6079 = mix(_5669, _5995.xy, vec2(_5604)) - vec2(0.5);
                                        vec2 _6080 = floor(_6079);
                                        vec2 _6081 = _6079 - _6080;
                                        vec2 _6083 = _6080 + vec2(0.5);
                                        vec2 _6085 = _6080 + vec2(1.5, 0.5);
                                        float _6087 = _6081.x;
                                        vec2 _6089 = _6080 + vec2(0.5, 1.5);
                                        vec2 _6091 = _6080 + vec2(1.5);
                                        float _5843 = _5825 - mix(mix(texelFetch(tex11, ivec2(int(_6083.x), int(_6083.y)), 0).w, texelFetch(tex11, ivec2(int(_6085.x), int(_6085.y)), 0).w, _6087), mix(texelFetch(tex11, ivec2(int(_6089.x), int(_6089.y)), 0).w, texelFetch(tex11, ivec2(int(_6091.x), int(_6091.y)), 0).w, _6087), _6081.y);
                                        vec2 _6147 = mix(_5669, _5995.xy, vec2(_5605)) - vec2(0.5);
                                        vec2 _6148 = floor(_6147);
                                        vec2 _6149 = _6147 - _6148;
                                        vec2 _6151 = _6148 + vec2(0.5);
                                        vec2 _6153 = _6148 + vec2(1.5, 0.5);
                                        float _6155 = _6149.x;
                                        vec2 _6157 = _6148 + vec2(0.5, 1.5);
                                        vec2 _6159 = _6148 + vec2(1.5);
                                        float _5848 = _5828 - mix(mix(texelFetch(tex11, ivec2(int(_6151.x), int(_6151.y)), 0).w, texelFetch(tex11, ivec2(int(_6153.x), int(_6153.y)), 0).w, _6155), mix(texelFetch(tex11, ivec2(int(_6157.x), int(_6157.y)), 0).w, texelFetch(tex11, ivec2(int(_6159.x), int(_6159.y)), 0).w, _6155), _6149.y);
                                        if (_5848 > _5843)
                                        {
                                            _5589 = max(_5604 + ((_5605 - _5604) * clamp((-_5843) / (_5848 - _5843), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5589 = _5605;
                                        }
                                        _5595 = _5589;
                                        break;
                                    }
                                }
                                bool _5868 = _5772 <= 0.0;
                                if (_5588)
                                {
                                    _5607 = _5868;
                                }
                                else
                                {
                                    _5607 = false;
                                }
                                _5588 = _5607;
                                _5589 = _6051;
                                _5585 = _5868;
                            }
                            if (_5588)
                            {
                                _5592 = _5595;
                            }
                            _5587 = _5601;
                            _5590 = _5596;
                            _5591 = _5595;
                            _5593++;
                            continue;
                        }
                        if (_5595 < 0.0)
                        {
                            float _6218 = _5525.z;
                            float _6219 = _5657.z - _6218;
                            float _6212;
                            if (abs(_6219) > 9.9999997473787516355514526367188e-05)
                            {
                                _6212 = clamp(((1.0 / mix(_5682, _5995.z, _5592)) - _6218) / _6219, 0.0, 1.0);
                            }
                            else
                            {
                                _6212 = _5592;
                            }
                            float _6229 = _6212 * _5586;
                            _16387 = _6229;
                            _16347 = _16383;
                            _16348 = _16384;
                            _16349 = _16385;
                            _16350 = _16386;
                            _16351 = _6229;
                            break;
                        }
                        vec2 _16412 = mix(_5669, _5995.xy, vec2(_5595));
                        float _16413 = 1.0 / mix(_5682, _5995.z, _5595);
                        float _6236 = _5525.z;
                        float _6237 = _5657.z - _6236;
                        float _6230;
                        if (abs(_6237) > 9.9999997473787516355514526367188e-05)
                        {
                            _6230 = clamp(((1.0 / mix(_5682, _5995.z, _5595)) - _6236) / _6237, 0.0, 1.0);
                        }
                        else
                        {
                            _6230 = _5595;
                        }
                        float _6247 = _6230 * _5586;
                        float _16414 = _6247;
                        float _16416 = _6247;
                        vec2 _5914 = min(_16412 - SceneWater_1.gWaterSsr.viewport.xy, _5667 - _16412) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _5596 = clamp(min(_5914.x, _5914.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5596 = 1.0;
                        }
                        _16347 = _16412;
                        _16348 = _16413;
                        _16349 = _16414;
                        _16350 = ((_5596 * clamp((_5640 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16414 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _5456));
                        _16351 = _16416;
                        break;
                    } while(false);
                    vec3 _16313;
                    bool _16314;
                    do
                    {
                        vec3 _16326 = _4891;
                        bool _16327 = false;
                        if (_16349 > 0.0)
                        {
                            vec3 _6261 = (_5148 + (_4891 * _16349)) - SceneWater_1.gWaterProbe.xyz;
                            float _6262 = length(_6261);
                            if (_6262 > 0.5)
                            {
                                vec3 _6266 = _6261 / vec3(_6262);
                                _16326 = _6266;
                                _16313 = _6266;
                                _16314 = _16327;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _6294;
                            do
                            {
                                vec3 _6295 = _5148;
                                int _6304 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_6304 == 1)
                                {
                                    vec3 _6314 = _6295;
                                    vec2 _6320 = abs(_6314.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _6325 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_6320.x, _6320.y));
                                    if (_6325 <= 0.0)
                                    {
                                        _6294 = _4891;
                                        break;
                                    }
                                    vec3 _6330 = _6295;
                                    _6330.z = clamp(_6330.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _6295 = _6330;
                                    float _6296;
                                    if (abs(_4891.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6296 = _4891.x;
                                    }
                                    else
                                    {
                                        _6296 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6297;
                                    if (abs(_4891.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6297 = _4891.y;
                                    }
                                    else
                                    {
                                        _6297 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6298;
                                    if (abs(_4891.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6298 = _4891.z;
                                    }
                                    else
                                    {
                                        _6298 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6355 = _6296;
                                    vec3 _6358 = vec3(_6355, _6297, _6298);
                                    vec3 _6365 = max((SceneWater_1.gWaterBoxMax.xyz - _6295) / _6358, (SceneWater_1.gWaterBoxMin.xyz - _6295) / _6358);
                                    float _6370 = min(_6365.x, min(_6365.y, _6365.z));
                                    if (_6370 <= 0.0)
                                    {
                                        _6294 = _4891;
                                        break;
                                    }
                                    vec3 _6378 = normalize((_6295 + (_4891 * _6370)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_4891.z > 0.0)
                                    {
                                        _6296 = _6325 * clamp((_6378.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6296 = _6325;
                                    }
                                    _6294 = normalize(mix(_4891, _6378, vec3(_6296)));
                                    break;
                                }
                                if (_6304 == 2)
                                {
                                    vec3 _6402;
                                    do
                                    {
                                        vec3 _6406 = _6295 - SceneWater_1.gWaterProbe.xyz;
                                        float _6407 = dot(_6406, _4891);
                                        float _6410 = dot(_6406, _6406) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_6410 >= 0.0)
                                        {
                                            _6402 = _4891;
                                            break;
                                        }
                                        _6402 = normalize(_6406 + (_4891 * ((-_6407) + sqrt(max((_6407 * _6407) - _6410, 0.0)))));
                                        break;
                                    } while(false);
                                    _6294 = _6402;
                                    break;
                                }
                                _6294 = _4891;
                                break;
                            } while(false);
                            _16326 = _6294;
                            _16313 = _6294;
                            _16314 = _16327;
                            break;
                        }
                        _6425 = false;
                        vec3 _6251;
                        bool _6426;
                        do
                        {
                            _6251 = _4891;
                            float _6576 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _6440 = _5148 - SceneWater_1.gWaterProbe.xyz;
                            float _6442 = max(length(_6440), 0.5);
                            float _6427;
                            if (length(_6440) > 0.5)
                            {
                                _6427 = length(_6440) - textureLod(tex10, vec3(_6440.xzy), 0.0).w;
                            }
                            else
                            {
                                _6427 = -1.0;
                            }
                            float _6428;
                            if (_16351 > 0.0)
                            {
                                vec3 _6454 = _6440 + (_4891 * _16351);
                                vec3 _6607 = vec3(_6454.xzy);
                                vec3 _6609;
                                do
                                {
                                    vec3 _6613 = abs(_6607);
                                    float _6614 = _6613.x;
                                    float _6615 = _6613.y;
                                    float _6618 = max(_6614, max(_6615, _6613.z));
                                    vec3 _6620 = _6607 / vec3(_6618);
                                    vec3 _6635 = (((min(floor(((_6620 * 0.5) + vec3(0.5)) * _6576), vec3(_6576 - 1.0)) + vec3(0.5)) / vec3(_6576)) * 2.0) - vec3(1.0);
                                    if (_6614 >= _6618)
                                    {
                                        _6609 = vec3(_6620.x, _6635.yz);
                                        break;
                                    }
                                    if (_6615 >= _6618)
                                    {
                                        _6609 = vec3(_6635.x, _6620.y, _6635.z);
                                        break;
                                    }
                                    _6609 = vec3(_6635.xy, _6620.z);
                                    break;
                                } while(false);
                                _6427 = _16351;
                                _6428 = length(_6454) - textureLod(tex10, _6609, 0.0).w;
                            }
                            else
                            {
                                float _6451 = _6427;
                                _6427 = 0.0;
                                _6428 = _6451;
                            }
                            int _6429 = 1;
                            bool _6430;
                            float _6435;
                            vec3 _6673;
                            vec3 _6737;
                            for (;;)
                            {
                                bool _6459_ladder_break = false;
                                do
                                {
                                    if (!(_6429 <= 12))
                                    {
                                        _6459_ladder_break = true;
                                        break;
                                    }
                                    float _6468 = float(_6429) * 0.07916666567325592041015625;
                                    float _6471 = (_6442 * _6468) / (1.0 - _6468);
                                    if (_6471 <= _6427)
                                    {
                                        break;
                                    }
                                    vec3 _6477 = _6440 + (_4891 * _6471);
                                    vec3 _6671 = vec3(_6477.xzy);
                                    do
                                    {
                                        vec3 _6677 = abs(_6671);
                                        float _6678 = _6677.x;
                                        float _6679 = _6677.y;
                                        float _6682 = max(_6678, max(_6679, _6677.z));
                                        vec3 _6684 = _6671 / vec3(_6682);
                                        vec3 _6699 = (((min(floor(((_6684 * 0.5) + vec3(0.5)) * _6576), vec3(_6576 - 1.0)) + vec3(0.5)) / vec3(_6576)) * 2.0) - vec3(1.0);
                                        if (_6678 >= _6682)
                                        {
                                            _6673 = vec3(_6684.x, _6699.yz);
                                            break;
                                        }
                                        if (_6679 >= _6682)
                                        {
                                            _6673 = vec3(_6699.x, _6684.y, _6699.z);
                                            break;
                                        }
                                        _6673 = vec3(_6699.xy, _6684.z);
                                        break;
                                    } while(false);
                                    float _6665 = length(_6477) - textureLod(tex10, _6673, 0.0).w;
                                    if (_6665 >= 0.0)
                                    {
                                        _6430 = _6428 < 0.0;
                                    }
                                    else
                                    {
                                        _6430 = false;
                                    }
                                    if (_6430)
                                    {
                                        float _6431 = _6427;
                                        float _6432 = _6471;
                                        float _6433 = _6665;
                                        int _6434 = 0;
                                        for (;;)
                                        {
                                            if (!(_6434 < 5))
                                            {
                                                break;
                                            }
                                            float _6497 = _6432;
                                            float _6499 = (_6431 + _6497) * 0.5;
                                            vec3 _6501 = _6440 + (_4891 * _6499);
                                            vec3 _6735 = vec3(_6501.xzy);
                                            do
                                            {
                                                vec3 _6741 = abs(_6735);
                                                float _6742 = _6741.x;
                                                float _6743 = _6741.y;
                                                float _6746 = max(_6742, max(_6743, _6741.z));
                                                vec3 _6748 = _6735 / vec3(_6746);
                                                vec3 _6763 = (((min(floor(((_6748 * 0.5) + vec3(0.5)) * _6576), vec3(_6576 - 1.0)) + vec3(0.5)) / vec3(_6576)) * 2.0) - vec3(1.0);
                                                if (_6742 >= _6746)
                                                {
                                                    _6737 = vec3(_6748.x, _6763.yz);
                                                    break;
                                                }
                                                if (_6743 >= _6746)
                                                {
                                                    _6737 = vec3(_6763.x, _6748.y, _6763.z);
                                                    break;
                                                }
                                                _6737 = vec3(_6763.xy, _6748.z);
                                                break;
                                            } while(false);
                                            float _6729 = length(_6501) - textureLod(tex10, _6737, 0.0).w;
                                            if (_6729 >= 0.0)
                                            {
                                                _6432 = _6499;
                                                _6433 = _6729;
                                            }
                                            else
                                            {
                                                _6431 = _6499;
                                            }
                                            _6434++;
                                            continue;
                                        }
                                        vec3 _6515 = _6440 + (_4891 * _6432);
                                        if (_6433 <= ((0.5 + ((length(_6515) * 12.0) / _6576)) + (_6432 - _6431)))
                                        {
                                            vec3 _6530 = _6440 + (_4891 * _6431);
                                            float _6792 = length(_6530) - textureLod(tex10, vec3(_6530.xzy), 0.0).w;
                                            float _6807 = length(_6515) - textureLod(tex10, vec3(_6515.xzy), 0.0).w;
                                            if (_6807 > _6792)
                                            {
                                                _6435 = max(_6431 + ((_6432 - _6431) * clamp((-_6792) / (_6807 - _6792), -1.0, 2.0)), 0.5 * _6432);
                                            }
                                            else
                                            {
                                                _6435 = _6432;
                                            }
                                            _6251 = _6440 + (_4891 * _6435);
                                            _6425 = true;
                                            _6426 = true;
                                            _6459_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _6427 = _6471;
                                    _6428 = _6665;
                                    break;
                                } while(false);
                                if (_6459_ladder_break)
                                {
                                    break;
                                }
                                _6429++;
                                continue;
                            }
                            if (_6425)
                            {
                                break;
                            }
                            _6425 = true;
                            _6426 = false;
                            break;
                        } while(false);
                        if (_6426)
                        {
                            vec3 _6281 = normalize(_6251);
                            _16326 = _6281;
                            _16313 = _6281;
                            _16314 = _16327;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16327 = true;
                            vec3 _6815;
                            do
                            {
                                vec3 _6819 = _5148 - SceneWater_1.gWaterFarProbe.xyz;
                                float _6820 = dot(_6819, _4891);
                                float _6823 = dot(_6819, _6819) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_6823 >= 0.0)
                                {
                                    _6815 = _4891;
                                    break;
                                }
                                _6815 = normalize(_6819 + (_4891 * ((-_6820) + sqrt(max((_6820 * _6820) - _6823, 0.0)))));
                                break;
                            } while(false);
                            _16326 = _6815;
                        }
                        _16313 = _16326;
                        _16314 = _16327;
                        break;
                    } while(false);
                    vec3 _6843 = vec3(_16313.xzy);
                    float _6858 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _6860;
                    do
                    {
                        if (_16314)
                        {
                            _6860 = textureLod(tex14, _6843, _6858);
                            break;
                        }
                        _6860 = textureLod(tex10, _6843, _6858);
                        break;
                    } while(false);
                    vec3 _4892;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _6880 = vec2(max(_5456, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16286 = _4891;
                        vec3 _16287 = _4924;
                        vec2 _16290 = _6880 * _6880;
                        vec3 _6887 = _4924 - (_4891 * dot(_4924, _4891));
                        float _6888 = length(_6887);
                        vec3 _6875;
                        if (_6888 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_4891.z) < 0.89999997615814208984375)
                            {
                                _6875 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _6875 = vec3(1.0, 0.0, 0.0);
                            }
                            _6875 = normalize(cross(cross(_4891, _6875), _4891));
                        }
                        else
                        {
                            _6875 = _6887 / vec3(_6888);
                        }
                        vec3 _6909 = cross(_4891, _6875);
                        int _4893 = 0;
                        _4892 = _6860.xyz;
                        vec3 _6919;
                        bool _6920;
                        vec3 _6921;
                        for (;;)
                        {
                            if (!(_4893 < 32))
                            {
                                break;
                            }
                            if (_4893 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _6926 = SceneWater_1.gWaterLights.data[_4893].xyz - _5148;
                                float _6927 = length(_6926);
                                if (_6927 < 0.00999999977648258209228515625)
                                {
                                    _6919 = vec3(0.0);
                                    break;
                                }
                                vec3 _6932 = _6926 / vec3(_6927);
                                float _6934 = dot(_6932, _16286);
                                float _6938 = clamp(dot(_6932, _16287) * 20.0, 0.0, 1.0);
                                if (_6934 < 0.001000000047497451305389404296875)
                                {
                                    _6920 = true;
                                }
                                else
                                {
                                    _6920 = _6938 <= 0.0;
                                }
                                if (_6920)
                                {
                                    _6919 = vec3(0.0);
                                    break;
                                }
                                float _6950 = atan(SceneWater_1.gWaterLights.data[_4893].w / max(_6927, 5.0));
                                float _6951 = _6950 * _6950;
                                vec2 _6954 = _16290 + vec2(_6951);
                                vec2 _6961 = vec2(dot(_6932, _6909), dot(_6932, _6875)) / vec2(_6934);
                                float _6962 = _6961.x;
                                float _6964 = _6954.x;
                                float _6967 = _6961.y;
                                float _6969 = _6954.y;
                                float _6971 = (1.0 + ((_6962 * _6962) / _6964)) + ((_6967 * _6967) / _6969);
                                vec3 _6982 = SceneWater_1.gWaterLightColors.data[_4893].xyz * ((_6951 * _6938) / (((((sqrt(_6964 * _6969) * _6971) * _6971) * _6934) * _6934) * _6934));
                                if (max(_6982.x, max(_6982.y, _6982.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _6919 = vec3(0.0);
                                    break;
                                }
                                vec3 _6991 = SceneWater_1.gWaterLights.data[_4893].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _6992 = length(_6991);
                                if (_6992 > 0.00999999977648258209228515625)
                                {
                                    _6921 = _6982 * clamp(((textureLod(tex10, vec3((_6991 / vec3(_6992)).xzy), 0.0).w - _6992) / max(SceneWater_1.gWaterLightColors.data[_4893].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _6921 = _6982;
                                }
                                _6919 = _6921;
                                break;
                            } while(false);
                            _4893++;
                            _4892 += _6919;
                            continue;
                        }
                    }
                    else
                    {
                        _4892 = _6860.xyz;
                    }
                    vec4 _7039;
                    do
                    {
                        if (_16350 <= 0.0)
                        {
                            _7039 = vec4(0.0);
                            break;
                        }
                        float _7056 = ((_5456 * SceneWater_1.gWaterSsr.fade.y) * _16349) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16348, 0.0500000007450580596923828125)));
                        vec3 _7040;
                        if (false)
                        {
                            float _7072 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _7081 = clamp(log2(max(max(_7056, _7056 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _7041 = 0;
                            _7040 = vec3(0.0);
                            vec3 _7338;
                            float _7493;
                            float _7510;
                            float _7527;
                            for (;;)
                            {
                                if (!(_7041 < 4))
                                {
                                    break;
                                }
                                vec2 _7102 = vec2(_16347.x, clamp(_16347.y + ((((float(_7041) + _5563) * 0.5) - 1.0) * _7056), SceneWater_1.gWaterSsr.viewport.y, _7072));
                                _7337 = false;
                                do
                                {
                                    float _7351 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16348, 0.0500000007450580596923828125)));
                                    vec2 _7354 = _7102 / SceneWater_1.gWaterSsr.target.xy;
                                    int _7339 = 0;
                                    float _7340 = _7081;
                                    float _7341 = 1.0;
                                    vec3 _7342 = vec3(0.0);
                                    vec2 _7356 = _7102 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_7339 < 8))
                                        {
                                            break;
                                        }
                                        if (_7340 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _7370 = _7340;
                                        vec4 _7371 = textureLod(tex11, _7354, _7370);
                                        float _7498 = (0.25 + (0.0500000007450580596923828125 * _16348)) + (exp2(_7370) * _7351);
                                        float _7500 = abs(_7371.w - _16348);
                                        if (_7500 < (2.0 * _7498))
                                        {
                                            _7493 = clamp(2.0 - (_7500 / _7498), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7493 = 0.0;
                                        }
                                        float _7378 = _7341;
                                        float _7379 = _7493 * _7378;
                                        vec3 _7383 = _7342 + (_7371.xyz * _7379);
                                        float _7385 = _7378 - _7379;
                                        if (_7385 <= 0.001000000047497451305389404296875)
                                        {
                                            _7337 = true;
                                            _7338 = _7383;
                                            break;
                                        }
                                        _7339++;
                                        _7340 -= 1.0;
                                        _7341 = _7385;
                                        _7342 = _7383;
                                        continue;
                                    }
                                    if (_7337)
                                    {
                                        break;
                                    }
                                    vec4 _7400 = textureLod(tex11, _7354, 0.0);
                                    vec4 _7343 = _7400;
                                    float _7515 = (0.25 + (0.0500000007450580596923828125 * _16348)) + _7351;
                                    float _7517 = abs(_7400.w - _16348);
                                    if (_7517 < (2.0 * _7515))
                                    {
                                        _7510 = clamp(2.0 - (_7517 / _7515), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7510 = 0.0;
                                    }
                                    if (_7510 < 1.0)
                                    {
                                        vec2 _7406 = floor(_7356);
                                        vec2 _7407 = _7356 - _7406;
                                        int _7344 = 0;
                                        vec3 _7346 = vec3(0.0);
                                        float _7345 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7344 < 4))
                                            {
                                                break;
                                            }
                                            int _7416 = _7344;
                                            vec2 _7422 = vec2(float(_7416 & 1), float(_7416 >> 1));
                                            vec2 _7425 = (_7406 + _7422) + vec2(0.5);
                                            vec4 _7433 = texelFetch(tex11, ivec2(int(_7425.x), int(_7425.y)), 0);
                                            vec2 _7437 = mix(vec2(1.0) - _7407, _7407, _7422);
                                            float _7532 = (0.25 + (0.0500000007450580596923828125 * _16348)) + _7351;
                                            float _7534 = abs(_7433.w - _16348);
                                            if (_7534 < (2.0 * _7532))
                                            {
                                                _7527 = clamp(2.0 - (_7534 / _7532), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _7527 = 0.0;
                                            }
                                            float _7443 = (_7437.x * _7437.y) * _7527;
                                            _7344++;
                                            _7346 += (_7433.xyz * _7443);
                                            _7345 += _7443;
                                            continue;
                                        }
                                        if (_7345 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _7463 = _7343;
                                            vec3 _7466 = mix(_7346 / vec3(_7345), _7463.xyz, vec3(_7510));
                                            vec4 _16651 = _7463;
                                            _16651.x = _7466.x;
                                            _16651.y = _7466.y;
                                            _16651.z = _7466.z;
                                            _7343 = _16651;
                                        }
                                    }
                                    _7337 = true;
                                    _7338 = _7342 + (_7343.xyz * _7341);
                                    break;
                                } while(false);
                                _7041++;
                                _7040 += _7338;
                                continue;
                            }
                            _7040 *= vec3(0.25);
                        }
                        else
                        {
                            _7130 = false;
                            vec3 _7131;
                            do
                            {
                                float _7144 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16348, 0.0500000007450580596923828125)));
                                vec2 _7147 = _16347 / SceneWater_1.gWaterSsr.target.xy;
                                int _7132 = 0;
                                float _7133 = clamp(log2(max(_7056, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _7134 = 1.0;
                                vec3 _7135 = vec3(0.0);
                                vec2 _7149 = _16347 - vec2(0.5);
                                float _7286;
                                for (;;)
                                {
                                    if (!(_7132 < 8))
                                    {
                                        break;
                                    }
                                    if (_7133 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _7163 = _7133;
                                    vec4 _7164 = textureLod(tex11, _7147, _7163);
                                    float _7291 = (0.25 + (0.0500000007450580596923828125 * _16348)) + (exp2(_7163) * _7144);
                                    float _7293 = abs(_7164.w - _16348);
                                    if (_7293 < (2.0 * _7291))
                                    {
                                        _7286 = clamp(2.0 - (_7293 / _7291), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7286 = 0.0;
                                    }
                                    float _7171 = _7134;
                                    float _7172 = _7286 * _7171;
                                    vec3 _7176 = _7135 + (_7164.xyz * _7172);
                                    float _7178 = _7171 - _7172;
                                    if (_7178 <= 0.001000000047497451305389404296875)
                                    {
                                        _7130 = true;
                                        _7131 = _7176;
                                        break;
                                    }
                                    _7132++;
                                    _7133 -= 1.0;
                                    _7134 = _7178;
                                    _7135 = _7176;
                                    continue;
                                }
                                if (_7130)
                                {
                                    break;
                                }
                                vec4 _7193 = textureLod(tex11, _7147, 0.0);
                                vec4 _7136 = _7193;
                                float _7308 = (0.25 + (0.0500000007450580596923828125 * _16348)) + _7144;
                                float _7310 = abs(_7193.w - _16348);
                                float _7303;
                                if (_7310 < (2.0 * _7308))
                                {
                                    _7303 = clamp(2.0 - (_7310 / _7308), 0.0, 1.0);
                                }
                                else
                                {
                                    _7303 = 0.0;
                                }
                                if (_7303 < 1.0)
                                {
                                    vec2 _7199 = floor(_7149);
                                    vec2 _7200 = _7149 - _7199;
                                    int _7137 = 0;
                                    vec3 _7139 = vec3(0.0);
                                    float _7138 = 0.0;
                                    float _7320;
                                    for (;;)
                                    {
                                        if (!(_7137 < 4))
                                        {
                                            break;
                                        }
                                        int _7209 = _7137;
                                        vec2 _7215 = vec2(float(_7209 & 1), float(_7209 >> 1));
                                        vec2 _7218 = (_7199 + _7215) + vec2(0.5);
                                        vec4 _7226 = texelFetch(tex11, ivec2(int(_7218.x), int(_7218.y)), 0);
                                        vec2 _7230 = mix(vec2(1.0) - _7200, _7200, _7215);
                                        float _7325 = (0.25 + (0.0500000007450580596923828125 * _16348)) + _7144;
                                        float _7327 = abs(_7226.w - _16348);
                                        if (_7327 < (2.0 * _7325))
                                        {
                                            _7320 = clamp(2.0 - (_7327 / _7325), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7320 = 0.0;
                                        }
                                        float _7236 = (_7230.x * _7230.y) * _7320;
                                        _7137++;
                                        _7139 += (_7226.xyz * _7236);
                                        _7138 += _7236;
                                        continue;
                                    }
                                    if (_7138 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _7256 = _7136;
                                        vec3 _7259 = mix(_7139 / vec3(_7138), _7256.xyz, vec3(_7303));
                                        vec4 _16645 = _7256;
                                        _16645.x = _7259.x;
                                        _16645.y = _7259.y;
                                        _16645.z = _7259.z;
                                        _7136 = _16645;
                                    }
                                }
                                _7130 = true;
                                _7131 = _7135 + (_7136.xyz * _7134);
                                break;
                            } while(false);
                            _7040 = _7131;
                        }
                        _7039 = vec4(_7040, _16350);
                        break;
                    } while(false);
                    vec3 _7563;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _7563 = _7039.xyz * _7039.w;
                            break;
                        }
                        _7563 = mix(_4892, _7039.xyz, vec3(_7039.w));
                        break;
                    } while(false);
                    float _5055 = 1.0 - clamp(dot(_4945, _4916), 0.0, 1.0);
                    float _5056 = _5055 * _5055;
                    float _4894;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _4894 = 1.0;
                    }
                    else
                    {
                        _4894 = _3891.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _5056) * _5056) * _5055), SceneWater_1.gWaterParams.y);
                    }
                    _3894 = max(_7563 - vec3(1.0), vec3(0.0)) * _4894;
                    vec3 _7619 = clamp(_7563, vec3(0.0), vec3(1.0));
                    vec3 _7587 = _7619 * 12.9200000762939453125;
                    vec3 _7591 = (pow(_7619, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _7581;
                    if (_7619.x <= 0.003130800090730190277099609375)
                    {
                        _7581 = _7587.x;
                    }
                    else
                    {
                        _7581 = _7591.x;
                    }
                    float _7582;
                    if (_7619.y <= 0.003130800090730190277099609375)
                    {
                        _7582 = _7587.y;
                    }
                    else
                    {
                        _7582 = _7591.y;
                    }
                    float _7583;
                    if (_7619.z <= 0.003130800090730190277099609375)
                    {
                        _7583 = _7587.z;
                    }
                    else
                    {
                        _7583 = _7591.z;
                    }
                    _3891 = vec4(vec3(_7581, _7582, _7583), _4894);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_4671 == 2)
                {
                    vec3 _7620;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _7620 = vNormal.xyz;
                    }
                    else
                    {
                        _7620 = _3907;
                    }
                    if (dot(_7620, vView.xyz) > 0.0)
                    {
                        _7620 = -_7620;
                    }
                    vec3 _7824 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7860 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7864 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7868 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7869 = cross(_7864, _7868);
                    vec3 _7878 = vec3(dot(_7824, _7869), dot(_7824, cross(_7868, _7860)), dot(_7824, cross(_7860, _7864))) / vec3(dot(_7860, _7869));
                    vec3 _7645 = -vView.xyz;
                    vec3 _7969 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7973 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7977 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7978 = cross(_7973, _7977);
                    vec3 _7647 = normalize(vec3(dot(_7645, _7978), dot(_7645, cross(_7977, _7969)), dot(_7645, cross(_7969, _7973))) / vec3(dot(_7969, _7978)));
                    vec3 _8078 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8082 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8086 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8087 = cross(_8082, _8086);
                    vec3 _7650 = normalize(vec3(dot(_7620, _8087), dot(_7620, cross(_8086, _8078)), dot(_7620, cross(_8078, _8082))) / vec3(dot(_8078, _8087)));
                    vec3 _7655 = normalize(vec3(_7650.xy * 0.00999999977648258209228515625, _7650.z));
                    vec3 _7621;
                    if (abs(_7655.z) < 0.89999997615814208984375)
                    {
                        _7621 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _7621 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7664 = normalize(cross(_7621, _7655));
                    vec2 _7668 = _4657 * SceneWater_1.gWaterParams.x;
                    vec3 _7676 = normalize((_7655 + (_7664 * _7668.x)) + (cross(_7655, _7664) * _7668.y));
                    vec3 _7678 = reflect(-_7647, _7676);
                    float _7679 = dot(_7678, _7655);
                    vec3 _7622;
                    if (_7679 < 0.0)
                    {
                        _7622 = normalize(_7678 - (_7655 * (2.0 * _7679)));
                    }
                    else
                    {
                        _7622 = _7678;
                    }
                    float _8186 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _8207 = vec4(_7878, 1.0);
                    vec3 _8215 = vec3(dot(_8207, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_8207, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_8207, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _8254 = _8215 + (vec3(dot(_7655, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7655, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7655, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_8215.z))));
                    vec3 _7703 = normalize(vec3(dot(_7622, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7622, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7622, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _8292 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16089;
                    float _16090;
                    float _16091;
                    float _16092;
                    float _16093;
                    do
                    {
                        vec2 _16125 = vec2(0.0);
                        float _16126 = 0.0;
                        float _16127 = 0.0;
                        float _16128 = 0.0;
                        float _16129 = 0.0;
                        bool _8314;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _8314 = true;
                        }
                        else
                        {
                            _8314 = _8186 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_8314)
                        {
                            _8314 = true;
                        }
                        else
                        {
                            _8314 = _8254.z <= 0.0500000007450580596923828125;
                        }
                        if (_8314)
                        {
                            _16089 = _16125;
                            _16090 = _16126;
                            _16091 = _16127;
                            _16092 = _16128;
                            _16093 = _16129;
                            break;
                        }
                        float _8369 = _7703.z;
                        float _8315;
                        if (_8369 < 0.0)
                        {
                            _8315 = min(SceneWater_1.gWaterSsr.params.z, (_8254.z - 0.0500000007450580596923828125) / (-_8369));
                        }
                        else
                        {
                            _8315 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_8315 <= 0.0)
                        {
                            _16089 = _16125;
                            _16090 = _16126;
                            _16091 = _16127;
                            _16092 = _16128;
                            _16093 = _16129;
                            break;
                        }
                        vec3 _8386 = _8254 + (_7703 * _8315);
                        float _8675 = _8254.z;
                        vec3 _8696 = vec3((((vec2(((_8254.x * SceneWater_1.gWaterSsr.projection.x) / _8675) + SceneWater_1.gWaterSsr.projection.z, -(((_8254.y * SceneWater_1.gWaterSsr.projection.y) / _8675) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8675);
                        float _8703 = _8386.z;
                        vec3 _8724 = vec3((((vec2(((_8386.x * SceneWater_1.gWaterSsr.projection.x) / _8703) + SceneWater_1.gWaterSsr.projection.z, -(((_8386.y * SceneWater_1.gWaterSsr.projection.y) / _8703) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8703);
                        vec2 _8396 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _8398 = _8696.xy;
                        vec2 _8399 = _8724.xy - _8398;
                        float _8400 = length(_8399);
                        float _8728 = _8399.x;
                        float _8725;
                        if (_8728 > 0.0)
                        {
                            _8725 = min(1.0, (_8396.x - _8696.x) / _8728);
                        }
                        else
                        {
                            if (_8728 < 0.0)
                            {
                                _8725 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _8696.x) / _8728);
                            }
                            else
                            {
                                _8725 = 1.0;
                            }
                        }
                        float _8747 = _8399.y;
                        if (_8747 > 0.0)
                        {
                            _8725 = min(_8725, (_8396.y - _8696.y) / _8747);
                        }
                        else
                        {
                            if (_8747 < 0.0)
                            {
                                _8725 = min(_8725, (SceneWater_1.gWaterSsr.viewport.y - _8696.y) / _8747);
                            }
                        }
                        float _8768 = max(_8725, 0.0);
                        if ((_8400 * _8768) < 1.5)
                        {
                            _16089 = _16125;
                            _16090 = _16126;
                            _16091 = _16127;
                            _16092 = _16128;
                            _16093 = _16129;
                            break;
                        }
                        int _8409 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _8318 = -1.0;
                        _8314 = true;
                        bool _8316 = false;
                        float _8319 = _8254.z;
                        float _8320 = 0.0;
                        bool _8317 = true;
                        float _8321 = 0.0;
                        int _8322 = 0;
                        int _8323 = 0;
                        float _8411 = _8696.z;
                        float _8416 = float(_8409);
                        float _8420 = _8724.z - _8411;
                        float _8324;
                        float _8325;
                        bool _8326;
                        bool _8327;
                        bool _8328;
                        bool _8329;
                        bool _8330;
                        bool _8331;
                        bool _8332;
                        bool _8336;
                        float _8337;
                        float _8338;
                        for (;;)
                        {
                            if (!(_8322 < 128))
                            {
                                _8324 = -1.0;
                                break;
                            }
                            if (_8323 >= _8409)
                            {
                                _8324 = -1.0;
                                break;
                            }
                            float _8439 = (((float(_8323) + 1.0) - _8292) / _8416) * _8768;
                            float _8441 = 1.0 / mix(_8411, _8724.z, _8439);
                            float _8444 = (_8318 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_8314)
                            {
                                _8326 = !_8316;
                            }
                            else
                            {
                                _8326 = false;
                            }
                            if (_8326)
                            {
                                _8327 = _8318 > 0.0;
                            }
                            else
                            {
                                _8327 = false;
                            }
                            if (_8327)
                            {
                                _8328 = _8319 < _8444;
                            }
                            else
                            {
                                _8328 = false;
                            }
                            if (_8328)
                            {
                                _8329 = _8444 < _8441;
                            }
                            else
                            {
                                _8329 = false;
                            }
                            if (_8329)
                            {
                                float _8474 = ((1.0 / _8444) - _8411) / _8420;
                                if (_8474 > _8320)
                                {
                                    _8330 = _8474 < _8439;
                                }
                                else
                                {
                                    _8330 = false;
                                }
                                if (_8330)
                                {
                                    _8324 = _8474;
                                    _8325 = _8444;
                                }
                                else
                                {
                                    _8324 = _8439;
                                    _8325 = _8441;
                                }
                            }
                            else
                            {
                                _8330 = _8329;
                                _8324 = _8439;
                                _8325 = _8441;
                            }
                            if (!_8330)
                            {
                                _8323++;
                            }
                            if ((_8324 * _8400) >= 1.5)
                            {
                                float _8496 = _8324;
                                vec2 _8498 = mix(_8398, _8724.xy, vec2(_8496));
                                vec4 _8778 = texelFetch(tex11, ivec2(int(_8498.x), int(_8498.y)), 0);
                                float _8780 = _8778.w;
                                float _8501 = _8325 - _8780;
                                if (_8501 > 0.0)
                                {
                                    _8331 = _8314;
                                }
                                else
                                {
                                    _8331 = false;
                                }
                                if (_8331)
                                {
                                    _8332 = _8501 < (SceneWater_1.gWaterSsr.params.y + abs(_8325 - _8319));
                                }
                                else
                                {
                                    _8332 = false;
                                }
                                if (_8332)
                                {
                                    float _8333 = _8320;
                                    float _8334 = _8324;
                                    int _8335 = 0;
                                    for (;;)
                                    {
                                        if (!(_8335 < 5))
                                        {
                                            break;
                                        }
                                        float _8532 = (_8333 + _8334) * 0.5;
                                        vec2 _8536 = mix(_8398, _8724.xy, vec2(_8532));
                                        if ((1.0 / mix(_8411, _8724.z, _8532)) > texelFetch(tex11, ivec2(int(_8536.x), int(_8536.y)), 0).w)
                                        {
                                            _8337 = _8333;
                                            _8338 = _8532;
                                        }
                                        else
                                        {
                                            _8337 = _8532;
                                            _8338 = _8334;
                                        }
                                        _8333 = _8337;
                                        _8334 = _8338;
                                        _8335++;
                                        continue;
                                    }
                                    float _8554 = 1.0 / mix(_8411, _8724.z, _8333);
                                    float _8557 = 1.0 / mix(_8411, _8724.z, _8334);
                                    vec2 _8562 = mix(_8398, _8724.xy, vec2(_8334));
                                    if ((_8557 - texelFetch(tex11, ivec2(int(_8562.x), int(_8562.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_8557 - _8554)))
                                    {
                                        vec2 _8808 = mix(_8398, _8724.xy, vec2(_8333)) - vec2(0.5);
                                        vec2 _8809 = floor(_8808);
                                        vec2 _8810 = _8808 - _8809;
                                        vec2 _8812 = _8809 + vec2(0.5);
                                        vec2 _8814 = _8809 + vec2(1.5, 0.5);
                                        float _8816 = _8810.x;
                                        vec2 _8818 = _8809 + vec2(0.5, 1.5);
                                        vec2 _8820 = _8809 + vec2(1.5);
                                        float _8572 = _8554 - mix(mix(texelFetch(tex11, ivec2(int(_8812.x), int(_8812.y)), 0).w, texelFetch(tex11, ivec2(int(_8814.x), int(_8814.y)), 0).w, _8816), mix(texelFetch(tex11, ivec2(int(_8818.x), int(_8818.y)), 0).w, texelFetch(tex11, ivec2(int(_8820.x), int(_8820.y)), 0).w, _8816), _8810.y);
                                        vec2 _8876 = mix(_8398, _8724.xy, vec2(_8334)) - vec2(0.5);
                                        vec2 _8877 = floor(_8876);
                                        vec2 _8878 = _8876 - _8877;
                                        vec2 _8880 = _8877 + vec2(0.5);
                                        vec2 _8882 = _8877 + vec2(1.5, 0.5);
                                        float _8884 = _8878.x;
                                        vec2 _8886 = _8877 + vec2(0.5, 1.5);
                                        vec2 _8888 = _8877 + vec2(1.5);
                                        float _8577 = _8557 - mix(mix(texelFetch(tex11, ivec2(int(_8880.x), int(_8880.y)), 0).w, texelFetch(tex11, ivec2(int(_8882.x), int(_8882.y)), 0).w, _8884), mix(texelFetch(tex11, ivec2(int(_8886.x), int(_8886.y)), 0).w, texelFetch(tex11, ivec2(int(_8888.x), int(_8888.y)), 0).w, _8884), _8878.y);
                                        if (_8577 > _8572)
                                        {
                                            _8318 = max(_8333 + ((_8334 - _8333) * clamp((-_8572) / (_8577 - _8572), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _8318 = _8334;
                                        }
                                        _8324 = _8318;
                                        break;
                                    }
                                }
                                bool _8597 = _8501 <= 0.0;
                                if (_8317)
                                {
                                    _8336 = _8597;
                                }
                                else
                                {
                                    _8336 = false;
                                }
                                _8317 = _8336;
                                _8318 = _8780;
                                _8314 = _8597;
                            }
                            if (_8317)
                            {
                                _8321 = _8324;
                            }
                            _8316 = _8330;
                            _8319 = _8325;
                            _8320 = _8324;
                            _8322++;
                            continue;
                        }
                        if (_8324 < 0.0)
                        {
                            float _8947 = _8254.z;
                            float _8948 = _8386.z - _8947;
                            float _8941;
                            if (abs(_8948) > 9.9999997473787516355514526367188e-05)
                            {
                                _8941 = clamp(((1.0 / mix(_8411, _8724.z, _8321)) - _8947) / _8948, 0.0, 1.0);
                            }
                            else
                            {
                                _8941 = _8321;
                            }
                            float _8958 = _8941 * _8315;
                            _16129 = _8958;
                            _16089 = _16125;
                            _16090 = _16126;
                            _16091 = _16127;
                            _16092 = _16128;
                            _16093 = _8958;
                            break;
                        }
                        vec2 _16154 = mix(_8398, _8724.xy, vec2(_8324));
                        float _16155 = 1.0 / mix(_8411, _8724.z, _8324);
                        float _8965 = _8254.z;
                        float _8966 = _8386.z - _8965;
                        float _8959;
                        if (abs(_8966) > 9.9999997473787516355514526367188e-05)
                        {
                            _8959 = clamp(((1.0 / mix(_8411, _8724.z, _8324)) - _8965) / _8966, 0.0, 1.0);
                        }
                        else
                        {
                            _8959 = _8324;
                        }
                        float _8976 = _8959 * _8315;
                        float _16156 = _8976;
                        float _16158 = _8976;
                        vec2 _8643 = min(_16154 - SceneWater_1.gWaterSsr.viewport.xy, _8396 - _16154) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _8325 = clamp(min(_8643.x, _8643.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _8325 = 1.0;
                        }
                        _16089 = _16154;
                        _16090 = _16155;
                        _16091 = _16156;
                        _16092 = ((_8325 * clamp((_8369 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16156 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _8186));
                        _16093 = _16158;
                        break;
                    } while(false);
                    vec3 _16055;
                    bool _16056;
                    do
                    {
                        vec3 _16068 = _7622;
                        bool _16069 = false;
                        if (_16091 > 0.0)
                        {
                            vec3 _8990 = (_7878 + (_7622 * _16091)) - SceneWater_1.gWaterProbe.xyz;
                            float _8991 = length(_8990);
                            if (_8991 > 0.5)
                            {
                                vec3 _8995 = _8990 / vec3(_8991);
                                _16068 = _8995;
                                _16055 = _8995;
                                _16056 = _16069;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _9023;
                            do
                            {
                                vec3 _9024 = _7878;
                                int _9033 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_9033 == 1)
                                {
                                    vec3 _9043 = _9024;
                                    vec2 _9049 = abs(_9043.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _9054 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_9049.x, _9049.y));
                                    if (_9054 <= 0.0)
                                    {
                                        _9023 = _7622;
                                        break;
                                    }
                                    vec3 _9059 = _9024;
                                    _9059.z = clamp(_9059.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _9024 = _9059;
                                    float _9025;
                                    if (abs(_7622.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9025 = _7622.x;
                                    }
                                    else
                                    {
                                        _9025 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9026;
                                    if (abs(_7622.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9026 = _7622.y;
                                    }
                                    else
                                    {
                                        _9026 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9027;
                                    if (abs(_7622.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9027 = _7622.z;
                                    }
                                    else
                                    {
                                        _9027 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9084 = _9025;
                                    vec3 _9087 = vec3(_9084, _9026, _9027);
                                    vec3 _9094 = max((SceneWater_1.gWaterBoxMax.xyz - _9024) / _9087, (SceneWater_1.gWaterBoxMin.xyz - _9024) / _9087);
                                    float _9099 = min(_9094.x, min(_9094.y, _9094.z));
                                    if (_9099 <= 0.0)
                                    {
                                        _9023 = _7622;
                                        break;
                                    }
                                    vec3 _9107 = normalize((_9024 + (_7622 * _9099)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_7622.z > 0.0)
                                    {
                                        _9025 = _9054 * clamp((_9107.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9025 = _9054;
                                    }
                                    _9023 = normalize(mix(_7622, _9107, vec3(_9025)));
                                    break;
                                }
                                if (_9033 == 2)
                                {
                                    vec3 _9131;
                                    do
                                    {
                                        vec3 _9135 = _9024 - SceneWater_1.gWaterProbe.xyz;
                                        float _9136 = dot(_9135, _7622);
                                        float _9139 = dot(_9135, _9135) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_9139 >= 0.0)
                                        {
                                            _9131 = _7622;
                                            break;
                                        }
                                        _9131 = normalize(_9135 + (_7622 * ((-_9136) + sqrt(max((_9136 * _9136) - _9139, 0.0)))));
                                        break;
                                    } while(false);
                                    _9023 = _9131;
                                    break;
                                }
                                _9023 = _7622;
                                break;
                            } while(false);
                            _16068 = _9023;
                            _16055 = _9023;
                            _16056 = _16069;
                            break;
                        }
                        _9154 = false;
                        vec3 _8980;
                        bool _9155;
                        do
                        {
                            _8980 = _7622;
                            float _9305 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _9169 = _7878 - SceneWater_1.gWaterProbe.xyz;
                            float _9171 = max(length(_9169), 0.5);
                            float _9156;
                            if (length(_9169) > 0.5)
                            {
                                _9156 = length(_9169) - textureLod(tex10, vec3(_9169.xzy), 0.0).w;
                            }
                            else
                            {
                                _9156 = -1.0;
                            }
                            float _9157;
                            if (_16093 > 0.0)
                            {
                                vec3 _9183 = _9169 + (_7622 * _16093);
                                vec3 _9336 = vec3(_9183.xzy);
                                vec3 _9338;
                                do
                                {
                                    vec3 _9342 = abs(_9336);
                                    float _9343 = _9342.x;
                                    float _9344 = _9342.y;
                                    float _9347 = max(_9343, max(_9344, _9342.z));
                                    vec3 _9349 = _9336 / vec3(_9347);
                                    vec3 _9364 = (((min(floor(((_9349 * 0.5) + vec3(0.5)) * _9305), vec3(_9305 - 1.0)) + vec3(0.5)) / vec3(_9305)) * 2.0) - vec3(1.0);
                                    if (_9343 >= _9347)
                                    {
                                        _9338 = vec3(_9349.x, _9364.yz);
                                        break;
                                    }
                                    if (_9344 >= _9347)
                                    {
                                        _9338 = vec3(_9364.x, _9349.y, _9364.z);
                                        break;
                                    }
                                    _9338 = vec3(_9364.xy, _9349.z);
                                    break;
                                } while(false);
                                _9156 = _16093;
                                _9157 = length(_9183) - textureLod(tex10, _9338, 0.0).w;
                            }
                            else
                            {
                                float _9180 = _9156;
                                _9156 = 0.0;
                                _9157 = _9180;
                            }
                            int _9158 = 1;
                            bool _9159;
                            float _9164;
                            vec3 _9402;
                            vec3 _9466;
                            for (;;)
                            {
                                bool _9188_ladder_break = false;
                                do
                                {
                                    if (!(_9158 <= 12))
                                    {
                                        _9188_ladder_break = true;
                                        break;
                                    }
                                    float _9197 = float(_9158) * 0.07916666567325592041015625;
                                    float _9200 = (_9171 * _9197) / (1.0 - _9197);
                                    if (_9200 <= _9156)
                                    {
                                        break;
                                    }
                                    vec3 _9206 = _9169 + (_7622 * _9200);
                                    vec3 _9400 = vec3(_9206.xzy);
                                    do
                                    {
                                        vec3 _9406 = abs(_9400);
                                        float _9407 = _9406.x;
                                        float _9408 = _9406.y;
                                        float _9411 = max(_9407, max(_9408, _9406.z));
                                        vec3 _9413 = _9400 / vec3(_9411);
                                        vec3 _9428 = (((min(floor(((_9413 * 0.5) + vec3(0.5)) * _9305), vec3(_9305 - 1.0)) + vec3(0.5)) / vec3(_9305)) * 2.0) - vec3(1.0);
                                        if (_9407 >= _9411)
                                        {
                                            _9402 = vec3(_9413.x, _9428.yz);
                                            break;
                                        }
                                        if (_9408 >= _9411)
                                        {
                                            _9402 = vec3(_9428.x, _9413.y, _9428.z);
                                            break;
                                        }
                                        _9402 = vec3(_9428.xy, _9413.z);
                                        break;
                                    } while(false);
                                    float _9394 = length(_9206) - textureLod(tex10, _9402, 0.0).w;
                                    if (_9394 >= 0.0)
                                    {
                                        _9159 = _9157 < 0.0;
                                    }
                                    else
                                    {
                                        _9159 = false;
                                    }
                                    if (_9159)
                                    {
                                        float _9160 = _9156;
                                        float _9161 = _9200;
                                        float _9162 = _9394;
                                        int _9163 = 0;
                                        for (;;)
                                        {
                                            if (!(_9163 < 5))
                                            {
                                                break;
                                            }
                                            float _9226 = _9161;
                                            float _9228 = (_9160 + _9226) * 0.5;
                                            vec3 _9230 = _9169 + (_7622 * _9228);
                                            vec3 _9464 = vec3(_9230.xzy);
                                            do
                                            {
                                                vec3 _9470 = abs(_9464);
                                                float _9471 = _9470.x;
                                                float _9472 = _9470.y;
                                                float _9475 = max(_9471, max(_9472, _9470.z));
                                                vec3 _9477 = _9464 / vec3(_9475);
                                                vec3 _9492 = (((min(floor(((_9477 * 0.5) + vec3(0.5)) * _9305), vec3(_9305 - 1.0)) + vec3(0.5)) / vec3(_9305)) * 2.0) - vec3(1.0);
                                                if (_9471 >= _9475)
                                                {
                                                    _9466 = vec3(_9477.x, _9492.yz);
                                                    break;
                                                }
                                                if (_9472 >= _9475)
                                                {
                                                    _9466 = vec3(_9492.x, _9477.y, _9492.z);
                                                    break;
                                                }
                                                _9466 = vec3(_9492.xy, _9477.z);
                                                break;
                                            } while(false);
                                            float _9458 = length(_9230) - textureLod(tex10, _9466, 0.0).w;
                                            if (_9458 >= 0.0)
                                            {
                                                _9161 = _9228;
                                                _9162 = _9458;
                                            }
                                            else
                                            {
                                                _9160 = _9228;
                                            }
                                            _9163++;
                                            continue;
                                        }
                                        vec3 _9244 = _9169 + (_7622 * _9161);
                                        if (_9162 <= ((0.5 + ((length(_9244) * 12.0) / _9305)) + (_9161 - _9160)))
                                        {
                                            vec3 _9259 = _9169 + (_7622 * _9160);
                                            float _9521 = length(_9259) - textureLod(tex10, vec3(_9259.xzy), 0.0).w;
                                            float _9536 = length(_9244) - textureLod(tex10, vec3(_9244.xzy), 0.0).w;
                                            if (_9536 > _9521)
                                            {
                                                _9164 = max(_9160 + ((_9161 - _9160) * clamp((-_9521) / (_9536 - _9521), -1.0, 2.0)), 0.5 * _9161);
                                            }
                                            else
                                            {
                                                _9164 = _9161;
                                            }
                                            _8980 = _9169 + (_7622 * _9164);
                                            _9154 = true;
                                            _9155 = true;
                                            _9188_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _9156 = _9200;
                                    _9157 = _9394;
                                    break;
                                } while(false);
                                if (_9188_ladder_break)
                                {
                                    break;
                                }
                                _9158++;
                                continue;
                            }
                            if (_9154)
                            {
                                break;
                            }
                            _9154 = true;
                            _9155 = false;
                            break;
                        } while(false);
                        if (_9155)
                        {
                            vec3 _9010 = normalize(_8980);
                            _16068 = _9010;
                            _16055 = _9010;
                            _16056 = _16069;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16069 = true;
                            vec3 _9544;
                            do
                            {
                                vec3 _9548 = _7878 - SceneWater_1.gWaterFarProbe.xyz;
                                float _9549 = dot(_9548, _7622);
                                float _9552 = dot(_9548, _9548) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_9552 >= 0.0)
                                {
                                    _9544 = _7622;
                                    break;
                                }
                                _9544 = normalize(_9548 + (_7622 * ((-_9549) + sqrt(max((_9549 * _9549) - _9552, 0.0)))));
                                break;
                            } while(false);
                            _16068 = _9544;
                        }
                        _16055 = _16068;
                        _16056 = _16069;
                        break;
                    } while(false);
                    vec3 _9572 = vec3(_16055.xzy);
                    float _9587 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _9589;
                    do
                    {
                        if (_16056)
                        {
                            _9589 = textureLod(tex14, _9572, _9587);
                            break;
                        }
                        _9589 = textureLod(tex10, _9572, _9587);
                        break;
                    } while(false);
                    vec3 _7623;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _9609 = vec2(max(_8186, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16028 = _7622;
                        vec3 _16029 = _7655;
                        vec2 _16032 = _9609 * _9609;
                        vec3 _9616 = _7655 - (_7622 * dot(_7655, _7622));
                        float _9617 = length(_9616);
                        vec3 _9604;
                        if (_9617 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_7622.z) < 0.89999997615814208984375)
                            {
                                _9604 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _9604 = vec3(1.0, 0.0, 0.0);
                            }
                            _9604 = normalize(cross(cross(_7622, _9604), _7622));
                        }
                        else
                        {
                            _9604 = _9616 / vec3(_9617);
                        }
                        vec3 _9638 = cross(_7622, _9604);
                        int _7624 = 0;
                        _7623 = _9589.xyz;
                        vec3 _9648;
                        bool _9649;
                        vec3 _9650;
                        for (;;)
                        {
                            if (!(_7624 < 32))
                            {
                                break;
                            }
                            if (_7624 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _9655 = SceneWater_1.gWaterLights.data[_7624].xyz - _7878;
                                float _9656 = length(_9655);
                                if (_9656 < 0.00999999977648258209228515625)
                                {
                                    _9648 = vec3(0.0);
                                    break;
                                }
                                vec3 _9661 = _9655 / vec3(_9656);
                                float _9663 = dot(_9661, _16028);
                                float _9667 = clamp(dot(_9661, _16029) * 20.0, 0.0, 1.0);
                                if (_9663 < 0.001000000047497451305389404296875)
                                {
                                    _9649 = true;
                                }
                                else
                                {
                                    _9649 = _9667 <= 0.0;
                                }
                                if (_9649)
                                {
                                    _9648 = vec3(0.0);
                                    break;
                                }
                                float _9679 = atan(SceneWater_1.gWaterLights.data[_7624].w / max(_9656, 5.0));
                                float _9680 = _9679 * _9679;
                                vec2 _9683 = _16032 + vec2(_9680);
                                vec2 _9690 = vec2(dot(_9661, _9638), dot(_9661, _9604)) / vec2(_9663);
                                float _9691 = _9690.x;
                                float _9693 = _9683.x;
                                float _9696 = _9690.y;
                                float _9698 = _9683.y;
                                float _9700 = (1.0 + ((_9691 * _9691) / _9693)) + ((_9696 * _9696) / _9698);
                                vec3 _9711 = SceneWater_1.gWaterLightColors.data[_7624].xyz * ((_9680 * _9667) / (((((sqrt(_9693 * _9698) * _9700) * _9700) * _9663) * _9663) * _9663));
                                if (max(_9711.x, max(_9711.y, _9711.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _9648 = vec3(0.0);
                                    break;
                                }
                                vec3 _9720 = SceneWater_1.gWaterLights.data[_7624].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _9721 = length(_9720);
                                if (_9721 > 0.00999999977648258209228515625)
                                {
                                    _9650 = _9711 * clamp(((textureLod(tex10, vec3((_9720 / vec3(_9721)).xzy), 0.0).w - _9721) / max(SceneWater_1.gWaterLightColors.data[_7624].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _9650 = _9711;
                                }
                                _9648 = _9650;
                                break;
                            } while(false);
                            _7624++;
                            _7623 += _9648;
                            continue;
                        }
                    }
                    else
                    {
                        _7623 = _9589.xyz;
                    }
                    vec4 _9768;
                    do
                    {
                        if (_16092 <= 0.0)
                        {
                            _9768 = vec4(0.0);
                            break;
                        }
                        float _9785 = ((_8186 * SceneWater_1.gWaterSsr.fade.y) * _16091) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16090, 0.0500000007450580596923828125)));
                        vec3 _9769;
                        if (false)
                        {
                            float _9801 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _9810 = clamp(log2(max(max(_9785, _9785 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _9770 = 0;
                            _9769 = vec3(0.0);
                            vec3 _10067;
                            float _10222;
                            float _10239;
                            float _10256;
                            for (;;)
                            {
                                if (!(_9770 < 4))
                                {
                                    break;
                                }
                                vec2 _9831 = vec2(_16089.x, clamp(_16089.y + ((((float(_9770) + _8292) * 0.5) - 1.0) * _9785), SceneWater_1.gWaterSsr.viewport.y, _9801));
                                _10066 = false;
                                do
                                {
                                    float _10080 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16090, 0.0500000007450580596923828125)));
                                    vec2 _10083 = _9831 / SceneWater_1.gWaterSsr.target.xy;
                                    int _10068 = 0;
                                    float _10069 = _9810;
                                    float _10070 = 1.0;
                                    vec3 _10071 = vec3(0.0);
                                    vec2 _10085 = _9831 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_10068 < 8))
                                        {
                                            break;
                                        }
                                        if (_10069 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _10099 = _10069;
                                        vec4 _10100 = textureLod(tex11, _10083, _10099);
                                        float _10227 = (0.25 + (0.0500000007450580596923828125 * _16090)) + (exp2(_10099) * _10080);
                                        float _10229 = abs(_10100.w - _16090);
                                        if (_10229 < (2.0 * _10227))
                                        {
                                            _10222 = clamp(2.0 - (_10229 / _10227), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10222 = 0.0;
                                        }
                                        float _10107 = _10070;
                                        float _10108 = _10222 * _10107;
                                        vec3 _10112 = _10071 + (_10100.xyz * _10108);
                                        float _10114 = _10107 - _10108;
                                        if (_10114 <= 0.001000000047497451305389404296875)
                                        {
                                            _10066 = true;
                                            _10067 = _10112;
                                            break;
                                        }
                                        _10068++;
                                        _10069 -= 1.0;
                                        _10070 = _10114;
                                        _10071 = _10112;
                                        continue;
                                    }
                                    if (_10066)
                                    {
                                        break;
                                    }
                                    vec4 _10129 = textureLod(tex11, _10083, 0.0);
                                    vec4 _10072 = _10129;
                                    float _10244 = (0.25 + (0.0500000007450580596923828125 * _16090)) + _10080;
                                    float _10246 = abs(_10129.w - _16090);
                                    if (_10246 < (2.0 * _10244))
                                    {
                                        _10239 = clamp(2.0 - (_10246 / _10244), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10239 = 0.0;
                                    }
                                    if (_10239 < 1.0)
                                    {
                                        vec2 _10135 = floor(_10085);
                                        vec2 _10136 = _10085 - _10135;
                                        int _10073 = 0;
                                        vec3 _10075 = vec3(0.0);
                                        float _10074 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_10073 < 4))
                                            {
                                                break;
                                            }
                                            int _10145 = _10073;
                                            vec2 _10151 = vec2(float(_10145 & 1), float(_10145 >> 1));
                                            vec2 _10154 = (_10135 + _10151) + vec2(0.5);
                                            vec4 _10162 = texelFetch(tex11, ivec2(int(_10154.x), int(_10154.y)), 0);
                                            vec2 _10166 = mix(vec2(1.0) - _10136, _10136, _10151);
                                            float _10261 = (0.25 + (0.0500000007450580596923828125 * _16090)) + _10080;
                                            float _10263 = abs(_10162.w - _16090);
                                            if (_10263 < (2.0 * _10261))
                                            {
                                                _10256 = clamp(2.0 - (_10263 / _10261), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _10256 = 0.0;
                                            }
                                            float _10172 = (_10166.x * _10166.y) * _10256;
                                            _10073++;
                                            _10075 += (_10162.xyz * _10172);
                                            _10074 += _10172;
                                            continue;
                                        }
                                        if (_10074 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _10192 = _10072;
                                            vec3 _10195 = mix(_10075 / vec3(_10074), _10192.xyz, vec3(_10239));
                                            vec4 _16665 = _10192;
                                            _16665.x = _10195.x;
                                            _16665.y = _10195.y;
                                            _16665.z = _10195.z;
                                            _10072 = _16665;
                                        }
                                    }
                                    _10066 = true;
                                    _10067 = _10071 + (_10072.xyz * _10070);
                                    break;
                                } while(false);
                                _9770++;
                                _9769 += _10067;
                                continue;
                            }
                            _9769 *= vec3(0.25);
                        }
                        else
                        {
                            _9859 = false;
                            vec3 _9860;
                            do
                            {
                                float _9873 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16090, 0.0500000007450580596923828125)));
                                vec2 _9876 = _16089 / SceneWater_1.gWaterSsr.target.xy;
                                int _9861 = 0;
                                float _9862 = clamp(log2(max(_9785, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _9863 = 1.0;
                                vec3 _9864 = vec3(0.0);
                                vec2 _9878 = _16089 - vec2(0.5);
                                float _10015;
                                for (;;)
                                {
                                    if (!(_9861 < 8))
                                    {
                                        break;
                                    }
                                    if (_9862 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _9892 = _9862;
                                    vec4 _9893 = textureLod(tex11, _9876, _9892);
                                    float _10020 = (0.25 + (0.0500000007450580596923828125 * _16090)) + (exp2(_9892) * _9873);
                                    float _10022 = abs(_9893.w - _16090);
                                    if (_10022 < (2.0 * _10020))
                                    {
                                        _10015 = clamp(2.0 - (_10022 / _10020), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10015 = 0.0;
                                    }
                                    float _9900 = _9863;
                                    float _9901 = _10015 * _9900;
                                    vec3 _9905 = _9864 + (_9893.xyz * _9901);
                                    float _9907 = _9900 - _9901;
                                    if (_9907 <= 0.001000000047497451305389404296875)
                                    {
                                        _9859 = true;
                                        _9860 = _9905;
                                        break;
                                    }
                                    _9861++;
                                    _9862 -= 1.0;
                                    _9863 = _9907;
                                    _9864 = _9905;
                                    continue;
                                }
                                if (_9859)
                                {
                                    break;
                                }
                                vec4 _9922 = textureLod(tex11, _9876, 0.0);
                                vec4 _9865 = _9922;
                                float _10037 = (0.25 + (0.0500000007450580596923828125 * _16090)) + _9873;
                                float _10039 = abs(_9922.w - _16090);
                                float _10032;
                                if (_10039 < (2.0 * _10037))
                                {
                                    _10032 = clamp(2.0 - (_10039 / _10037), 0.0, 1.0);
                                }
                                else
                                {
                                    _10032 = 0.0;
                                }
                                if (_10032 < 1.0)
                                {
                                    vec2 _9928 = floor(_9878);
                                    vec2 _9929 = _9878 - _9928;
                                    int _9866 = 0;
                                    vec3 _9868 = vec3(0.0);
                                    float _9867 = 0.0;
                                    float _10049;
                                    for (;;)
                                    {
                                        if (!(_9866 < 4))
                                        {
                                            break;
                                        }
                                        int _9938 = _9866;
                                        vec2 _9944 = vec2(float(_9938 & 1), float(_9938 >> 1));
                                        vec2 _9947 = (_9928 + _9944) + vec2(0.5);
                                        vec4 _9955 = texelFetch(tex11, ivec2(int(_9947.x), int(_9947.y)), 0);
                                        vec2 _9959 = mix(vec2(1.0) - _9929, _9929, _9944);
                                        float _10054 = (0.25 + (0.0500000007450580596923828125 * _16090)) + _9873;
                                        float _10056 = abs(_9955.w - _16090);
                                        if (_10056 < (2.0 * _10054))
                                        {
                                            _10049 = clamp(2.0 - (_10056 / _10054), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10049 = 0.0;
                                        }
                                        float _9965 = (_9959.x * _9959.y) * _10049;
                                        _9866++;
                                        _9868 += (_9955.xyz * _9965);
                                        _9867 += _9965;
                                        continue;
                                    }
                                    if (_9867 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _9985 = _9865;
                                        vec3 _9988 = mix(_9868 / vec3(_9867), _9985.xyz, vec3(_10032));
                                        vec4 _16659 = _9985;
                                        _16659.x = _9988.x;
                                        _16659.y = _9988.y;
                                        _16659.z = _9988.z;
                                        _9865 = _16659;
                                    }
                                }
                                _9859 = true;
                                _9860 = _9864 + (_9865.xyz * _9863);
                                break;
                            } while(false);
                            _9769 = _9860;
                        }
                        _9768 = vec4(_9769, _16092);
                        break;
                    } while(false);
                    vec3 _10292;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _10292 = _9768.xyz * _9768.w;
                            break;
                        }
                        _10292 = mix(_7623, _9768.xyz, vec3(_9768.w));
                        break;
                    } while(false);
                    float _7786 = 1.0 - clamp(dot(_7676, _7647), 0.0, 1.0);
                    float _7787 = _7786 * _7786;
                    float _7625;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _7625 = 1.0;
                    }
                    else
                    {
                        _7625 = _3892.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _7787) * _7787) * _7786), SceneWater_1.gWaterParams.y);
                    }
                    _3894 = max(_10292 - vec3(1.0), vec3(0.0)) * _7625;
                    vec3 _10348 = clamp(_10292, vec3(0.0), vec3(1.0));
                    vec3 _10316 = _10348 * 12.9200000762939453125;
                    vec3 _10320 = (pow(_10348, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _10310;
                    if (_10348.x <= 0.003130800090730190277099609375)
                    {
                        _10310 = _10316.x;
                    }
                    else
                    {
                        _10310 = _10320.x;
                    }
                    float _10311;
                    if (_10348.y <= 0.003130800090730190277099609375)
                    {
                        _10311 = _10316.y;
                    }
                    else
                    {
                        _10311 = _10320.y;
                    }
                    float _10312;
                    if (_10348.z <= 0.003130800090730190277099609375)
                    {
                        _10312 = _10316.z;
                    }
                    else
                    {
                        _10312 = _10320.z;
                    }
                    _3892 = vec4(vec3(_10310, _10311, _10312), _7625);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_4671 == 3)
                {
                    vec3 _10349;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _10349 = vNormal.xyz;
                    }
                    else
                    {
                        _10349 = _3907;
                    }
                    if (dot(_10349, vView.xyz) > 0.0)
                    {
                        _10349 = -_10349;
                    }
                    vec3 _10553 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10589 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10593 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10597 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10598 = cross(_10593, _10597);
                    vec3 _10607 = vec3(dot(_10553, _10598), dot(_10553, cross(_10597, _10589)), dot(_10553, cross(_10589, _10593))) / vec3(dot(_10589, _10598));
                    vec3 _10374 = -vView.xyz;
                    vec3 _10698 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10702 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10706 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10707 = cross(_10702, _10706);
                    vec3 _10376 = normalize(vec3(dot(_10374, _10707), dot(_10374, cross(_10706, _10698)), dot(_10374, cross(_10698, _10702))) / vec3(dot(_10698, _10707)));
                    vec3 _10807 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10811 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10815 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10816 = cross(_10811, _10815);
                    vec3 _10379 = normalize(vec3(dot(_10349, _10816), dot(_10349, cross(_10815, _10807)), dot(_10349, cross(_10807, _10811))) / vec3(dot(_10807, _10816)));
                    vec3 _10384 = normalize(vec3(_10379.xy * 0.00999999977648258209228515625, _10379.z));
                    vec3 _10350;
                    if (abs(_10384.z) < 0.89999997615814208984375)
                    {
                        _10350 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _10350 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _10393 = normalize(cross(_10350, _10384));
                    vec2 _10397 = _4658 * SceneWater_1.gWaterParams.x;
                    vec3 _10405 = normalize((_10384 + (_10393 * _10397.x)) + (cross(_10384, _10393) * _10397.y));
                    vec3 _10407 = reflect(-_10376, _10405);
                    float _10408 = dot(_10407, _10384);
                    vec3 _10351;
                    if (_10408 < 0.0)
                    {
                        _10351 = normalize(_10407 - (_10384 * (2.0 * _10408)));
                    }
                    else
                    {
                        _10351 = _10407;
                    }
                    float _10915 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _10936 = vec4(_10607, 1.0);
                    vec3 _10944 = vec3(dot(_10936, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_10936, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_10936, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _10983 = _10944 + (vec3(dot(_10384, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10384, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10384, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_10944.z))));
                    vec3 _10432 = normalize(vec3(dot(_10351, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10351, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10351, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _11021 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _15831;
                    float _15832;
                    float _15833;
                    float _15834;
                    float _15835;
                    do
                    {
                        vec2 _15867 = vec2(0.0);
                        float _15868 = 0.0;
                        float _15869 = 0.0;
                        float _15870 = 0.0;
                        float _15871 = 0.0;
                        bool _11043;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _11043 = true;
                        }
                        else
                        {
                            _11043 = _10915 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_11043)
                        {
                            _11043 = true;
                        }
                        else
                        {
                            _11043 = _10983.z <= 0.0500000007450580596923828125;
                        }
                        if (_11043)
                        {
                            _15831 = _15867;
                            _15832 = _15868;
                            _15833 = _15869;
                            _15834 = _15870;
                            _15835 = _15871;
                            break;
                        }
                        float _11098 = _10432.z;
                        float _11044;
                        if (_11098 < 0.0)
                        {
                            _11044 = min(SceneWater_1.gWaterSsr.params.z, (_10983.z - 0.0500000007450580596923828125) / (-_11098));
                        }
                        else
                        {
                            _11044 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_11044 <= 0.0)
                        {
                            _15831 = _15867;
                            _15832 = _15868;
                            _15833 = _15869;
                            _15834 = _15870;
                            _15835 = _15871;
                            break;
                        }
                        vec3 _11115 = _10983 + (_10432 * _11044);
                        float _11404 = _10983.z;
                        vec3 _11425 = vec3((((vec2(((_10983.x * SceneWater_1.gWaterSsr.projection.x) / _11404) + SceneWater_1.gWaterSsr.projection.z, -(((_10983.y * SceneWater_1.gWaterSsr.projection.y) / _11404) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11404);
                        float _11432 = _11115.z;
                        vec3 _11453 = vec3((((vec2(((_11115.x * SceneWater_1.gWaterSsr.projection.x) / _11432) + SceneWater_1.gWaterSsr.projection.z, -(((_11115.y * SceneWater_1.gWaterSsr.projection.y) / _11432) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11432);
                        vec2 _11125 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _11127 = _11425.xy;
                        vec2 _11128 = _11453.xy - _11127;
                        float _11129 = length(_11128);
                        float _11457 = _11128.x;
                        float _11454;
                        if (_11457 > 0.0)
                        {
                            _11454 = min(1.0, (_11125.x - _11425.x) / _11457);
                        }
                        else
                        {
                            if (_11457 < 0.0)
                            {
                                _11454 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _11425.x) / _11457);
                            }
                            else
                            {
                                _11454 = 1.0;
                            }
                        }
                        float _11476 = _11128.y;
                        if (_11476 > 0.0)
                        {
                            _11454 = min(_11454, (_11125.y - _11425.y) / _11476);
                        }
                        else
                        {
                            if (_11476 < 0.0)
                            {
                                _11454 = min(_11454, (SceneWater_1.gWaterSsr.viewport.y - _11425.y) / _11476);
                            }
                        }
                        float _11497 = max(_11454, 0.0);
                        if ((_11129 * _11497) < 1.5)
                        {
                            _15831 = _15867;
                            _15832 = _15868;
                            _15833 = _15869;
                            _15834 = _15870;
                            _15835 = _15871;
                            break;
                        }
                        int _11138 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _11047 = -1.0;
                        _11043 = true;
                        bool _11045 = false;
                        float _11048 = _10983.z;
                        float _11049 = 0.0;
                        bool _11046 = true;
                        float _11050 = 0.0;
                        int _11051 = 0;
                        int _11052 = 0;
                        float _11140 = _11425.z;
                        float _11145 = float(_11138);
                        float _11149 = _11453.z - _11140;
                        float _11053;
                        float _11054;
                        bool _11055;
                        bool _11056;
                        bool _11057;
                        bool _11058;
                        bool _11059;
                        bool _11060;
                        bool _11061;
                        bool _11065;
                        float _11066;
                        float _11067;
                        for (;;)
                        {
                            if (!(_11051 < 128))
                            {
                                _11053 = -1.0;
                                break;
                            }
                            if (_11052 >= _11138)
                            {
                                _11053 = -1.0;
                                break;
                            }
                            float _11168 = (((float(_11052) + 1.0) - _11021) / _11145) * _11497;
                            float _11170 = 1.0 / mix(_11140, _11453.z, _11168);
                            float _11173 = (_11047 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_11043)
                            {
                                _11055 = !_11045;
                            }
                            else
                            {
                                _11055 = false;
                            }
                            if (_11055)
                            {
                                _11056 = _11047 > 0.0;
                            }
                            else
                            {
                                _11056 = false;
                            }
                            if (_11056)
                            {
                                _11057 = _11048 < _11173;
                            }
                            else
                            {
                                _11057 = false;
                            }
                            if (_11057)
                            {
                                _11058 = _11173 < _11170;
                            }
                            else
                            {
                                _11058 = false;
                            }
                            if (_11058)
                            {
                                float _11203 = ((1.0 / _11173) - _11140) / _11149;
                                if (_11203 > _11049)
                                {
                                    _11059 = _11203 < _11168;
                                }
                                else
                                {
                                    _11059 = false;
                                }
                                if (_11059)
                                {
                                    _11053 = _11203;
                                    _11054 = _11173;
                                }
                                else
                                {
                                    _11053 = _11168;
                                    _11054 = _11170;
                                }
                            }
                            else
                            {
                                _11059 = _11058;
                                _11053 = _11168;
                                _11054 = _11170;
                            }
                            if (!_11059)
                            {
                                _11052++;
                            }
                            if ((_11053 * _11129) >= 1.5)
                            {
                                float _11225 = _11053;
                                vec2 _11227 = mix(_11127, _11453.xy, vec2(_11225));
                                vec4 _11507 = texelFetch(tex11, ivec2(int(_11227.x), int(_11227.y)), 0);
                                float _11509 = _11507.w;
                                float _11230 = _11054 - _11509;
                                if (_11230 > 0.0)
                                {
                                    _11060 = _11043;
                                }
                                else
                                {
                                    _11060 = false;
                                }
                                if (_11060)
                                {
                                    _11061 = _11230 < (SceneWater_1.gWaterSsr.params.y + abs(_11054 - _11048));
                                }
                                else
                                {
                                    _11061 = false;
                                }
                                if (_11061)
                                {
                                    float _11062 = _11049;
                                    float _11063 = _11053;
                                    int _11064 = 0;
                                    for (;;)
                                    {
                                        if (!(_11064 < 5))
                                        {
                                            break;
                                        }
                                        float _11261 = (_11062 + _11063) * 0.5;
                                        vec2 _11265 = mix(_11127, _11453.xy, vec2(_11261));
                                        if ((1.0 / mix(_11140, _11453.z, _11261)) > texelFetch(tex11, ivec2(int(_11265.x), int(_11265.y)), 0).w)
                                        {
                                            _11066 = _11062;
                                            _11067 = _11261;
                                        }
                                        else
                                        {
                                            _11066 = _11261;
                                            _11067 = _11063;
                                        }
                                        _11062 = _11066;
                                        _11063 = _11067;
                                        _11064++;
                                        continue;
                                    }
                                    float _11283 = 1.0 / mix(_11140, _11453.z, _11062);
                                    float _11286 = 1.0 / mix(_11140, _11453.z, _11063);
                                    vec2 _11291 = mix(_11127, _11453.xy, vec2(_11063));
                                    if ((_11286 - texelFetch(tex11, ivec2(int(_11291.x), int(_11291.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_11286 - _11283)))
                                    {
                                        vec2 _11537 = mix(_11127, _11453.xy, vec2(_11062)) - vec2(0.5);
                                        vec2 _11538 = floor(_11537);
                                        vec2 _11539 = _11537 - _11538;
                                        vec2 _11541 = _11538 + vec2(0.5);
                                        vec2 _11543 = _11538 + vec2(1.5, 0.5);
                                        float _11545 = _11539.x;
                                        vec2 _11547 = _11538 + vec2(0.5, 1.5);
                                        vec2 _11549 = _11538 + vec2(1.5);
                                        float _11301 = _11283 - mix(mix(texelFetch(tex11, ivec2(int(_11541.x), int(_11541.y)), 0).w, texelFetch(tex11, ivec2(int(_11543.x), int(_11543.y)), 0).w, _11545), mix(texelFetch(tex11, ivec2(int(_11547.x), int(_11547.y)), 0).w, texelFetch(tex11, ivec2(int(_11549.x), int(_11549.y)), 0).w, _11545), _11539.y);
                                        vec2 _11605 = mix(_11127, _11453.xy, vec2(_11063)) - vec2(0.5);
                                        vec2 _11606 = floor(_11605);
                                        vec2 _11607 = _11605 - _11606;
                                        vec2 _11609 = _11606 + vec2(0.5);
                                        vec2 _11611 = _11606 + vec2(1.5, 0.5);
                                        float _11613 = _11607.x;
                                        vec2 _11615 = _11606 + vec2(0.5, 1.5);
                                        vec2 _11617 = _11606 + vec2(1.5);
                                        float _11306 = _11286 - mix(mix(texelFetch(tex11, ivec2(int(_11609.x), int(_11609.y)), 0).w, texelFetch(tex11, ivec2(int(_11611.x), int(_11611.y)), 0).w, _11613), mix(texelFetch(tex11, ivec2(int(_11615.x), int(_11615.y)), 0).w, texelFetch(tex11, ivec2(int(_11617.x), int(_11617.y)), 0).w, _11613), _11607.y);
                                        if (_11306 > _11301)
                                        {
                                            _11047 = max(_11062 + ((_11063 - _11062) * clamp((-_11301) / (_11306 - _11301), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _11047 = _11063;
                                        }
                                        _11053 = _11047;
                                        break;
                                    }
                                }
                                bool _11326 = _11230 <= 0.0;
                                if (_11046)
                                {
                                    _11065 = _11326;
                                }
                                else
                                {
                                    _11065 = false;
                                }
                                _11046 = _11065;
                                _11047 = _11509;
                                _11043 = _11326;
                            }
                            if (_11046)
                            {
                                _11050 = _11053;
                            }
                            _11045 = _11059;
                            _11048 = _11054;
                            _11049 = _11053;
                            _11051++;
                            continue;
                        }
                        if (_11053 < 0.0)
                        {
                            float _11676 = _10983.z;
                            float _11677 = _11115.z - _11676;
                            float _11670;
                            if (abs(_11677) > 9.9999997473787516355514526367188e-05)
                            {
                                _11670 = clamp(((1.0 / mix(_11140, _11453.z, _11050)) - _11676) / _11677, 0.0, 1.0);
                            }
                            else
                            {
                                _11670 = _11050;
                            }
                            float _11687 = _11670 * _11044;
                            _15871 = _11687;
                            _15831 = _15867;
                            _15832 = _15868;
                            _15833 = _15869;
                            _15834 = _15870;
                            _15835 = _11687;
                            break;
                        }
                        vec2 _15896 = mix(_11127, _11453.xy, vec2(_11053));
                        float _15897 = 1.0 / mix(_11140, _11453.z, _11053);
                        float _11694 = _10983.z;
                        float _11695 = _11115.z - _11694;
                        float _11688;
                        if (abs(_11695) > 9.9999997473787516355514526367188e-05)
                        {
                            _11688 = clamp(((1.0 / mix(_11140, _11453.z, _11053)) - _11694) / _11695, 0.0, 1.0);
                        }
                        else
                        {
                            _11688 = _11053;
                        }
                        float _11705 = _11688 * _11044;
                        float _15898 = _11705;
                        float _15900 = _11705;
                        vec2 _11372 = min(_15896 - SceneWater_1.gWaterSsr.viewport.xy, _11125 - _15896) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _11054 = clamp(min(_11372.x, _11372.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _11054 = 1.0;
                        }
                        _15831 = _15896;
                        _15832 = _15897;
                        _15833 = _15898;
                        _15834 = ((_11054 * clamp((_11098 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_15898 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _10915));
                        _15835 = _15900;
                        break;
                    } while(false);
                    vec3 _15797;
                    bool _15798;
                    do
                    {
                        vec3 _15810 = _10351;
                        bool _15811 = false;
                        if (_15833 > 0.0)
                        {
                            vec3 _11719 = (_10607 + (_10351 * _15833)) - SceneWater_1.gWaterProbe.xyz;
                            float _11720 = length(_11719);
                            if (_11720 > 0.5)
                            {
                                vec3 _11724 = _11719 / vec3(_11720);
                                _15810 = _11724;
                                _15797 = _11724;
                                _15798 = _15811;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _11752;
                            do
                            {
                                vec3 _11753 = _10607;
                                int _11762 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_11762 == 1)
                                {
                                    vec3 _11772 = _11753;
                                    vec2 _11778 = abs(_11772.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _11783 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_11778.x, _11778.y));
                                    if (_11783 <= 0.0)
                                    {
                                        _11752 = _10351;
                                        break;
                                    }
                                    vec3 _11788 = _11753;
                                    _11788.z = clamp(_11788.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _11753 = _11788;
                                    float _11754;
                                    if (abs(_10351.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11754 = _10351.x;
                                    }
                                    else
                                    {
                                        _11754 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11755;
                                    if (abs(_10351.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11755 = _10351.y;
                                    }
                                    else
                                    {
                                        _11755 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11756;
                                    if (abs(_10351.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11756 = _10351.z;
                                    }
                                    else
                                    {
                                        _11756 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11813 = _11754;
                                    vec3 _11816 = vec3(_11813, _11755, _11756);
                                    vec3 _11823 = max((SceneWater_1.gWaterBoxMax.xyz - _11753) / _11816, (SceneWater_1.gWaterBoxMin.xyz - _11753) / _11816);
                                    float _11828 = min(_11823.x, min(_11823.y, _11823.z));
                                    if (_11828 <= 0.0)
                                    {
                                        _11752 = _10351;
                                        break;
                                    }
                                    vec3 _11836 = normalize((_11753 + (_10351 * _11828)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_10351.z > 0.0)
                                    {
                                        _11754 = _11783 * clamp((_11836.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11754 = _11783;
                                    }
                                    _11752 = normalize(mix(_10351, _11836, vec3(_11754)));
                                    break;
                                }
                                if (_11762 == 2)
                                {
                                    vec3 _11860;
                                    do
                                    {
                                        vec3 _11864 = _11753 - SceneWater_1.gWaterProbe.xyz;
                                        float _11865 = dot(_11864, _10351);
                                        float _11868 = dot(_11864, _11864) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_11868 >= 0.0)
                                        {
                                            _11860 = _10351;
                                            break;
                                        }
                                        _11860 = normalize(_11864 + (_10351 * ((-_11865) + sqrt(max((_11865 * _11865) - _11868, 0.0)))));
                                        break;
                                    } while(false);
                                    _11752 = _11860;
                                    break;
                                }
                                _11752 = _10351;
                                break;
                            } while(false);
                            _15810 = _11752;
                            _15797 = _11752;
                            _15798 = _15811;
                            break;
                        }
                        _11883 = false;
                        vec3 _11709;
                        bool _11884;
                        do
                        {
                            _11709 = _10351;
                            float _12034 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _11898 = _10607 - SceneWater_1.gWaterProbe.xyz;
                            float _11900 = max(length(_11898), 0.5);
                            float _11885;
                            if (length(_11898) > 0.5)
                            {
                                _11885 = length(_11898) - textureLod(tex10, vec3(_11898.xzy), 0.0).w;
                            }
                            else
                            {
                                _11885 = -1.0;
                            }
                            float _11886;
                            if (_15835 > 0.0)
                            {
                                vec3 _11912 = _11898 + (_10351 * _15835);
                                vec3 _12065 = vec3(_11912.xzy);
                                vec3 _12067;
                                do
                                {
                                    vec3 _12071 = abs(_12065);
                                    float _12072 = _12071.x;
                                    float _12073 = _12071.y;
                                    float _12076 = max(_12072, max(_12073, _12071.z));
                                    vec3 _12078 = _12065 / vec3(_12076);
                                    vec3 _12093 = (((min(floor(((_12078 * 0.5) + vec3(0.5)) * _12034), vec3(_12034 - 1.0)) + vec3(0.5)) / vec3(_12034)) * 2.0) - vec3(1.0);
                                    if (_12072 >= _12076)
                                    {
                                        _12067 = vec3(_12078.x, _12093.yz);
                                        break;
                                    }
                                    if (_12073 >= _12076)
                                    {
                                        _12067 = vec3(_12093.x, _12078.y, _12093.z);
                                        break;
                                    }
                                    _12067 = vec3(_12093.xy, _12078.z);
                                    break;
                                } while(false);
                                _11885 = _15835;
                                _11886 = length(_11912) - textureLod(tex10, _12067, 0.0).w;
                            }
                            else
                            {
                                float _11909 = _11885;
                                _11885 = 0.0;
                                _11886 = _11909;
                            }
                            int _11887 = 1;
                            bool _11888;
                            float _11893;
                            vec3 _12131;
                            vec3 _12195;
                            for (;;)
                            {
                                bool _11917_ladder_break = false;
                                do
                                {
                                    if (!(_11887 <= 12))
                                    {
                                        _11917_ladder_break = true;
                                        break;
                                    }
                                    float _11926 = float(_11887) * 0.07916666567325592041015625;
                                    float _11929 = (_11900 * _11926) / (1.0 - _11926);
                                    if (_11929 <= _11885)
                                    {
                                        break;
                                    }
                                    vec3 _11935 = _11898 + (_10351 * _11929);
                                    vec3 _12129 = vec3(_11935.xzy);
                                    do
                                    {
                                        vec3 _12135 = abs(_12129);
                                        float _12136 = _12135.x;
                                        float _12137 = _12135.y;
                                        float _12140 = max(_12136, max(_12137, _12135.z));
                                        vec3 _12142 = _12129 / vec3(_12140);
                                        vec3 _12157 = (((min(floor(((_12142 * 0.5) + vec3(0.5)) * _12034), vec3(_12034 - 1.0)) + vec3(0.5)) / vec3(_12034)) * 2.0) - vec3(1.0);
                                        if (_12136 >= _12140)
                                        {
                                            _12131 = vec3(_12142.x, _12157.yz);
                                            break;
                                        }
                                        if (_12137 >= _12140)
                                        {
                                            _12131 = vec3(_12157.x, _12142.y, _12157.z);
                                            break;
                                        }
                                        _12131 = vec3(_12157.xy, _12142.z);
                                        break;
                                    } while(false);
                                    float _12123 = length(_11935) - textureLod(tex10, _12131, 0.0).w;
                                    if (_12123 >= 0.0)
                                    {
                                        _11888 = _11886 < 0.0;
                                    }
                                    else
                                    {
                                        _11888 = false;
                                    }
                                    if (_11888)
                                    {
                                        float _11889 = _11885;
                                        float _11890 = _11929;
                                        float _11891 = _12123;
                                        int _11892 = 0;
                                        for (;;)
                                        {
                                            if (!(_11892 < 5))
                                            {
                                                break;
                                            }
                                            float _11955 = _11890;
                                            float _11957 = (_11889 + _11955) * 0.5;
                                            vec3 _11959 = _11898 + (_10351 * _11957);
                                            vec3 _12193 = vec3(_11959.xzy);
                                            do
                                            {
                                                vec3 _12199 = abs(_12193);
                                                float _12200 = _12199.x;
                                                float _12201 = _12199.y;
                                                float _12204 = max(_12200, max(_12201, _12199.z));
                                                vec3 _12206 = _12193 / vec3(_12204);
                                                vec3 _12221 = (((min(floor(((_12206 * 0.5) + vec3(0.5)) * _12034), vec3(_12034 - 1.0)) + vec3(0.5)) / vec3(_12034)) * 2.0) - vec3(1.0);
                                                if (_12200 >= _12204)
                                                {
                                                    _12195 = vec3(_12206.x, _12221.yz);
                                                    break;
                                                }
                                                if (_12201 >= _12204)
                                                {
                                                    _12195 = vec3(_12221.x, _12206.y, _12221.z);
                                                    break;
                                                }
                                                _12195 = vec3(_12221.xy, _12206.z);
                                                break;
                                            } while(false);
                                            float _12187 = length(_11959) - textureLod(tex10, _12195, 0.0).w;
                                            if (_12187 >= 0.0)
                                            {
                                                _11890 = _11957;
                                                _11891 = _12187;
                                            }
                                            else
                                            {
                                                _11889 = _11957;
                                            }
                                            _11892++;
                                            continue;
                                        }
                                        vec3 _11973 = _11898 + (_10351 * _11890);
                                        if (_11891 <= ((0.5 + ((length(_11973) * 12.0) / _12034)) + (_11890 - _11889)))
                                        {
                                            vec3 _11988 = _11898 + (_10351 * _11889);
                                            float _12250 = length(_11988) - textureLod(tex10, vec3(_11988.xzy), 0.0).w;
                                            float _12265 = length(_11973) - textureLod(tex10, vec3(_11973.xzy), 0.0).w;
                                            if (_12265 > _12250)
                                            {
                                                _11893 = max(_11889 + ((_11890 - _11889) * clamp((-_12250) / (_12265 - _12250), -1.0, 2.0)), 0.5 * _11890);
                                            }
                                            else
                                            {
                                                _11893 = _11890;
                                            }
                                            _11709 = _11898 + (_10351 * _11893);
                                            _11883 = true;
                                            _11884 = true;
                                            _11917_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _11885 = _11929;
                                    _11886 = _12123;
                                    break;
                                } while(false);
                                if (_11917_ladder_break)
                                {
                                    break;
                                }
                                _11887++;
                                continue;
                            }
                            if (_11883)
                            {
                                break;
                            }
                            _11883 = true;
                            _11884 = false;
                            break;
                        } while(false);
                        if (_11884)
                        {
                            vec3 _11739 = normalize(_11709);
                            _15810 = _11739;
                            _15797 = _11739;
                            _15798 = _15811;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _15811 = true;
                            vec3 _12273;
                            do
                            {
                                vec3 _12277 = _10607 - SceneWater_1.gWaterFarProbe.xyz;
                                float _12278 = dot(_12277, _10351);
                                float _12281 = dot(_12277, _12277) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_12281 >= 0.0)
                                {
                                    _12273 = _10351;
                                    break;
                                }
                                _12273 = normalize(_12277 + (_10351 * ((-_12278) + sqrt(max((_12278 * _12278) - _12281, 0.0)))));
                                break;
                            } while(false);
                            _15810 = _12273;
                        }
                        _15797 = _15810;
                        _15798 = _15811;
                        break;
                    } while(false);
                    vec3 _12301 = vec3(_15797.xzy);
                    float _12316 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _12318;
                    do
                    {
                        if (_15798)
                        {
                            _12318 = textureLod(tex14, _12301, _12316);
                            break;
                        }
                        _12318 = textureLod(tex10, _12301, _12316);
                        break;
                    } while(false);
                    vec3 _10352;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _12338 = vec2(max(_10915, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _15770 = _10351;
                        vec3 _15771 = _10384;
                        vec2 _15774 = _12338 * _12338;
                        vec3 _12345 = _10384 - (_10351 * dot(_10384, _10351));
                        float _12346 = length(_12345);
                        vec3 _12333;
                        if (_12346 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_10351.z) < 0.89999997615814208984375)
                            {
                                _12333 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _12333 = vec3(1.0, 0.0, 0.0);
                            }
                            _12333 = normalize(cross(cross(_10351, _12333), _10351));
                        }
                        else
                        {
                            _12333 = _12345 / vec3(_12346);
                        }
                        vec3 _12367 = cross(_10351, _12333);
                        int _10353 = 0;
                        _10352 = _12318.xyz;
                        vec3 _12377;
                        bool _12378;
                        vec3 _12379;
                        for (;;)
                        {
                            if (!(_10353 < 32))
                            {
                                break;
                            }
                            if (_10353 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _12384 = SceneWater_1.gWaterLights.data[_10353].xyz - _10607;
                                float _12385 = length(_12384);
                                if (_12385 < 0.00999999977648258209228515625)
                                {
                                    _12377 = vec3(0.0);
                                    break;
                                }
                                vec3 _12390 = _12384 / vec3(_12385);
                                float _12392 = dot(_12390, _15770);
                                float _12396 = clamp(dot(_12390, _15771) * 20.0, 0.0, 1.0);
                                if (_12392 < 0.001000000047497451305389404296875)
                                {
                                    _12378 = true;
                                }
                                else
                                {
                                    _12378 = _12396 <= 0.0;
                                }
                                if (_12378)
                                {
                                    _12377 = vec3(0.0);
                                    break;
                                }
                                float _12408 = atan(SceneWater_1.gWaterLights.data[_10353].w / max(_12385, 5.0));
                                float _12409 = _12408 * _12408;
                                vec2 _12412 = _15774 + vec2(_12409);
                                vec2 _12419 = vec2(dot(_12390, _12367), dot(_12390, _12333)) / vec2(_12392);
                                float _12420 = _12419.x;
                                float _12422 = _12412.x;
                                float _12425 = _12419.y;
                                float _12427 = _12412.y;
                                float _12429 = (1.0 + ((_12420 * _12420) / _12422)) + ((_12425 * _12425) / _12427);
                                vec3 _12440 = SceneWater_1.gWaterLightColors.data[_10353].xyz * ((_12409 * _12396) / (((((sqrt(_12422 * _12427) * _12429) * _12429) * _12392) * _12392) * _12392));
                                if (max(_12440.x, max(_12440.y, _12440.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _12377 = vec3(0.0);
                                    break;
                                }
                                vec3 _12449 = SceneWater_1.gWaterLights.data[_10353].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _12450 = length(_12449);
                                if (_12450 > 0.00999999977648258209228515625)
                                {
                                    _12379 = _12440 * clamp(((textureLod(tex10, vec3((_12449 / vec3(_12450)).xzy), 0.0).w - _12450) / max(SceneWater_1.gWaterLightColors.data[_10353].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _12379 = _12440;
                                }
                                _12377 = _12379;
                                break;
                            } while(false);
                            _10353++;
                            _10352 += _12377;
                            continue;
                        }
                    }
                    else
                    {
                        _10352 = _12318.xyz;
                    }
                    vec4 _12497;
                    do
                    {
                        if (_15834 <= 0.0)
                        {
                            _12497 = vec4(0.0);
                            break;
                        }
                        float _12514 = ((_10915 * SceneWater_1.gWaterSsr.fade.y) * _15833) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15832, 0.0500000007450580596923828125)));
                        vec3 _12498;
                        if (false)
                        {
                            float _12530 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _12539 = clamp(log2(max(max(_12514, _12514 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _12499 = 0;
                            _12498 = vec3(0.0);
                            vec3 _12796;
                            float _12951;
                            float _12968;
                            float _12985;
                            for (;;)
                            {
                                if (!(_12499 < 4))
                                {
                                    break;
                                }
                                vec2 _12560 = vec2(_15831.x, clamp(_15831.y + ((((float(_12499) + _11021) * 0.5) - 1.0) * _12514), SceneWater_1.gWaterSsr.viewport.y, _12530));
                                _12795 = false;
                                do
                                {
                                    float _12809 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15832, 0.0500000007450580596923828125)));
                                    vec2 _12812 = _12560 / SceneWater_1.gWaterSsr.target.xy;
                                    int _12797 = 0;
                                    float _12798 = _12539;
                                    float _12799 = 1.0;
                                    vec3 _12800 = vec3(0.0);
                                    vec2 _12814 = _12560 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_12797 < 8))
                                        {
                                            break;
                                        }
                                        if (_12798 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _12828 = _12798;
                                        vec4 _12829 = textureLod(tex11, _12812, _12828);
                                        float _12956 = (0.25 + (0.0500000007450580596923828125 * _15832)) + (exp2(_12828) * _12809);
                                        float _12958 = abs(_12829.w - _15832);
                                        if (_12958 < (2.0 * _12956))
                                        {
                                            _12951 = clamp(2.0 - (_12958 / _12956), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12951 = 0.0;
                                        }
                                        float _12836 = _12799;
                                        float _12837 = _12951 * _12836;
                                        vec3 _12841 = _12800 + (_12829.xyz * _12837);
                                        float _12843 = _12836 - _12837;
                                        if (_12843 <= 0.001000000047497451305389404296875)
                                        {
                                            _12795 = true;
                                            _12796 = _12841;
                                            break;
                                        }
                                        _12797++;
                                        _12798 -= 1.0;
                                        _12799 = _12843;
                                        _12800 = _12841;
                                        continue;
                                    }
                                    if (_12795)
                                    {
                                        break;
                                    }
                                    vec4 _12858 = textureLod(tex11, _12812, 0.0);
                                    vec4 _12801 = _12858;
                                    float _12973 = (0.25 + (0.0500000007450580596923828125 * _15832)) + _12809;
                                    float _12975 = abs(_12858.w - _15832);
                                    if (_12975 < (2.0 * _12973))
                                    {
                                        _12968 = clamp(2.0 - (_12975 / _12973), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12968 = 0.0;
                                    }
                                    if (_12968 < 1.0)
                                    {
                                        vec2 _12864 = floor(_12814);
                                        vec2 _12865 = _12814 - _12864;
                                        int _12802 = 0;
                                        vec3 _12804 = vec3(0.0);
                                        float _12803 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_12802 < 4))
                                            {
                                                break;
                                            }
                                            int _12874 = _12802;
                                            vec2 _12880 = vec2(float(_12874 & 1), float(_12874 >> 1));
                                            vec2 _12883 = (_12864 + _12880) + vec2(0.5);
                                            vec4 _12891 = texelFetch(tex11, ivec2(int(_12883.x), int(_12883.y)), 0);
                                            vec2 _12895 = mix(vec2(1.0) - _12865, _12865, _12880);
                                            float _12990 = (0.25 + (0.0500000007450580596923828125 * _15832)) + _12809;
                                            float _12992 = abs(_12891.w - _15832);
                                            if (_12992 < (2.0 * _12990))
                                            {
                                                _12985 = clamp(2.0 - (_12992 / _12990), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _12985 = 0.0;
                                            }
                                            float _12901 = (_12895.x * _12895.y) * _12985;
                                            _12802++;
                                            _12804 += (_12891.xyz * _12901);
                                            _12803 += _12901;
                                            continue;
                                        }
                                        if (_12803 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _12921 = _12801;
                                            vec3 _12924 = mix(_12804 / vec3(_12803), _12921.xyz, vec3(_12968));
                                            vec4 _16679 = _12921;
                                            _16679.x = _12924.x;
                                            _16679.y = _12924.y;
                                            _16679.z = _12924.z;
                                            _12801 = _16679;
                                        }
                                    }
                                    _12795 = true;
                                    _12796 = _12800 + (_12801.xyz * _12799);
                                    break;
                                } while(false);
                                _12499++;
                                _12498 += _12796;
                                continue;
                            }
                            _12498 *= vec3(0.25);
                        }
                        else
                        {
                            _12588 = false;
                            vec3 _12589;
                            do
                            {
                                float _12602 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15832, 0.0500000007450580596923828125)));
                                vec2 _12605 = _15831 / SceneWater_1.gWaterSsr.target.xy;
                                int _12590 = 0;
                                float _12591 = clamp(log2(max(_12514, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _12592 = 1.0;
                                vec3 _12593 = vec3(0.0);
                                vec2 _12607 = _15831 - vec2(0.5);
                                float _12744;
                                for (;;)
                                {
                                    if (!(_12590 < 8))
                                    {
                                        break;
                                    }
                                    if (_12591 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _12621 = _12591;
                                    vec4 _12622 = textureLod(tex11, _12605, _12621);
                                    float _12749 = (0.25 + (0.0500000007450580596923828125 * _15832)) + (exp2(_12621) * _12602);
                                    float _12751 = abs(_12622.w - _15832);
                                    if (_12751 < (2.0 * _12749))
                                    {
                                        _12744 = clamp(2.0 - (_12751 / _12749), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12744 = 0.0;
                                    }
                                    float _12629 = _12592;
                                    float _12630 = _12744 * _12629;
                                    vec3 _12634 = _12593 + (_12622.xyz * _12630);
                                    float _12636 = _12629 - _12630;
                                    if (_12636 <= 0.001000000047497451305389404296875)
                                    {
                                        _12588 = true;
                                        _12589 = _12634;
                                        break;
                                    }
                                    _12590++;
                                    _12591 -= 1.0;
                                    _12592 = _12636;
                                    _12593 = _12634;
                                    continue;
                                }
                                if (_12588)
                                {
                                    break;
                                }
                                vec4 _12651 = textureLod(tex11, _12605, 0.0);
                                vec4 _12594 = _12651;
                                float _12766 = (0.25 + (0.0500000007450580596923828125 * _15832)) + _12602;
                                float _12768 = abs(_12651.w - _15832);
                                float _12761;
                                if (_12768 < (2.0 * _12766))
                                {
                                    _12761 = clamp(2.0 - (_12768 / _12766), 0.0, 1.0);
                                }
                                else
                                {
                                    _12761 = 0.0;
                                }
                                if (_12761 < 1.0)
                                {
                                    vec2 _12657 = floor(_12607);
                                    vec2 _12658 = _12607 - _12657;
                                    int _12595 = 0;
                                    vec3 _12597 = vec3(0.0);
                                    float _12596 = 0.0;
                                    float _12778;
                                    for (;;)
                                    {
                                        if (!(_12595 < 4))
                                        {
                                            break;
                                        }
                                        int _12667 = _12595;
                                        vec2 _12673 = vec2(float(_12667 & 1), float(_12667 >> 1));
                                        vec2 _12676 = (_12657 + _12673) + vec2(0.5);
                                        vec4 _12684 = texelFetch(tex11, ivec2(int(_12676.x), int(_12676.y)), 0);
                                        vec2 _12688 = mix(vec2(1.0) - _12658, _12658, _12673);
                                        float _12783 = (0.25 + (0.0500000007450580596923828125 * _15832)) + _12602;
                                        float _12785 = abs(_12684.w - _15832);
                                        if (_12785 < (2.0 * _12783))
                                        {
                                            _12778 = clamp(2.0 - (_12785 / _12783), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12778 = 0.0;
                                        }
                                        float _12694 = (_12688.x * _12688.y) * _12778;
                                        _12595++;
                                        _12597 += (_12684.xyz * _12694);
                                        _12596 += _12694;
                                        continue;
                                    }
                                    if (_12596 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _12714 = _12594;
                                        vec3 _12717 = mix(_12597 / vec3(_12596), _12714.xyz, vec3(_12761));
                                        vec4 _16673 = _12714;
                                        _16673.x = _12717.x;
                                        _16673.y = _12717.y;
                                        _16673.z = _12717.z;
                                        _12594 = _16673;
                                    }
                                }
                                _12588 = true;
                                _12589 = _12593 + (_12594.xyz * _12592);
                                break;
                            } while(false);
                            _12498 = _12589;
                        }
                        _12497 = vec4(_12498, _15834);
                        break;
                    } while(false);
                    vec3 _13021;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _13021 = _12497.xyz * _12497.w;
                            break;
                        }
                        _13021 = mix(_10352, _12497.xyz, vec3(_12497.w));
                        break;
                    } while(false);
                    float _10515 = 1.0 - clamp(dot(_10405, _10376), 0.0, 1.0);
                    float _10516 = _10515 * _10515;
                    float _10354;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _10354 = 1.0;
                    }
                    else
                    {
                        _10354 = _3893.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _10516) * _10516) * _10515), SceneWater_1.gWaterParams.y);
                    }
                    _3894 = max(_13021 - vec3(1.0), vec3(0.0)) * _10354;
                    vec3 _13077 = clamp(_13021, vec3(0.0), vec3(1.0));
                    vec3 _13045 = _13077 * 12.9200000762939453125;
                    vec3 _13049 = (pow(_13077, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _13039;
                    if (_13077.x <= 0.003130800090730190277099609375)
                    {
                        _13039 = _13045.x;
                    }
                    else
                    {
                        _13039 = _13049.x;
                    }
                    float _13040;
                    if (_13077.y <= 0.003130800090730190277099609375)
                    {
                        _13040 = _13045.y;
                    }
                    else
                    {
                        _13040 = _13049.y;
                    }
                    float _13041;
                    if (_13077.z <= 0.003130800090730190277099609375)
                    {
                        _13041 = _13045.z;
                    }
                    else
                    {
                        _13041 = _13049.z;
                    }
                    _3893 = vec4(vec3(_13039, _13040, _13041), _10354);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _3885 = _3867;
    }
    else
    {
        _3885 = vDiffuse;
    }
    vec4 _13078;
    if (STAGES > 0)
    {
        int _13118 = S0_COLOR_ARG1 & 15;
        vec4 _13115;
        if (_13118 == 0)
        {
            _13115 = _3885;
        }
        else
        {
            if (_13118 == 2)
            {
                _13115 = _4394;
            }
            else
            {
                if (_13118 == 3)
                {
                    _13115 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13115 = _3885;
                }
            }
        }
        int _13135 = S0_COLOR_ARG2 & 15;
        vec4 _13132;
        if (_13135 == 0)
        {
            _13132 = _3885;
        }
        else
        {
            if (_13135 == 2)
            {
                _13132 = _4394;
            }
            else
            {
                if (_13135 == 3)
                {
                    _13132 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13132 = _3885;
                }
            }
        }
        vec4 _13149;
        if (S0_COLOR_OP == 2)
        {
            _13149 = _13115;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _13149 = _13132;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _13149 = _13115 * _13132;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _13149 = (_13115 * _13132) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _13149 = _13115 + _13132;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _13149 = mix(_13132, _13115, vec4(_4394.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _13149 = mix(_13132, _13115, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _13149 = mix(_13132, _13115, vec4(_3885.w));
                                    }
                                    else
                                    {
                                        _13149 = _3885;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13201 = S0_ALPHA_ARG1 & 15;
        vec4 _13198;
        if (_13201 == 0)
        {
            _13198 = _3885;
        }
        else
        {
            if (_13201 == 2)
            {
                _13198 = _4394;
            }
            else
            {
                if (_13201 == 3)
                {
                    _13198 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13198 = _3885;
                }
            }
        }
        int _13218 = S0_ALPHA_ARG2 & 15;
        vec4 _13215;
        if (_13218 == 0)
        {
            _13215 = _3885;
        }
        else
        {
            if (_13218 == 2)
            {
                _13215 = _4394;
            }
            else
            {
                if (_13218 == 3)
                {
                    _13215 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13215 = _3885;
                }
            }
        }
        vec4 _13232;
        if (S0_ALPHA_OP == 2)
        {
            _13232 = _13198;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _13232 = _13215;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _13232 = _13198 * _13215;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _13232 = (_13198 * _13215) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _13232 = _13198 + _13215;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _13232 = mix(_13215, _13198, vec4(_4394.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _13232 = mix(_13215, _13198, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _13232 = mix(_13215, _13198, vec4(_3885.w));
                                    }
                                    else
                                    {
                                        _13232 = _3885;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13078 = vec4(_13149.xyz, _13232.w);
    }
    else
    {
        _13078 = _3885;
    }
    if (STAGES > 1)
    {
        int _13295 = S1_COLOR_ARG1 & 15;
        vec4 _13292;
        if (_13295 == 0)
        {
            _13292 = _3885;
        }
        else
        {
            if (_13295 == 2)
            {
                _13292 = _3891;
            }
            else
            {
                if (_13295 == 3)
                {
                    _13292 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13292 = _13078;
                }
            }
        }
        int _13312 = S1_COLOR_ARG2 & 15;
        vec4 _13309;
        if (_13312 == 0)
        {
            _13309 = _3885;
        }
        else
        {
            if (_13312 == 2)
            {
                _13309 = _3891;
            }
            else
            {
                if (_13312 == 3)
                {
                    _13309 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13309 = _13078;
                }
            }
        }
        vec4 _13326;
        if (S1_COLOR_OP == 2)
        {
            _13326 = _13292;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _13326 = _13309;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _13326 = _13292 * _13309;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _13326 = (_13292 * _13309) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _13326 = _13292 + _13309;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _13326 = mix(_13309, _13292, vec4(_3891.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _13326 = mix(_13309, _13292, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _13326 = mix(_13309, _13292, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13326 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13378 = S1_ALPHA_ARG1 & 15;
        vec4 _13375;
        if (_13378 == 0)
        {
            _13375 = _3885;
        }
        else
        {
            if (_13378 == 2)
            {
                _13375 = _3891;
            }
            else
            {
                if (_13378 == 3)
                {
                    _13375 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13375 = _13078;
                }
            }
        }
        int _13395 = S1_ALPHA_ARG2 & 15;
        vec4 _13392;
        if (_13395 == 0)
        {
            _13392 = _3885;
        }
        else
        {
            if (_13395 == 2)
            {
                _13392 = _3891;
            }
            else
            {
                if (_13395 == 3)
                {
                    _13392 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13392 = _13078;
                }
            }
        }
        vec4 _13409;
        if (S1_ALPHA_OP == 2)
        {
            _13409 = _13375;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _13409 = _13392;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _13409 = _13375 * _13392;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _13409 = (_13375 * _13392) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _13409 = _13375 + _13392;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _13409 = mix(_13392, _13375, vec4(_3891.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _13409 = mix(_13392, _13375, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _13409 = mix(_13392, _13375, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13409 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13078 = vec4(_13326.xyz, _13409.w);
    }
    if (STAGES > 2)
    {
        int _13472 = S2_COLOR_ARG1 & 15;
        vec4 _13469;
        if (_13472 == 0)
        {
            _13469 = _3885;
        }
        else
        {
            if (_13472 == 2)
            {
                _13469 = _3892;
            }
            else
            {
                if (_13472 == 3)
                {
                    _13469 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13469 = _13078;
                }
            }
        }
        int _13489 = S2_COLOR_ARG2 & 15;
        vec4 _13486;
        if (_13489 == 0)
        {
            _13486 = _3885;
        }
        else
        {
            if (_13489 == 2)
            {
                _13486 = _3892;
            }
            else
            {
                if (_13489 == 3)
                {
                    _13486 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13486 = _13078;
                }
            }
        }
        vec4 _13503;
        if (S2_COLOR_OP == 2)
        {
            _13503 = _13469;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _13503 = _13486;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _13503 = _13469 * _13486;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _13503 = (_13469 * _13486) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _13503 = _13469 + _13486;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _13503 = mix(_13486, _13469, vec4(_3892.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _13503 = mix(_13486, _13469, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _13503 = mix(_13486, _13469, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13503 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13555 = S2_ALPHA_ARG1 & 15;
        vec4 _13552;
        if (_13555 == 0)
        {
            _13552 = _3885;
        }
        else
        {
            if (_13555 == 2)
            {
                _13552 = _3892;
            }
            else
            {
                if (_13555 == 3)
                {
                    _13552 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13552 = _13078;
                }
            }
        }
        int _13572 = S2_ALPHA_ARG2 & 15;
        vec4 _13569;
        if (_13572 == 0)
        {
            _13569 = _3885;
        }
        else
        {
            if (_13572 == 2)
            {
                _13569 = _3892;
            }
            else
            {
                if (_13572 == 3)
                {
                    _13569 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13569 = _13078;
                }
            }
        }
        vec4 _13586;
        if (S2_ALPHA_OP == 2)
        {
            _13586 = _13552;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _13586 = _13569;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _13586 = _13552 * _13569;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _13586 = (_13552 * _13569) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _13586 = _13552 + _13569;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _13586 = mix(_13569, _13552, vec4(_3892.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _13586 = mix(_13569, _13552, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _13586 = mix(_13569, _13552, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13586 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13078 = vec4(_13503.xyz, _13586.w);
    }
    if (STAGES > 3)
    {
        int _13649 = S3_COLOR_ARG1 & 15;
        vec4 _13646;
        if (_13649 == 0)
        {
            _13646 = _3885;
        }
        else
        {
            if (_13649 == 2)
            {
                _13646 = _3893;
            }
            else
            {
                if (_13649 == 3)
                {
                    _13646 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13646 = _13078;
                }
            }
        }
        int _13666 = S3_COLOR_ARG2 & 15;
        vec4 _13663;
        if (_13666 == 0)
        {
            _13663 = _3885;
        }
        else
        {
            if (_13666 == 2)
            {
                _13663 = _3893;
            }
            else
            {
                if (_13666 == 3)
                {
                    _13663 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13663 = _13078;
                }
            }
        }
        vec4 _13680;
        if (S3_COLOR_OP == 2)
        {
            _13680 = _13646;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _13680 = _13663;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _13680 = _13646 * _13663;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _13680 = (_13646 * _13663) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _13680 = _13646 + _13663;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _13680 = mix(_13663, _13646, vec4(_3893.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _13680 = mix(_13663, _13646, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _13680 = mix(_13663, _13646, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13680 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13732 = S3_ALPHA_ARG1 & 15;
        vec4 _13729;
        if (_13732 == 0)
        {
            _13729 = _3885;
        }
        else
        {
            if (_13732 == 2)
            {
                _13729 = _3893;
            }
            else
            {
                if (_13732 == 3)
                {
                    _13729 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13729 = _13078;
                }
            }
        }
        int _13749 = S3_ALPHA_ARG2 & 15;
        vec4 _13746;
        if (_13749 == 0)
        {
            _13746 = _3885;
        }
        else
        {
            if (_13749 == 2)
            {
                _13746 = _3893;
            }
            else
            {
                if (_13749 == 3)
                {
                    _13746 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13746 = _13078;
                }
            }
        }
        vec4 _13763;
        if (S3_ALPHA_OP == 2)
        {
            _13763 = _13729;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _13763 = _13746;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _13763 = _13729 * _13746;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _13763 = (_13729 * _13746) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _13763 = _13729 + _13746;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _13763 = mix(_13746, _13729, vec4(_3893.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _13763 = mix(_13746, _13729, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _13763 = mix(_13746, _13729, vec4(_13078.w));
                                    }
                                    else
                                    {
                                        _13763 = _13078;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13078 = vec4(_13680.xyz, _13763.w);
    }
    vec4 _16507 = _13078;
    vec4 _16508 = _13078;
    vec4 _16509 = _13078;
    vec3 _16510 = _3894;
    if (lit)
    {
        vec4 _4083 = vec4(0.0, 0.0, 0.0, _3867.w);
        vec4 _13812;
        if (STAGES > 0)
        {
            int _13852 = S0_COLOR_ARG1 & 15;
            vec4 _13849;
            if (_13852 == 0)
            {
                _13849 = _4083;
            }
            else
            {
                if (_13852 == 2)
                {
                    _13849 = _4394;
                }
                else
                {
                    if (_13852 == 3)
                    {
                        _13849 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13849 = _4083;
                    }
                }
            }
            int _13869 = S0_COLOR_ARG2 & 15;
            vec4 _13866;
            if (_13869 == 0)
            {
                _13866 = _4083;
            }
            else
            {
                if (_13869 == 2)
                {
                    _13866 = _4394;
                }
                else
                {
                    if (_13869 == 3)
                    {
                        _13866 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13866 = _4083;
                    }
                }
            }
            vec4 _13883;
            if (S0_COLOR_OP == 2)
            {
                _13883 = _13849;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _13883 = _13866;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _13883 = _13849 * _13866;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _13883 = (_13849 * _13866) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _13883 = _13849 + _13866;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _13883 = mix(_13866, _13849, vec4(_4394.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _13883 = mix(_13866, _13849, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _13883 = mix(_13866, _13849, vec4(_3867.w));
                                        }
                                        else
                                        {
                                            _13883 = _4083;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _13935 = S0_ALPHA_ARG1 & 15;
            vec4 _13932;
            if (_13935 == 0)
            {
                _13932 = _4083;
            }
            else
            {
                if (_13935 == 2)
                {
                    _13932 = _4394;
                }
                else
                {
                    if (_13935 == 3)
                    {
                        _13932 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13932 = _4083;
                    }
                }
            }
            int _13952 = S0_ALPHA_ARG2 & 15;
            vec4 _13949;
            if (_13952 == 0)
            {
                _13949 = _4083;
            }
            else
            {
                if (_13952 == 2)
                {
                    _13949 = _4394;
                }
                else
                {
                    if (_13952 == 3)
                    {
                        _13949 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13949 = _4083;
                    }
                }
            }
            vec4 _13966;
            if (S0_ALPHA_OP == 2)
            {
                _13966 = _13932;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _13966 = _13949;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _13966 = _13932 * _13949;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _13966 = (_13932 * _13949) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _13966 = _13932 + _13949;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _13966 = mix(_13949, _13932, vec4(_4394.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _13966 = mix(_13949, _13932, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _13966 = mix(_13949, _13932, vec4(_3867.w));
                                        }
                                        else
                                        {
                                            _13966 = _4083;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13812 = vec4(_13883.xyz, _13966.w);
        }
        else
        {
            _13812 = _4083;
        }
        if (STAGES > 1)
        {
            int _14029 = S1_COLOR_ARG1 & 15;
            vec4 _14026;
            if (_14029 == 0)
            {
                _14026 = _4083;
            }
            else
            {
                if (_14029 == 2)
                {
                    _14026 = _3891;
                }
                else
                {
                    if (_14029 == 3)
                    {
                        _14026 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14026 = _13812;
                    }
                }
            }
            int _14046 = S1_COLOR_ARG2 & 15;
            vec4 _14043;
            if (_14046 == 0)
            {
                _14043 = _4083;
            }
            else
            {
                if (_14046 == 2)
                {
                    _14043 = _3891;
                }
                else
                {
                    if (_14046 == 3)
                    {
                        _14043 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14043 = _13812;
                    }
                }
            }
            vec4 _14060;
            if (S1_COLOR_OP == 2)
            {
                _14060 = _14026;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14060 = _14043;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14060 = _14026 * _14043;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14060 = (_14026 * _14043) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14060 = _14026 + _14043;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14060 = mix(_14043, _14026, vec4(_3891.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14060 = mix(_14043, _14026, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14060 = mix(_14043, _14026, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14060 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14112 = S1_ALPHA_ARG1 & 15;
            vec4 _14109;
            if (_14112 == 0)
            {
                _14109 = _4083;
            }
            else
            {
                if (_14112 == 2)
                {
                    _14109 = _3891;
                }
                else
                {
                    if (_14112 == 3)
                    {
                        _14109 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14109 = _13812;
                    }
                }
            }
            int _14129 = S1_ALPHA_ARG2 & 15;
            vec4 _14126;
            if (_14129 == 0)
            {
                _14126 = _4083;
            }
            else
            {
                if (_14129 == 2)
                {
                    _14126 = _3891;
                }
                else
                {
                    if (_14129 == 3)
                    {
                        _14126 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14126 = _13812;
                    }
                }
            }
            vec4 _14143;
            if (S1_ALPHA_OP == 2)
            {
                _14143 = _14109;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14143 = _14126;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14143 = _14109 * _14126;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14143 = (_14109 * _14126) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14143 = _14109 + _14126;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14143 = mix(_14126, _14109, vec4(_3891.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14143 = mix(_14126, _14109, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14143 = mix(_14126, _14109, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14143 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13812 = vec4(_14060.xyz, _14143.w);
        }
        if (STAGES > 2)
        {
            int _14206 = S2_COLOR_ARG1 & 15;
            vec4 _14203;
            if (_14206 == 0)
            {
                _14203 = _4083;
            }
            else
            {
                if (_14206 == 2)
                {
                    _14203 = _3892;
                }
                else
                {
                    if (_14206 == 3)
                    {
                        _14203 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14203 = _13812;
                    }
                }
            }
            int _14223 = S2_COLOR_ARG2 & 15;
            vec4 _14220;
            if (_14223 == 0)
            {
                _14220 = _4083;
            }
            else
            {
                if (_14223 == 2)
                {
                    _14220 = _3892;
                }
                else
                {
                    if (_14223 == 3)
                    {
                        _14220 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14220 = _13812;
                    }
                }
            }
            vec4 _14237;
            if (S2_COLOR_OP == 2)
            {
                _14237 = _14203;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _14237 = _14220;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _14237 = _14203 * _14220;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _14237 = (_14203 * _14220) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _14237 = _14203 + _14220;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _14237 = mix(_14220, _14203, vec4(_3892.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _14237 = mix(_14220, _14203, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _14237 = mix(_14220, _14203, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14237 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14289 = S2_ALPHA_ARG1 & 15;
            vec4 _14286;
            if (_14289 == 0)
            {
                _14286 = _4083;
            }
            else
            {
                if (_14289 == 2)
                {
                    _14286 = _3892;
                }
                else
                {
                    if (_14289 == 3)
                    {
                        _14286 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14286 = _13812;
                    }
                }
            }
            int _14306 = S2_ALPHA_ARG2 & 15;
            vec4 _14303;
            if (_14306 == 0)
            {
                _14303 = _4083;
            }
            else
            {
                if (_14306 == 2)
                {
                    _14303 = _3892;
                }
                else
                {
                    if (_14306 == 3)
                    {
                        _14303 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14303 = _13812;
                    }
                }
            }
            vec4 _14320;
            if (S2_ALPHA_OP == 2)
            {
                _14320 = _14286;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _14320 = _14303;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _14320 = _14286 * _14303;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _14320 = (_14286 * _14303) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _14320 = _14286 + _14303;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _14320 = mix(_14303, _14286, vec4(_3892.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _14320 = mix(_14303, _14286, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _14320 = mix(_14303, _14286, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14320 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13812 = vec4(_14237.xyz, _14320.w);
        }
        if (STAGES > 3)
        {
            int _14383 = S3_COLOR_ARG1 & 15;
            vec4 _14380;
            if (_14383 == 0)
            {
                _14380 = _4083;
            }
            else
            {
                if (_14383 == 2)
                {
                    _14380 = _3893;
                }
                else
                {
                    if (_14383 == 3)
                    {
                        _14380 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14380 = _13812;
                    }
                }
            }
            int _14400 = S3_COLOR_ARG2 & 15;
            vec4 _14397;
            if (_14400 == 0)
            {
                _14397 = _4083;
            }
            else
            {
                if (_14400 == 2)
                {
                    _14397 = _3893;
                }
                else
                {
                    if (_14400 == 3)
                    {
                        _14397 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14397 = _13812;
                    }
                }
            }
            vec4 _14414;
            if (S3_COLOR_OP == 2)
            {
                _14414 = _14380;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _14414 = _14397;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _14414 = _14380 * _14397;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _14414 = (_14380 * _14397) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _14414 = _14380 + _14397;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _14414 = mix(_14397, _14380, vec4(_3893.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _14414 = mix(_14397, _14380, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _14414 = mix(_14397, _14380, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14414 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14466 = S3_ALPHA_ARG1 & 15;
            vec4 _14463;
            if (_14466 == 0)
            {
                _14463 = _4083;
            }
            else
            {
                if (_14466 == 2)
                {
                    _14463 = _3893;
                }
                else
                {
                    if (_14466 == 3)
                    {
                        _14463 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14463 = _13812;
                    }
                }
            }
            int _14483 = S3_ALPHA_ARG2 & 15;
            vec4 _14480;
            if (_14483 == 0)
            {
                _14480 = _4083;
            }
            else
            {
                if (_14483 == 2)
                {
                    _14480 = _3893;
                }
                else
                {
                    if (_14483 == 3)
                    {
                        _14480 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14480 = _13812;
                    }
                }
            }
            vec4 _14497;
            if (S3_ALPHA_OP == 2)
            {
                _14497 = _14463;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _14497 = _14480;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _14497 = _14463 * _14480;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _14497 = (_14463 * _14480) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _14497 = _14463 + _14480;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _14497 = mix(_14480, _14463, vec4(_3893.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _14497 = mix(_14480, _14463, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _14497 = mix(_14480, _14463, vec4(_13812.w));
                                        }
                                        else
                                        {
                                            _14497 = _13812;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13812 = vec4(_14414.xyz, _14497.w);
        }
        _16508 = _13812;
        vec4 _14547;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _14547 = vec4(clamp(_3867.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3867.w);
                break;
            }
            _14547 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3867.w);
            break;
        } while(false);
        vec4 _14591;
        if (STAGES > 0)
        {
            int _14631 = S0_COLOR_ARG1 & 15;
            vec4 _14628;
            if (_14631 == 0)
            {
                _14628 = _14547;
            }
            else
            {
                if (_14631 == 2)
                {
                    _14628 = _4394;
                }
                else
                {
                    if (_14631 == 3)
                    {
                        _14628 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14628 = _14547;
                    }
                }
            }
            int _14648 = S0_COLOR_ARG2 & 15;
            vec4 _14645;
            if (_14648 == 0)
            {
                _14645 = _14547;
            }
            else
            {
                if (_14648 == 2)
                {
                    _14645 = _4394;
                }
                else
                {
                    if (_14648 == 3)
                    {
                        _14645 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14645 = _14547;
                    }
                }
            }
            vec4 _14662;
            if (S0_COLOR_OP == 2)
            {
                _14662 = _14628;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14662 = _14645;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14662 = _14628 * _14645;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14662 = (_14628 * _14645) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14662 = _14628 + _14645;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14662 = mix(_14645, _14628, vec4(_4394.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14662 = mix(_14645, _14628, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14662 = mix(_14645, _14628, vec4(_14547.w));
                                        }
                                        else
                                        {
                                            _14662 = _14547;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14714 = S0_ALPHA_ARG1 & 15;
            vec4 _14711;
            if (_14714 == 0)
            {
                _14711 = _14547;
            }
            else
            {
                if (_14714 == 2)
                {
                    _14711 = _4394;
                }
                else
                {
                    if (_14714 == 3)
                    {
                        _14711 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14711 = _14547;
                    }
                }
            }
            int _14731 = S0_ALPHA_ARG2 & 15;
            vec4 _14728;
            if (_14731 == 0)
            {
                _14728 = _14547;
            }
            else
            {
                if (_14731 == 2)
                {
                    _14728 = _4394;
                }
                else
                {
                    if (_14731 == 3)
                    {
                        _14728 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14728 = _14547;
                    }
                }
            }
            vec4 _14745;
            if (S0_ALPHA_OP == 2)
            {
                _14745 = _14711;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14745 = _14728;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14745 = _14711 * _14728;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14745 = (_14711 * _14728) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14745 = _14711 + _14728;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14745 = mix(_14728, _14711, vec4(_4394.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14745 = mix(_14728, _14711, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14745 = mix(_14728, _14711, vec4(_14547.w));
                                        }
                                        else
                                        {
                                            _14745 = _14547;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14591 = vec4(_14662.xyz, _14745.w);
        }
        else
        {
            _14591 = _14547;
        }
        if (STAGES > 1)
        {
            int _14808 = S1_COLOR_ARG1 & 15;
            vec4 _14805;
            if (_14808 == 0)
            {
                _14805 = _14547;
            }
            else
            {
                if (_14808 == 2)
                {
                    _14805 = _3891;
                }
                else
                {
                    if (_14808 == 3)
                    {
                        _14805 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14805 = _14591;
                    }
                }
            }
            int _14825 = S1_COLOR_ARG2 & 15;
            vec4 _14822;
            if (_14825 == 0)
            {
                _14822 = _14547;
            }
            else
            {
                if (_14825 == 2)
                {
                    _14822 = _3891;
                }
                else
                {
                    if (_14825 == 3)
                    {
                        _14822 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14822 = _14591;
                    }
                }
            }
            vec4 _14839;
            if (S1_COLOR_OP == 2)
            {
                _14839 = _14805;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14839 = _14822;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14839 = _14805 * _14822;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14839 = (_14805 * _14822) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14839 = _14805 + _14822;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14839 = mix(_14822, _14805, vec4(_3891.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14839 = mix(_14822, _14805, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14839 = mix(_14822, _14805, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _14839 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14891 = S1_ALPHA_ARG1 & 15;
            vec4 _14888;
            if (_14891 == 0)
            {
                _14888 = _14547;
            }
            else
            {
                if (_14891 == 2)
                {
                    _14888 = _3891;
                }
                else
                {
                    if (_14891 == 3)
                    {
                        _14888 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14888 = _14591;
                    }
                }
            }
            int _14908 = S1_ALPHA_ARG2 & 15;
            vec4 _14905;
            if (_14908 == 0)
            {
                _14905 = _14547;
            }
            else
            {
                if (_14908 == 2)
                {
                    _14905 = _3891;
                }
                else
                {
                    if (_14908 == 3)
                    {
                        _14905 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14905 = _14591;
                    }
                }
            }
            vec4 _14922;
            if (S1_ALPHA_OP == 2)
            {
                _14922 = _14888;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14922 = _14905;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14922 = _14888 * _14905;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14922 = (_14888 * _14905) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14922 = _14888 + _14905;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14922 = mix(_14905, _14888, vec4(_3891.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14922 = mix(_14905, _14888, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14922 = mix(_14905, _14888, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _14922 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14591 = vec4(_14839.xyz, _14922.w);
        }
        if (STAGES > 2)
        {
            int _14985 = S2_COLOR_ARG1 & 15;
            vec4 _14982;
            if (_14985 == 0)
            {
                _14982 = _14547;
            }
            else
            {
                if (_14985 == 2)
                {
                    _14982 = _3892;
                }
                else
                {
                    if (_14985 == 3)
                    {
                        _14982 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14982 = _14591;
                    }
                }
            }
            int _15002 = S2_COLOR_ARG2 & 15;
            vec4 _14999;
            if (_15002 == 0)
            {
                _14999 = _14547;
            }
            else
            {
                if (_15002 == 2)
                {
                    _14999 = _3892;
                }
                else
                {
                    if (_15002 == 3)
                    {
                        _14999 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14999 = _14591;
                    }
                }
            }
            vec4 _15016;
            if (S2_COLOR_OP == 2)
            {
                _15016 = _14982;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15016 = _14999;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15016 = _14982 * _14999;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15016 = (_14982 * _14999) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15016 = _14982 + _14999;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15016 = mix(_14999, _14982, vec4(_3892.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15016 = mix(_14999, _14982, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15016 = mix(_14999, _14982, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _15016 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15068 = S2_ALPHA_ARG1 & 15;
            vec4 _15065;
            if (_15068 == 0)
            {
                _15065 = _14547;
            }
            else
            {
                if (_15068 == 2)
                {
                    _15065 = _3892;
                }
                else
                {
                    if (_15068 == 3)
                    {
                        _15065 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15065 = _14591;
                    }
                }
            }
            int _15085 = S2_ALPHA_ARG2 & 15;
            vec4 _15082;
            if (_15085 == 0)
            {
                _15082 = _14547;
            }
            else
            {
                if (_15085 == 2)
                {
                    _15082 = _3892;
                }
                else
                {
                    if (_15085 == 3)
                    {
                        _15082 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15082 = _14591;
                    }
                }
            }
            vec4 _15099;
            if (S2_ALPHA_OP == 2)
            {
                _15099 = _15065;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15099 = _15082;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15099 = _15065 * _15082;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15099 = (_15065 * _15082) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15099 = _15065 + _15082;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15099 = mix(_15082, _15065, vec4(_3892.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15099 = mix(_15082, _15065, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15099 = mix(_15082, _15065, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _15099 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14591 = vec4(_15016.xyz, _15099.w);
        }
        if (STAGES > 3)
        {
            int _15162 = S3_COLOR_ARG1 & 15;
            vec4 _15159;
            if (_15162 == 0)
            {
                _15159 = _14547;
            }
            else
            {
                if (_15162 == 2)
                {
                    _15159 = _3893;
                }
                else
                {
                    if (_15162 == 3)
                    {
                        _15159 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15159 = _14591;
                    }
                }
            }
            int _15179 = S3_COLOR_ARG2 & 15;
            vec4 _15176;
            if (_15179 == 0)
            {
                _15176 = _14547;
            }
            else
            {
                if (_15179 == 2)
                {
                    _15176 = _3893;
                }
                else
                {
                    if (_15179 == 3)
                    {
                        _15176 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15176 = _14591;
                    }
                }
            }
            vec4 _15193;
            if (S3_COLOR_OP == 2)
            {
                _15193 = _15159;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15193 = _15176;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15193 = _15159 * _15176;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15193 = (_15159 * _15176) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15193 = _15159 + _15176;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15193 = mix(_15176, _15159, vec4(_3893.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15193 = mix(_15176, _15159, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15193 = mix(_15176, _15159, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _15193 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15245 = S3_ALPHA_ARG1 & 15;
            vec4 _15242;
            if (_15245 == 0)
            {
                _15242 = _14547;
            }
            else
            {
                if (_15245 == 2)
                {
                    _15242 = _3893;
                }
                else
                {
                    if (_15245 == 3)
                    {
                        _15242 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15242 = _14591;
                    }
                }
            }
            int _15262 = S3_ALPHA_ARG2 & 15;
            vec4 _15259;
            if (_15262 == 0)
            {
                _15259 = _14547;
            }
            else
            {
                if (_15262 == 2)
                {
                    _15259 = _3893;
                }
                else
                {
                    if (_15262 == 3)
                    {
                        _15259 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15259 = _14591;
                    }
                }
            }
            vec4 _15276;
            if (S3_ALPHA_OP == 2)
            {
                _15276 = _15242;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _15276 = _15259;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _15276 = _15242 * _15259;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _15276 = (_15242 * _15259) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _15276 = _15242 + _15259;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _15276 = mix(_15259, _15242, vec4(_3893.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _15276 = mix(_15259, _15242, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _15276 = mix(_15259, _15242, vec4(_14591.w));
                                        }
                                        else
                                        {
                                            _15276 = _14591;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14591 = vec4(_15193.xyz, _15276.w);
        }
        _16509 = _14591;
    }
    if (ALPHA_TEST != 0)
    {
        if (_16507.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _16516 = _16507;
    vec4 _16517 = _16508;
    vec4 _16518 = _16509;
    vec3 _16519 = _16510;
    vec3 _15325;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _15386 = length(vNormal.xyz);
        vec3 _15383;
        if (_15386 > 9.9999999747524270787835121154785e-07)
        {
            _15383 = vNormal.xyz / vec3(_15386);
        }
        else
        {
            _15383 = vec3(0.0, 0.0, -1.0);
        }
        _15325 = _15383;
    }
    else
    {
        vec3 _15379 = dFdx(vView.xyz);
        vec3 _15382 = dFdy(vView.xyz);
        vec3 _15354 = normalize(cross(_15379, _15382));
        vec3 _15348;
        if (dot(_15354, vView.xyz) > 0.0)
        {
            _15348 = -_15354;
        }
        else
        {
            _15348 = _15354;
        }
        float _15361 = length(vNormal.xyz);
        if (_15361 > 9.9999999747524270787835121154785e-07)
        {
            _15348 = vNormal.xyz / vec3(_15361);
        }
        else
        {
            _15348 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_15348, _15348) < (-0.89999997615814208984375))
        {
            _15348 = -_15348;
        }
        _15325 = _15348;
    }
    vec3 _15395;
    if (lit)
    {
        vec3 _15496 = clamp(_16516.xyz, vec3(0.0), vec3(1.0));
        vec3 _15502 = abs(_15496);
        vec3 _15504 = _15502 * vec3(0.077399380505084991455078125);
        vec3 _15509 = pow((_15502 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15497;
        if (_15502.x <= 0.040449999272823333740234375)
        {
            _15497 = _15504.x;
        }
        else
        {
            _15497 = _15509.x;
        }
        float _15498;
        if (_15502.y <= 0.040449999272823333740234375)
        {
            _15498 = _15504.y;
        }
        else
        {
            _15498 = _15509.y;
        }
        float _15499;
        if (_15502.z <= 0.040449999272823333740234375)
        {
            _15499 = _15504.z;
        }
        else
        {
            _15499 = _15509.z;
        }
        vec3 _15541 = clamp(_16517.xyz, vec3(0.0), vec3(1.0));
        vec3 _15547 = abs(_15541);
        vec3 _15549 = _15547 * vec3(0.077399380505084991455078125);
        vec3 _15554 = pow((_15547 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15542;
        if (_15547.x <= 0.040449999272823333740234375)
        {
            _15542 = _15549.x;
        }
        else
        {
            _15542 = _15554.x;
        }
        float _15543;
        if (_15547.y <= 0.040449999272823333740234375)
        {
            _15543 = _15549.y;
        }
        else
        {
            _15543 = _15554.y;
        }
        float _15544;
        if (_15547.z <= 0.040449999272823333740234375)
        {
            _15544 = _15549.z;
        }
        else
        {
            _15544 = _15554.z;
        }
        _15395 = max((vec3(ivec3(sign(_15496))) * vec3(_15497, _15498, _15499)) - (vec3(ivec3(sign(_15541))) * vec3(_15542, _15543, _15544)), vec3(0.0));
    }
    else
    {
        _15395 = vec3(0.0);
    }
    bool _15590 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _15396;
    if (lit)
    {
        _15396 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _15396 = false;
    }
    float _15397;
    if (_15396)
    {
        _15397 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _15397 = 0.0;
    }
    if (_15590)
    {
        _15397 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _15709 = vec4(_15395, _15397);
    int _15398;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _15398 = 3;
        }
        else
        {
            _15398 = 1;
        }
    }
    else
    {
        _15398 = 0;
    }
    vec3 _15612 = _15325 / vec3((abs(_15325.x) + abs(_15325.y)) + abs(_15325.z));
    vec2 _15598;
    if (_15612.z < 0.0)
    {
        float _15599;
        if (_15612.x >= 0.0)
        {
            _15599 = 1.0;
        }
        else
        {
            _15599 = -1.0;
        }
        float _15600;
        if (_15612.y >= 0.0)
        {
            _15600 = 1.0;
        }
        else
        {
            _15600 = -1.0;
        }
        _15598 = (vec2(1.0) - abs(_15612.yx)) * vec2(_15599, _15600);
    }
    else
    {
        _15598 = _15612.xy;
    }
    if (lit)
    {
        int _15461 = _15398;
        if (_15590)
        {
            _15398 = 1024;
        }
        else
        {
            _15398 = 0;
        }
        _15397 = float((_15461 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _15398);
    }
    else
    {
        _15397 = 0.0;
    }
    vec4 _15710 = vec4((_15598 * 0.5) + vec2(0.5), (-1.0) - clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _15397);
    float _15641;
    if (vView.w != 0.0)
    {
        _15641 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _15641 = 1.0;
    }
    vec4 _15711 = vec4(SceneEnvironment_1.gFogColor.xyz, _15641);
    vec3 _15666 = clamp(_16518.xyz, vec3(0.0), vec3(1.0));
    vec3 _15672 = abs(_15666);
    vec3 _15674 = _15672 * vec3(0.077399380505084991455078125);
    vec3 _15679 = pow((_15672 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _15667;
    if (_15672.x <= 0.040449999272823333740234375)
    {
        _15667 = _15674.x;
    }
    else
    {
        _15667 = _15679.x;
    }
    float _15668;
    if (_15672.y <= 0.040449999272823333740234375)
    {
        _15668 = _15674.y;
    }
    else
    {
        _15668 = _15679.y;
    }
    float _15669;
    if (_15672.z <= 0.040449999272823333740234375)
    {
        _15669 = _15674.z;
    }
    else
    {
        _15669 = _15679.z;
    }
    vec4 _15483 = vec4(vec3(ivec3(sign(_15666))) * vec3(_15667, _15668, _15669), 1.0);
    vec3 _15486 = _15483.xyz + _16519;
    vec4 _16685 = _15483;
    _16685.x = _15486.x;
    _16685.y = _15486.y;
    _16685.z = _15486.z;
    rhi_FragColor = _15709;
    rhi_FragColor1 = _15710;
    rhi_FragColor2 = _15711;
    rhi_FragColor3 = _16685;
}

