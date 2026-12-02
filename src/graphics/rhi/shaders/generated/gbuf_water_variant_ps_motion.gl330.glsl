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
    bool _12835 = false;
    bool _12628 = false;
    bool _11923 = false;
    bool _10106 = false;
    bool _9899 = false;
    bool _9194 = false;
    bool _7377 = false;
    bool _7170 = false;
    bool _6465 = false;
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _3907;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _3907 = vDiffuse;
    }
    else
    {
        _3907 = SceneMaterial_1.gMatDiffuse;
    }
    bool _3942 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _4149 = dFdx(vView.xyz);
    vec3 _4152 = dFdy(vView.xyz);
    vec3 _3947 = cross(_4149, _4152);
    bool _3948 = STAGES > 0;
    vec4 _3925;
    if (_3948)
    {
        if (S0_TEX != 0)
        {
            vec2 _4153;
            if (S0_UV == 1)
            {
                _4153 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _4153 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _4153 = vUv3;
                    }
                    else
                    {
                        _4153 = vUv0;
                    }
                }
            }
            _3925 = texture(tex0, _4153);
        }
        else
        {
            _3925 = vec4(1.0);
        }
    }
    else
    {
        _3925 = vec4(1.0);
    }
    bool _3960 = STAGES > 1;
    vec4 _3926;
    vec2 _3927;
    if (_3960)
    {
        if (S1_TEX != 0)
        {
            vec2 _4173;
            if (S1_UV == 1)
            {
                _4173 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _4173 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _4173 = vUv3;
                    }
                    else
                    {
                        _4173 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _4193;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _4212 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _4215 = cos(_4212) * SceneMaterial_1.gStageBump.data[0].x;
                        float _4217 = sin(_4212) * SceneMaterial_1.gStageBump.data[0].x;
                        _4193 = vec4(_4215, _4217, -_4217, _4215);
                    }
                    else
                    {
                        _4193 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _4229 = ((_3925.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4231 = _4229.x;
                    float _4234 = _4229.y;
                    _3927 = _4173 + vec2((_4193.x * _4231) + (_4193.z * _4234), (_4193.y * _4231) + (_4193.w * _4234));
                }
                else
                {
                    _3927 = _4173;
                }
            }
            else
            {
                _3927 = _4173;
            }
            _3926 = texture(tex1, _3927);
        }
        else
        {
            _3926 = vec4(1.0);
        }
    }
    else
    {
        _3926 = vec4(1.0);
    }
    bool _3985 = STAGES > 2;
    vec4 _3928;
    if (_3985)
    {
        if (S2_TEX != 0)
        {
            vec2 _4243;
            if (S2_UV == 1)
            {
                _4243 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _4243 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _4243 = vUv3;
                    }
                    else
                    {
                        _4243 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _4263;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _4282 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _4285 = cos(_4282) * SceneMaterial_1.gStageBump.data[1].x;
                        float _4287 = sin(_4282) * SceneMaterial_1.gStageBump.data[1].x;
                        _4263 = vec4(_4285, _4287, -_4287, _4285);
                    }
                    else
                    {
                        _4263 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _4299 = ((_3926.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4301 = _4299.x;
                    float _4304 = _4299.y;
                    _3927 = _4243 + vec2((_4263.x * _4301) + (_4263.z * _4304), (_4263.y * _4301) + (_4263.w * _4304));
                }
                else
                {
                    _3927 = _4243;
                }
            }
            else
            {
                _3927 = _4243;
            }
            _3928 = texture(tex2, _3927);
        }
        else
        {
            _3928 = vec4(1.0);
        }
    }
    else
    {
        _3928 = vec4(1.0);
    }
    bool _4010 = STAGES > 3;
    vec4 _3929;
    if (_4010)
    {
        if (S3_TEX != 0)
        {
            vec2 _4313;
            if (S3_UV == 1)
            {
                _4313 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _4313 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _4313 = vUv3;
                    }
                    else
                    {
                        _4313 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _4333;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _4352 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _4355 = cos(_4352) * SceneMaterial_1.gStageBump.data[2].x;
                        float _4357 = sin(_4352) * SceneMaterial_1.gStageBump.data[2].x;
                        _4333 = vec4(_4355, _4357, -_4357, _4355);
                    }
                    else
                    {
                        _4333 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _4369 = ((_3928.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4371 = _4369.x;
                    float _4374 = _4369.y;
                    _3927 = _4313 + vec2((_4333.x * _4371) + (_4333.z * _4374), (_4333.y * _4371) + (_4333.w * _4374));
                }
                else
                {
                    _3927 = _4313;
                }
            }
            else
            {
                _3927 = _4313;
            }
            _3929 = texture(tex3, _3927);
        }
        else
        {
            _3929 = vec4(1.0);
        }
    }
    else
    {
        _3929 = vec4(1.0);
    }
    if (_3948)
    {
        if (S0_TEX == 2)
        {
            if (_3925.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3960)
    {
        if (S1_TEX == 2)
        {
            if (_3926.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3985)
    {
        if (S2_TEX == 2)
        {
            if (_3928.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4010)
    {
        if (S3_TEX == 2)
        {
            if (_3929.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3930;
    if (_3942)
    {
        _3930 = S0_COLOR_OP != 22;
    }
    else
    {
        _3930 = false;
    }
    vec4 _4383;
    if (_3930)
    {
        vec3 _4432 = clamp(_3925.xyz, vec3(0.0), vec3(1.0));
        vec3 _4400 = _4432 * 12.9200000762939453125;
        vec3 _4404 = (pow(_4432, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4394;
        if (_4432.x <= 0.003130800090730190277099609375)
        {
            _4394 = _4400.x;
        }
        else
        {
            _4394 = _4404.x;
        }
        float _4395;
        if (_4432.y <= 0.003130800090730190277099609375)
        {
            _4395 = _4400.y;
        }
        else
        {
            _4395 = _4404.y;
        }
        float _4396;
        if (_4432.z <= 0.003130800090730190277099609375)
        {
            _4396 = _4400.z;
        }
        else
        {
            _4396 = _4404.z;
        }
        _4383 = vec4(vec3(_4394, _4395, _4396), _3925.w);
    }
    else
    {
        _4383 = _3925;
    }
    bool _4433;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4433 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _4433 = false;
    }
    vec4 _4434;
    if (_4433)
    {
        _4434 = vec4(0.0, 0.0, 0.0, _4383.w);
    }
    else
    {
        _4434 = _4383;
    }
    if (_3942)
    {
        _3930 = S1_COLOR_OP != 22;
    }
    else
    {
        _3930 = false;
    }
    vec4 _4461;
    if (_3930)
    {
        vec3 _4510 = clamp(_3926.xyz, vec3(0.0), vec3(1.0));
        vec3 _4478 = _4510 * 12.9200000762939453125;
        vec3 _4482 = (pow(_4510, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4472;
        if (_4510.x <= 0.003130800090730190277099609375)
        {
            _4472 = _4478.x;
        }
        else
        {
            _4472 = _4482.x;
        }
        float _4473;
        if (_4510.y <= 0.003130800090730190277099609375)
        {
            _4473 = _4478.y;
        }
        else
        {
            _4473 = _4482.y;
        }
        float _4474;
        if (_4510.z <= 0.003130800090730190277099609375)
        {
            _4474 = _4478.z;
        }
        else
        {
            _4474 = _4482.z;
        }
        _4461 = vec4(vec3(_4472, _4473, _4474), _3926.w);
    }
    else
    {
        _4461 = _3926;
    }
    bool _4511;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4511 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _4511 = false;
    }
    vec4 _4512;
    if (_4511)
    {
        _4512 = vec4(0.0, 0.0, 0.0, _4461.w);
    }
    else
    {
        _4512 = _4461;
    }
    vec4 _3931 = _4512;
    if (_3942)
    {
        _3930 = S2_COLOR_OP != 22;
    }
    else
    {
        _3930 = false;
    }
    vec4 _4539;
    if (_3930)
    {
        vec3 _4588 = clamp(_3928.xyz, vec3(0.0), vec3(1.0));
        vec3 _4556 = _4588 * 12.9200000762939453125;
        vec3 _4560 = (pow(_4588, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4550;
        if (_4588.x <= 0.003130800090730190277099609375)
        {
            _4550 = _4556.x;
        }
        else
        {
            _4550 = _4560.x;
        }
        float _4551;
        if (_4588.y <= 0.003130800090730190277099609375)
        {
            _4551 = _4556.y;
        }
        else
        {
            _4551 = _4560.y;
        }
        float _4552;
        if (_4588.z <= 0.003130800090730190277099609375)
        {
            _4552 = _4556.z;
        }
        else
        {
            _4552 = _4560.z;
        }
        _4539 = vec4(vec3(_4550, _4551, _4552), _3928.w);
    }
    else
    {
        _4539 = _3928;
    }
    bool _4589;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4589 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _4589 = false;
    }
    vec4 _4590;
    if (_4589)
    {
        _4590 = vec4(0.0, 0.0, 0.0, _4539.w);
    }
    else
    {
        _4590 = _4539;
    }
    vec4 _3932 = _4590;
    vec4 _4617;
    if (_3942)
    {
        vec3 _4666 = clamp(_3929.xyz, vec3(0.0), vec3(1.0));
        vec3 _4634 = _4666 * 12.9200000762939453125;
        vec3 _4638 = (pow(_4666, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4628;
        if (_4666.x <= 0.003130800090730190277099609375)
        {
            _4628 = _4634.x;
        }
        else
        {
            _4628 = _4638.x;
        }
        float _4629;
        if (_4666.y <= 0.003130800090730190277099609375)
        {
            _4629 = _4634.y;
        }
        else
        {
            _4629 = _4638.y;
        }
        float _4630;
        if (_4666.z <= 0.003130800090730190277099609375)
        {
            _4630 = _4634.z;
        }
        else
        {
            _4630 = _4638.z;
        }
        _4617 = vec4(vec3(_4628, _4629, _4630), _3929.w);
    }
    else
    {
        _4617 = _3929;
    }
    bool _4667;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4667 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _4667 = false;
    }
    vec4 _4668;
    if (_4667)
    {
        _4668 = vec4(0.0, 0.0, 0.0, _4617.w);
    }
    else
    {
        _4668 = _4617;
    }
    vec4 _3933 = _4668;
    vec3 _3934 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _4711 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _4696;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _4779;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _4798 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _4801 = cos(_4798) * SceneMaterial_1.gStageBump.data[0].x;
                    float _4803 = sin(_4798) * SceneMaterial_1.gStageBump.data[0].x;
                    _4779 = vec4(_4801, _4803, -_4803, _4801);
                }
                else
                {
                    _4779 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _4815 = ((_3925.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4817 = _4815.x;
                float _4820 = _4815.y;
                _4696 = vec2((_4779.x * _4817) + (_4779.z * _4820), (_4779.y * _4817) + (_4779.w * _4820));
            }
            else
            {
                _4696 = vec2(0.0);
            }
        }
        else
        {
            _4696 = vec2(0.0);
        }
        vec2 _4697;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _4829;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _4848 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _4851 = cos(_4848) * SceneMaterial_1.gStageBump.data[1].x;
                    float _4853 = sin(_4848) * SceneMaterial_1.gStageBump.data[1].x;
                    _4829 = vec4(_4851, _4853, -_4853, _4851);
                }
                else
                {
                    _4829 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _4865 = ((_3926.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4867 = _4865.x;
                float _4870 = _4865.y;
                _4697 = vec2((_4829.x * _4867) + (_4829.z * _4870), (_4829.y * _4867) + (_4829.w * _4870));
            }
            else
            {
                _4697 = vec2(0.0);
            }
        }
        else
        {
            _4697 = vec2(0.0);
        }
        vec2 _4698;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _4879;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _4898 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _4901 = cos(_4898) * SceneMaterial_1.gStageBump.data[2].x;
                    float _4903 = sin(_4898) * SceneMaterial_1.gStageBump.data[2].x;
                    _4879 = vec4(_4901, _4903, -_4903, _4901);
                }
                else
                {
                    _4879 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _4915 = ((_3928.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4917 = _4915.x;
                float _4920 = _4915.y;
                _4698 = vec2((_4879.x * _4917) + (_4879.z * _4920), (_4879.y * _4917) + (_4879.w * _4920));
            }
            else
            {
                _4698 = vec2(0.0);
            }
        }
        else
        {
            _4698 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_4711 == 1)
                {
                    vec3 _4929;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _4929 = vNormal.xyz;
                    }
                    else
                    {
                        _4929 = _3947;
                    }
                    if (dot(_4929, vView.xyz) > 0.0)
                    {
                        _4929 = -_4929;
                    }
                    vec3 _5133 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5170 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5174 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5178 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5179 = cross(_5174, _5178);
                    vec3 _5188 = vec3(dot(_5133, _5179), dot(_5133, cross(_5178, _5170)), dot(_5133, cross(_5170, _5174))) / vec3(dot(_5170, _5179));
                    vec3 _4954 = -vView.xyz;
                    vec3 _5279 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5283 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5287 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5288 = cross(_5283, _5287);
                    vec3 _4956 = normalize(vec3(dot(_4954, _5288), dot(_4954, cross(_5287, _5279)), dot(_4954, cross(_5279, _5283))) / vec3(dot(_5279, _5288)));
                    vec3 _5388 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5392 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5396 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5397 = cross(_5392, _5396);
                    vec3 _4959 = normalize(vec3(dot(_4929, _5397), dot(_4929, cross(_5396, _5388)), dot(_4929, cross(_5388, _5392))) / vec3(dot(_5388, _5397)));
                    vec3 _4964 = normalize(vec3(_4959.xy * 0.00999999977648258209228515625, _4959.z));
                    vec3 _4930;
                    if (abs(_4964.z) < 0.89999997615814208984375)
                    {
                        _4930 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _4930 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _4973 = normalize(cross(_4930, _4964));
                    vec2 _4977 = _4696 * SceneWater_1.gWaterParams.x;
                    vec3 _4985 = normalize((_4964 + (_4973 * _4977.x)) + (cross(_4964, _4973) * _4977.y));
                    vec3 _4987 = reflect(-_4956, _4985);
                    float _4988 = dot(_4987, _4964);
                    vec3 _4931;
                    if (_4988 < 0.0)
                    {
                        _4931 = normalize(_4987 - (_4964 * (2.0 * _4988)));
                    }
                    else
                    {
                        _4931 = _4987;
                    }
                    float _5496 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _5518 = vec4(_5188, 1.0);
                    vec3 _5526 = vec3(dot(_5518, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_5518, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_5518, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _5565 = _5526 + (vec3(dot(_4964, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4964, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4964, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5526.z))));
                    vec3 _5012 = normalize(vec3(dot(_4931, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4931, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4931, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _5603 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16419;
                    float _16420;
                    float _16421;
                    float _16422;
                    float _16423;
                    do
                    {
                        vec2 _16455 = vec2(0.0);
                        float _16456 = 0.0;
                        float _16457 = 0.0;
                        float _16458 = 0.0;
                        float _16459 = 0.0;
                        bool _5625;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _5625 = true;
                        }
                        else
                        {
                            _5625 = _5496 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_5625)
                        {
                            _5625 = true;
                        }
                        else
                        {
                            _5625 = _5565.z <= 0.0500000007450580596923828125;
                        }
                        if (_5625)
                        {
                            _16419 = _16455;
                            _16420 = _16456;
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            break;
                        }
                        float _5680 = _5012.z;
                        float _5626;
                        if (_5680 < 0.0)
                        {
                            _5626 = min(SceneWater_1.gWaterSsr.params.z, (_5565.z - 0.0500000007450580596923828125) / (-_5680));
                        }
                        else
                        {
                            _5626 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_5626 <= 0.0)
                        {
                            _16419 = _16455;
                            _16420 = _16456;
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            break;
                        }
                        vec3 _5697 = _5565 + (_5012 * _5626);
                        float _5986 = _5565.z;
                        vec3 _6007 = vec3((((vec2(((_5565.x * SceneWater_1.gWaterSsr.projection.x) / _5986) + SceneWater_1.gWaterSsr.projection.z, -(((_5565.y * SceneWater_1.gWaterSsr.projection.y) / _5986) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _5986);
                        float _6014 = _5697.z;
                        vec3 _6035 = vec3((((vec2(((_5697.x * SceneWater_1.gWaterSsr.projection.x) / _6014) + SceneWater_1.gWaterSsr.projection.z, -(((_5697.y * SceneWater_1.gWaterSsr.projection.y) / _6014) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6014);
                        vec2 _5707 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5709 = _6007.xy;
                        vec2 _5710 = _6035.xy - _5709;
                        float _5711 = length(_5710);
                        float _6039 = _5710.x;
                        float _6036;
                        if (_6039 > 0.0)
                        {
                            _6036 = min(1.0, (_5707.x - _6007.x) / _6039);
                        }
                        else
                        {
                            if (_6039 < 0.0)
                            {
                                _6036 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _6007.x) / _6039);
                            }
                            else
                            {
                                _6036 = 1.0;
                            }
                        }
                        float _6058 = _5710.y;
                        if (_6058 > 0.0)
                        {
                            _6036 = min(_6036, (_5707.y - _6007.y) / _6058);
                        }
                        else
                        {
                            if (_6058 < 0.0)
                            {
                                _6036 = min(_6036, (SceneWater_1.gWaterSsr.viewport.y - _6007.y) / _6058);
                            }
                        }
                        float _6079 = max(_6036, 0.0);
                        if ((_5711 * _6079) < 1.5)
                        {
                            _16419 = _16455;
                            _16420 = _16456;
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            break;
                        }
                        int _5720 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _5629 = -1.0;
                        _5625 = true;
                        bool _5627 = false;
                        float _5630 = _5565.z;
                        float _5631 = 0.0;
                        bool _5628 = true;
                        float _5632 = 0.0;
                        int _5633 = 0;
                        int _5634 = 0;
                        float _5722 = _6007.z;
                        float _5727 = float(_5720);
                        float _5731 = _6035.z - _5722;
                        float _5635;
                        float _5636;
                        bool _5637;
                        bool _5638;
                        bool _5639;
                        bool _5640;
                        bool _5641;
                        bool _5642;
                        bool _5643;
                        bool _5647;
                        float _5648;
                        float _5649;
                        for (;;)
                        {
                            if (!(_5633 < 128))
                            {
                                _5635 = -1.0;
                                break;
                            }
                            if (_5634 >= _5720)
                            {
                                _5635 = -1.0;
                                break;
                            }
                            float _5750 = (((float(_5634) + 1.0) - _5603) / _5727) * _6079;
                            float _5752 = 1.0 / mix(_5722, _6035.z, _5750);
                            float _5755 = (_5629 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5625)
                            {
                                _5637 = !_5627;
                            }
                            else
                            {
                                _5637 = false;
                            }
                            if (_5637)
                            {
                                _5638 = _5629 > 0.0;
                            }
                            else
                            {
                                _5638 = false;
                            }
                            if (_5638)
                            {
                                _5639 = _5630 < _5755;
                            }
                            else
                            {
                                _5639 = false;
                            }
                            if (_5639)
                            {
                                _5640 = _5755 < _5752;
                            }
                            else
                            {
                                _5640 = false;
                            }
                            if (_5640)
                            {
                                float _5785 = ((1.0 / _5755) - _5722) / _5731;
                                if (_5785 > _5631)
                                {
                                    _5641 = _5785 < _5750;
                                }
                                else
                                {
                                    _5641 = false;
                                }
                                if (_5641)
                                {
                                    _5635 = _5785;
                                    _5636 = _5755;
                                }
                                else
                                {
                                    _5635 = _5750;
                                    _5636 = _5752;
                                }
                            }
                            else
                            {
                                _5641 = _5640;
                                _5635 = _5750;
                                _5636 = _5752;
                            }
                            if (!_5641)
                            {
                                _5634++;
                            }
                            if ((_5635 * _5711) >= 1.5)
                            {
                                float _5807 = _5635;
                                vec2 _5809 = mix(_5709, _6035.xy, vec2(_5807));
                                vec4 _6089 = texelFetch(tex11, ivec2(int(_5809.x), int(_5809.y)), 0);
                                float _6091 = _6089.w;
                                float _5812 = _5636 - _6091;
                                if (_5812 > 0.0)
                                {
                                    _5642 = _5625;
                                }
                                else
                                {
                                    _5642 = false;
                                }
                                if (_5642)
                                {
                                    _5643 = _5812 < (SceneWater_1.gWaterSsr.params.y + abs(_5636 - _5630));
                                }
                                else
                                {
                                    _5643 = false;
                                }
                                if (_5643)
                                {
                                    float _5644 = _5631;
                                    float _5645 = _5635;
                                    int _5646 = 0;
                                    for (;;)
                                    {
                                        if (!(_5646 < 5))
                                        {
                                            break;
                                        }
                                        float _5843 = (_5644 + _5645) * 0.5;
                                        vec2 _5847 = mix(_5709, _6035.xy, vec2(_5843));
                                        if ((1.0 / mix(_5722, _6035.z, _5843)) > texelFetch(tex11, ivec2(int(_5847.x), int(_5847.y)), 0).w)
                                        {
                                            _5648 = _5644;
                                            _5649 = _5843;
                                        }
                                        else
                                        {
                                            _5648 = _5843;
                                            _5649 = _5645;
                                        }
                                        _5644 = _5648;
                                        _5645 = _5649;
                                        _5646++;
                                        continue;
                                    }
                                    float _5865 = 1.0 / mix(_5722, _6035.z, _5644);
                                    float _5868 = 1.0 / mix(_5722, _6035.z, _5645);
                                    vec2 _5873 = mix(_5709, _6035.xy, vec2(_5645));
                                    if ((_5868 - texelFetch(tex11, ivec2(int(_5873.x), int(_5873.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_5868 - _5865)))
                                    {
                                        vec2 _6119 = mix(_5709, _6035.xy, vec2(_5644)) - vec2(0.5);
                                        vec2 _6120 = floor(_6119);
                                        vec2 _6121 = _6119 - _6120;
                                        vec2 _6123 = _6120 + vec2(0.5);
                                        vec2 _6125 = _6120 + vec2(1.5, 0.5);
                                        float _6127 = _6121.x;
                                        vec2 _6129 = _6120 + vec2(0.5, 1.5);
                                        vec2 _6131 = _6120 + vec2(1.5);
                                        float _5883 = _5865 - mix(mix(texelFetch(tex11, ivec2(int(_6123.x), int(_6123.y)), 0).w, texelFetch(tex11, ivec2(int(_6125.x), int(_6125.y)), 0).w, _6127), mix(texelFetch(tex11, ivec2(int(_6129.x), int(_6129.y)), 0).w, texelFetch(tex11, ivec2(int(_6131.x), int(_6131.y)), 0).w, _6127), _6121.y);
                                        vec2 _6187 = mix(_5709, _6035.xy, vec2(_5645)) - vec2(0.5);
                                        vec2 _6188 = floor(_6187);
                                        vec2 _6189 = _6187 - _6188;
                                        vec2 _6191 = _6188 + vec2(0.5);
                                        vec2 _6193 = _6188 + vec2(1.5, 0.5);
                                        float _6195 = _6189.x;
                                        vec2 _6197 = _6188 + vec2(0.5, 1.5);
                                        vec2 _6199 = _6188 + vec2(1.5);
                                        float _5888 = _5868 - mix(mix(texelFetch(tex11, ivec2(int(_6191.x), int(_6191.y)), 0).w, texelFetch(tex11, ivec2(int(_6193.x), int(_6193.y)), 0).w, _6195), mix(texelFetch(tex11, ivec2(int(_6197.x), int(_6197.y)), 0).w, texelFetch(tex11, ivec2(int(_6199.x), int(_6199.y)), 0).w, _6195), _6189.y);
                                        if (_5888 > _5883)
                                        {
                                            _5629 = max(_5644 + ((_5645 - _5644) * clamp((-_5883) / (_5888 - _5883), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5629 = _5645;
                                        }
                                        _5635 = _5629;
                                        break;
                                    }
                                }
                                bool _5908 = _5812 <= 0.0;
                                if (_5628)
                                {
                                    _5647 = _5908;
                                }
                                else
                                {
                                    _5647 = false;
                                }
                                _5628 = _5647;
                                _5629 = _6091;
                                _5625 = _5908;
                            }
                            if (_5628)
                            {
                                _5632 = _5635;
                            }
                            _5627 = _5641;
                            _5630 = _5636;
                            _5631 = _5635;
                            _5633++;
                            continue;
                        }
                        if (_5635 < 0.0)
                        {
                            float _6258 = _5565.z;
                            float _6259 = _5697.z - _6258;
                            float _6252;
                            if (abs(_6259) > 9.9999997473787516355514526367188e-05)
                            {
                                _6252 = clamp(((1.0 / mix(_5722, _6035.z, _5632)) - _6258) / _6259, 0.0, 1.0);
                            }
                            else
                            {
                                _6252 = _5632;
                            }
                            float _6269 = _6252 * _5626;
                            _16459 = _6269;
                            _16419 = _16455;
                            _16420 = _16456;
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _6269;
                            break;
                        }
                        vec2 _16484 = mix(_5709, _6035.xy, vec2(_5635));
                        float _16485 = 1.0 / mix(_5722, _6035.z, _5635);
                        float _6276 = _5565.z;
                        float _6277 = _5697.z - _6276;
                        float _6270;
                        if (abs(_6277) > 9.9999997473787516355514526367188e-05)
                        {
                            _6270 = clamp(((1.0 / mix(_5722, _6035.z, _5635)) - _6276) / _6277, 0.0, 1.0);
                        }
                        else
                        {
                            _6270 = _5635;
                        }
                        float _6287 = _6270 * _5626;
                        float _16486 = _6287;
                        float _16488 = _6287;
                        vec2 _5954 = min(_16484 - SceneWater_1.gWaterSsr.viewport.xy, _5707 - _16484) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _5636 = clamp(min(_5954.x, _5954.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5636 = 1.0;
                        }
                        _16419 = _16484;
                        _16420 = _16485;
                        _16421 = _16486;
                        _16422 = ((_5636 * clamp((_5680 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16486 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _5496));
                        _16423 = _16488;
                        break;
                    } while(false);
                    vec3 _16385;
                    bool _16386;
                    do
                    {
                        vec3 _16398 = _4931;
                        bool _16399 = false;
                        if (_16421 > 0.0)
                        {
                            vec3 _6301 = (_5188 + (_4931 * _16421)) - SceneWater_1.gWaterProbe.xyz;
                            float _6302 = length(_6301);
                            if (_6302 > 0.5)
                            {
                                vec3 _6306 = _6301 / vec3(_6302);
                                _16398 = _6306;
                                _16385 = _6306;
                                _16386 = _16399;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _6334;
                            do
                            {
                                vec3 _6335 = _5188;
                                int _6344 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_6344 == 1)
                                {
                                    vec3 _6354 = _6335;
                                    vec2 _6360 = abs(_6354.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _6365 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_6360.x, _6360.y));
                                    if (_6365 <= 0.0)
                                    {
                                        _6334 = _4931;
                                        break;
                                    }
                                    vec3 _6370 = _6335;
                                    _6370.z = clamp(_6370.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _6335 = _6370;
                                    float _6336;
                                    if (abs(_4931.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6336 = _4931.x;
                                    }
                                    else
                                    {
                                        _6336 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6337;
                                    if (abs(_4931.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6337 = _4931.y;
                                    }
                                    else
                                    {
                                        _6337 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6338;
                                    if (abs(_4931.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6338 = _4931.z;
                                    }
                                    else
                                    {
                                        _6338 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6395 = _6336;
                                    vec3 _6398 = vec3(_6395, _6337, _6338);
                                    vec3 _6405 = max((SceneWater_1.gWaterBoxMax.xyz - _6335) / _6398, (SceneWater_1.gWaterBoxMin.xyz - _6335) / _6398);
                                    float _6410 = min(_6405.x, min(_6405.y, _6405.z));
                                    if (_6410 <= 0.0)
                                    {
                                        _6334 = _4931;
                                        break;
                                    }
                                    vec3 _6418 = normalize((_6335 + (_4931 * _6410)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_4931.z > 0.0)
                                    {
                                        _6336 = _6365 * clamp((_6418.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6336 = _6365;
                                    }
                                    _6334 = normalize(mix(_4931, _6418, vec3(_6336)));
                                    break;
                                }
                                if (_6344 == 2)
                                {
                                    vec3 _6442;
                                    do
                                    {
                                        vec3 _6446 = _6335 - SceneWater_1.gWaterProbe.xyz;
                                        float _6447 = dot(_6446, _4931);
                                        float _6450 = dot(_6446, _6446) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_6450 >= 0.0)
                                        {
                                            _6442 = _4931;
                                            break;
                                        }
                                        _6442 = normalize(_6446 + (_4931 * ((-_6447) + sqrt(max((_6447 * _6447) - _6450, 0.0)))));
                                        break;
                                    } while(false);
                                    _6334 = _6442;
                                    break;
                                }
                                _6334 = _4931;
                                break;
                            } while(false);
                            _16398 = _6334;
                            _16385 = _6334;
                            _16386 = _16399;
                            break;
                        }
                        _6465 = false;
                        vec3 _6291;
                        bool _6466;
                        do
                        {
                            _6291 = _4931;
                            float _6616 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _6480 = _5188 - SceneWater_1.gWaterProbe.xyz;
                            float _6482 = max(length(_6480), 0.5);
                            float _6467;
                            if (length(_6480) > 0.5)
                            {
                                _6467 = length(_6480) - textureLod(tex10, vec3(_6480.xzy), 0.0).w;
                            }
                            else
                            {
                                _6467 = -1.0;
                            }
                            float _6468;
                            if (_16423 > 0.0)
                            {
                                vec3 _6494 = _6480 + (_4931 * _16423);
                                vec3 _6647 = vec3(_6494.xzy);
                                vec3 _6649;
                                do
                                {
                                    vec3 _6653 = abs(_6647);
                                    float _6654 = _6653.x;
                                    float _6655 = _6653.y;
                                    float _6658 = max(_6654, max(_6655, _6653.z));
                                    vec3 _6660 = _6647 / vec3(_6658);
                                    vec3 _6675 = (((min(floor(((_6660 * 0.5) + vec3(0.5)) * _6616), vec3(_6616 - 1.0)) + vec3(0.5)) / vec3(_6616)) * 2.0) - vec3(1.0);
                                    if (_6654 >= _6658)
                                    {
                                        _6649 = vec3(_6660.x, _6675.yz);
                                        break;
                                    }
                                    if (_6655 >= _6658)
                                    {
                                        _6649 = vec3(_6675.x, _6660.y, _6675.z);
                                        break;
                                    }
                                    _6649 = vec3(_6675.xy, _6660.z);
                                    break;
                                } while(false);
                                _6467 = _16423;
                                _6468 = length(_6494) - textureLod(tex10, _6649, 0.0).w;
                            }
                            else
                            {
                                float _6491 = _6467;
                                _6467 = 0.0;
                                _6468 = _6491;
                            }
                            int _6469 = 1;
                            bool _6470;
                            float _6475;
                            vec3 _6713;
                            vec3 _6777;
                            for (;;)
                            {
                                bool _6499_ladder_break = false;
                                do
                                {
                                    if (!(_6469 <= 12))
                                    {
                                        _6499_ladder_break = true;
                                        break;
                                    }
                                    float _6508 = float(_6469) * 0.07916666567325592041015625;
                                    float _6511 = (_6482 * _6508) / (1.0 - _6508);
                                    if (_6511 <= _6467)
                                    {
                                        break;
                                    }
                                    vec3 _6517 = _6480 + (_4931 * _6511);
                                    vec3 _6711 = vec3(_6517.xzy);
                                    do
                                    {
                                        vec3 _6717 = abs(_6711);
                                        float _6718 = _6717.x;
                                        float _6719 = _6717.y;
                                        float _6722 = max(_6718, max(_6719, _6717.z));
                                        vec3 _6724 = _6711 / vec3(_6722);
                                        vec3 _6739 = (((min(floor(((_6724 * 0.5) + vec3(0.5)) * _6616), vec3(_6616 - 1.0)) + vec3(0.5)) / vec3(_6616)) * 2.0) - vec3(1.0);
                                        if (_6718 >= _6722)
                                        {
                                            _6713 = vec3(_6724.x, _6739.yz);
                                            break;
                                        }
                                        if (_6719 >= _6722)
                                        {
                                            _6713 = vec3(_6739.x, _6724.y, _6739.z);
                                            break;
                                        }
                                        _6713 = vec3(_6739.xy, _6724.z);
                                        break;
                                    } while(false);
                                    float _6705 = length(_6517) - textureLod(tex10, _6713, 0.0).w;
                                    if (_6705 >= 0.0)
                                    {
                                        _6470 = _6468 < 0.0;
                                    }
                                    else
                                    {
                                        _6470 = false;
                                    }
                                    if (_6470)
                                    {
                                        float _6471 = _6467;
                                        float _6472 = _6511;
                                        float _6473 = _6705;
                                        int _6474 = 0;
                                        for (;;)
                                        {
                                            if (!(_6474 < 5))
                                            {
                                                break;
                                            }
                                            float _6537 = _6472;
                                            float _6539 = (_6471 + _6537) * 0.5;
                                            vec3 _6541 = _6480 + (_4931 * _6539);
                                            vec3 _6775 = vec3(_6541.xzy);
                                            do
                                            {
                                                vec3 _6781 = abs(_6775);
                                                float _6782 = _6781.x;
                                                float _6783 = _6781.y;
                                                float _6786 = max(_6782, max(_6783, _6781.z));
                                                vec3 _6788 = _6775 / vec3(_6786);
                                                vec3 _6803 = (((min(floor(((_6788 * 0.5) + vec3(0.5)) * _6616), vec3(_6616 - 1.0)) + vec3(0.5)) / vec3(_6616)) * 2.0) - vec3(1.0);
                                                if (_6782 >= _6786)
                                                {
                                                    _6777 = vec3(_6788.x, _6803.yz);
                                                    break;
                                                }
                                                if (_6783 >= _6786)
                                                {
                                                    _6777 = vec3(_6803.x, _6788.y, _6803.z);
                                                    break;
                                                }
                                                _6777 = vec3(_6803.xy, _6788.z);
                                                break;
                                            } while(false);
                                            float _6769 = length(_6541) - textureLod(tex10, _6777, 0.0).w;
                                            if (_6769 >= 0.0)
                                            {
                                                _6472 = _6539;
                                                _6473 = _6769;
                                            }
                                            else
                                            {
                                                _6471 = _6539;
                                            }
                                            _6474++;
                                            continue;
                                        }
                                        vec3 _6555 = _6480 + (_4931 * _6472);
                                        if (_6473 <= ((0.5 + ((length(_6555) * 12.0) / _6616)) + (_6472 - _6471)))
                                        {
                                            vec3 _6570 = _6480 + (_4931 * _6471);
                                            float _6832 = length(_6570) - textureLod(tex10, vec3(_6570.xzy), 0.0).w;
                                            float _6847 = length(_6555) - textureLod(tex10, vec3(_6555.xzy), 0.0).w;
                                            if (_6847 > _6832)
                                            {
                                                _6475 = max(_6471 + ((_6472 - _6471) * clamp((-_6832) / (_6847 - _6832), -1.0, 2.0)), 0.5 * _6472);
                                            }
                                            else
                                            {
                                                _6475 = _6472;
                                            }
                                            _6291 = _6480 + (_4931 * _6475);
                                            _6465 = true;
                                            _6466 = true;
                                            _6499_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _6467 = _6511;
                                    _6468 = _6705;
                                    break;
                                } while(false);
                                if (_6499_ladder_break)
                                {
                                    break;
                                }
                                _6469++;
                                continue;
                            }
                            if (_6465)
                            {
                                break;
                            }
                            _6465 = true;
                            _6466 = false;
                            break;
                        } while(false);
                        if (_6466)
                        {
                            vec3 _6321 = normalize(_6291);
                            _16398 = _6321;
                            _16385 = _6321;
                            _16386 = _16399;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16399 = true;
                            vec3 _6855;
                            do
                            {
                                vec3 _6859 = _5188 - SceneWater_1.gWaterFarProbe.xyz;
                                float _6860 = dot(_6859, _4931);
                                float _6863 = dot(_6859, _6859) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_6863 >= 0.0)
                                {
                                    _6855 = _4931;
                                    break;
                                }
                                _6855 = normalize(_6859 + (_4931 * ((-_6860) + sqrt(max((_6860 * _6860) - _6863, 0.0)))));
                                break;
                            } while(false);
                            _16398 = _6855;
                        }
                        _16385 = _16398;
                        _16386 = _16399;
                        break;
                    } while(false);
                    vec3 _6883 = vec3(_16385.xzy);
                    float _6898 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _6900;
                    do
                    {
                        if (_16386)
                        {
                            _6900 = textureLod(tex14, _6883, _6898);
                            break;
                        }
                        _6900 = textureLod(tex10, _6883, _6898);
                        break;
                    } while(false);
                    vec3 _4932;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _6920 = vec2(max(_5496, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16358 = _4931;
                        vec3 _16359 = _4964;
                        vec2 _16362 = _6920 * _6920;
                        vec3 _6927 = _4964 - (_4931 * dot(_4964, _4931));
                        float _6928 = length(_6927);
                        vec3 _6915;
                        if (_6928 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_4931.z) < 0.89999997615814208984375)
                            {
                                _6915 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _6915 = vec3(1.0, 0.0, 0.0);
                            }
                            _6915 = normalize(cross(cross(_4931, _6915), _4931));
                        }
                        else
                        {
                            _6915 = _6927 / vec3(_6928);
                        }
                        vec3 _6949 = cross(_4931, _6915);
                        int _4933 = 0;
                        _4932 = _6900.xyz;
                        vec3 _6959;
                        bool _6960;
                        vec3 _6961;
                        for (;;)
                        {
                            if (!(_4933 < 32))
                            {
                                break;
                            }
                            if (_4933 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _6966 = SceneWater_1.gWaterLights.data[_4933].xyz - _5188;
                                float _6967 = length(_6966);
                                if (_6967 < 0.00999999977648258209228515625)
                                {
                                    _6959 = vec3(0.0);
                                    break;
                                }
                                vec3 _6972 = _6966 / vec3(_6967);
                                float _6974 = dot(_6972, _16358);
                                float _6978 = clamp(dot(_6972, _16359) * 20.0, 0.0, 1.0);
                                if (_6974 < 0.001000000047497451305389404296875)
                                {
                                    _6960 = true;
                                }
                                else
                                {
                                    _6960 = _6978 <= 0.0;
                                }
                                if (_6960)
                                {
                                    _6959 = vec3(0.0);
                                    break;
                                }
                                float _6990 = atan(SceneWater_1.gWaterLights.data[_4933].w / max(_6967, 5.0));
                                float _6991 = _6990 * _6990;
                                vec2 _6994 = _16362 + vec2(_6991);
                                vec2 _7001 = vec2(dot(_6972, _6949), dot(_6972, _6915)) / vec2(_6974);
                                float _7002 = _7001.x;
                                float _7004 = _6994.x;
                                float _7007 = _7001.y;
                                float _7009 = _6994.y;
                                float _7011 = (1.0 + ((_7002 * _7002) / _7004)) + ((_7007 * _7007) / _7009);
                                vec3 _7022 = SceneWater_1.gWaterLightColors.data[_4933].xyz * ((_6991 * _6978) / (((((sqrt(_7004 * _7009) * _7011) * _7011) * _6974) * _6974) * _6974));
                                if (max(_7022.x, max(_7022.y, _7022.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _6959 = vec3(0.0);
                                    break;
                                }
                                vec3 _7031 = SceneWater_1.gWaterLights.data[_4933].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _7032 = length(_7031);
                                if (_7032 > 0.00999999977648258209228515625)
                                {
                                    _6961 = _7022 * clamp(((textureLod(tex10, vec3((_7031 / vec3(_7032)).xzy), 0.0).w - _7032) / max(SceneWater_1.gWaterLightColors.data[_4933].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _6961 = _7022;
                                }
                                _6959 = _6961;
                                break;
                            } while(false);
                            _4933++;
                            _4932 += _6959;
                            continue;
                        }
                    }
                    else
                    {
                        _4932 = _6900.xyz;
                    }
                    vec4 _7079;
                    do
                    {
                        if (_16422 <= 0.0)
                        {
                            _7079 = vec4(0.0);
                            break;
                        }
                        float _7096 = ((_5496 * SceneWater_1.gWaterSsr.fade.y) * _16421) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16420, 0.0500000007450580596923828125)));
                        vec3 _7080;
                        if (false)
                        {
                            float _7112 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _7121 = clamp(log2(max(max(_7096, _7096 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _7081 = 0;
                            _7080 = vec3(0.0);
                            vec3 _7378;
                            float _7533;
                            float _7550;
                            float _7567;
                            for (;;)
                            {
                                if (!(_7081 < 4))
                                {
                                    break;
                                }
                                vec2 _7142 = vec2(_16419.x, clamp(_16419.y + ((((float(_7081) + _5603) * 0.5) - 1.0) * _7096), SceneWater_1.gWaterSsr.viewport.y, _7112));
                                _7377 = false;
                                do
                                {
                                    float _7391 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16420, 0.0500000007450580596923828125)));
                                    vec2 _7394 = _7142 / SceneWater_1.gWaterSsr.target.xy;
                                    int _7379 = 0;
                                    float _7380 = _7121;
                                    float _7381 = 1.0;
                                    vec3 _7382 = vec3(0.0);
                                    vec2 _7396 = _7142 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_7379 < 8))
                                        {
                                            break;
                                        }
                                        if (_7380 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _7410 = _7380;
                                        vec4 _7411 = textureLod(tex11, _7394, _7410);
                                        float _7538 = (0.25 + (0.0500000007450580596923828125 * _16420)) + (exp2(_7410) * _7391);
                                        float _7540 = abs(_7411.w - _16420);
                                        if (_7540 < (2.0 * _7538))
                                        {
                                            _7533 = clamp(2.0 - (_7540 / _7538), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7533 = 0.0;
                                        }
                                        float _7418 = _7381;
                                        float _7419 = _7533 * _7418;
                                        vec3 _7423 = _7382 + (_7411.xyz * _7419);
                                        float _7425 = _7418 - _7419;
                                        if (_7425 <= 0.001000000047497451305389404296875)
                                        {
                                            _7377 = true;
                                            _7378 = _7423;
                                            break;
                                        }
                                        _7379++;
                                        _7380 -= 1.0;
                                        _7381 = _7425;
                                        _7382 = _7423;
                                        continue;
                                    }
                                    if (_7377)
                                    {
                                        break;
                                    }
                                    vec4 _7440 = textureLod(tex11, _7394, 0.0);
                                    vec4 _7383 = _7440;
                                    float _7555 = (0.25 + (0.0500000007450580596923828125 * _16420)) + _7391;
                                    float _7557 = abs(_7440.w - _16420);
                                    if (_7557 < (2.0 * _7555))
                                    {
                                        _7550 = clamp(2.0 - (_7557 / _7555), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7550 = 0.0;
                                    }
                                    if (_7550 < 1.0)
                                    {
                                        vec2 _7446 = floor(_7396);
                                        vec2 _7447 = _7396 - _7446;
                                        int _7384 = 0;
                                        vec3 _7386 = vec3(0.0);
                                        float _7385 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7384 < 4))
                                            {
                                                break;
                                            }
                                            int _7456 = _7384;
                                            vec2 _7462 = vec2(float(_7456 & 1), float(_7456 >> 1));
                                            vec2 _7465 = (_7446 + _7462) + vec2(0.5);
                                            vec4 _7473 = texelFetch(tex11, ivec2(int(_7465.x), int(_7465.y)), 0);
                                            vec2 _7477 = mix(vec2(1.0) - _7447, _7447, _7462);
                                            float _7572 = (0.25 + (0.0500000007450580596923828125 * _16420)) + _7391;
                                            float _7574 = abs(_7473.w - _16420);
                                            if (_7574 < (2.0 * _7572))
                                            {
                                                _7567 = clamp(2.0 - (_7574 / _7572), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _7567 = 0.0;
                                            }
                                            float _7483 = (_7477.x * _7477.y) * _7567;
                                            _7384++;
                                            _7386 += (_7473.xyz * _7483);
                                            _7385 += _7483;
                                            continue;
                                        }
                                        if (_7385 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _7503 = _7383;
                                            vec3 _7506 = mix(_7386 / vec3(_7385), _7503.xyz, vec3(_7550));
                                            vec4 _16723 = _7503;
                                            _16723.x = _7506.x;
                                            _16723.y = _7506.y;
                                            _16723.z = _7506.z;
                                            _7383 = _16723;
                                        }
                                    }
                                    _7377 = true;
                                    _7378 = _7382 + (_7383.xyz * _7381);
                                    break;
                                } while(false);
                                _7081++;
                                _7080 += _7378;
                                continue;
                            }
                            _7080 *= vec3(0.25);
                        }
                        else
                        {
                            _7170 = false;
                            vec3 _7171;
                            do
                            {
                                float _7184 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16420, 0.0500000007450580596923828125)));
                                vec2 _7187 = _16419 / SceneWater_1.gWaterSsr.target.xy;
                                int _7172 = 0;
                                float _7173 = clamp(log2(max(_7096, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _7174 = 1.0;
                                vec3 _7175 = vec3(0.0);
                                vec2 _7189 = _16419 - vec2(0.5);
                                float _7326;
                                for (;;)
                                {
                                    if (!(_7172 < 8))
                                    {
                                        break;
                                    }
                                    if (_7173 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _7203 = _7173;
                                    vec4 _7204 = textureLod(tex11, _7187, _7203);
                                    float _7331 = (0.25 + (0.0500000007450580596923828125 * _16420)) + (exp2(_7203) * _7184);
                                    float _7333 = abs(_7204.w - _16420);
                                    if (_7333 < (2.0 * _7331))
                                    {
                                        _7326 = clamp(2.0 - (_7333 / _7331), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7326 = 0.0;
                                    }
                                    float _7211 = _7174;
                                    float _7212 = _7326 * _7211;
                                    vec3 _7216 = _7175 + (_7204.xyz * _7212);
                                    float _7218 = _7211 - _7212;
                                    if (_7218 <= 0.001000000047497451305389404296875)
                                    {
                                        _7170 = true;
                                        _7171 = _7216;
                                        break;
                                    }
                                    _7172++;
                                    _7173 -= 1.0;
                                    _7174 = _7218;
                                    _7175 = _7216;
                                    continue;
                                }
                                if (_7170)
                                {
                                    break;
                                }
                                vec4 _7233 = textureLod(tex11, _7187, 0.0);
                                vec4 _7176 = _7233;
                                float _7348 = (0.25 + (0.0500000007450580596923828125 * _16420)) + _7184;
                                float _7350 = abs(_7233.w - _16420);
                                float _7343;
                                if (_7350 < (2.0 * _7348))
                                {
                                    _7343 = clamp(2.0 - (_7350 / _7348), 0.0, 1.0);
                                }
                                else
                                {
                                    _7343 = 0.0;
                                }
                                if (_7343 < 1.0)
                                {
                                    vec2 _7239 = floor(_7189);
                                    vec2 _7240 = _7189 - _7239;
                                    int _7177 = 0;
                                    vec3 _7179 = vec3(0.0);
                                    float _7178 = 0.0;
                                    float _7360;
                                    for (;;)
                                    {
                                        if (!(_7177 < 4))
                                        {
                                            break;
                                        }
                                        int _7249 = _7177;
                                        vec2 _7255 = vec2(float(_7249 & 1), float(_7249 >> 1));
                                        vec2 _7258 = (_7239 + _7255) + vec2(0.5);
                                        vec4 _7266 = texelFetch(tex11, ivec2(int(_7258.x), int(_7258.y)), 0);
                                        vec2 _7270 = mix(vec2(1.0) - _7240, _7240, _7255);
                                        float _7365 = (0.25 + (0.0500000007450580596923828125 * _16420)) + _7184;
                                        float _7367 = abs(_7266.w - _16420);
                                        if (_7367 < (2.0 * _7365))
                                        {
                                            _7360 = clamp(2.0 - (_7367 / _7365), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7360 = 0.0;
                                        }
                                        float _7276 = (_7270.x * _7270.y) * _7360;
                                        _7177++;
                                        _7179 += (_7266.xyz * _7276);
                                        _7178 += _7276;
                                        continue;
                                    }
                                    if (_7178 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _7296 = _7176;
                                        vec3 _7299 = mix(_7179 / vec3(_7178), _7296.xyz, vec3(_7343));
                                        vec4 _16717 = _7296;
                                        _16717.x = _7299.x;
                                        _16717.y = _7299.y;
                                        _16717.z = _7299.z;
                                        _7176 = _16717;
                                    }
                                }
                                _7170 = true;
                                _7171 = _7175 + (_7176.xyz * _7174);
                                break;
                            } while(false);
                            _7080 = _7171;
                        }
                        _7079 = vec4(_7080, _16422);
                        break;
                    } while(false);
                    vec3 _7603;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _7603 = _7079.xyz * _7079.w;
                            break;
                        }
                        _7603 = mix(_4932, _7079.xyz, vec3(_7079.w));
                        break;
                    } while(false);
                    float _5095 = 1.0 - clamp(dot(_4985, _4956), 0.0, 1.0);
                    float _5096 = _5095 * _5095;
                    float _4934;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _4934 = 1.0;
                    }
                    else
                    {
                        _4934 = _3931.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _5096) * _5096) * _5095), SceneWater_1.gWaterParams.y);
                    }
                    _3934 = max(_7603 - vec3(1.0), vec3(0.0)) * _4934;
                    vec3 _7659 = clamp(_7603, vec3(0.0), vec3(1.0));
                    vec3 _7627 = _7659 * 12.9200000762939453125;
                    vec3 _7631 = (pow(_7659, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _7621;
                    if (_7659.x <= 0.003130800090730190277099609375)
                    {
                        _7621 = _7627.x;
                    }
                    else
                    {
                        _7621 = _7631.x;
                    }
                    float _7622;
                    if (_7659.y <= 0.003130800090730190277099609375)
                    {
                        _7622 = _7627.y;
                    }
                    else
                    {
                        _7622 = _7631.y;
                    }
                    float _7623;
                    if (_7659.z <= 0.003130800090730190277099609375)
                    {
                        _7623 = _7627.z;
                    }
                    else
                    {
                        _7623 = _7631.z;
                    }
                    _3931 = vec4(vec3(_7621, _7622, _7623), _4934);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_4711 == 2)
                {
                    vec3 _7660;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _7660 = vNormal.xyz;
                    }
                    else
                    {
                        _7660 = _3947;
                    }
                    if (dot(_7660, vView.xyz) > 0.0)
                    {
                        _7660 = -_7660;
                    }
                    vec3 _7864 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7900 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7904 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7908 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7909 = cross(_7904, _7908);
                    vec3 _7918 = vec3(dot(_7864, _7909), dot(_7864, cross(_7908, _7900)), dot(_7864, cross(_7900, _7904))) / vec3(dot(_7900, _7909));
                    vec3 _7685 = -vView.xyz;
                    vec3 _8009 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8013 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8017 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8018 = cross(_8013, _8017);
                    vec3 _7687 = normalize(vec3(dot(_7685, _8018), dot(_7685, cross(_8017, _8009)), dot(_7685, cross(_8009, _8013))) / vec3(dot(_8009, _8018)));
                    vec3 _8118 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8122 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8126 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8127 = cross(_8122, _8126);
                    vec3 _7690 = normalize(vec3(dot(_7660, _8127), dot(_7660, cross(_8126, _8118)), dot(_7660, cross(_8118, _8122))) / vec3(dot(_8118, _8127)));
                    vec3 _7695 = normalize(vec3(_7690.xy * 0.00999999977648258209228515625, _7690.z));
                    vec3 _7661;
                    if (abs(_7695.z) < 0.89999997615814208984375)
                    {
                        _7661 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _7661 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7704 = normalize(cross(_7661, _7695));
                    vec2 _7708 = _4697 * SceneWater_1.gWaterParams.x;
                    vec3 _7716 = normalize((_7695 + (_7704 * _7708.x)) + (cross(_7695, _7704) * _7708.y));
                    vec3 _7718 = reflect(-_7687, _7716);
                    float _7719 = dot(_7718, _7695);
                    vec3 _7662;
                    if (_7719 < 0.0)
                    {
                        _7662 = normalize(_7718 - (_7695 * (2.0 * _7719)));
                    }
                    else
                    {
                        _7662 = _7718;
                    }
                    float _8226 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _8247 = vec4(_7918, 1.0);
                    vec3 _8255 = vec3(dot(_8247, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_8247, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_8247, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _8294 = _8255 + (vec3(dot(_7695, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7695, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7695, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_8255.z))));
                    vec3 _7743 = normalize(vec3(dot(_7662, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7662, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7662, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _8332 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16161;
                    float _16162;
                    float _16163;
                    float _16164;
                    float _16165;
                    do
                    {
                        vec2 _16197 = vec2(0.0);
                        float _16198 = 0.0;
                        float _16199 = 0.0;
                        float _16200 = 0.0;
                        float _16201 = 0.0;
                        bool _8354;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _8354 = true;
                        }
                        else
                        {
                            _8354 = _8226 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_8354)
                        {
                            _8354 = true;
                        }
                        else
                        {
                            _8354 = _8294.z <= 0.0500000007450580596923828125;
                        }
                        if (_8354)
                        {
                            _16161 = _16197;
                            _16162 = _16198;
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            break;
                        }
                        float _8409 = _7743.z;
                        float _8355;
                        if (_8409 < 0.0)
                        {
                            _8355 = min(SceneWater_1.gWaterSsr.params.z, (_8294.z - 0.0500000007450580596923828125) / (-_8409));
                        }
                        else
                        {
                            _8355 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_8355 <= 0.0)
                        {
                            _16161 = _16197;
                            _16162 = _16198;
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            break;
                        }
                        vec3 _8426 = _8294 + (_7743 * _8355);
                        float _8715 = _8294.z;
                        vec3 _8736 = vec3((((vec2(((_8294.x * SceneWater_1.gWaterSsr.projection.x) / _8715) + SceneWater_1.gWaterSsr.projection.z, -(((_8294.y * SceneWater_1.gWaterSsr.projection.y) / _8715) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8715);
                        float _8743 = _8426.z;
                        vec3 _8764 = vec3((((vec2(((_8426.x * SceneWater_1.gWaterSsr.projection.x) / _8743) + SceneWater_1.gWaterSsr.projection.z, -(((_8426.y * SceneWater_1.gWaterSsr.projection.y) / _8743) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8743);
                        vec2 _8436 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _8438 = _8736.xy;
                        vec2 _8439 = _8764.xy - _8438;
                        float _8440 = length(_8439);
                        float _8768 = _8439.x;
                        float _8765;
                        if (_8768 > 0.0)
                        {
                            _8765 = min(1.0, (_8436.x - _8736.x) / _8768);
                        }
                        else
                        {
                            if (_8768 < 0.0)
                            {
                                _8765 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _8736.x) / _8768);
                            }
                            else
                            {
                                _8765 = 1.0;
                            }
                        }
                        float _8787 = _8439.y;
                        if (_8787 > 0.0)
                        {
                            _8765 = min(_8765, (_8436.y - _8736.y) / _8787);
                        }
                        else
                        {
                            if (_8787 < 0.0)
                            {
                                _8765 = min(_8765, (SceneWater_1.gWaterSsr.viewport.y - _8736.y) / _8787);
                            }
                        }
                        float _8808 = max(_8765, 0.0);
                        if ((_8440 * _8808) < 1.5)
                        {
                            _16161 = _16197;
                            _16162 = _16198;
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            break;
                        }
                        int _8449 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _8358 = -1.0;
                        _8354 = true;
                        bool _8356 = false;
                        float _8359 = _8294.z;
                        float _8360 = 0.0;
                        bool _8357 = true;
                        float _8361 = 0.0;
                        int _8362 = 0;
                        int _8363 = 0;
                        float _8451 = _8736.z;
                        float _8456 = float(_8449);
                        float _8460 = _8764.z - _8451;
                        float _8364;
                        float _8365;
                        bool _8366;
                        bool _8367;
                        bool _8368;
                        bool _8369;
                        bool _8370;
                        bool _8371;
                        bool _8372;
                        bool _8376;
                        float _8377;
                        float _8378;
                        for (;;)
                        {
                            if (!(_8362 < 128))
                            {
                                _8364 = -1.0;
                                break;
                            }
                            if (_8363 >= _8449)
                            {
                                _8364 = -1.0;
                                break;
                            }
                            float _8479 = (((float(_8363) + 1.0) - _8332) / _8456) * _8808;
                            float _8481 = 1.0 / mix(_8451, _8764.z, _8479);
                            float _8484 = (_8358 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_8354)
                            {
                                _8366 = !_8356;
                            }
                            else
                            {
                                _8366 = false;
                            }
                            if (_8366)
                            {
                                _8367 = _8358 > 0.0;
                            }
                            else
                            {
                                _8367 = false;
                            }
                            if (_8367)
                            {
                                _8368 = _8359 < _8484;
                            }
                            else
                            {
                                _8368 = false;
                            }
                            if (_8368)
                            {
                                _8369 = _8484 < _8481;
                            }
                            else
                            {
                                _8369 = false;
                            }
                            if (_8369)
                            {
                                float _8514 = ((1.0 / _8484) - _8451) / _8460;
                                if (_8514 > _8360)
                                {
                                    _8370 = _8514 < _8479;
                                }
                                else
                                {
                                    _8370 = false;
                                }
                                if (_8370)
                                {
                                    _8364 = _8514;
                                    _8365 = _8484;
                                }
                                else
                                {
                                    _8364 = _8479;
                                    _8365 = _8481;
                                }
                            }
                            else
                            {
                                _8370 = _8369;
                                _8364 = _8479;
                                _8365 = _8481;
                            }
                            if (!_8370)
                            {
                                _8363++;
                            }
                            if ((_8364 * _8440) >= 1.5)
                            {
                                float _8536 = _8364;
                                vec2 _8538 = mix(_8438, _8764.xy, vec2(_8536));
                                vec4 _8818 = texelFetch(tex11, ivec2(int(_8538.x), int(_8538.y)), 0);
                                float _8820 = _8818.w;
                                float _8541 = _8365 - _8820;
                                if (_8541 > 0.0)
                                {
                                    _8371 = _8354;
                                }
                                else
                                {
                                    _8371 = false;
                                }
                                if (_8371)
                                {
                                    _8372 = _8541 < (SceneWater_1.gWaterSsr.params.y + abs(_8365 - _8359));
                                }
                                else
                                {
                                    _8372 = false;
                                }
                                if (_8372)
                                {
                                    float _8373 = _8360;
                                    float _8374 = _8364;
                                    int _8375 = 0;
                                    for (;;)
                                    {
                                        if (!(_8375 < 5))
                                        {
                                            break;
                                        }
                                        float _8572 = (_8373 + _8374) * 0.5;
                                        vec2 _8576 = mix(_8438, _8764.xy, vec2(_8572));
                                        if ((1.0 / mix(_8451, _8764.z, _8572)) > texelFetch(tex11, ivec2(int(_8576.x), int(_8576.y)), 0).w)
                                        {
                                            _8377 = _8373;
                                            _8378 = _8572;
                                        }
                                        else
                                        {
                                            _8377 = _8572;
                                            _8378 = _8374;
                                        }
                                        _8373 = _8377;
                                        _8374 = _8378;
                                        _8375++;
                                        continue;
                                    }
                                    float _8594 = 1.0 / mix(_8451, _8764.z, _8373);
                                    float _8597 = 1.0 / mix(_8451, _8764.z, _8374);
                                    vec2 _8602 = mix(_8438, _8764.xy, vec2(_8374));
                                    if ((_8597 - texelFetch(tex11, ivec2(int(_8602.x), int(_8602.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_8597 - _8594)))
                                    {
                                        vec2 _8848 = mix(_8438, _8764.xy, vec2(_8373)) - vec2(0.5);
                                        vec2 _8849 = floor(_8848);
                                        vec2 _8850 = _8848 - _8849;
                                        vec2 _8852 = _8849 + vec2(0.5);
                                        vec2 _8854 = _8849 + vec2(1.5, 0.5);
                                        float _8856 = _8850.x;
                                        vec2 _8858 = _8849 + vec2(0.5, 1.5);
                                        vec2 _8860 = _8849 + vec2(1.5);
                                        float _8612 = _8594 - mix(mix(texelFetch(tex11, ivec2(int(_8852.x), int(_8852.y)), 0).w, texelFetch(tex11, ivec2(int(_8854.x), int(_8854.y)), 0).w, _8856), mix(texelFetch(tex11, ivec2(int(_8858.x), int(_8858.y)), 0).w, texelFetch(tex11, ivec2(int(_8860.x), int(_8860.y)), 0).w, _8856), _8850.y);
                                        vec2 _8916 = mix(_8438, _8764.xy, vec2(_8374)) - vec2(0.5);
                                        vec2 _8917 = floor(_8916);
                                        vec2 _8918 = _8916 - _8917;
                                        vec2 _8920 = _8917 + vec2(0.5);
                                        vec2 _8922 = _8917 + vec2(1.5, 0.5);
                                        float _8924 = _8918.x;
                                        vec2 _8926 = _8917 + vec2(0.5, 1.5);
                                        vec2 _8928 = _8917 + vec2(1.5);
                                        float _8617 = _8597 - mix(mix(texelFetch(tex11, ivec2(int(_8920.x), int(_8920.y)), 0).w, texelFetch(tex11, ivec2(int(_8922.x), int(_8922.y)), 0).w, _8924), mix(texelFetch(tex11, ivec2(int(_8926.x), int(_8926.y)), 0).w, texelFetch(tex11, ivec2(int(_8928.x), int(_8928.y)), 0).w, _8924), _8918.y);
                                        if (_8617 > _8612)
                                        {
                                            _8358 = max(_8373 + ((_8374 - _8373) * clamp((-_8612) / (_8617 - _8612), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _8358 = _8374;
                                        }
                                        _8364 = _8358;
                                        break;
                                    }
                                }
                                bool _8637 = _8541 <= 0.0;
                                if (_8357)
                                {
                                    _8376 = _8637;
                                }
                                else
                                {
                                    _8376 = false;
                                }
                                _8357 = _8376;
                                _8358 = _8820;
                                _8354 = _8637;
                            }
                            if (_8357)
                            {
                                _8361 = _8364;
                            }
                            _8356 = _8370;
                            _8359 = _8365;
                            _8360 = _8364;
                            _8362++;
                            continue;
                        }
                        if (_8364 < 0.0)
                        {
                            float _8987 = _8294.z;
                            float _8988 = _8426.z - _8987;
                            float _8981;
                            if (abs(_8988) > 9.9999997473787516355514526367188e-05)
                            {
                                _8981 = clamp(((1.0 / mix(_8451, _8764.z, _8361)) - _8987) / _8988, 0.0, 1.0);
                            }
                            else
                            {
                                _8981 = _8361;
                            }
                            float _8998 = _8981 * _8355;
                            _16201 = _8998;
                            _16161 = _16197;
                            _16162 = _16198;
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _8998;
                            break;
                        }
                        vec2 _16226 = mix(_8438, _8764.xy, vec2(_8364));
                        float _16227 = 1.0 / mix(_8451, _8764.z, _8364);
                        float _9005 = _8294.z;
                        float _9006 = _8426.z - _9005;
                        float _8999;
                        if (abs(_9006) > 9.9999997473787516355514526367188e-05)
                        {
                            _8999 = clamp(((1.0 / mix(_8451, _8764.z, _8364)) - _9005) / _9006, 0.0, 1.0);
                        }
                        else
                        {
                            _8999 = _8364;
                        }
                        float _9016 = _8999 * _8355;
                        float _16228 = _9016;
                        float _16230 = _9016;
                        vec2 _8683 = min(_16226 - SceneWater_1.gWaterSsr.viewport.xy, _8436 - _16226) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _8365 = clamp(min(_8683.x, _8683.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _8365 = 1.0;
                        }
                        _16161 = _16226;
                        _16162 = _16227;
                        _16163 = _16228;
                        _16164 = ((_8365 * clamp((_8409 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16228 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _8226));
                        _16165 = _16230;
                        break;
                    } while(false);
                    vec3 _16127;
                    bool _16128;
                    do
                    {
                        vec3 _16140 = _7662;
                        bool _16141 = false;
                        if (_16163 > 0.0)
                        {
                            vec3 _9030 = (_7918 + (_7662 * _16163)) - SceneWater_1.gWaterProbe.xyz;
                            float _9031 = length(_9030);
                            if (_9031 > 0.5)
                            {
                                vec3 _9035 = _9030 / vec3(_9031);
                                _16140 = _9035;
                                _16127 = _9035;
                                _16128 = _16141;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _9063;
                            do
                            {
                                vec3 _9064 = _7918;
                                int _9073 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_9073 == 1)
                                {
                                    vec3 _9083 = _9064;
                                    vec2 _9089 = abs(_9083.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _9094 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_9089.x, _9089.y));
                                    if (_9094 <= 0.0)
                                    {
                                        _9063 = _7662;
                                        break;
                                    }
                                    vec3 _9099 = _9064;
                                    _9099.z = clamp(_9099.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _9064 = _9099;
                                    float _9065;
                                    if (abs(_7662.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9065 = _7662.x;
                                    }
                                    else
                                    {
                                        _9065 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9066;
                                    if (abs(_7662.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9066 = _7662.y;
                                    }
                                    else
                                    {
                                        _9066 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9067;
                                    if (abs(_7662.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9067 = _7662.z;
                                    }
                                    else
                                    {
                                        _9067 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9124 = _9065;
                                    vec3 _9127 = vec3(_9124, _9066, _9067);
                                    vec3 _9134 = max((SceneWater_1.gWaterBoxMax.xyz - _9064) / _9127, (SceneWater_1.gWaterBoxMin.xyz - _9064) / _9127);
                                    float _9139 = min(_9134.x, min(_9134.y, _9134.z));
                                    if (_9139 <= 0.0)
                                    {
                                        _9063 = _7662;
                                        break;
                                    }
                                    vec3 _9147 = normalize((_9064 + (_7662 * _9139)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_7662.z > 0.0)
                                    {
                                        _9065 = _9094 * clamp((_9147.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9065 = _9094;
                                    }
                                    _9063 = normalize(mix(_7662, _9147, vec3(_9065)));
                                    break;
                                }
                                if (_9073 == 2)
                                {
                                    vec3 _9171;
                                    do
                                    {
                                        vec3 _9175 = _9064 - SceneWater_1.gWaterProbe.xyz;
                                        float _9176 = dot(_9175, _7662);
                                        float _9179 = dot(_9175, _9175) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_9179 >= 0.0)
                                        {
                                            _9171 = _7662;
                                            break;
                                        }
                                        _9171 = normalize(_9175 + (_7662 * ((-_9176) + sqrt(max((_9176 * _9176) - _9179, 0.0)))));
                                        break;
                                    } while(false);
                                    _9063 = _9171;
                                    break;
                                }
                                _9063 = _7662;
                                break;
                            } while(false);
                            _16140 = _9063;
                            _16127 = _9063;
                            _16128 = _16141;
                            break;
                        }
                        _9194 = false;
                        vec3 _9020;
                        bool _9195;
                        do
                        {
                            _9020 = _7662;
                            float _9345 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _9209 = _7918 - SceneWater_1.gWaterProbe.xyz;
                            float _9211 = max(length(_9209), 0.5);
                            float _9196;
                            if (length(_9209) > 0.5)
                            {
                                _9196 = length(_9209) - textureLod(tex10, vec3(_9209.xzy), 0.0).w;
                            }
                            else
                            {
                                _9196 = -1.0;
                            }
                            float _9197;
                            if (_16165 > 0.0)
                            {
                                vec3 _9223 = _9209 + (_7662 * _16165);
                                vec3 _9376 = vec3(_9223.xzy);
                                vec3 _9378;
                                do
                                {
                                    vec3 _9382 = abs(_9376);
                                    float _9383 = _9382.x;
                                    float _9384 = _9382.y;
                                    float _9387 = max(_9383, max(_9384, _9382.z));
                                    vec3 _9389 = _9376 / vec3(_9387);
                                    vec3 _9404 = (((min(floor(((_9389 * 0.5) + vec3(0.5)) * _9345), vec3(_9345 - 1.0)) + vec3(0.5)) / vec3(_9345)) * 2.0) - vec3(1.0);
                                    if (_9383 >= _9387)
                                    {
                                        _9378 = vec3(_9389.x, _9404.yz);
                                        break;
                                    }
                                    if (_9384 >= _9387)
                                    {
                                        _9378 = vec3(_9404.x, _9389.y, _9404.z);
                                        break;
                                    }
                                    _9378 = vec3(_9404.xy, _9389.z);
                                    break;
                                } while(false);
                                _9196 = _16165;
                                _9197 = length(_9223) - textureLod(tex10, _9378, 0.0).w;
                            }
                            else
                            {
                                float _9220 = _9196;
                                _9196 = 0.0;
                                _9197 = _9220;
                            }
                            int _9198 = 1;
                            bool _9199;
                            float _9204;
                            vec3 _9442;
                            vec3 _9506;
                            for (;;)
                            {
                                bool _9228_ladder_break = false;
                                do
                                {
                                    if (!(_9198 <= 12))
                                    {
                                        _9228_ladder_break = true;
                                        break;
                                    }
                                    float _9237 = float(_9198) * 0.07916666567325592041015625;
                                    float _9240 = (_9211 * _9237) / (1.0 - _9237);
                                    if (_9240 <= _9196)
                                    {
                                        break;
                                    }
                                    vec3 _9246 = _9209 + (_7662 * _9240);
                                    vec3 _9440 = vec3(_9246.xzy);
                                    do
                                    {
                                        vec3 _9446 = abs(_9440);
                                        float _9447 = _9446.x;
                                        float _9448 = _9446.y;
                                        float _9451 = max(_9447, max(_9448, _9446.z));
                                        vec3 _9453 = _9440 / vec3(_9451);
                                        vec3 _9468 = (((min(floor(((_9453 * 0.5) + vec3(0.5)) * _9345), vec3(_9345 - 1.0)) + vec3(0.5)) / vec3(_9345)) * 2.0) - vec3(1.0);
                                        if (_9447 >= _9451)
                                        {
                                            _9442 = vec3(_9453.x, _9468.yz);
                                            break;
                                        }
                                        if (_9448 >= _9451)
                                        {
                                            _9442 = vec3(_9468.x, _9453.y, _9468.z);
                                            break;
                                        }
                                        _9442 = vec3(_9468.xy, _9453.z);
                                        break;
                                    } while(false);
                                    float _9434 = length(_9246) - textureLod(tex10, _9442, 0.0).w;
                                    if (_9434 >= 0.0)
                                    {
                                        _9199 = _9197 < 0.0;
                                    }
                                    else
                                    {
                                        _9199 = false;
                                    }
                                    if (_9199)
                                    {
                                        float _9200 = _9196;
                                        float _9201 = _9240;
                                        float _9202 = _9434;
                                        int _9203 = 0;
                                        for (;;)
                                        {
                                            if (!(_9203 < 5))
                                            {
                                                break;
                                            }
                                            float _9266 = _9201;
                                            float _9268 = (_9200 + _9266) * 0.5;
                                            vec3 _9270 = _9209 + (_7662 * _9268);
                                            vec3 _9504 = vec3(_9270.xzy);
                                            do
                                            {
                                                vec3 _9510 = abs(_9504);
                                                float _9511 = _9510.x;
                                                float _9512 = _9510.y;
                                                float _9515 = max(_9511, max(_9512, _9510.z));
                                                vec3 _9517 = _9504 / vec3(_9515);
                                                vec3 _9532 = (((min(floor(((_9517 * 0.5) + vec3(0.5)) * _9345), vec3(_9345 - 1.0)) + vec3(0.5)) / vec3(_9345)) * 2.0) - vec3(1.0);
                                                if (_9511 >= _9515)
                                                {
                                                    _9506 = vec3(_9517.x, _9532.yz);
                                                    break;
                                                }
                                                if (_9512 >= _9515)
                                                {
                                                    _9506 = vec3(_9532.x, _9517.y, _9532.z);
                                                    break;
                                                }
                                                _9506 = vec3(_9532.xy, _9517.z);
                                                break;
                                            } while(false);
                                            float _9498 = length(_9270) - textureLod(tex10, _9506, 0.0).w;
                                            if (_9498 >= 0.0)
                                            {
                                                _9201 = _9268;
                                                _9202 = _9498;
                                            }
                                            else
                                            {
                                                _9200 = _9268;
                                            }
                                            _9203++;
                                            continue;
                                        }
                                        vec3 _9284 = _9209 + (_7662 * _9201);
                                        if (_9202 <= ((0.5 + ((length(_9284) * 12.0) / _9345)) + (_9201 - _9200)))
                                        {
                                            vec3 _9299 = _9209 + (_7662 * _9200);
                                            float _9561 = length(_9299) - textureLod(tex10, vec3(_9299.xzy), 0.0).w;
                                            float _9576 = length(_9284) - textureLod(tex10, vec3(_9284.xzy), 0.0).w;
                                            if (_9576 > _9561)
                                            {
                                                _9204 = max(_9200 + ((_9201 - _9200) * clamp((-_9561) / (_9576 - _9561), -1.0, 2.0)), 0.5 * _9201);
                                            }
                                            else
                                            {
                                                _9204 = _9201;
                                            }
                                            _9020 = _9209 + (_7662 * _9204);
                                            _9194 = true;
                                            _9195 = true;
                                            _9228_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _9196 = _9240;
                                    _9197 = _9434;
                                    break;
                                } while(false);
                                if (_9228_ladder_break)
                                {
                                    break;
                                }
                                _9198++;
                                continue;
                            }
                            if (_9194)
                            {
                                break;
                            }
                            _9194 = true;
                            _9195 = false;
                            break;
                        } while(false);
                        if (_9195)
                        {
                            vec3 _9050 = normalize(_9020);
                            _16140 = _9050;
                            _16127 = _9050;
                            _16128 = _16141;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16141 = true;
                            vec3 _9584;
                            do
                            {
                                vec3 _9588 = _7918 - SceneWater_1.gWaterFarProbe.xyz;
                                float _9589 = dot(_9588, _7662);
                                float _9592 = dot(_9588, _9588) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_9592 >= 0.0)
                                {
                                    _9584 = _7662;
                                    break;
                                }
                                _9584 = normalize(_9588 + (_7662 * ((-_9589) + sqrt(max((_9589 * _9589) - _9592, 0.0)))));
                                break;
                            } while(false);
                            _16140 = _9584;
                        }
                        _16127 = _16140;
                        _16128 = _16141;
                        break;
                    } while(false);
                    vec3 _9612 = vec3(_16127.xzy);
                    float _9627 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _9629;
                    do
                    {
                        if (_16128)
                        {
                            _9629 = textureLod(tex14, _9612, _9627);
                            break;
                        }
                        _9629 = textureLod(tex10, _9612, _9627);
                        break;
                    } while(false);
                    vec3 _7663;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _9649 = vec2(max(_8226, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16100 = _7662;
                        vec3 _16101 = _7695;
                        vec2 _16104 = _9649 * _9649;
                        vec3 _9656 = _7695 - (_7662 * dot(_7695, _7662));
                        float _9657 = length(_9656);
                        vec3 _9644;
                        if (_9657 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_7662.z) < 0.89999997615814208984375)
                            {
                                _9644 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _9644 = vec3(1.0, 0.0, 0.0);
                            }
                            _9644 = normalize(cross(cross(_7662, _9644), _7662));
                        }
                        else
                        {
                            _9644 = _9656 / vec3(_9657);
                        }
                        vec3 _9678 = cross(_7662, _9644);
                        int _7664 = 0;
                        _7663 = _9629.xyz;
                        vec3 _9688;
                        bool _9689;
                        vec3 _9690;
                        for (;;)
                        {
                            if (!(_7664 < 32))
                            {
                                break;
                            }
                            if (_7664 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _9695 = SceneWater_1.gWaterLights.data[_7664].xyz - _7918;
                                float _9696 = length(_9695);
                                if (_9696 < 0.00999999977648258209228515625)
                                {
                                    _9688 = vec3(0.0);
                                    break;
                                }
                                vec3 _9701 = _9695 / vec3(_9696);
                                float _9703 = dot(_9701, _16100);
                                float _9707 = clamp(dot(_9701, _16101) * 20.0, 0.0, 1.0);
                                if (_9703 < 0.001000000047497451305389404296875)
                                {
                                    _9689 = true;
                                }
                                else
                                {
                                    _9689 = _9707 <= 0.0;
                                }
                                if (_9689)
                                {
                                    _9688 = vec3(0.0);
                                    break;
                                }
                                float _9719 = atan(SceneWater_1.gWaterLights.data[_7664].w / max(_9696, 5.0));
                                float _9720 = _9719 * _9719;
                                vec2 _9723 = _16104 + vec2(_9720);
                                vec2 _9730 = vec2(dot(_9701, _9678), dot(_9701, _9644)) / vec2(_9703);
                                float _9731 = _9730.x;
                                float _9733 = _9723.x;
                                float _9736 = _9730.y;
                                float _9738 = _9723.y;
                                float _9740 = (1.0 + ((_9731 * _9731) / _9733)) + ((_9736 * _9736) / _9738);
                                vec3 _9751 = SceneWater_1.gWaterLightColors.data[_7664].xyz * ((_9720 * _9707) / (((((sqrt(_9733 * _9738) * _9740) * _9740) * _9703) * _9703) * _9703));
                                if (max(_9751.x, max(_9751.y, _9751.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _9688 = vec3(0.0);
                                    break;
                                }
                                vec3 _9760 = SceneWater_1.gWaterLights.data[_7664].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _9761 = length(_9760);
                                if (_9761 > 0.00999999977648258209228515625)
                                {
                                    _9690 = _9751 * clamp(((textureLod(tex10, vec3((_9760 / vec3(_9761)).xzy), 0.0).w - _9761) / max(SceneWater_1.gWaterLightColors.data[_7664].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _9690 = _9751;
                                }
                                _9688 = _9690;
                                break;
                            } while(false);
                            _7664++;
                            _7663 += _9688;
                            continue;
                        }
                    }
                    else
                    {
                        _7663 = _9629.xyz;
                    }
                    vec4 _9808;
                    do
                    {
                        if (_16164 <= 0.0)
                        {
                            _9808 = vec4(0.0);
                            break;
                        }
                        float _9825 = ((_8226 * SceneWater_1.gWaterSsr.fade.y) * _16163) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16162, 0.0500000007450580596923828125)));
                        vec3 _9809;
                        if (false)
                        {
                            float _9841 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _9850 = clamp(log2(max(max(_9825, _9825 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _9810 = 0;
                            _9809 = vec3(0.0);
                            vec3 _10107;
                            float _10262;
                            float _10279;
                            float _10296;
                            for (;;)
                            {
                                if (!(_9810 < 4))
                                {
                                    break;
                                }
                                vec2 _9871 = vec2(_16161.x, clamp(_16161.y + ((((float(_9810) + _8332) * 0.5) - 1.0) * _9825), SceneWater_1.gWaterSsr.viewport.y, _9841));
                                _10106 = false;
                                do
                                {
                                    float _10120 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16162, 0.0500000007450580596923828125)));
                                    vec2 _10123 = _9871 / SceneWater_1.gWaterSsr.target.xy;
                                    int _10108 = 0;
                                    float _10109 = _9850;
                                    float _10110 = 1.0;
                                    vec3 _10111 = vec3(0.0);
                                    vec2 _10125 = _9871 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_10108 < 8))
                                        {
                                            break;
                                        }
                                        if (_10109 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _10139 = _10109;
                                        vec4 _10140 = textureLod(tex11, _10123, _10139);
                                        float _10267 = (0.25 + (0.0500000007450580596923828125 * _16162)) + (exp2(_10139) * _10120);
                                        float _10269 = abs(_10140.w - _16162);
                                        if (_10269 < (2.0 * _10267))
                                        {
                                            _10262 = clamp(2.0 - (_10269 / _10267), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10262 = 0.0;
                                        }
                                        float _10147 = _10110;
                                        float _10148 = _10262 * _10147;
                                        vec3 _10152 = _10111 + (_10140.xyz * _10148);
                                        float _10154 = _10147 - _10148;
                                        if (_10154 <= 0.001000000047497451305389404296875)
                                        {
                                            _10106 = true;
                                            _10107 = _10152;
                                            break;
                                        }
                                        _10108++;
                                        _10109 -= 1.0;
                                        _10110 = _10154;
                                        _10111 = _10152;
                                        continue;
                                    }
                                    if (_10106)
                                    {
                                        break;
                                    }
                                    vec4 _10169 = textureLod(tex11, _10123, 0.0);
                                    vec4 _10112 = _10169;
                                    float _10284 = (0.25 + (0.0500000007450580596923828125 * _16162)) + _10120;
                                    float _10286 = abs(_10169.w - _16162);
                                    if (_10286 < (2.0 * _10284))
                                    {
                                        _10279 = clamp(2.0 - (_10286 / _10284), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10279 = 0.0;
                                    }
                                    if (_10279 < 1.0)
                                    {
                                        vec2 _10175 = floor(_10125);
                                        vec2 _10176 = _10125 - _10175;
                                        int _10113 = 0;
                                        vec3 _10115 = vec3(0.0);
                                        float _10114 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_10113 < 4))
                                            {
                                                break;
                                            }
                                            int _10185 = _10113;
                                            vec2 _10191 = vec2(float(_10185 & 1), float(_10185 >> 1));
                                            vec2 _10194 = (_10175 + _10191) + vec2(0.5);
                                            vec4 _10202 = texelFetch(tex11, ivec2(int(_10194.x), int(_10194.y)), 0);
                                            vec2 _10206 = mix(vec2(1.0) - _10176, _10176, _10191);
                                            float _10301 = (0.25 + (0.0500000007450580596923828125 * _16162)) + _10120;
                                            float _10303 = abs(_10202.w - _16162);
                                            if (_10303 < (2.0 * _10301))
                                            {
                                                _10296 = clamp(2.0 - (_10303 / _10301), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _10296 = 0.0;
                                            }
                                            float _10212 = (_10206.x * _10206.y) * _10296;
                                            _10113++;
                                            _10115 += (_10202.xyz * _10212);
                                            _10114 += _10212;
                                            continue;
                                        }
                                        if (_10114 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _10232 = _10112;
                                            vec3 _10235 = mix(_10115 / vec3(_10114), _10232.xyz, vec3(_10279));
                                            vec4 _16737 = _10232;
                                            _16737.x = _10235.x;
                                            _16737.y = _10235.y;
                                            _16737.z = _10235.z;
                                            _10112 = _16737;
                                        }
                                    }
                                    _10106 = true;
                                    _10107 = _10111 + (_10112.xyz * _10110);
                                    break;
                                } while(false);
                                _9810++;
                                _9809 += _10107;
                                continue;
                            }
                            _9809 *= vec3(0.25);
                        }
                        else
                        {
                            _9899 = false;
                            vec3 _9900;
                            do
                            {
                                float _9913 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16162, 0.0500000007450580596923828125)));
                                vec2 _9916 = _16161 / SceneWater_1.gWaterSsr.target.xy;
                                int _9901 = 0;
                                float _9902 = clamp(log2(max(_9825, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _9903 = 1.0;
                                vec3 _9904 = vec3(0.0);
                                vec2 _9918 = _16161 - vec2(0.5);
                                float _10055;
                                for (;;)
                                {
                                    if (!(_9901 < 8))
                                    {
                                        break;
                                    }
                                    if (_9902 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _9932 = _9902;
                                    vec4 _9933 = textureLod(tex11, _9916, _9932);
                                    float _10060 = (0.25 + (0.0500000007450580596923828125 * _16162)) + (exp2(_9932) * _9913);
                                    float _10062 = abs(_9933.w - _16162);
                                    if (_10062 < (2.0 * _10060))
                                    {
                                        _10055 = clamp(2.0 - (_10062 / _10060), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10055 = 0.0;
                                    }
                                    float _9940 = _9903;
                                    float _9941 = _10055 * _9940;
                                    vec3 _9945 = _9904 + (_9933.xyz * _9941);
                                    float _9947 = _9940 - _9941;
                                    if (_9947 <= 0.001000000047497451305389404296875)
                                    {
                                        _9899 = true;
                                        _9900 = _9945;
                                        break;
                                    }
                                    _9901++;
                                    _9902 -= 1.0;
                                    _9903 = _9947;
                                    _9904 = _9945;
                                    continue;
                                }
                                if (_9899)
                                {
                                    break;
                                }
                                vec4 _9962 = textureLod(tex11, _9916, 0.0);
                                vec4 _9905 = _9962;
                                float _10077 = (0.25 + (0.0500000007450580596923828125 * _16162)) + _9913;
                                float _10079 = abs(_9962.w - _16162);
                                float _10072;
                                if (_10079 < (2.0 * _10077))
                                {
                                    _10072 = clamp(2.0 - (_10079 / _10077), 0.0, 1.0);
                                }
                                else
                                {
                                    _10072 = 0.0;
                                }
                                if (_10072 < 1.0)
                                {
                                    vec2 _9968 = floor(_9918);
                                    vec2 _9969 = _9918 - _9968;
                                    int _9906 = 0;
                                    vec3 _9908 = vec3(0.0);
                                    float _9907 = 0.0;
                                    float _10089;
                                    for (;;)
                                    {
                                        if (!(_9906 < 4))
                                        {
                                            break;
                                        }
                                        int _9978 = _9906;
                                        vec2 _9984 = vec2(float(_9978 & 1), float(_9978 >> 1));
                                        vec2 _9987 = (_9968 + _9984) + vec2(0.5);
                                        vec4 _9995 = texelFetch(tex11, ivec2(int(_9987.x), int(_9987.y)), 0);
                                        vec2 _9999 = mix(vec2(1.0) - _9969, _9969, _9984);
                                        float _10094 = (0.25 + (0.0500000007450580596923828125 * _16162)) + _9913;
                                        float _10096 = abs(_9995.w - _16162);
                                        if (_10096 < (2.0 * _10094))
                                        {
                                            _10089 = clamp(2.0 - (_10096 / _10094), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10089 = 0.0;
                                        }
                                        float _10005 = (_9999.x * _9999.y) * _10089;
                                        _9906++;
                                        _9908 += (_9995.xyz * _10005);
                                        _9907 += _10005;
                                        continue;
                                    }
                                    if (_9907 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _10025 = _9905;
                                        vec3 _10028 = mix(_9908 / vec3(_9907), _10025.xyz, vec3(_10072));
                                        vec4 _16731 = _10025;
                                        _16731.x = _10028.x;
                                        _16731.y = _10028.y;
                                        _16731.z = _10028.z;
                                        _9905 = _16731;
                                    }
                                }
                                _9899 = true;
                                _9900 = _9904 + (_9905.xyz * _9903);
                                break;
                            } while(false);
                            _9809 = _9900;
                        }
                        _9808 = vec4(_9809, _16164);
                        break;
                    } while(false);
                    vec3 _10332;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _10332 = _9808.xyz * _9808.w;
                            break;
                        }
                        _10332 = mix(_7663, _9808.xyz, vec3(_9808.w));
                        break;
                    } while(false);
                    float _7826 = 1.0 - clamp(dot(_7716, _7687), 0.0, 1.0);
                    float _7827 = _7826 * _7826;
                    float _7665;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _7665 = 1.0;
                    }
                    else
                    {
                        _7665 = _3932.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _7827) * _7827) * _7826), SceneWater_1.gWaterParams.y);
                    }
                    _3934 = max(_10332 - vec3(1.0), vec3(0.0)) * _7665;
                    vec3 _10388 = clamp(_10332, vec3(0.0), vec3(1.0));
                    vec3 _10356 = _10388 * 12.9200000762939453125;
                    vec3 _10360 = (pow(_10388, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _10350;
                    if (_10388.x <= 0.003130800090730190277099609375)
                    {
                        _10350 = _10356.x;
                    }
                    else
                    {
                        _10350 = _10360.x;
                    }
                    float _10351;
                    if (_10388.y <= 0.003130800090730190277099609375)
                    {
                        _10351 = _10356.y;
                    }
                    else
                    {
                        _10351 = _10360.y;
                    }
                    float _10352;
                    if (_10388.z <= 0.003130800090730190277099609375)
                    {
                        _10352 = _10356.z;
                    }
                    else
                    {
                        _10352 = _10360.z;
                    }
                    _3932 = vec4(vec3(_10350, _10351, _10352), _7665);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_4711 == 3)
                {
                    vec3 _10389;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _10389 = vNormal.xyz;
                    }
                    else
                    {
                        _10389 = _3947;
                    }
                    if (dot(_10389, vView.xyz) > 0.0)
                    {
                        _10389 = -_10389;
                    }
                    vec3 _10593 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10629 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10633 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10637 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10638 = cross(_10633, _10637);
                    vec3 _10647 = vec3(dot(_10593, _10638), dot(_10593, cross(_10637, _10629)), dot(_10593, cross(_10629, _10633))) / vec3(dot(_10629, _10638));
                    vec3 _10414 = -vView.xyz;
                    vec3 _10738 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10742 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10746 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10747 = cross(_10742, _10746);
                    vec3 _10416 = normalize(vec3(dot(_10414, _10747), dot(_10414, cross(_10746, _10738)), dot(_10414, cross(_10738, _10742))) / vec3(dot(_10738, _10747)));
                    vec3 _10847 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10851 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10855 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10856 = cross(_10851, _10855);
                    vec3 _10419 = normalize(vec3(dot(_10389, _10856), dot(_10389, cross(_10855, _10847)), dot(_10389, cross(_10847, _10851))) / vec3(dot(_10847, _10856)));
                    vec3 _10424 = normalize(vec3(_10419.xy * 0.00999999977648258209228515625, _10419.z));
                    vec3 _10390;
                    if (abs(_10424.z) < 0.89999997615814208984375)
                    {
                        _10390 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _10390 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _10433 = normalize(cross(_10390, _10424));
                    vec2 _10437 = _4698 * SceneWater_1.gWaterParams.x;
                    vec3 _10445 = normalize((_10424 + (_10433 * _10437.x)) + (cross(_10424, _10433) * _10437.y));
                    vec3 _10447 = reflect(-_10416, _10445);
                    float _10448 = dot(_10447, _10424);
                    vec3 _10391;
                    if (_10448 < 0.0)
                    {
                        _10391 = normalize(_10447 - (_10424 * (2.0 * _10448)));
                    }
                    else
                    {
                        _10391 = _10447;
                    }
                    float _10955 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _10976 = vec4(_10647, 1.0);
                    vec3 _10984 = vec3(dot(_10976, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_10976, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_10976, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _11023 = _10984 + (vec3(dot(_10424, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10424, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10424, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_10984.z))));
                    vec3 _10472 = normalize(vec3(dot(_10391, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10391, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10391, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _11061 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _15903;
                    float _15904;
                    float _15905;
                    float _15906;
                    float _15907;
                    do
                    {
                        vec2 _15939 = vec2(0.0);
                        float _15940 = 0.0;
                        float _15941 = 0.0;
                        float _15942 = 0.0;
                        float _15943 = 0.0;
                        bool _11083;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _11083 = true;
                        }
                        else
                        {
                            _11083 = _10955 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_11083)
                        {
                            _11083 = true;
                        }
                        else
                        {
                            _11083 = _11023.z <= 0.0500000007450580596923828125;
                        }
                        if (_11083)
                        {
                            _15903 = _15939;
                            _15904 = _15940;
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            break;
                        }
                        float _11138 = _10472.z;
                        float _11084;
                        if (_11138 < 0.0)
                        {
                            _11084 = min(SceneWater_1.gWaterSsr.params.z, (_11023.z - 0.0500000007450580596923828125) / (-_11138));
                        }
                        else
                        {
                            _11084 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_11084 <= 0.0)
                        {
                            _15903 = _15939;
                            _15904 = _15940;
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            break;
                        }
                        vec3 _11155 = _11023 + (_10472 * _11084);
                        float _11444 = _11023.z;
                        vec3 _11465 = vec3((((vec2(((_11023.x * SceneWater_1.gWaterSsr.projection.x) / _11444) + SceneWater_1.gWaterSsr.projection.z, -(((_11023.y * SceneWater_1.gWaterSsr.projection.y) / _11444) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11444);
                        float _11472 = _11155.z;
                        vec3 _11493 = vec3((((vec2(((_11155.x * SceneWater_1.gWaterSsr.projection.x) / _11472) + SceneWater_1.gWaterSsr.projection.z, -(((_11155.y * SceneWater_1.gWaterSsr.projection.y) / _11472) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11472);
                        vec2 _11165 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _11167 = _11465.xy;
                        vec2 _11168 = _11493.xy - _11167;
                        float _11169 = length(_11168);
                        float _11497 = _11168.x;
                        float _11494;
                        if (_11497 > 0.0)
                        {
                            _11494 = min(1.0, (_11165.x - _11465.x) / _11497);
                        }
                        else
                        {
                            if (_11497 < 0.0)
                            {
                                _11494 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _11465.x) / _11497);
                            }
                            else
                            {
                                _11494 = 1.0;
                            }
                        }
                        float _11516 = _11168.y;
                        if (_11516 > 0.0)
                        {
                            _11494 = min(_11494, (_11165.y - _11465.y) / _11516);
                        }
                        else
                        {
                            if (_11516 < 0.0)
                            {
                                _11494 = min(_11494, (SceneWater_1.gWaterSsr.viewport.y - _11465.y) / _11516);
                            }
                        }
                        float _11537 = max(_11494, 0.0);
                        if ((_11169 * _11537) < 1.5)
                        {
                            _15903 = _15939;
                            _15904 = _15940;
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            break;
                        }
                        int _11178 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _11087 = -1.0;
                        _11083 = true;
                        bool _11085 = false;
                        float _11088 = _11023.z;
                        float _11089 = 0.0;
                        bool _11086 = true;
                        float _11090 = 0.0;
                        int _11091 = 0;
                        int _11092 = 0;
                        float _11180 = _11465.z;
                        float _11185 = float(_11178);
                        float _11189 = _11493.z - _11180;
                        float _11093;
                        float _11094;
                        bool _11095;
                        bool _11096;
                        bool _11097;
                        bool _11098;
                        bool _11099;
                        bool _11100;
                        bool _11101;
                        bool _11105;
                        float _11106;
                        float _11107;
                        for (;;)
                        {
                            if (!(_11091 < 128))
                            {
                                _11093 = -1.0;
                                break;
                            }
                            if (_11092 >= _11178)
                            {
                                _11093 = -1.0;
                                break;
                            }
                            float _11208 = (((float(_11092) + 1.0) - _11061) / _11185) * _11537;
                            float _11210 = 1.0 / mix(_11180, _11493.z, _11208);
                            float _11213 = (_11087 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_11083)
                            {
                                _11095 = !_11085;
                            }
                            else
                            {
                                _11095 = false;
                            }
                            if (_11095)
                            {
                                _11096 = _11087 > 0.0;
                            }
                            else
                            {
                                _11096 = false;
                            }
                            if (_11096)
                            {
                                _11097 = _11088 < _11213;
                            }
                            else
                            {
                                _11097 = false;
                            }
                            if (_11097)
                            {
                                _11098 = _11213 < _11210;
                            }
                            else
                            {
                                _11098 = false;
                            }
                            if (_11098)
                            {
                                float _11243 = ((1.0 / _11213) - _11180) / _11189;
                                if (_11243 > _11089)
                                {
                                    _11099 = _11243 < _11208;
                                }
                                else
                                {
                                    _11099 = false;
                                }
                                if (_11099)
                                {
                                    _11093 = _11243;
                                    _11094 = _11213;
                                }
                                else
                                {
                                    _11093 = _11208;
                                    _11094 = _11210;
                                }
                            }
                            else
                            {
                                _11099 = _11098;
                                _11093 = _11208;
                                _11094 = _11210;
                            }
                            if (!_11099)
                            {
                                _11092++;
                            }
                            if ((_11093 * _11169) >= 1.5)
                            {
                                float _11265 = _11093;
                                vec2 _11267 = mix(_11167, _11493.xy, vec2(_11265));
                                vec4 _11547 = texelFetch(tex11, ivec2(int(_11267.x), int(_11267.y)), 0);
                                float _11549 = _11547.w;
                                float _11270 = _11094 - _11549;
                                if (_11270 > 0.0)
                                {
                                    _11100 = _11083;
                                }
                                else
                                {
                                    _11100 = false;
                                }
                                if (_11100)
                                {
                                    _11101 = _11270 < (SceneWater_1.gWaterSsr.params.y + abs(_11094 - _11088));
                                }
                                else
                                {
                                    _11101 = false;
                                }
                                if (_11101)
                                {
                                    float _11102 = _11089;
                                    float _11103 = _11093;
                                    int _11104 = 0;
                                    for (;;)
                                    {
                                        if (!(_11104 < 5))
                                        {
                                            break;
                                        }
                                        float _11301 = (_11102 + _11103) * 0.5;
                                        vec2 _11305 = mix(_11167, _11493.xy, vec2(_11301));
                                        if ((1.0 / mix(_11180, _11493.z, _11301)) > texelFetch(tex11, ivec2(int(_11305.x), int(_11305.y)), 0).w)
                                        {
                                            _11106 = _11102;
                                            _11107 = _11301;
                                        }
                                        else
                                        {
                                            _11106 = _11301;
                                            _11107 = _11103;
                                        }
                                        _11102 = _11106;
                                        _11103 = _11107;
                                        _11104++;
                                        continue;
                                    }
                                    float _11323 = 1.0 / mix(_11180, _11493.z, _11102);
                                    float _11326 = 1.0 / mix(_11180, _11493.z, _11103);
                                    vec2 _11331 = mix(_11167, _11493.xy, vec2(_11103));
                                    if ((_11326 - texelFetch(tex11, ivec2(int(_11331.x), int(_11331.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_11326 - _11323)))
                                    {
                                        vec2 _11577 = mix(_11167, _11493.xy, vec2(_11102)) - vec2(0.5);
                                        vec2 _11578 = floor(_11577);
                                        vec2 _11579 = _11577 - _11578;
                                        vec2 _11581 = _11578 + vec2(0.5);
                                        vec2 _11583 = _11578 + vec2(1.5, 0.5);
                                        float _11585 = _11579.x;
                                        vec2 _11587 = _11578 + vec2(0.5, 1.5);
                                        vec2 _11589 = _11578 + vec2(1.5);
                                        float _11341 = _11323 - mix(mix(texelFetch(tex11, ivec2(int(_11581.x), int(_11581.y)), 0).w, texelFetch(tex11, ivec2(int(_11583.x), int(_11583.y)), 0).w, _11585), mix(texelFetch(tex11, ivec2(int(_11587.x), int(_11587.y)), 0).w, texelFetch(tex11, ivec2(int(_11589.x), int(_11589.y)), 0).w, _11585), _11579.y);
                                        vec2 _11645 = mix(_11167, _11493.xy, vec2(_11103)) - vec2(0.5);
                                        vec2 _11646 = floor(_11645);
                                        vec2 _11647 = _11645 - _11646;
                                        vec2 _11649 = _11646 + vec2(0.5);
                                        vec2 _11651 = _11646 + vec2(1.5, 0.5);
                                        float _11653 = _11647.x;
                                        vec2 _11655 = _11646 + vec2(0.5, 1.5);
                                        vec2 _11657 = _11646 + vec2(1.5);
                                        float _11346 = _11326 - mix(mix(texelFetch(tex11, ivec2(int(_11649.x), int(_11649.y)), 0).w, texelFetch(tex11, ivec2(int(_11651.x), int(_11651.y)), 0).w, _11653), mix(texelFetch(tex11, ivec2(int(_11655.x), int(_11655.y)), 0).w, texelFetch(tex11, ivec2(int(_11657.x), int(_11657.y)), 0).w, _11653), _11647.y);
                                        if (_11346 > _11341)
                                        {
                                            _11087 = max(_11102 + ((_11103 - _11102) * clamp((-_11341) / (_11346 - _11341), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _11087 = _11103;
                                        }
                                        _11093 = _11087;
                                        break;
                                    }
                                }
                                bool _11366 = _11270 <= 0.0;
                                if (_11086)
                                {
                                    _11105 = _11366;
                                }
                                else
                                {
                                    _11105 = false;
                                }
                                _11086 = _11105;
                                _11087 = _11549;
                                _11083 = _11366;
                            }
                            if (_11086)
                            {
                                _11090 = _11093;
                            }
                            _11085 = _11099;
                            _11088 = _11094;
                            _11089 = _11093;
                            _11091++;
                            continue;
                        }
                        if (_11093 < 0.0)
                        {
                            float _11716 = _11023.z;
                            float _11717 = _11155.z - _11716;
                            float _11710;
                            if (abs(_11717) > 9.9999997473787516355514526367188e-05)
                            {
                                _11710 = clamp(((1.0 / mix(_11180, _11493.z, _11090)) - _11716) / _11717, 0.0, 1.0);
                            }
                            else
                            {
                                _11710 = _11090;
                            }
                            float _11727 = _11710 * _11084;
                            _15943 = _11727;
                            _15903 = _15939;
                            _15904 = _15940;
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _11727;
                            break;
                        }
                        vec2 _15968 = mix(_11167, _11493.xy, vec2(_11093));
                        float _15969 = 1.0 / mix(_11180, _11493.z, _11093);
                        float _11734 = _11023.z;
                        float _11735 = _11155.z - _11734;
                        float _11728;
                        if (abs(_11735) > 9.9999997473787516355514526367188e-05)
                        {
                            _11728 = clamp(((1.0 / mix(_11180, _11493.z, _11093)) - _11734) / _11735, 0.0, 1.0);
                        }
                        else
                        {
                            _11728 = _11093;
                        }
                        float _11745 = _11728 * _11084;
                        float _15970 = _11745;
                        float _15972 = _11745;
                        vec2 _11412 = min(_15968 - SceneWater_1.gWaterSsr.viewport.xy, _11165 - _15968) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _11094 = clamp(min(_11412.x, _11412.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _11094 = 1.0;
                        }
                        _15903 = _15968;
                        _15904 = _15969;
                        _15905 = _15970;
                        _15906 = ((_11094 * clamp((_11138 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_15970 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _10955));
                        _15907 = _15972;
                        break;
                    } while(false);
                    vec3 _15869;
                    bool _15870;
                    do
                    {
                        vec3 _15882 = _10391;
                        bool _15883 = false;
                        if (_15905 > 0.0)
                        {
                            vec3 _11759 = (_10647 + (_10391 * _15905)) - SceneWater_1.gWaterProbe.xyz;
                            float _11760 = length(_11759);
                            if (_11760 > 0.5)
                            {
                                vec3 _11764 = _11759 / vec3(_11760);
                                _15882 = _11764;
                                _15869 = _11764;
                                _15870 = _15883;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _11792;
                            do
                            {
                                vec3 _11793 = _10647;
                                int _11802 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_11802 == 1)
                                {
                                    vec3 _11812 = _11793;
                                    vec2 _11818 = abs(_11812.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _11823 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_11818.x, _11818.y));
                                    if (_11823 <= 0.0)
                                    {
                                        _11792 = _10391;
                                        break;
                                    }
                                    vec3 _11828 = _11793;
                                    _11828.z = clamp(_11828.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _11793 = _11828;
                                    float _11794;
                                    if (abs(_10391.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11794 = _10391.x;
                                    }
                                    else
                                    {
                                        _11794 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11795;
                                    if (abs(_10391.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11795 = _10391.y;
                                    }
                                    else
                                    {
                                        _11795 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11796;
                                    if (abs(_10391.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11796 = _10391.z;
                                    }
                                    else
                                    {
                                        _11796 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11853 = _11794;
                                    vec3 _11856 = vec3(_11853, _11795, _11796);
                                    vec3 _11863 = max((SceneWater_1.gWaterBoxMax.xyz - _11793) / _11856, (SceneWater_1.gWaterBoxMin.xyz - _11793) / _11856);
                                    float _11868 = min(_11863.x, min(_11863.y, _11863.z));
                                    if (_11868 <= 0.0)
                                    {
                                        _11792 = _10391;
                                        break;
                                    }
                                    vec3 _11876 = normalize((_11793 + (_10391 * _11868)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_10391.z > 0.0)
                                    {
                                        _11794 = _11823 * clamp((_11876.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11794 = _11823;
                                    }
                                    _11792 = normalize(mix(_10391, _11876, vec3(_11794)));
                                    break;
                                }
                                if (_11802 == 2)
                                {
                                    vec3 _11900;
                                    do
                                    {
                                        vec3 _11904 = _11793 - SceneWater_1.gWaterProbe.xyz;
                                        float _11905 = dot(_11904, _10391);
                                        float _11908 = dot(_11904, _11904) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_11908 >= 0.0)
                                        {
                                            _11900 = _10391;
                                            break;
                                        }
                                        _11900 = normalize(_11904 + (_10391 * ((-_11905) + sqrt(max((_11905 * _11905) - _11908, 0.0)))));
                                        break;
                                    } while(false);
                                    _11792 = _11900;
                                    break;
                                }
                                _11792 = _10391;
                                break;
                            } while(false);
                            _15882 = _11792;
                            _15869 = _11792;
                            _15870 = _15883;
                            break;
                        }
                        _11923 = false;
                        vec3 _11749;
                        bool _11924;
                        do
                        {
                            _11749 = _10391;
                            float _12074 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _11938 = _10647 - SceneWater_1.gWaterProbe.xyz;
                            float _11940 = max(length(_11938), 0.5);
                            float _11925;
                            if (length(_11938) > 0.5)
                            {
                                _11925 = length(_11938) - textureLod(tex10, vec3(_11938.xzy), 0.0).w;
                            }
                            else
                            {
                                _11925 = -1.0;
                            }
                            float _11926;
                            if (_15907 > 0.0)
                            {
                                vec3 _11952 = _11938 + (_10391 * _15907);
                                vec3 _12105 = vec3(_11952.xzy);
                                vec3 _12107;
                                do
                                {
                                    vec3 _12111 = abs(_12105);
                                    float _12112 = _12111.x;
                                    float _12113 = _12111.y;
                                    float _12116 = max(_12112, max(_12113, _12111.z));
                                    vec3 _12118 = _12105 / vec3(_12116);
                                    vec3 _12133 = (((min(floor(((_12118 * 0.5) + vec3(0.5)) * _12074), vec3(_12074 - 1.0)) + vec3(0.5)) / vec3(_12074)) * 2.0) - vec3(1.0);
                                    if (_12112 >= _12116)
                                    {
                                        _12107 = vec3(_12118.x, _12133.yz);
                                        break;
                                    }
                                    if (_12113 >= _12116)
                                    {
                                        _12107 = vec3(_12133.x, _12118.y, _12133.z);
                                        break;
                                    }
                                    _12107 = vec3(_12133.xy, _12118.z);
                                    break;
                                } while(false);
                                _11925 = _15907;
                                _11926 = length(_11952) - textureLod(tex10, _12107, 0.0).w;
                            }
                            else
                            {
                                float _11949 = _11925;
                                _11925 = 0.0;
                                _11926 = _11949;
                            }
                            int _11927 = 1;
                            bool _11928;
                            float _11933;
                            vec3 _12171;
                            vec3 _12235;
                            for (;;)
                            {
                                bool _11957_ladder_break = false;
                                do
                                {
                                    if (!(_11927 <= 12))
                                    {
                                        _11957_ladder_break = true;
                                        break;
                                    }
                                    float _11966 = float(_11927) * 0.07916666567325592041015625;
                                    float _11969 = (_11940 * _11966) / (1.0 - _11966);
                                    if (_11969 <= _11925)
                                    {
                                        break;
                                    }
                                    vec3 _11975 = _11938 + (_10391 * _11969);
                                    vec3 _12169 = vec3(_11975.xzy);
                                    do
                                    {
                                        vec3 _12175 = abs(_12169);
                                        float _12176 = _12175.x;
                                        float _12177 = _12175.y;
                                        float _12180 = max(_12176, max(_12177, _12175.z));
                                        vec3 _12182 = _12169 / vec3(_12180);
                                        vec3 _12197 = (((min(floor(((_12182 * 0.5) + vec3(0.5)) * _12074), vec3(_12074 - 1.0)) + vec3(0.5)) / vec3(_12074)) * 2.0) - vec3(1.0);
                                        if (_12176 >= _12180)
                                        {
                                            _12171 = vec3(_12182.x, _12197.yz);
                                            break;
                                        }
                                        if (_12177 >= _12180)
                                        {
                                            _12171 = vec3(_12197.x, _12182.y, _12197.z);
                                            break;
                                        }
                                        _12171 = vec3(_12197.xy, _12182.z);
                                        break;
                                    } while(false);
                                    float _12163 = length(_11975) - textureLod(tex10, _12171, 0.0).w;
                                    if (_12163 >= 0.0)
                                    {
                                        _11928 = _11926 < 0.0;
                                    }
                                    else
                                    {
                                        _11928 = false;
                                    }
                                    if (_11928)
                                    {
                                        float _11929 = _11925;
                                        float _11930 = _11969;
                                        float _11931 = _12163;
                                        int _11932 = 0;
                                        for (;;)
                                        {
                                            if (!(_11932 < 5))
                                            {
                                                break;
                                            }
                                            float _11995 = _11930;
                                            float _11997 = (_11929 + _11995) * 0.5;
                                            vec3 _11999 = _11938 + (_10391 * _11997);
                                            vec3 _12233 = vec3(_11999.xzy);
                                            do
                                            {
                                                vec3 _12239 = abs(_12233);
                                                float _12240 = _12239.x;
                                                float _12241 = _12239.y;
                                                float _12244 = max(_12240, max(_12241, _12239.z));
                                                vec3 _12246 = _12233 / vec3(_12244);
                                                vec3 _12261 = (((min(floor(((_12246 * 0.5) + vec3(0.5)) * _12074), vec3(_12074 - 1.0)) + vec3(0.5)) / vec3(_12074)) * 2.0) - vec3(1.0);
                                                if (_12240 >= _12244)
                                                {
                                                    _12235 = vec3(_12246.x, _12261.yz);
                                                    break;
                                                }
                                                if (_12241 >= _12244)
                                                {
                                                    _12235 = vec3(_12261.x, _12246.y, _12261.z);
                                                    break;
                                                }
                                                _12235 = vec3(_12261.xy, _12246.z);
                                                break;
                                            } while(false);
                                            float _12227 = length(_11999) - textureLod(tex10, _12235, 0.0).w;
                                            if (_12227 >= 0.0)
                                            {
                                                _11930 = _11997;
                                                _11931 = _12227;
                                            }
                                            else
                                            {
                                                _11929 = _11997;
                                            }
                                            _11932++;
                                            continue;
                                        }
                                        vec3 _12013 = _11938 + (_10391 * _11930);
                                        if (_11931 <= ((0.5 + ((length(_12013) * 12.0) / _12074)) + (_11930 - _11929)))
                                        {
                                            vec3 _12028 = _11938 + (_10391 * _11929);
                                            float _12290 = length(_12028) - textureLod(tex10, vec3(_12028.xzy), 0.0).w;
                                            float _12305 = length(_12013) - textureLod(tex10, vec3(_12013.xzy), 0.0).w;
                                            if (_12305 > _12290)
                                            {
                                                _11933 = max(_11929 + ((_11930 - _11929) * clamp((-_12290) / (_12305 - _12290), -1.0, 2.0)), 0.5 * _11930);
                                            }
                                            else
                                            {
                                                _11933 = _11930;
                                            }
                                            _11749 = _11938 + (_10391 * _11933);
                                            _11923 = true;
                                            _11924 = true;
                                            _11957_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _11925 = _11969;
                                    _11926 = _12163;
                                    break;
                                } while(false);
                                if (_11957_ladder_break)
                                {
                                    break;
                                }
                                _11927++;
                                continue;
                            }
                            if (_11923)
                            {
                                break;
                            }
                            _11923 = true;
                            _11924 = false;
                            break;
                        } while(false);
                        if (_11924)
                        {
                            vec3 _11779 = normalize(_11749);
                            _15882 = _11779;
                            _15869 = _11779;
                            _15870 = _15883;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _15883 = true;
                            vec3 _12313;
                            do
                            {
                                vec3 _12317 = _10647 - SceneWater_1.gWaterFarProbe.xyz;
                                float _12318 = dot(_12317, _10391);
                                float _12321 = dot(_12317, _12317) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_12321 >= 0.0)
                                {
                                    _12313 = _10391;
                                    break;
                                }
                                _12313 = normalize(_12317 + (_10391 * ((-_12318) + sqrt(max((_12318 * _12318) - _12321, 0.0)))));
                                break;
                            } while(false);
                            _15882 = _12313;
                        }
                        _15869 = _15882;
                        _15870 = _15883;
                        break;
                    } while(false);
                    vec3 _12341 = vec3(_15869.xzy);
                    float _12356 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _12358;
                    do
                    {
                        if (_15870)
                        {
                            _12358 = textureLod(tex14, _12341, _12356);
                            break;
                        }
                        _12358 = textureLod(tex10, _12341, _12356);
                        break;
                    } while(false);
                    vec3 _10392;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _12378 = vec2(max(_10955, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _15842 = _10391;
                        vec3 _15843 = _10424;
                        vec2 _15846 = _12378 * _12378;
                        vec3 _12385 = _10424 - (_10391 * dot(_10424, _10391));
                        float _12386 = length(_12385);
                        vec3 _12373;
                        if (_12386 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_10391.z) < 0.89999997615814208984375)
                            {
                                _12373 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _12373 = vec3(1.0, 0.0, 0.0);
                            }
                            _12373 = normalize(cross(cross(_10391, _12373), _10391));
                        }
                        else
                        {
                            _12373 = _12385 / vec3(_12386);
                        }
                        vec3 _12407 = cross(_10391, _12373);
                        int _10393 = 0;
                        _10392 = _12358.xyz;
                        vec3 _12417;
                        bool _12418;
                        vec3 _12419;
                        for (;;)
                        {
                            if (!(_10393 < 32))
                            {
                                break;
                            }
                            if (_10393 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _12424 = SceneWater_1.gWaterLights.data[_10393].xyz - _10647;
                                float _12425 = length(_12424);
                                if (_12425 < 0.00999999977648258209228515625)
                                {
                                    _12417 = vec3(0.0);
                                    break;
                                }
                                vec3 _12430 = _12424 / vec3(_12425);
                                float _12432 = dot(_12430, _15842);
                                float _12436 = clamp(dot(_12430, _15843) * 20.0, 0.0, 1.0);
                                if (_12432 < 0.001000000047497451305389404296875)
                                {
                                    _12418 = true;
                                }
                                else
                                {
                                    _12418 = _12436 <= 0.0;
                                }
                                if (_12418)
                                {
                                    _12417 = vec3(0.0);
                                    break;
                                }
                                float _12448 = atan(SceneWater_1.gWaterLights.data[_10393].w / max(_12425, 5.0));
                                float _12449 = _12448 * _12448;
                                vec2 _12452 = _15846 + vec2(_12449);
                                vec2 _12459 = vec2(dot(_12430, _12407), dot(_12430, _12373)) / vec2(_12432);
                                float _12460 = _12459.x;
                                float _12462 = _12452.x;
                                float _12465 = _12459.y;
                                float _12467 = _12452.y;
                                float _12469 = (1.0 + ((_12460 * _12460) / _12462)) + ((_12465 * _12465) / _12467);
                                vec3 _12480 = SceneWater_1.gWaterLightColors.data[_10393].xyz * ((_12449 * _12436) / (((((sqrt(_12462 * _12467) * _12469) * _12469) * _12432) * _12432) * _12432));
                                if (max(_12480.x, max(_12480.y, _12480.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _12417 = vec3(0.0);
                                    break;
                                }
                                vec3 _12489 = SceneWater_1.gWaterLights.data[_10393].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _12490 = length(_12489);
                                if (_12490 > 0.00999999977648258209228515625)
                                {
                                    _12419 = _12480 * clamp(((textureLod(tex10, vec3((_12489 / vec3(_12490)).xzy), 0.0).w - _12490) / max(SceneWater_1.gWaterLightColors.data[_10393].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _12419 = _12480;
                                }
                                _12417 = _12419;
                                break;
                            } while(false);
                            _10393++;
                            _10392 += _12417;
                            continue;
                        }
                    }
                    else
                    {
                        _10392 = _12358.xyz;
                    }
                    vec4 _12537;
                    do
                    {
                        if (_15906 <= 0.0)
                        {
                            _12537 = vec4(0.0);
                            break;
                        }
                        float _12554 = ((_10955 * SceneWater_1.gWaterSsr.fade.y) * _15905) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15904, 0.0500000007450580596923828125)));
                        vec3 _12538;
                        if (false)
                        {
                            float _12570 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _12579 = clamp(log2(max(max(_12554, _12554 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _12539 = 0;
                            _12538 = vec3(0.0);
                            vec3 _12836;
                            float _12991;
                            float _13008;
                            float _13025;
                            for (;;)
                            {
                                if (!(_12539 < 4))
                                {
                                    break;
                                }
                                vec2 _12600 = vec2(_15903.x, clamp(_15903.y + ((((float(_12539) + _11061) * 0.5) - 1.0) * _12554), SceneWater_1.gWaterSsr.viewport.y, _12570));
                                _12835 = false;
                                do
                                {
                                    float _12849 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15904, 0.0500000007450580596923828125)));
                                    vec2 _12852 = _12600 / SceneWater_1.gWaterSsr.target.xy;
                                    int _12837 = 0;
                                    float _12838 = _12579;
                                    float _12839 = 1.0;
                                    vec3 _12840 = vec3(0.0);
                                    vec2 _12854 = _12600 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_12837 < 8))
                                        {
                                            break;
                                        }
                                        if (_12838 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _12868 = _12838;
                                        vec4 _12869 = textureLod(tex11, _12852, _12868);
                                        float _12996 = (0.25 + (0.0500000007450580596923828125 * _15904)) + (exp2(_12868) * _12849);
                                        float _12998 = abs(_12869.w - _15904);
                                        if (_12998 < (2.0 * _12996))
                                        {
                                            _12991 = clamp(2.0 - (_12998 / _12996), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12991 = 0.0;
                                        }
                                        float _12876 = _12839;
                                        float _12877 = _12991 * _12876;
                                        vec3 _12881 = _12840 + (_12869.xyz * _12877);
                                        float _12883 = _12876 - _12877;
                                        if (_12883 <= 0.001000000047497451305389404296875)
                                        {
                                            _12835 = true;
                                            _12836 = _12881;
                                            break;
                                        }
                                        _12837++;
                                        _12838 -= 1.0;
                                        _12839 = _12883;
                                        _12840 = _12881;
                                        continue;
                                    }
                                    if (_12835)
                                    {
                                        break;
                                    }
                                    vec4 _12898 = textureLod(tex11, _12852, 0.0);
                                    vec4 _12841 = _12898;
                                    float _13013 = (0.25 + (0.0500000007450580596923828125 * _15904)) + _12849;
                                    float _13015 = abs(_12898.w - _15904);
                                    if (_13015 < (2.0 * _13013))
                                    {
                                        _13008 = clamp(2.0 - (_13015 / _13013), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13008 = 0.0;
                                    }
                                    if (_13008 < 1.0)
                                    {
                                        vec2 _12904 = floor(_12854);
                                        vec2 _12905 = _12854 - _12904;
                                        int _12842 = 0;
                                        vec3 _12844 = vec3(0.0);
                                        float _12843 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_12842 < 4))
                                            {
                                                break;
                                            }
                                            int _12914 = _12842;
                                            vec2 _12920 = vec2(float(_12914 & 1), float(_12914 >> 1));
                                            vec2 _12923 = (_12904 + _12920) + vec2(0.5);
                                            vec4 _12931 = texelFetch(tex11, ivec2(int(_12923.x), int(_12923.y)), 0);
                                            vec2 _12935 = mix(vec2(1.0) - _12905, _12905, _12920);
                                            float _13030 = (0.25 + (0.0500000007450580596923828125 * _15904)) + _12849;
                                            float _13032 = abs(_12931.w - _15904);
                                            if (_13032 < (2.0 * _13030))
                                            {
                                                _13025 = clamp(2.0 - (_13032 / _13030), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _13025 = 0.0;
                                            }
                                            float _12941 = (_12935.x * _12935.y) * _13025;
                                            _12842++;
                                            _12844 += (_12931.xyz * _12941);
                                            _12843 += _12941;
                                            continue;
                                        }
                                        if (_12843 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _12961 = _12841;
                                            vec3 _12964 = mix(_12844 / vec3(_12843), _12961.xyz, vec3(_13008));
                                            vec4 _16751 = _12961;
                                            _16751.x = _12964.x;
                                            _16751.y = _12964.y;
                                            _16751.z = _12964.z;
                                            _12841 = _16751;
                                        }
                                    }
                                    _12835 = true;
                                    _12836 = _12840 + (_12841.xyz * _12839);
                                    break;
                                } while(false);
                                _12539++;
                                _12538 += _12836;
                                continue;
                            }
                            _12538 *= vec3(0.25);
                        }
                        else
                        {
                            _12628 = false;
                            vec3 _12629;
                            do
                            {
                                float _12642 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15904, 0.0500000007450580596923828125)));
                                vec2 _12645 = _15903 / SceneWater_1.gWaterSsr.target.xy;
                                int _12630 = 0;
                                float _12631 = clamp(log2(max(_12554, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _12632 = 1.0;
                                vec3 _12633 = vec3(0.0);
                                vec2 _12647 = _15903 - vec2(0.5);
                                float _12784;
                                for (;;)
                                {
                                    if (!(_12630 < 8))
                                    {
                                        break;
                                    }
                                    if (_12631 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _12661 = _12631;
                                    vec4 _12662 = textureLod(tex11, _12645, _12661);
                                    float _12789 = (0.25 + (0.0500000007450580596923828125 * _15904)) + (exp2(_12661) * _12642);
                                    float _12791 = abs(_12662.w - _15904);
                                    if (_12791 < (2.0 * _12789))
                                    {
                                        _12784 = clamp(2.0 - (_12791 / _12789), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12784 = 0.0;
                                    }
                                    float _12669 = _12632;
                                    float _12670 = _12784 * _12669;
                                    vec3 _12674 = _12633 + (_12662.xyz * _12670);
                                    float _12676 = _12669 - _12670;
                                    if (_12676 <= 0.001000000047497451305389404296875)
                                    {
                                        _12628 = true;
                                        _12629 = _12674;
                                        break;
                                    }
                                    _12630++;
                                    _12631 -= 1.0;
                                    _12632 = _12676;
                                    _12633 = _12674;
                                    continue;
                                }
                                if (_12628)
                                {
                                    break;
                                }
                                vec4 _12691 = textureLod(tex11, _12645, 0.0);
                                vec4 _12634 = _12691;
                                float _12806 = (0.25 + (0.0500000007450580596923828125 * _15904)) + _12642;
                                float _12808 = abs(_12691.w - _15904);
                                float _12801;
                                if (_12808 < (2.0 * _12806))
                                {
                                    _12801 = clamp(2.0 - (_12808 / _12806), 0.0, 1.0);
                                }
                                else
                                {
                                    _12801 = 0.0;
                                }
                                if (_12801 < 1.0)
                                {
                                    vec2 _12697 = floor(_12647);
                                    vec2 _12698 = _12647 - _12697;
                                    int _12635 = 0;
                                    vec3 _12637 = vec3(0.0);
                                    float _12636 = 0.0;
                                    float _12818;
                                    for (;;)
                                    {
                                        if (!(_12635 < 4))
                                        {
                                            break;
                                        }
                                        int _12707 = _12635;
                                        vec2 _12713 = vec2(float(_12707 & 1), float(_12707 >> 1));
                                        vec2 _12716 = (_12697 + _12713) + vec2(0.5);
                                        vec4 _12724 = texelFetch(tex11, ivec2(int(_12716.x), int(_12716.y)), 0);
                                        vec2 _12728 = mix(vec2(1.0) - _12698, _12698, _12713);
                                        float _12823 = (0.25 + (0.0500000007450580596923828125 * _15904)) + _12642;
                                        float _12825 = abs(_12724.w - _15904);
                                        if (_12825 < (2.0 * _12823))
                                        {
                                            _12818 = clamp(2.0 - (_12825 / _12823), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12818 = 0.0;
                                        }
                                        float _12734 = (_12728.x * _12728.y) * _12818;
                                        _12635++;
                                        _12637 += (_12724.xyz * _12734);
                                        _12636 += _12734;
                                        continue;
                                    }
                                    if (_12636 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _12754 = _12634;
                                        vec3 _12757 = mix(_12637 / vec3(_12636), _12754.xyz, vec3(_12801));
                                        vec4 _16745 = _12754;
                                        _16745.x = _12757.x;
                                        _16745.y = _12757.y;
                                        _16745.z = _12757.z;
                                        _12634 = _16745;
                                    }
                                }
                                _12628 = true;
                                _12629 = _12633 + (_12634.xyz * _12632);
                                break;
                            } while(false);
                            _12538 = _12629;
                        }
                        _12537 = vec4(_12538, _15906);
                        break;
                    } while(false);
                    vec3 _13061;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _13061 = _12537.xyz * _12537.w;
                            break;
                        }
                        _13061 = mix(_10392, _12537.xyz, vec3(_12537.w));
                        break;
                    } while(false);
                    float _10555 = 1.0 - clamp(dot(_10445, _10416), 0.0, 1.0);
                    float _10556 = _10555 * _10555;
                    float _10394;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _10394 = 1.0;
                    }
                    else
                    {
                        _10394 = _3933.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _10556) * _10556) * _10555), SceneWater_1.gWaterParams.y);
                    }
                    _3934 = max(_13061 - vec3(1.0), vec3(0.0)) * _10394;
                    vec3 _13117 = clamp(_13061, vec3(0.0), vec3(1.0));
                    vec3 _13085 = _13117 * 12.9200000762939453125;
                    vec3 _13089 = (pow(_13117, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _13079;
                    if (_13117.x <= 0.003130800090730190277099609375)
                    {
                        _13079 = _13085.x;
                    }
                    else
                    {
                        _13079 = _13089.x;
                    }
                    float _13080;
                    if (_13117.y <= 0.003130800090730190277099609375)
                    {
                        _13080 = _13085.y;
                    }
                    else
                    {
                        _13080 = _13089.y;
                    }
                    float _13081;
                    if (_13117.z <= 0.003130800090730190277099609375)
                    {
                        _13081 = _13085.z;
                    }
                    else
                    {
                        _13081 = _13089.z;
                    }
                    _3933 = vec4(vec3(_13079, _13080, _13081), _10394);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _3925 = _3907;
    }
    else
    {
        _3925 = vDiffuse;
    }
    vec4 _13118;
    if (STAGES > 0)
    {
        int _13158 = S0_COLOR_ARG1 & 15;
        vec4 _13155;
        if (_13158 == 0)
        {
            _13155 = _3925;
        }
        else
        {
            if (_13158 == 2)
            {
                _13155 = _4434;
            }
            else
            {
                if (_13158 == 3)
                {
                    _13155 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13155 = _3925;
                }
            }
        }
        int _13175 = S0_COLOR_ARG2 & 15;
        vec4 _13172;
        if (_13175 == 0)
        {
            _13172 = _3925;
        }
        else
        {
            if (_13175 == 2)
            {
                _13172 = _4434;
            }
            else
            {
                if (_13175 == 3)
                {
                    _13172 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13172 = _3925;
                }
            }
        }
        vec4 _13189;
        if (S0_COLOR_OP == 2)
        {
            _13189 = _13155;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _13189 = _13172;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _13189 = _13155 * _13172;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _13189 = (_13155 * _13172) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _13189 = _13155 + _13172;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _13189 = mix(_13172, _13155, vec4(_4434.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _13189 = mix(_13172, _13155, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _13189 = mix(_13172, _13155, vec4(_3925.w));
                                    }
                                    else
                                    {
                                        _13189 = _3925;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13241 = S0_ALPHA_ARG1 & 15;
        vec4 _13238;
        if (_13241 == 0)
        {
            _13238 = _3925;
        }
        else
        {
            if (_13241 == 2)
            {
                _13238 = _4434;
            }
            else
            {
                if (_13241 == 3)
                {
                    _13238 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13238 = _3925;
                }
            }
        }
        int _13258 = S0_ALPHA_ARG2 & 15;
        vec4 _13255;
        if (_13258 == 0)
        {
            _13255 = _3925;
        }
        else
        {
            if (_13258 == 2)
            {
                _13255 = _4434;
            }
            else
            {
                if (_13258 == 3)
                {
                    _13255 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13255 = _3925;
                }
            }
        }
        vec4 _13272;
        if (S0_ALPHA_OP == 2)
        {
            _13272 = _13238;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _13272 = _13255;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _13272 = _13238 * _13255;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _13272 = (_13238 * _13255) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _13272 = _13238 + _13255;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _13272 = mix(_13255, _13238, vec4(_4434.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _13272 = mix(_13255, _13238, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _13272 = mix(_13255, _13238, vec4(_3925.w));
                                    }
                                    else
                                    {
                                        _13272 = _3925;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13118 = vec4(_13189.xyz, _13272.w);
    }
    else
    {
        _13118 = _3925;
    }
    if (STAGES > 1)
    {
        int _13335 = S1_COLOR_ARG1 & 15;
        vec4 _13332;
        if (_13335 == 0)
        {
            _13332 = _3925;
        }
        else
        {
            if (_13335 == 2)
            {
                _13332 = _3931;
            }
            else
            {
                if (_13335 == 3)
                {
                    _13332 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13332 = _13118;
                }
            }
        }
        int _13352 = S1_COLOR_ARG2 & 15;
        vec4 _13349;
        if (_13352 == 0)
        {
            _13349 = _3925;
        }
        else
        {
            if (_13352 == 2)
            {
                _13349 = _3931;
            }
            else
            {
                if (_13352 == 3)
                {
                    _13349 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13349 = _13118;
                }
            }
        }
        vec4 _13366;
        if (S1_COLOR_OP == 2)
        {
            _13366 = _13332;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _13366 = _13349;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _13366 = _13332 * _13349;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _13366 = (_13332 * _13349) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _13366 = _13332 + _13349;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _13366 = mix(_13349, _13332, vec4(_3931.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _13366 = mix(_13349, _13332, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _13366 = mix(_13349, _13332, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13366 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13418 = S1_ALPHA_ARG1 & 15;
        vec4 _13415;
        if (_13418 == 0)
        {
            _13415 = _3925;
        }
        else
        {
            if (_13418 == 2)
            {
                _13415 = _3931;
            }
            else
            {
                if (_13418 == 3)
                {
                    _13415 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13415 = _13118;
                }
            }
        }
        int _13435 = S1_ALPHA_ARG2 & 15;
        vec4 _13432;
        if (_13435 == 0)
        {
            _13432 = _3925;
        }
        else
        {
            if (_13435 == 2)
            {
                _13432 = _3931;
            }
            else
            {
                if (_13435 == 3)
                {
                    _13432 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13432 = _13118;
                }
            }
        }
        vec4 _13449;
        if (S1_ALPHA_OP == 2)
        {
            _13449 = _13415;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _13449 = _13432;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _13449 = _13415 * _13432;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _13449 = (_13415 * _13432) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _13449 = _13415 + _13432;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _13449 = mix(_13432, _13415, vec4(_3931.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _13449 = mix(_13432, _13415, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _13449 = mix(_13432, _13415, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13449 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13118 = vec4(_13366.xyz, _13449.w);
    }
    if (STAGES > 2)
    {
        int _13512 = S2_COLOR_ARG1 & 15;
        vec4 _13509;
        if (_13512 == 0)
        {
            _13509 = _3925;
        }
        else
        {
            if (_13512 == 2)
            {
                _13509 = _3932;
            }
            else
            {
                if (_13512 == 3)
                {
                    _13509 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13509 = _13118;
                }
            }
        }
        int _13529 = S2_COLOR_ARG2 & 15;
        vec4 _13526;
        if (_13529 == 0)
        {
            _13526 = _3925;
        }
        else
        {
            if (_13529 == 2)
            {
                _13526 = _3932;
            }
            else
            {
                if (_13529 == 3)
                {
                    _13526 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13526 = _13118;
                }
            }
        }
        vec4 _13543;
        if (S2_COLOR_OP == 2)
        {
            _13543 = _13509;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _13543 = _13526;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _13543 = _13509 * _13526;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _13543 = (_13509 * _13526) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _13543 = _13509 + _13526;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _13543 = mix(_13526, _13509, vec4(_3932.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _13543 = mix(_13526, _13509, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _13543 = mix(_13526, _13509, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13543 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13595 = S2_ALPHA_ARG1 & 15;
        vec4 _13592;
        if (_13595 == 0)
        {
            _13592 = _3925;
        }
        else
        {
            if (_13595 == 2)
            {
                _13592 = _3932;
            }
            else
            {
                if (_13595 == 3)
                {
                    _13592 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13592 = _13118;
                }
            }
        }
        int _13612 = S2_ALPHA_ARG2 & 15;
        vec4 _13609;
        if (_13612 == 0)
        {
            _13609 = _3925;
        }
        else
        {
            if (_13612 == 2)
            {
                _13609 = _3932;
            }
            else
            {
                if (_13612 == 3)
                {
                    _13609 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13609 = _13118;
                }
            }
        }
        vec4 _13626;
        if (S2_ALPHA_OP == 2)
        {
            _13626 = _13592;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _13626 = _13609;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _13626 = _13592 * _13609;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _13626 = (_13592 * _13609) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _13626 = _13592 + _13609;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _13626 = mix(_13609, _13592, vec4(_3932.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _13626 = mix(_13609, _13592, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _13626 = mix(_13609, _13592, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13626 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13118 = vec4(_13543.xyz, _13626.w);
    }
    if (STAGES > 3)
    {
        int _13689 = S3_COLOR_ARG1 & 15;
        vec4 _13686;
        if (_13689 == 0)
        {
            _13686 = _3925;
        }
        else
        {
            if (_13689 == 2)
            {
                _13686 = _3933;
            }
            else
            {
                if (_13689 == 3)
                {
                    _13686 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13686 = _13118;
                }
            }
        }
        int _13706 = S3_COLOR_ARG2 & 15;
        vec4 _13703;
        if (_13706 == 0)
        {
            _13703 = _3925;
        }
        else
        {
            if (_13706 == 2)
            {
                _13703 = _3933;
            }
            else
            {
                if (_13706 == 3)
                {
                    _13703 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13703 = _13118;
                }
            }
        }
        vec4 _13720;
        if (S3_COLOR_OP == 2)
        {
            _13720 = _13686;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _13720 = _13703;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _13720 = _13686 * _13703;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _13720 = (_13686 * _13703) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _13720 = _13686 + _13703;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _13720 = mix(_13703, _13686, vec4(_3933.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _13720 = mix(_13703, _13686, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _13720 = mix(_13703, _13686, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13720 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13772 = S3_ALPHA_ARG1 & 15;
        vec4 _13769;
        if (_13772 == 0)
        {
            _13769 = _3925;
        }
        else
        {
            if (_13772 == 2)
            {
                _13769 = _3933;
            }
            else
            {
                if (_13772 == 3)
                {
                    _13769 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13769 = _13118;
                }
            }
        }
        int _13789 = S3_ALPHA_ARG2 & 15;
        vec4 _13786;
        if (_13789 == 0)
        {
            _13786 = _3925;
        }
        else
        {
            if (_13789 == 2)
            {
                _13786 = _3933;
            }
            else
            {
                if (_13789 == 3)
                {
                    _13786 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13786 = _13118;
                }
            }
        }
        vec4 _13803;
        if (S3_ALPHA_OP == 2)
        {
            _13803 = _13769;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _13803 = _13786;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _13803 = _13769 * _13786;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _13803 = (_13769 * _13786) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _13803 = _13769 + _13786;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _13803 = mix(_13786, _13769, vec4(_3933.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _13803 = mix(_13786, _13769, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _13803 = mix(_13786, _13769, vec4(_13118.w));
                                    }
                                    else
                                    {
                                        _13803 = _13118;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13118 = vec4(_13720.xyz, _13803.w);
    }
    vec4 _16579 = _13118;
    vec4 _16580 = _13118;
    vec4 _16581 = _13118;
    vec3 _16582 = _3934;
    if (lit)
    {
        vec4 _4123 = vec4(0.0, 0.0, 0.0, _3907.w);
        vec4 _13852;
        if (STAGES > 0)
        {
            int _13892 = S0_COLOR_ARG1 & 15;
            vec4 _13889;
            if (_13892 == 0)
            {
                _13889 = _4123;
            }
            else
            {
                if (_13892 == 2)
                {
                    _13889 = _4434;
                }
                else
                {
                    if (_13892 == 3)
                    {
                        _13889 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13889 = _4123;
                    }
                }
            }
            int _13909 = S0_COLOR_ARG2 & 15;
            vec4 _13906;
            if (_13909 == 0)
            {
                _13906 = _4123;
            }
            else
            {
                if (_13909 == 2)
                {
                    _13906 = _4434;
                }
                else
                {
                    if (_13909 == 3)
                    {
                        _13906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13906 = _4123;
                    }
                }
            }
            vec4 _13923;
            if (S0_COLOR_OP == 2)
            {
                _13923 = _13889;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _13923 = _13906;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _13923 = _13889 * _13906;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _13923 = (_13889 * _13906) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _13923 = _13889 + _13906;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _13923 = mix(_13906, _13889, vec4(_4434.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _13923 = mix(_13906, _13889, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _13923 = mix(_13906, _13889, vec4(_3907.w));
                                        }
                                        else
                                        {
                                            _13923 = _4123;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _13975 = S0_ALPHA_ARG1 & 15;
            vec4 _13972;
            if (_13975 == 0)
            {
                _13972 = _4123;
            }
            else
            {
                if (_13975 == 2)
                {
                    _13972 = _4434;
                }
                else
                {
                    if (_13975 == 3)
                    {
                        _13972 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13972 = _4123;
                    }
                }
            }
            int _13992 = S0_ALPHA_ARG2 & 15;
            vec4 _13989;
            if (_13992 == 0)
            {
                _13989 = _4123;
            }
            else
            {
                if (_13992 == 2)
                {
                    _13989 = _4434;
                }
                else
                {
                    if (_13992 == 3)
                    {
                        _13989 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13989 = _4123;
                    }
                }
            }
            vec4 _14006;
            if (S0_ALPHA_OP == 2)
            {
                _14006 = _13972;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14006 = _13989;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14006 = _13972 * _13989;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14006 = (_13972 * _13989) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14006 = _13972 + _13989;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14006 = mix(_13989, _13972, vec4(_4434.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14006 = mix(_13989, _13972, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14006 = mix(_13989, _13972, vec4(_3907.w));
                                        }
                                        else
                                        {
                                            _14006 = _4123;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13852 = vec4(_13923.xyz, _14006.w);
        }
        else
        {
            _13852 = _4123;
        }
        if (STAGES > 1)
        {
            int _14069 = S1_COLOR_ARG1 & 15;
            vec4 _14066;
            if (_14069 == 0)
            {
                _14066 = _4123;
            }
            else
            {
                if (_14069 == 2)
                {
                    _14066 = _3931;
                }
                else
                {
                    if (_14069 == 3)
                    {
                        _14066 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14066 = _13852;
                    }
                }
            }
            int _14086 = S1_COLOR_ARG2 & 15;
            vec4 _14083;
            if (_14086 == 0)
            {
                _14083 = _4123;
            }
            else
            {
                if (_14086 == 2)
                {
                    _14083 = _3931;
                }
                else
                {
                    if (_14086 == 3)
                    {
                        _14083 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14083 = _13852;
                    }
                }
            }
            vec4 _14100;
            if (S1_COLOR_OP == 2)
            {
                _14100 = _14066;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14100 = _14083;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14100 = _14066 * _14083;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14100 = (_14066 * _14083) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14100 = _14066 + _14083;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14100 = mix(_14083, _14066, vec4(_3931.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14100 = mix(_14083, _14066, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14100 = mix(_14083, _14066, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14100 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14152 = S1_ALPHA_ARG1 & 15;
            vec4 _14149;
            if (_14152 == 0)
            {
                _14149 = _4123;
            }
            else
            {
                if (_14152 == 2)
                {
                    _14149 = _3931;
                }
                else
                {
                    if (_14152 == 3)
                    {
                        _14149 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14149 = _13852;
                    }
                }
            }
            int _14169 = S1_ALPHA_ARG2 & 15;
            vec4 _14166;
            if (_14169 == 0)
            {
                _14166 = _4123;
            }
            else
            {
                if (_14169 == 2)
                {
                    _14166 = _3931;
                }
                else
                {
                    if (_14169 == 3)
                    {
                        _14166 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14166 = _13852;
                    }
                }
            }
            vec4 _14183;
            if (S1_ALPHA_OP == 2)
            {
                _14183 = _14149;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14183 = _14166;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14183 = _14149 * _14166;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14183 = (_14149 * _14166) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14183 = _14149 + _14166;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14183 = mix(_14166, _14149, vec4(_3931.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14183 = mix(_14166, _14149, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14183 = mix(_14166, _14149, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14183 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13852 = vec4(_14100.xyz, _14183.w);
        }
        if (STAGES > 2)
        {
            int _14246 = S2_COLOR_ARG1 & 15;
            vec4 _14243;
            if (_14246 == 0)
            {
                _14243 = _4123;
            }
            else
            {
                if (_14246 == 2)
                {
                    _14243 = _3932;
                }
                else
                {
                    if (_14246 == 3)
                    {
                        _14243 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14243 = _13852;
                    }
                }
            }
            int _14263 = S2_COLOR_ARG2 & 15;
            vec4 _14260;
            if (_14263 == 0)
            {
                _14260 = _4123;
            }
            else
            {
                if (_14263 == 2)
                {
                    _14260 = _3932;
                }
                else
                {
                    if (_14263 == 3)
                    {
                        _14260 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14260 = _13852;
                    }
                }
            }
            vec4 _14277;
            if (S2_COLOR_OP == 2)
            {
                _14277 = _14243;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _14277 = _14260;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _14277 = _14243 * _14260;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _14277 = (_14243 * _14260) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _14277 = _14243 + _14260;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _14277 = mix(_14260, _14243, vec4(_3932.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _14277 = mix(_14260, _14243, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _14277 = mix(_14260, _14243, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14277 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14329 = S2_ALPHA_ARG1 & 15;
            vec4 _14326;
            if (_14329 == 0)
            {
                _14326 = _4123;
            }
            else
            {
                if (_14329 == 2)
                {
                    _14326 = _3932;
                }
                else
                {
                    if (_14329 == 3)
                    {
                        _14326 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14326 = _13852;
                    }
                }
            }
            int _14346 = S2_ALPHA_ARG2 & 15;
            vec4 _14343;
            if (_14346 == 0)
            {
                _14343 = _4123;
            }
            else
            {
                if (_14346 == 2)
                {
                    _14343 = _3932;
                }
                else
                {
                    if (_14346 == 3)
                    {
                        _14343 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14343 = _13852;
                    }
                }
            }
            vec4 _14360;
            if (S2_ALPHA_OP == 2)
            {
                _14360 = _14326;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _14360 = _14343;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _14360 = _14326 * _14343;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _14360 = (_14326 * _14343) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _14360 = _14326 + _14343;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _14360 = mix(_14343, _14326, vec4(_3932.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _14360 = mix(_14343, _14326, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _14360 = mix(_14343, _14326, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14360 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13852 = vec4(_14277.xyz, _14360.w);
        }
        if (STAGES > 3)
        {
            int _14423 = S3_COLOR_ARG1 & 15;
            vec4 _14420;
            if (_14423 == 0)
            {
                _14420 = _4123;
            }
            else
            {
                if (_14423 == 2)
                {
                    _14420 = _3933;
                }
                else
                {
                    if (_14423 == 3)
                    {
                        _14420 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14420 = _13852;
                    }
                }
            }
            int _14440 = S3_COLOR_ARG2 & 15;
            vec4 _14437;
            if (_14440 == 0)
            {
                _14437 = _4123;
            }
            else
            {
                if (_14440 == 2)
                {
                    _14437 = _3933;
                }
                else
                {
                    if (_14440 == 3)
                    {
                        _14437 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14437 = _13852;
                    }
                }
            }
            vec4 _14454;
            if (S3_COLOR_OP == 2)
            {
                _14454 = _14420;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _14454 = _14437;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _14454 = _14420 * _14437;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _14454 = (_14420 * _14437) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _14454 = _14420 + _14437;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _14454 = mix(_14437, _14420, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _14454 = mix(_14437, _14420, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _14454 = mix(_14437, _14420, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14454 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14506 = S3_ALPHA_ARG1 & 15;
            vec4 _14503;
            if (_14506 == 0)
            {
                _14503 = _4123;
            }
            else
            {
                if (_14506 == 2)
                {
                    _14503 = _3933;
                }
                else
                {
                    if (_14506 == 3)
                    {
                        _14503 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14503 = _13852;
                    }
                }
            }
            int _14523 = S3_ALPHA_ARG2 & 15;
            vec4 _14520;
            if (_14523 == 0)
            {
                _14520 = _4123;
            }
            else
            {
                if (_14523 == 2)
                {
                    _14520 = _3933;
                }
                else
                {
                    if (_14523 == 3)
                    {
                        _14520 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14520 = _13852;
                    }
                }
            }
            vec4 _14537;
            if (S3_ALPHA_OP == 2)
            {
                _14537 = _14503;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _14537 = _14520;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _14537 = _14503 * _14520;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _14537 = (_14503 * _14520) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _14537 = _14503 + _14520;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _14537 = mix(_14520, _14503, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _14537 = mix(_14520, _14503, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _14537 = mix(_14520, _14503, vec4(_13852.w));
                                        }
                                        else
                                        {
                                            _14537 = _13852;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13852 = vec4(_14454.xyz, _14537.w);
        }
        _16580 = _13852;
        vec4 _14587;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _14587 = vec4(clamp(_3907.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3907.w);
                break;
            }
            _14587 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3907.w);
            break;
        } while(false);
        vec4 _14631;
        if (STAGES > 0)
        {
            int _14671 = S0_COLOR_ARG1 & 15;
            vec4 _14668;
            if (_14671 == 0)
            {
                _14668 = _14587;
            }
            else
            {
                if (_14671 == 2)
                {
                    _14668 = _4434;
                }
                else
                {
                    if (_14671 == 3)
                    {
                        _14668 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14668 = _14587;
                    }
                }
            }
            int _14688 = S0_COLOR_ARG2 & 15;
            vec4 _14685;
            if (_14688 == 0)
            {
                _14685 = _14587;
            }
            else
            {
                if (_14688 == 2)
                {
                    _14685 = _4434;
                }
                else
                {
                    if (_14688 == 3)
                    {
                        _14685 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14685 = _14587;
                    }
                }
            }
            vec4 _14702;
            if (S0_COLOR_OP == 2)
            {
                _14702 = _14668;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14702 = _14685;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14702 = _14668 * _14685;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14702 = (_14668 * _14685) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14702 = _14668 + _14685;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14702 = mix(_14685, _14668, vec4(_4434.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14702 = mix(_14685, _14668, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14702 = mix(_14685, _14668, vec4(_14587.w));
                                        }
                                        else
                                        {
                                            _14702 = _14587;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14754 = S0_ALPHA_ARG1 & 15;
            vec4 _14751;
            if (_14754 == 0)
            {
                _14751 = _14587;
            }
            else
            {
                if (_14754 == 2)
                {
                    _14751 = _4434;
                }
                else
                {
                    if (_14754 == 3)
                    {
                        _14751 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14751 = _14587;
                    }
                }
            }
            int _14771 = S0_ALPHA_ARG2 & 15;
            vec4 _14768;
            if (_14771 == 0)
            {
                _14768 = _14587;
            }
            else
            {
                if (_14771 == 2)
                {
                    _14768 = _4434;
                }
                else
                {
                    if (_14771 == 3)
                    {
                        _14768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14768 = _14587;
                    }
                }
            }
            vec4 _14785;
            if (S0_ALPHA_OP == 2)
            {
                _14785 = _14751;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14785 = _14768;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14785 = _14751 * _14768;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14785 = (_14751 * _14768) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14785 = _14751 + _14768;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14785 = mix(_14768, _14751, vec4(_4434.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14785 = mix(_14768, _14751, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14785 = mix(_14768, _14751, vec4(_14587.w));
                                        }
                                        else
                                        {
                                            _14785 = _14587;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14631 = vec4(_14702.xyz, _14785.w);
        }
        else
        {
            _14631 = _14587;
        }
        if (STAGES > 1)
        {
            int _14848 = S1_COLOR_ARG1 & 15;
            vec4 _14845;
            if (_14848 == 0)
            {
                _14845 = _14587;
            }
            else
            {
                if (_14848 == 2)
                {
                    _14845 = _3931;
                }
                else
                {
                    if (_14848 == 3)
                    {
                        _14845 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14845 = _14631;
                    }
                }
            }
            int _14865 = S1_COLOR_ARG2 & 15;
            vec4 _14862;
            if (_14865 == 0)
            {
                _14862 = _14587;
            }
            else
            {
                if (_14865 == 2)
                {
                    _14862 = _3931;
                }
                else
                {
                    if (_14865 == 3)
                    {
                        _14862 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14862 = _14631;
                    }
                }
            }
            vec4 _14879;
            if (S1_COLOR_OP == 2)
            {
                _14879 = _14845;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14879 = _14862;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14879 = _14845 * _14862;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14879 = (_14845 * _14862) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14879 = _14845 + _14862;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14879 = mix(_14862, _14845, vec4(_3931.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14879 = mix(_14862, _14845, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14879 = mix(_14862, _14845, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _14879 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14931 = S1_ALPHA_ARG1 & 15;
            vec4 _14928;
            if (_14931 == 0)
            {
                _14928 = _14587;
            }
            else
            {
                if (_14931 == 2)
                {
                    _14928 = _3931;
                }
                else
                {
                    if (_14931 == 3)
                    {
                        _14928 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14928 = _14631;
                    }
                }
            }
            int _14948 = S1_ALPHA_ARG2 & 15;
            vec4 _14945;
            if (_14948 == 0)
            {
                _14945 = _14587;
            }
            else
            {
                if (_14948 == 2)
                {
                    _14945 = _3931;
                }
                else
                {
                    if (_14948 == 3)
                    {
                        _14945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14945 = _14631;
                    }
                }
            }
            vec4 _14962;
            if (S1_ALPHA_OP == 2)
            {
                _14962 = _14928;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14962 = _14945;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14962 = _14928 * _14945;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14962 = (_14928 * _14945) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14962 = _14928 + _14945;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14962 = mix(_14945, _14928, vec4(_3931.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14962 = mix(_14945, _14928, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14962 = mix(_14945, _14928, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _14962 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14631 = vec4(_14879.xyz, _14962.w);
        }
        if (STAGES > 2)
        {
            int _15025 = S2_COLOR_ARG1 & 15;
            vec4 _15022;
            if (_15025 == 0)
            {
                _15022 = _14587;
            }
            else
            {
                if (_15025 == 2)
                {
                    _15022 = _3932;
                }
                else
                {
                    if (_15025 == 3)
                    {
                        _15022 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15022 = _14631;
                    }
                }
            }
            int _15042 = S2_COLOR_ARG2 & 15;
            vec4 _15039;
            if (_15042 == 0)
            {
                _15039 = _14587;
            }
            else
            {
                if (_15042 == 2)
                {
                    _15039 = _3932;
                }
                else
                {
                    if (_15042 == 3)
                    {
                        _15039 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15039 = _14631;
                    }
                }
            }
            vec4 _15056;
            if (S2_COLOR_OP == 2)
            {
                _15056 = _15022;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15056 = _15039;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15056 = _15022 * _15039;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15056 = (_15022 * _15039) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15056 = _15022 + _15039;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15056 = mix(_15039, _15022, vec4(_3932.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15056 = mix(_15039, _15022, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15056 = mix(_15039, _15022, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _15056 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15108 = S2_ALPHA_ARG1 & 15;
            vec4 _15105;
            if (_15108 == 0)
            {
                _15105 = _14587;
            }
            else
            {
                if (_15108 == 2)
                {
                    _15105 = _3932;
                }
                else
                {
                    if (_15108 == 3)
                    {
                        _15105 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15105 = _14631;
                    }
                }
            }
            int _15125 = S2_ALPHA_ARG2 & 15;
            vec4 _15122;
            if (_15125 == 0)
            {
                _15122 = _14587;
            }
            else
            {
                if (_15125 == 2)
                {
                    _15122 = _3932;
                }
                else
                {
                    if (_15125 == 3)
                    {
                        _15122 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15122 = _14631;
                    }
                }
            }
            vec4 _15139;
            if (S2_ALPHA_OP == 2)
            {
                _15139 = _15105;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15139 = _15122;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15139 = _15105 * _15122;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15139 = (_15105 * _15122) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15139 = _15105 + _15122;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15139 = mix(_15122, _15105, vec4(_3932.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15139 = mix(_15122, _15105, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15139 = mix(_15122, _15105, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _15139 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14631 = vec4(_15056.xyz, _15139.w);
        }
        if (STAGES > 3)
        {
            int _15202 = S3_COLOR_ARG1 & 15;
            vec4 _15199;
            if (_15202 == 0)
            {
                _15199 = _14587;
            }
            else
            {
                if (_15202 == 2)
                {
                    _15199 = _3933;
                }
                else
                {
                    if (_15202 == 3)
                    {
                        _15199 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15199 = _14631;
                    }
                }
            }
            int _15219 = S3_COLOR_ARG2 & 15;
            vec4 _15216;
            if (_15219 == 0)
            {
                _15216 = _14587;
            }
            else
            {
                if (_15219 == 2)
                {
                    _15216 = _3933;
                }
                else
                {
                    if (_15219 == 3)
                    {
                        _15216 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15216 = _14631;
                    }
                }
            }
            vec4 _15233;
            if (S3_COLOR_OP == 2)
            {
                _15233 = _15199;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15233 = _15216;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15233 = _15199 * _15216;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15233 = (_15199 * _15216) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15233 = _15199 + _15216;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15233 = mix(_15216, _15199, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15233 = mix(_15216, _15199, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15233 = mix(_15216, _15199, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _15233 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15285 = S3_ALPHA_ARG1 & 15;
            vec4 _15282;
            if (_15285 == 0)
            {
                _15282 = _14587;
            }
            else
            {
                if (_15285 == 2)
                {
                    _15282 = _3933;
                }
                else
                {
                    if (_15285 == 3)
                    {
                        _15282 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15282 = _14631;
                    }
                }
            }
            int _15302 = S3_ALPHA_ARG2 & 15;
            vec4 _15299;
            if (_15302 == 0)
            {
                _15299 = _14587;
            }
            else
            {
                if (_15302 == 2)
                {
                    _15299 = _3933;
                }
                else
                {
                    if (_15302 == 3)
                    {
                        _15299 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15299 = _14631;
                    }
                }
            }
            vec4 _15316;
            if (S3_ALPHA_OP == 2)
            {
                _15316 = _15282;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _15316 = _15299;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _15316 = _15282 * _15299;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _15316 = (_15282 * _15299) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _15316 = _15282 + _15299;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _15316 = mix(_15299, _15282, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _15316 = mix(_15299, _15282, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _15316 = mix(_15299, _15282, vec4(_14631.w));
                                        }
                                        else
                                        {
                                            _15316 = _14631;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14631 = vec4(_15233.xyz, _15316.w);
        }
        _16581 = _14631;
    }
    if (ALPHA_TEST != 0)
    {
        if (_16579.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _16588 = _16579;
    vec4 _16589 = _16580;
    vec4 _16590 = _16581;
    vec3 _16591 = _16582;
    vec3 _15365;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _15426 = length(vNormal.xyz);
        vec3 _15423;
        if (_15426 > 9.9999999747524270787835121154785e-07)
        {
            _15423 = vNormal.xyz / vec3(_15426);
        }
        else
        {
            _15423 = vec3(0.0, 0.0, -1.0);
        }
        _15365 = _15423;
    }
    else
    {
        vec3 _15419 = dFdx(vView.xyz);
        vec3 _15422 = dFdy(vView.xyz);
        vec3 _15394 = normalize(cross(_15419, _15422));
        vec3 _15388;
        if (dot(_15394, vView.xyz) > 0.0)
        {
            _15388 = -_15394;
        }
        else
        {
            _15388 = _15394;
        }
        float _15401 = length(vNormal.xyz);
        if (_15401 > 9.9999999747524270787835121154785e-07)
        {
            _15388 = vNormal.xyz / vec3(_15401);
        }
        else
        {
            _15388 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_15388, _15388) < (-0.89999997615814208984375))
        {
            _15388 = -_15388;
        }
        _15365 = _15388;
    }
    vec3 _15435;
    if (lit)
    {
        vec3 _15540 = clamp(_16588.xyz, vec3(0.0), vec3(1.0));
        vec3 _15546 = abs(_15540);
        vec3 _15548 = _15546 * vec3(0.077399380505084991455078125);
        vec3 _15553 = pow((_15546 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15541;
        if (_15546.x <= 0.040449999272823333740234375)
        {
            _15541 = _15548.x;
        }
        else
        {
            _15541 = _15553.x;
        }
        float _15542;
        if (_15546.y <= 0.040449999272823333740234375)
        {
            _15542 = _15548.y;
        }
        else
        {
            _15542 = _15553.y;
        }
        float _15543;
        if (_15546.z <= 0.040449999272823333740234375)
        {
            _15543 = _15548.z;
        }
        else
        {
            _15543 = _15553.z;
        }
        vec3 _15585 = clamp(_16589.xyz, vec3(0.0), vec3(1.0));
        vec3 _15591 = abs(_15585);
        vec3 _15593 = _15591 * vec3(0.077399380505084991455078125);
        vec3 _15598 = pow((_15591 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15586;
        if (_15591.x <= 0.040449999272823333740234375)
        {
            _15586 = _15593.x;
        }
        else
        {
            _15586 = _15598.x;
        }
        float _15587;
        if (_15591.y <= 0.040449999272823333740234375)
        {
            _15587 = _15593.y;
        }
        else
        {
            _15587 = _15598.y;
        }
        float _15588;
        if (_15591.z <= 0.040449999272823333740234375)
        {
            _15588 = _15593.z;
        }
        else
        {
            _15588 = _15598.z;
        }
        _15435 = max((vec3(ivec3(sign(_15540))) * vec3(_15541, _15542, _15543)) - (vec3(ivec3(sign(_15585))) * vec3(_15586, _15587, _15588)), vec3(0.0));
    }
    else
    {
        _15435 = vec3(0.0);
    }
    bool _15634 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _15436;
    if (lit)
    {
        _15436 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _15436 = false;
    }
    float _15437;
    if (_15436)
    {
        _15437 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _15437 = 0.0;
    }
    if (_15634)
    {
        _15437 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _15776 = vec4(_15435, _15437);
    int _15438;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _15438 = 3;
        }
        else
        {
            _15438 = 1;
        }
    }
    else
    {
        _15438 = 0;
    }
    vec3 _15656 = _15365 / vec3((abs(_15365.x) + abs(_15365.y)) + abs(_15365.z));
    vec2 _15642;
    if (_15656.z < 0.0)
    {
        float _15643;
        if (_15656.x >= 0.0)
        {
            _15643 = 1.0;
        }
        else
        {
            _15643 = -1.0;
        }
        float _15644;
        if (_15656.y >= 0.0)
        {
            _15644 = 1.0;
        }
        else
        {
            _15644 = -1.0;
        }
        _15642 = (vec2(1.0) - abs(_15656.yx)) * vec2(_15643, _15644);
    }
    else
    {
        _15642 = _15656.xy;
    }
    if (lit)
    {
        int _15501 = _15438;
        if (_15634)
        {
            _15438 = 1024;
        }
        else
        {
            _15438 = 0;
        }
        _15437 = float((_15501 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _15438);
    }
    else
    {
        _15437 = 0.0;
    }
    vec4 _15777 = vec4((_15642 * 0.5) + vec2(0.5), (-1.0) - clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _15437);
    float _15685;
    if (vView.w != 0.0)
    {
        _15685 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _15685 = 1.0;
    }
    vec4 _15778 = vec4(SceneEnvironment_1.gFogColor.xyz, _15685);
    vec3 _15710 = clamp(_16590.xyz, vec3(0.0), vec3(1.0));
    vec3 _15716 = abs(_15710);
    vec3 _15718 = _15716 * vec3(0.077399380505084991455078125);
    vec3 _15723 = pow((_15716 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _15711;
    if (_15716.x <= 0.040449999272823333740234375)
    {
        _15711 = _15718.x;
    }
    else
    {
        _15711 = _15723.x;
    }
    float _15712;
    if (_15716.y <= 0.040449999272823333740234375)
    {
        _15712 = _15718.y;
    }
    else
    {
        _15712 = _15723.y;
    }
    float _15713;
    if (_15716.z <= 0.040449999272823333740234375)
    {
        _15713 = _15718.z;
    }
    else
    {
        _15713 = _15723.z;
    }
    vec4 _15523 = vec4(vec3(ivec3(sign(_15710))) * vec3(_15711, _15712, _15713), 1.0);
    vec3 _15526 = _15523.xyz + _16591;
    vec4 _16757 = _15523;
    _16757.x = _15526.x;
    _16757.y = _15526.y;
    _16757.z = _15526.z;
    rhi_FragColor = _15776;
    rhi_FragColor1 = _15777;
    rhi_FragColor2 = _15778;
    rhi_FragColor3 = _16757;
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

