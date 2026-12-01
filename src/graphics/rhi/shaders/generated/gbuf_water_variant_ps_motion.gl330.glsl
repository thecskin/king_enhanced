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
in vec4 vMotionCur;
in vec4 vMotionPrev;
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;
layout(location = 4) out vec4 rhi_FragColor4;

void main()
{
    bool _12837 = false;
    bool _12630 = false;
    bool _11925 = false;
    bool _10108 = false;
    bool _9901 = false;
    bool _9196 = false;
    bool _7379 = false;
    bool _7172 = false;
    bool _6467 = false;
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _3909;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _3909 = vDiffuse;
    }
    else
    {
        _3909 = SceneMaterial_1.gMatDiffuse;
    }
    bool _3944 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _4151 = dFdx(vView.xyz);
    vec3 _4154 = dFdy(vView.xyz);
    vec3 _3949 = cross(_4151, _4154);
    bool _3950 = STAGES > 0;
    vec4 _3927;
    if (_3950)
    {
        if (S0_TEX != 0)
        {
            vec2 _4155;
            if (S0_UV == 1)
            {
                _4155 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _4155 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _4155 = vUv3;
                    }
                    else
                    {
                        _4155 = vUv0;
                    }
                }
            }
            _3927 = texture(tex0, _4155);
        }
        else
        {
            _3927 = vec4(1.0);
        }
    }
    else
    {
        _3927 = vec4(1.0);
    }
    bool _3962 = STAGES > 1;
    vec4 _3928;
    vec2 _3929;
    if (_3962)
    {
        if (S1_TEX != 0)
        {
            vec2 _4175;
            if (S1_UV == 1)
            {
                _4175 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _4175 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _4175 = vUv3;
                    }
                    else
                    {
                        _4175 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _4195;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _4214 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _4217 = cos(_4214) * SceneMaterial_1.gStageBump.data[0].x;
                        float _4219 = sin(_4214) * SceneMaterial_1.gStageBump.data[0].x;
                        _4195 = vec4(_4217, _4219, -_4219, _4217);
                    }
                    else
                    {
                        _4195 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _4231 = ((_3927.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4233 = _4231.x;
                    float _4236 = _4231.y;
                    _3929 = _4175 + vec2((_4195.x * _4233) + (_4195.z * _4236), (_4195.y * _4233) + (_4195.w * _4236));
                }
                else
                {
                    _3929 = _4175;
                }
            }
            else
            {
                _3929 = _4175;
            }
            _3928 = texture(tex1, _3929);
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
    bool _3987 = STAGES > 2;
    vec4 _3930;
    if (_3987)
    {
        if (S2_TEX != 0)
        {
            vec2 _4245;
            if (S2_UV == 1)
            {
                _4245 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _4245 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _4245 = vUv3;
                    }
                    else
                    {
                        _4245 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _4265;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _4284 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _4287 = cos(_4284) * SceneMaterial_1.gStageBump.data[1].x;
                        float _4289 = sin(_4284) * SceneMaterial_1.gStageBump.data[1].x;
                        _4265 = vec4(_4287, _4289, -_4289, _4287);
                    }
                    else
                    {
                        _4265 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _4301 = ((_3928.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4303 = _4301.x;
                    float _4306 = _4301.y;
                    _3929 = _4245 + vec2((_4265.x * _4303) + (_4265.z * _4306), (_4265.y * _4303) + (_4265.w * _4306));
                }
                else
                {
                    _3929 = _4245;
                }
            }
            else
            {
                _3929 = _4245;
            }
            _3930 = texture(tex2, _3929);
        }
        else
        {
            _3930 = vec4(1.0);
        }
    }
    else
    {
        _3930 = vec4(1.0);
    }
    bool _4012 = STAGES > 3;
    vec4 _3931;
    if (_4012)
    {
        if (S3_TEX != 0)
        {
            vec2 _4315;
            if (S3_UV == 1)
            {
                _4315 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _4315 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _4315 = vUv3;
                    }
                    else
                    {
                        _4315 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _4335;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _4354 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _4357 = cos(_4354) * SceneMaterial_1.gStageBump.data[2].x;
                        float _4359 = sin(_4354) * SceneMaterial_1.gStageBump.data[2].x;
                        _4335 = vec4(_4357, _4359, -_4359, _4357);
                    }
                    else
                    {
                        _4335 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _4371 = ((_3930.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _4373 = _4371.x;
                    float _4376 = _4371.y;
                    _3929 = _4315 + vec2((_4335.x * _4373) + (_4335.z * _4376), (_4335.y * _4373) + (_4335.w * _4376));
                }
                else
                {
                    _3929 = _4315;
                }
            }
            else
            {
                _3929 = _4315;
            }
            _3931 = texture(tex3, _3929);
        }
        else
        {
            _3931 = vec4(1.0);
        }
    }
    else
    {
        _3931 = vec4(1.0);
    }
    if (_3950)
    {
        if (S0_TEX == 2)
        {
            if (_3927.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3962)
    {
        if (S1_TEX == 2)
        {
            if (_3928.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3987)
    {
        if (S2_TEX == 2)
        {
            if (_3930.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_4012)
    {
        if (S3_TEX == 2)
        {
            if (_3931.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3932;
    if (_3944)
    {
        _3932 = S0_COLOR_OP != 22;
    }
    else
    {
        _3932 = false;
    }
    vec4 _4385;
    if (_3932)
    {
        vec3 _4434 = clamp(_3927.xyz, vec3(0.0), vec3(1.0));
        vec3 _4402 = _4434 * 12.9200000762939453125;
        vec3 _4406 = (pow(_4434, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4396;
        if (_4434.x <= 0.003130800090730190277099609375)
        {
            _4396 = _4402.x;
        }
        else
        {
            _4396 = _4406.x;
        }
        float _4397;
        if (_4434.y <= 0.003130800090730190277099609375)
        {
            _4397 = _4402.y;
        }
        else
        {
            _4397 = _4406.y;
        }
        float _4398;
        if (_4434.z <= 0.003130800090730190277099609375)
        {
            _4398 = _4402.z;
        }
        else
        {
            _4398 = _4406.z;
        }
        _4385 = vec4(vec3(_4396, _4397, _4398), _3927.w);
    }
    else
    {
        _4385 = _3927;
    }
    bool _4435;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4435 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _4435 = false;
    }
    vec4 _4436;
    if (_4435)
    {
        _4436 = vec4(0.0, 0.0, 0.0, _4385.w);
    }
    else
    {
        _4436 = _4385;
    }
    if (_3944)
    {
        _3932 = S1_COLOR_OP != 22;
    }
    else
    {
        _3932 = false;
    }
    vec4 _4463;
    if (_3932)
    {
        vec3 _4512 = clamp(_3928.xyz, vec3(0.0), vec3(1.0));
        vec3 _4480 = _4512 * 12.9200000762939453125;
        vec3 _4484 = (pow(_4512, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4474;
        if (_4512.x <= 0.003130800090730190277099609375)
        {
            _4474 = _4480.x;
        }
        else
        {
            _4474 = _4484.x;
        }
        float _4475;
        if (_4512.y <= 0.003130800090730190277099609375)
        {
            _4475 = _4480.y;
        }
        else
        {
            _4475 = _4484.y;
        }
        float _4476;
        if (_4512.z <= 0.003130800090730190277099609375)
        {
            _4476 = _4480.z;
        }
        else
        {
            _4476 = _4484.z;
        }
        _4463 = vec4(vec3(_4474, _4475, _4476), _3928.w);
    }
    else
    {
        _4463 = _3928;
    }
    bool _4513;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4513 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _4513 = false;
    }
    vec4 _4514;
    if (_4513)
    {
        _4514 = vec4(0.0, 0.0, 0.0, _4463.w);
    }
    else
    {
        _4514 = _4463;
    }
    vec4 _3933 = _4514;
    if (_3944)
    {
        _3932 = S2_COLOR_OP != 22;
    }
    else
    {
        _3932 = false;
    }
    vec4 _4541;
    if (_3932)
    {
        vec3 _4590 = clamp(_3930.xyz, vec3(0.0), vec3(1.0));
        vec3 _4558 = _4590 * 12.9200000762939453125;
        vec3 _4562 = (pow(_4590, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4552;
        if (_4590.x <= 0.003130800090730190277099609375)
        {
            _4552 = _4558.x;
        }
        else
        {
            _4552 = _4562.x;
        }
        float _4553;
        if (_4590.y <= 0.003130800090730190277099609375)
        {
            _4553 = _4558.y;
        }
        else
        {
            _4553 = _4562.y;
        }
        float _4554;
        if (_4590.z <= 0.003130800090730190277099609375)
        {
            _4554 = _4558.z;
        }
        else
        {
            _4554 = _4562.z;
        }
        _4541 = vec4(vec3(_4552, _4553, _4554), _3930.w);
    }
    else
    {
        _4541 = _3930;
    }
    bool _4591;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4591 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _4591 = false;
    }
    vec4 _4592;
    if (_4591)
    {
        _4592 = vec4(0.0, 0.0, 0.0, _4541.w);
    }
    else
    {
        _4592 = _4541;
    }
    vec4 _3934 = _4592;
    vec4 _4619;
    if (_3944)
    {
        vec3 _4668 = clamp(_3931.xyz, vec3(0.0), vec3(1.0));
        vec3 _4636 = _4668 * 12.9200000762939453125;
        vec3 _4640 = (pow(_4668, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _4630;
        if (_4668.x <= 0.003130800090730190277099609375)
        {
            _4630 = _4636.x;
        }
        else
        {
            _4630 = _4640.x;
        }
        float _4631;
        if (_4668.y <= 0.003130800090730190277099609375)
        {
            _4631 = _4636.y;
        }
        else
        {
            _4631 = _4640.y;
        }
        float _4632;
        if (_4668.z <= 0.003130800090730190277099609375)
        {
            _4632 = _4636.z;
        }
        else
        {
            _4632 = _4640.z;
        }
        _4619 = vec4(vec3(_4630, _4631, _4632), _3931.w);
    }
    else
    {
        _4619 = _3931;
    }
    bool _4669;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _4669 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _4669 = false;
    }
    vec4 _4670;
    if (_4669)
    {
        _4670 = vec4(0.0, 0.0, 0.0, _4619.w);
    }
    else
    {
        _4670 = _4619;
    }
    vec4 _3935 = _4670;
    vec3 _3936 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _4713 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _4698;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _4781;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _4800 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _4803 = cos(_4800) * SceneMaterial_1.gStageBump.data[0].x;
                    float _4805 = sin(_4800) * SceneMaterial_1.gStageBump.data[0].x;
                    _4781 = vec4(_4803, _4805, -_4805, _4803);
                }
                else
                {
                    _4781 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _4817 = ((_3927.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4819 = _4817.x;
                float _4822 = _4817.y;
                _4698 = vec2((_4781.x * _4819) + (_4781.z * _4822), (_4781.y * _4819) + (_4781.w * _4822));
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
        vec2 _4699;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _4831;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _4850 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _4853 = cos(_4850) * SceneMaterial_1.gStageBump.data[1].x;
                    float _4855 = sin(_4850) * SceneMaterial_1.gStageBump.data[1].x;
                    _4831 = vec4(_4853, _4855, -_4855, _4853);
                }
                else
                {
                    _4831 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _4867 = ((_3928.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4869 = _4867.x;
                float _4872 = _4867.y;
                _4699 = vec2((_4831.x * _4869) + (_4831.z * _4872), (_4831.y * _4869) + (_4831.w * _4872));
            }
            else
            {
                _4699 = vec2(0.0);
            }
        }
        else
        {
            _4699 = vec2(0.0);
        }
        vec2 _4700;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _4881;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _4900 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _4903 = cos(_4900) * SceneMaterial_1.gStageBump.data[2].x;
                    float _4905 = sin(_4900) * SceneMaterial_1.gStageBump.data[2].x;
                    _4881 = vec4(_4903, _4905, -_4905, _4903);
                }
                else
                {
                    _4881 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _4917 = ((_3930.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _4919 = _4917.x;
                float _4922 = _4917.y;
                _4700 = vec2((_4881.x * _4919) + (_4881.z * _4922), (_4881.y * _4919) + (_4881.w * _4922));
            }
            else
            {
                _4700 = vec2(0.0);
            }
        }
        else
        {
            _4700 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_4713 == 1)
                {
                    vec3 _4931;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _4931 = vNormal.xyz;
                    }
                    else
                    {
                        _4931 = _3949;
                    }
                    if (dot(_4931, vView.xyz) > 0.0)
                    {
                        _4931 = -_4931;
                    }
                    vec3 _5135 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5172 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5176 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5180 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5181 = cross(_5176, _5180);
                    vec3 _5190 = vec3(dot(_5135, _5181), dot(_5135, cross(_5180, _5172)), dot(_5135, cross(_5172, _5176))) / vec3(dot(_5172, _5181));
                    vec3 _4956 = -vView.xyz;
                    vec3 _5281 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5285 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5289 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5290 = cross(_5285, _5289);
                    vec3 _4958 = normalize(vec3(dot(_4956, _5290), dot(_4956, cross(_5289, _5281)), dot(_4956, cross(_5281, _5285))) / vec3(dot(_5281, _5290)));
                    vec3 _5390 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5394 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5398 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _5399 = cross(_5394, _5398);
                    vec3 _4961 = normalize(vec3(dot(_4931, _5399), dot(_4931, cross(_5398, _5390)), dot(_4931, cross(_5390, _5394))) / vec3(dot(_5390, _5399)));
                    vec3 _4966 = normalize(vec3(_4961.xy * 0.00999999977648258209228515625, _4961.z));
                    vec3 _4932;
                    if (abs(_4966.z) < 0.89999997615814208984375)
                    {
                        _4932 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _4932 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _4975 = normalize(cross(_4932, _4966));
                    vec2 _4979 = _4698 * SceneWater_1.gWaterParams.x;
                    vec3 _4987 = normalize((_4966 + (_4975 * _4979.x)) + (cross(_4966, _4975) * _4979.y));
                    vec3 _4989 = reflect(-_4958, _4987);
                    float _4990 = dot(_4989, _4966);
                    vec3 _4933;
                    if (_4990 < 0.0)
                    {
                        _4933 = normalize(_4989 - (_4966 * (2.0 * _4990)));
                    }
                    else
                    {
                        _4933 = _4989;
                    }
                    float _5498 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _5520 = vec4(_5190, 1.0);
                    vec3 _5528 = vec3(dot(_5520, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_5520, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_5520, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _5567 = _5528 + (vec3(dot(_4966, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4966, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4966, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5528.z))));
                    vec3 _5014 = normalize(vec3(dot(_4933, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_4933, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_4933, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _5605 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16421;
                    float _16422;
                    float _16423;
                    float _16424;
                    float _16425;
                    do
                    {
                        vec2 _16457 = vec2(0.0);
                        float _16458 = 0.0;
                        float _16459 = 0.0;
                        float _16460 = 0.0;
                        float _16461 = 0.0;
                        bool _5627;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _5627 = true;
                        }
                        else
                        {
                            _5627 = _5498 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_5627)
                        {
                            _5627 = true;
                        }
                        else
                        {
                            _5627 = _5567.z <= 0.0500000007450580596923828125;
                        }
                        if (_5627)
                        {
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            _16424 = _16460;
                            _16425 = _16461;
                            break;
                        }
                        float _5682 = _5014.z;
                        float _5628;
                        if (_5682 < 0.0)
                        {
                            _5628 = min(SceneWater_1.gWaterSsr.params.z, (_5567.z - 0.0500000007450580596923828125) / (-_5682));
                        }
                        else
                        {
                            _5628 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_5628 <= 0.0)
                        {
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            _16424 = _16460;
                            _16425 = _16461;
                            break;
                        }
                        vec3 _5699 = _5567 + (_5014 * _5628);
                        float _5988 = _5567.z;
                        vec3 _6009 = vec3((((vec2(((_5567.x * SceneWater_1.gWaterSsr.projection.x) / _5988) + SceneWater_1.gWaterSsr.projection.z, -(((_5567.y * SceneWater_1.gWaterSsr.projection.y) / _5988) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _5988);
                        float _6016 = _5699.z;
                        vec3 _6037 = vec3((((vec2(((_5699.x * SceneWater_1.gWaterSsr.projection.x) / _6016) + SceneWater_1.gWaterSsr.projection.z, -(((_5699.y * SceneWater_1.gWaterSsr.projection.y) / _6016) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _6016);
                        vec2 _5709 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5711 = _6009.xy;
                        vec2 _5712 = _6037.xy - _5711;
                        float _5713 = length(_5712);
                        float _6041 = _5712.x;
                        float _6038;
                        if (_6041 > 0.0)
                        {
                            _6038 = min(1.0, (_5709.x - _6009.x) / _6041);
                        }
                        else
                        {
                            if (_6041 < 0.0)
                            {
                                _6038 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _6009.x) / _6041);
                            }
                            else
                            {
                                _6038 = 1.0;
                            }
                        }
                        float _6060 = _5712.y;
                        if (_6060 > 0.0)
                        {
                            _6038 = min(_6038, (_5709.y - _6009.y) / _6060);
                        }
                        else
                        {
                            if (_6060 < 0.0)
                            {
                                _6038 = min(_6038, (SceneWater_1.gWaterSsr.viewport.y - _6009.y) / _6060);
                            }
                        }
                        float _6081 = max(_6038, 0.0);
                        if ((_5713 * _6081) < 1.5)
                        {
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            _16424 = _16460;
                            _16425 = _16461;
                            break;
                        }
                        int _5722 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _5631 = -1.0;
                        _5627 = true;
                        bool _5629 = false;
                        float _5632 = _5567.z;
                        float _5633 = 0.0;
                        bool _5630 = true;
                        float _5634 = 0.0;
                        int _5635 = 0;
                        int _5636 = 0;
                        float _5724 = _6009.z;
                        float _5729 = float(_5722);
                        float _5733 = _6037.z - _5724;
                        float _5637;
                        float _5638;
                        bool _5639;
                        bool _5640;
                        bool _5641;
                        bool _5642;
                        bool _5643;
                        bool _5644;
                        bool _5645;
                        bool _5649;
                        float _5650;
                        float _5651;
                        for (;;)
                        {
                            if (!(_5635 < 128))
                            {
                                _5637 = -1.0;
                                break;
                            }
                            if (_5636 >= _5722)
                            {
                                _5637 = -1.0;
                                break;
                            }
                            float _5752 = (((float(_5636) + 1.0) - _5605) / _5729) * _6081;
                            float _5754 = 1.0 / mix(_5724, _6037.z, _5752);
                            float _5757 = (_5631 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5627)
                            {
                                _5639 = !_5629;
                            }
                            else
                            {
                                _5639 = false;
                            }
                            if (_5639)
                            {
                                _5640 = _5631 > 0.0;
                            }
                            else
                            {
                                _5640 = false;
                            }
                            if (_5640)
                            {
                                _5641 = _5632 < _5757;
                            }
                            else
                            {
                                _5641 = false;
                            }
                            if (_5641)
                            {
                                _5642 = _5757 < _5754;
                            }
                            else
                            {
                                _5642 = false;
                            }
                            if (_5642)
                            {
                                float _5787 = ((1.0 / _5757) - _5724) / _5733;
                                if (_5787 > _5633)
                                {
                                    _5643 = _5787 < _5752;
                                }
                                else
                                {
                                    _5643 = false;
                                }
                                if (_5643)
                                {
                                    _5637 = _5787;
                                    _5638 = _5757;
                                }
                                else
                                {
                                    _5637 = _5752;
                                    _5638 = _5754;
                                }
                            }
                            else
                            {
                                _5643 = _5642;
                                _5637 = _5752;
                                _5638 = _5754;
                            }
                            if (!_5643)
                            {
                                _5636++;
                            }
                            if ((_5637 * _5713) >= 1.5)
                            {
                                float _5809 = _5637;
                                vec2 _5811 = mix(_5711, _6037.xy, vec2(_5809));
                                vec4 _6091 = texelFetch(tex11, ivec2(int(_5811.x), int(_5811.y)), 0);
                                float _6093 = _6091.w;
                                float _5814 = _5638 - _6093;
                                if (_5814 > 0.0)
                                {
                                    _5644 = _5627;
                                }
                                else
                                {
                                    _5644 = false;
                                }
                                if (_5644)
                                {
                                    _5645 = _5814 < (SceneWater_1.gWaterSsr.params.y + abs(_5638 - _5632));
                                }
                                else
                                {
                                    _5645 = false;
                                }
                                if (_5645)
                                {
                                    float _5646 = _5633;
                                    float _5647 = _5637;
                                    int _5648 = 0;
                                    for (;;)
                                    {
                                        if (!(_5648 < 5))
                                        {
                                            break;
                                        }
                                        float _5845 = (_5646 + _5647) * 0.5;
                                        vec2 _5849 = mix(_5711, _6037.xy, vec2(_5845));
                                        if ((1.0 / mix(_5724, _6037.z, _5845)) > texelFetch(tex11, ivec2(int(_5849.x), int(_5849.y)), 0).w)
                                        {
                                            _5650 = _5646;
                                            _5651 = _5845;
                                        }
                                        else
                                        {
                                            _5650 = _5845;
                                            _5651 = _5647;
                                        }
                                        _5646 = _5650;
                                        _5647 = _5651;
                                        _5648++;
                                        continue;
                                    }
                                    float _5867 = 1.0 / mix(_5724, _6037.z, _5646);
                                    float _5870 = 1.0 / mix(_5724, _6037.z, _5647);
                                    vec2 _5875 = mix(_5711, _6037.xy, vec2(_5647));
                                    if ((_5870 - texelFetch(tex11, ivec2(int(_5875.x), int(_5875.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_5870 - _5867)))
                                    {
                                        vec2 _6121 = mix(_5711, _6037.xy, vec2(_5646)) - vec2(0.5);
                                        vec2 _6122 = floor(_6121);
                                        vec2 _6123 = _6121 - _6122;
                                        vec2 _6125 = _6122 + vec2(0.5);
                                        vec2 _6127 = _6122 + vec2(1.5, 0.5);
                                        float _6129 = _6123.x;
                                        vec2 _6131 = _6122 + vec2(0.5, 1.5);
                                        vec2 _6133 = _6122 + vec2(1.5);
                                        float _5885 = _5867 - mix(mix(texelFetch(tex11, ivec2(int(_6125.x), int(_6125.y)), 0).w, texelFetch(tex11, ivec2(int(_6127.x), int(_6127.y)), 0).w, _6129), mix(texelFetch(tex11, ivec2(int(_6131.x), int(_6131.y)), 0).w, texelFetch(tex11, ivec2(int(_6133.x), int(_6133.y)), 0).w, _6129), _6123.y);
                                        vec2 _6189 = mix(_5711, _6037.xy, vec2(_5647)) - vec2(0.5);
                                        vec2 _6190 = floor(_6189);
                                        vec2 _6191 = _6189 - _6190;
                                        vec2 _6193 = _6190 + vec2(0.5);
                                        vec2 _6195 = _6190 + vec2(1.5, 0.5);
                                        float _6197 = _6191.x;
                                        vec2 _6199 = _6190 + vec2(0.5, 1.5);
                                        vec2 _6201 = _6190 + vec2(1.5);
                                        float _5890 = _5870 - mix(mix(texelFetch(tex11, ivec2(int(_6193.x), int(_6193.y)), 0).w, texelFetch(tex11, ivec2(int(_6195.x), int(_6195.y)), 0).w, _6197), mix(texelFetch(tex11, ivec2(int(_6199.x), int(_6199.y)), 0).w, texelFetch(tex11, ivec2(int(_6201.x), int(_6201.y)), 0).w, _6197), _6191.y);
                                        if (_5890 > _5885)
                                        {
                                            _5631 = max(_5646 + ((_5647 - _5646) * clamp((-_5885) / (_5890 - _5885), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5631 = _5647;
                                        }
                                        _5637 = _5631;
                                        break;
                                    }
                                }
                                bool _5910 = _5814 <= 0.0;
                                if (_5630)
                                {
                                    _5649 = _5910;
                                }
                                else
                                {
                                    _5649 = false;
                                }
                                _5630 = _5649;
                                _5631 = _6093;
                                _5627 = _5910;
                            }
                            if (_5630)
                            {
                                _5634 = _5637;
                            }
                            _5629 = _5643;
                            _5632 = _5638;
                            _5633 = _5637;
                            _5635++;
                            continue;
                        }
                        if (_5637 < 0.0)
                        {
                            float _6260 = _5567.z;
                            float _6261 = _5699.z - _6260;
                            float _6254;
                            if (abs(_6261) > 9.9999997473787516355514526367188e-05)
                            {
                                _6254 = clamp(((1.0 / mix(_5724, _6037.z, _5634)) - _6260) / _6261, 0.0, 1.0);
                            }
                            else
                            {
                                _6254 = _5634;
                            }
                            float _6271 = _6254 * _5628;
                            _16461 = _6271;
                            _16421 = _16457;
                            _16422 = _16458;
                            _16423 = _16459;
                            _16424 = _16460;
                            _16425 = _6271;
                            break;
                        }
                        vec2 _16486 = mix(_5711, _6037.xy, vec2(_5637));
                        float _16487 = 1.0 / mix(_5724, _6037.z, _5637);
                        float _6278 = _5567.z;
                        float _6279 = _5699.z - _6278;
                        float _6272;
                        if (abs(_6279) > 9.9999997473787516355514526367188e-05)
                        {
                            _6272 = clamp(((1.0 / mix(_5724, _6037.z, _5637)) - _6278) / _6279, 0.0, 1.0);
                        }
                        else
                        {
                            _6272 = _5637;
                        }
                        float _6289 = _6272 * _5628;
                        float _16488 = _6289;
                        float _16490 = _6289;
                        vec2 _5956 = min(_16486 - SceneWater_1.gWaterSsr.viewport.xy, _5709 - _16486) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _5638 = clamp(min(_5956.x, _5956.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5638 = 1.0;
                        }
                        _16421 = _16486;
                        _16422 = _16487;
                        _16423 = _16488;
                        _16424 = ((_5638 * clamp((_5682 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16488 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _5498));
                        _16425 = _16490;
                        break;
                    } while(false);
                    vec3 _16387;
                    bool _16388;
                    do
                    {
                        vec3 _16400 = _4933;
                        bool _16401 = false;
                        if (_16423 > 0.0)
                        {
                            vec3 _6303 = (_5190 + (_4933 * _16423)) - SceneWater_1.gWaterProbe.xyz;
                            float _6304 = length(_6303);
                            if (_6304 > 0.5)
                            {
                                vec3 _6308 = _6303 / vec3(_6304);
                                _16400 = _6308;
                                _16387 = _6308;
                                _16388 = _16401;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _6336;
                            do
                            {
                                vec3 _6337 = _5190;
                                int _6346 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_6346 == 1)
                                {
                                    vec3 _6356 = _6337;
                                    vec2 _6362 = abs(_6356.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _6367 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_6362.x, _6362.y));
                                    if (_6367 <= 0.0)
                                    {
                                        _6336 = _4933;
                                        break;
                                    }
                                    vec3 _6372 = _6337;
                                    _6372.z = clamp(_6372.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _6337 = _6372;
                                    float _6338;
                                    if (abs(_4933.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6338 = _4933.x;
                                    }
                                    else
                                    {
                                        _6338 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6339;
                                    if (abs(_4933.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6339 = _4933.y;
                                    }
                                    else
                                    {
                                        _6339 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6340;
                                    if (abs(_4933.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _6340 = _4933.z;
                                    }
                                    else
                                    {
                                        _6340 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _6397 = _6338;
                                    vec3 _6400 = vec3(_6397, _6339, _6340);
                                    vec3 _6407 = max((SceneWater_1.gWaterBoxMax.xyz - _6337) / _6400, (SceneWater_1.gWaterBoxMin.xyz - _6337) / _6400);
                                    float _6412 = min(_6407.x, min(_6407.y, _6407.z));
                                    if (_6412 <= 0.0)
                                    {
                                        _6336 = _4933;
                                        break;
                                    }
                                    vec3 _6420 = normalize((_6337 + (_4933 * _6412)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_4933.z > 0.0)
                                    {
                                        _6338 = _6367 * clamp((_6420.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6338 = _6367;
                                    }
                                    _6336 = normalize(mix(_4933, _6420, vec3(_6338)));
                                    break;
                                }
                                if (_6346 == 2)
                                {
                                    vec3 _6444;
                                    do
                                    {
                                        vec3 _6448 = _6337 - SceneWater_1.gWaterProbe.xyz;
                                        float _6449 = dot(_6448, _4933);
                                        float _6452 = dot(_6448, _6448) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_6452 >= 0.0)
                                        {
                                            _6444 = _4933;
                                            break;
                                        }
                                        _6444 = normalize(_6448 + (_4933 * ((-_6449) + sqrt(max((_6449 * _6449) - _6452, 0.0)))));
                                        break;
                                    } while(false);
                                    _6336 = _6444;
                                    break;
                                }
                                _6336 = _4933;
                                break;
                            } while(false);
                            _16400 = _6336;
                            _16387 = _6336;
                            _16388 = _16401;
                            break;
                        }
                        _6467 = false;
                        vec3 _6293;
                        bool _6468;
                        do
                        {
                            _6293 = _4933;
                            float _6618 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _6482 = _5190 - SceneWater_1.gWaterProbe.xyz;
                            float _6484 = max(length(_6482), 0.5);
                            float _6469;
                            if (length(_6482) > 0.5)
                            {
                                _6469 = length(_6482) - textureLod(tex10, vec3(_6482.xzy), 0.0).w;
                            }
                            else
                            {
                                _6469 = -1.0;
                            }
                            float _6470;
                            if (_16425 > 0.0)
                            {
                                vec3 _6496 = _6482 + (_4933 * _16425);
                                vec3 _6649 = vec3(_6496.xzy);
                                vec3 _6651;
                                do
                                {
                                    vec3 _6655 = abs(_6649);
                                    float _6656 = _6655.x;
                                    float _6657 = _6655.y;
                                    float _6660 = max(_6656, max(_6657, _6655.z));
                                    vec3 _6662 = _6649 / vec3(_6660);
                                    vec3 _6677 = (((min(floor(((_6662 * 0.5) + vec3(0.5)) * _6618), vec3(_6618 - 1.0)) + vec3(0.5)) / vec3(_6618)) * 2.0) - vec3(1.0);
                                    if (_6656 >= _6660)
                                    {
                                        _6651 = vec3(_6662.x, _6677.yz);
                                        break;
                                    }
                                    if (_6657 >= _6660)
                                    {
                                        _6651 = vec3(_6677.x, _6662.y, _6677.z);
                                        break;
                                    }
                                    _6651 = vec3(_6677.xy, _6662.z);
                                    break;
                                } while(false);
                                _6469 = _16425;
                                _6470 = length(_6496) - textureLod(tex10, _6651, 0.0).w;
                            }
                            else
                            {
                                float _6493 = _6469;
                                _6469 = 0.0;
                                _6470 = _6493;
                            }
                            int _6471 = 1;
                            bool _6472;
                            float _6477;
                            vec3 _6715;
                            vec3 _6779;
                            for (;;)
                            {
                                bool _6501_ladder_break = false;
                                do
                                {
                                    if (!(_6471 <= 12))
                                    {
                                        _6501_ladder_break = true;
                                        break;
                                    }
                                    float _6510 = float(_6471) * 0.07916666567325592041015625;
                                    float _6513 = (_6484 * _6510) / (1.0 - _6510);
                                    if (_6513 <= _6469)
                                    {
                                        break;
                                    }
                                    vec3 _6519 = _6482 + (_4933 * _6513);
                                    vec3 _6713 = vec3(_6519.xzy);
                                    do
                                    {
                                        vec3 _6719 = abs(_6713);
                                        float _6720 = _6719.x;
                                        float _6721 = _6719.y;
                                        float _6724 = max(_6720, max(_6721, _6719.z));
                                        vec3 _6726 = _6713 / vec3(_6724);
                                        vec3 _6741 = (((min(floor(((_6726 * 0.5) + vec3(0.5)) * _6618), vec3(_6618 - 1.0)) + vec3(0.5)) / vec3(_6618)) * 2.0) - vec3(1.0);
                                        if (_6720 >= _6724)
                                        {
                                            _6715 = vec3(_6726.x, _6741.yz);
                                            break;
                                        }
                                        if (_6721 >= _6724)
                                        {
                                            _6715 = vec3(_6741.x, _6726.y, _6741.z);
                                            break;
                                        }
                                        _6715 = vec3(_6741.xy, _6726.z);
                                        break;
                                    } while(false);
                                    float _6707 = length(_6519) - textureLod(tex10, _6715, 0.0).w;
                                    if (_6707 >= 0.0)
                                    {
                                        _6472 = _6470 < 0.0;
                                    }
                                    else
                                    {
                                        _6472 = false;
                                    }
                                    if (_6472)
                                    {
                                        float _6473 = _6469;
                                        float _6474 = _6513;
                                        float _6475 = _6707;
                                        int _6476 = 0;
                                        for (;;)
                                        {
                                            if (!(_6476 < 5))
                                            {
                                                break;
                                            }
                                            float _6539 = _6474;
                                            float _6541 = (_6473 + _6539) * 0.5;
                                            vec3 _6543 = _6482 + (_4933 * _6541);
                                            vec3 _6777 = vec3(_6543.xzy);
                                            do
                                            {
                                                vec3 _6783 = abs(_6777);
                                                float _6784 = _6783.x;
                                                float _6785 = _6783.y;
                                                float _6788 = max(_6784, max(_6785, _6783.z));
                                                vec3 _6790 = _6777 / vec3(_6788);
                                                vec3 _6805 = (((min(floor(((_6790 * 0.5) + vec3(0.5)) * _6618), vec3(_6618 - 1.0)) + vec3(0.5)) / vec3(_6618)) * 2.0) - vec3(1.0);
                                                if (_6784 >= _6788)
                                                {
                                                    _6779 = vec3(_6790.x, _6805.yz);
                                                    break;
                                                }
                                                if (_6785 >= _6788)
                                                {
                                                    _6779 = vec3(_6805.x, _6790.y, _6805.z);
                                                    break;
                                                }
                                                _6779 = vec3(_6805.xy, _6790.z);
                                                break;
                                            } while(false);
                                            float _6771 = length(_6543) - textureLod(tex10, _6779, 0.0).w;
                                            if (_6771 >= 0.0)
                                            {
                                                _6474 = _6541;
                                                _6475 = _6771;
                                            }
                                            else
                                            {
                                                _6473 = _6541;
                                            }
                                            _6476++;
                                            continue;
                                        }
                                        vec3 _6557 = _6482 + (_4933 * _6474);
                                        if (_6475 <= ((0.5 + ((length(_6557) * 12.0) / _6618)) + (_6474 - _6473)))
                                        {
                                            vec3 _6572 = _6482 + (_4933 * _6473);
                                            float _6834 = length(_6572) - textureLod(tex10, vec3(_6572.xzy), 0.0).w;
                                            float _6849 = length(_6557) - textureLod(tex10, vec3(_6557.xzy), 0.0).w;
                                            if (_6849 > _6834)
                                            {
                                                _6477 = max(_6473 + ((_6474 - _6473) * clamp((-_6834) / (_6849 - _6834), -1.0, 2.0)), 0.5 * _6474);
                                            }
                                            else
                                            {
                                                _6477 = _6474;
                                            }
                                            _6293 = _6482 + (_4933 * _6477);
                                            _6467 = true;
                                            _6468 = true;
                                            _6501_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _6469 = _6513;
                                    _6470 = _6707;
                                    break;
                                } while(false);
                                if (_6501_ladder_break)
                                {
                                    break;
                                }
                                _6471++;
                                continue;
                            }
                            if (_6467)
                            {
                                break;
                            }
                            _6467 = true;
                            _6468 = false;
                            break;
                        } while(false);
                        if (_6468)
                        {
                            vec3 _6323 = normalize(_6293);
                            _16400 = _6323;
                            _16387 = _6323;
                            _16388 = _16401;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16401 = true;
                            vec3 _6857;
                            do
                            {
                                vec3 _6861 = _5190 - SceneWater_1.gWaterFarProbe.xyz;
                                float _6862 = dot(_6861, _4933);
                                float _6865 = dot(_6861, _6861) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_6865 >= 0.0)
                                {
                                    _6857 = _4933;
                                    break;
                                }
                                _6857 = normalize(_6861 + (_4933 * ((-_6862) + sqrt(max((_6862 * _6862) - _6865, 0.0)))));
                                break;
                            } while(false);
                            _16400 = _6857;
                        }
                        _16387 = _16400;
                        _16388 = _16401;
                        break;
                    } while(false);
                    vec3 _6885 = vec3(_16387.xzy);
                    float _6900 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _6902;
                    do
                    {
                        if (_16388)
                        {
                            _6902 = textureLod(tex14, _6885, _6900);
                            break;
                        }
                        _6902 = textureLod(tex10, _6885, _6900);
                        break;
                    } while(false);
                    vec3 _4934;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _6922 = vec2(max(_5498, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16360 = _4933;
                        vec3 _16361 = _4966;
                        vec2 _16364 = _6922 * _6922;
                        vec3 _6929 = _4966 - (_4933 * dot(_4966, _4933));
                        float _6930 = length(_6929);
                        vec3 _6917;
                        if (_6930 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_4933.z) < 0.89999997615814208984375)
                            {
                                _6917 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _6917 = vec3(1.0, 0.0, 0.0);
                            }
                            _6917 = normalize(cross(cross(_4933, _6917), _4933));
                        }
                        else
                        {
                            _6917 = _6929 / vec3(_6930);
                        }
                        vec3 _6951 = cross(_4933, _6917);
                        int _4935 = 0;
                        _4934 = _6902.xyz;
                        vec3 _6961;
                        bool _6962;
                        vec3 _6963;
                        for (;;)
                        {
                            if (!(_4935 < 32))
                            {
                                break;
                            }
                            if (_4935 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _6968 = SceneWater_1.gWaterLights.data[_4935].xyz - _5190;
                                float _6969 = length(_6968);
                                if (_6969 < 0.00999999977648258209228515625)
                                {
                                    _6961 = vec3(0.0);
                                    break;
                                }
                                vec3 _6974 = _6968 / vec3(_6969);
                                float _6976 = dot(_6974, _16360);
                                float _6980 = clamp(dot(_6974, _16361) * 20.0, 0.0, 1.0);
                                if (_6976 < 0.001000000047497451305389404296875)
                                {
                                    _6962 = true;
                                }
                                else
                                {
                                    _6962 = _6980 <= 0.0;
                                }
                                if (_6962)
                                {
                                    _6961 = vec3(0.0);
                                    break;
                                }
                                float _6992 = atan(SceneWater_1.gWaterLights.data[_4935].w / max(_6969, 5.0));
                                float _6993 = _6992 * _6992;
                                vec2 _6996 = _16364 + vec2(_6993);
                                vec2 _7003 = vec2(dot(_6974, _6951), dot(_6974, _6917)) / vec2(_6976);
                                float _7004 = _7003.x;
                                float _7006 = _6996.x;
                                float _7009 = _7003.y;
                                float _7011 = _6996.y;
                                float _7013 = (1.0 + ((_7004 * _7004) / _7006)) + ((_7009 * _7009) / _7011);
                                vec3 _7024 = SceneWater_1.gWaterLightColors.data[_4935].xyz * ((_6993 * _6980) / (((((sqrt(_7006 * _7011) * _7013) * _7013) * _6976) * _6976) * _6976));
                                if (max(_7024.x, max(_7024.y, _7024.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _6961 = vec3(0.0);
                                    break;
                                }
                                vec3 _7033 = SceneWater_1.gWaterLights.data[_4935].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _7034 = length(_7033);
                                if (_7034 > 0.00999999977648258209228515625)
                                {
                                    _6963 = _7024 * clamp(((textureLod(tex10, vec3((_7033 / vec3(_7034)).xzy), 0.0).w - _7034) / max(SceneWater_1.gWaterLightColors.data[_4935].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _6963 = _7024;
                                }
                                _6961 = _6963;
                                break;
                            } while(false);
                            _4935++;
                            _4934 += _6961;
                            continue;
                        }
                    }
                    else
                    {
                        _4934 = _6902.xyz;
                    }
                    vec4 _7081;
                    do
                    {
                        if (_16424 <= 0.0)
                        {
                            _7081 = vec4(0.0);
                            break;
                        }
                        float _7098 = ((_5498 * SceneWater_1.gWaterSsr.fade.y) * _16423) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16422, 0.0500000007450580596923828125)));
                        vec3 _7082;
                        if (false)
                        {
                            float _7114 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _7123 = clamp(log2(max(max(_7098, _7098 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _7083 = 0;
                            _7082 = vec3(0.0);
                            vec3 _7380;
                            float _7535;
                            float _7552;
                            float _7569;
                            for (;;)
                            {
                                if (!(_7083 < 4))
                                {
                                    break;
                                }
                                vec2 _7144 = vec2(_16421.x, clamp(_16421.y + ((((float(_7083) + _5605) * 0.5) - 1.0) * _7098), SceneWater_1.gWaterSsr.viewport.y, _7114));
                                _7379 = false;
                                do
                                {
                                    float _7393 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16422, 0.0500000007450580596923828125)));
                                    vec2 _7396 = _7144 / SceneWater_1.gWaterSsr.target.xy;
                                    int _7381 = 0;
                                    float _7382 = _7123;
                                    float _7383 = 1.0;
                                    vec3 _7384 = vec3(0.0);
                                    vec2 _7398 = _7144 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_7381 < 8))
                                        {
                                            break;
                                        }
                                        if (_7382 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _7412 = _7382;
                                        vec4 _7413 = textureLod(tex11, _7396, _7412);
                                        float _7540 = (0.25 + (0.0500000007450580596923828125 * _16422)) + (exp2(_7412) * _7393);
                                        float _7542 = abs(_7413.w - _16422);
                                        if (_7542 < (2.0 * _7540))
                                        {
                                            _7535 = clamp(2.0 - (_7542 / _7540), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7535 = 0.0;
                                        }
                                        float _7420 = _7383;
                                        float _7421 = _7535 * _7420;
                                        vec3 _7425 = _7384 + (_7413.xyz * _7421);
                                        float _7427 = _7420 - _7421;
                                        if (_7427 <= 0.001000000047497451305389404296875)
                                        {
                                            _7379 = true;
                                            _7380 = _7425;
                                            break;
                                        }
                                        _7381++;
                                        _7382 -= 1.0;
                                        _7383 = _7427;
                                        _7384 = _7425;
                                        continue;
                                    }
                                    if (_7379)
                                    {
                                        break;
                                    }
                                    vec4 _7442 = textureLod(tex11, _7396, 0.0);
                                    vec4 _7385 = _7442;
                                    float _7557 = (0.25 + (0.0500000007450580596923828125 * _16422)) + _7393;
                                    float _7559 = abs(_7442.w - _16422);
                                    if (_7559 < (2.0 * _7557))
                                    {
                                        _7552 = clamp(2.0 - (_7559 / _7557), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7552 = 0.0;
                                    }
                                    if (_7552 < 1.0)
                                    {
                                        vec2 _7448 = floor(_7398);
                                        vec2 _7449 = _7398 - _7448;
                                        int _7386 = 0;
                                        vec3 _7388 = vec3(0.0);
                                        float _7387 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7386 < 4))
                                            {
                                                break;
                                            }
                                            int _7458 = _7386;
                                            vec2 _7464 = vec2(float(_7458 & 1), float(_7458 >> 1));
                                            vec2 _7467 = (_7448 + _7464) + vec2(0.5);
                                            vec4 _7475 = texelFetch(tex11, ivec2(int(_7467.x), int(_7467.y)), 0);
                                            vec2 _7479 = mix(vec2(1.0) - _7449, _7449, _7464);
                                            float _7574 = (0.25 + (0.0500000007450580596923828125 * _16422)) + _7393;
                                            float _7576 = abs(_7475.w - _16422);
                                            if (_7576 < (2.0 * _7574))
                                            {
                                                _7569 = clamp(2.0 - (_7576 / _7574), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _7569 = 0.0;
                                            }
                                            float _7485 = (_7479.x * _7479.y) * _7569;
                                            _7386++;
                                            _7388 += (_7475.xyz * _7485);
                                            _7387 += _7485;
                                            continue;
                                        }
                                        if (_7387 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _7505 = _7385;
                                            vec3 _7508 = mix(_7388 / vec3(_7387), _7505.xyz, vec3(_7552));
                                            vec4 _16725 = _7505;
                                            _16725.x = _7508.x;
                                            _16725.y = _7508.y;
                                            _16725.z = _7508.z;
                                            _7385 = _16725;
                                        }
                                    }
                                    _7379 = true;
                                    _7380 = _7384 + (_7385.xyz * _7383);
                                    break;
                                } while(false);
                                _7083++;
                                _7082 += _7380;
                                continue;
                            }
                            _7082 *= vec3(0.25);
                        }
                        else
                        {
                            _7172 = false;
                            vec3 _7173;
                            do
                            {
                                float _7186 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16422, 0.0500000007450580596923828125)));
                                vec2 _7189 = _16421 / SceneWater_1.gWaterSsr.target.xy;
                                int _7174 = 0;
                                float _7175 = clamp(log2(max(_7098, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _7176 = 1.0;
                                vec3 _7177 = vec3(0.0);
                                vec2 _7191 = _16421 - vec2(0.5);
                                float _7328;
                                for (;;)
                                {
                                    if (!(_7174 < 8))
                                    {
                                        break;
                                    }
                                    if (_7175 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _7205 = _7175;
                                    vec4 _7206 = textureLod(tex11, _7189, _7205);
                                    float _7333 = (0.25 + (0.0500000007450580596923828125 * _16422)) + (exp2(_7205) * _7186);
                                    float _7335 = abs(_7206.w - _16422);
                                    if (_7335 < (2.0 * _7333))
                                    {
                                        _7328 = clamp(2.0 - (_7335 / _7333), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7328 = 0.0;
                                    }
                                    float _7213 = _7176;
                                    float _7214 = _7328 * _7213;
                                    vec3 _7218 = _7177 + (_7206.xyz * _7214);
                                    float _7220 = _7213 - _7214;
                                    if (_7220 <= 0.001000000047497451305389404296875)
                                    {
                                        _7172 = true;
                                        _7173 = _7218;
                                        break;
                                    }
                                    _7174++;
                                    _7175 -= 1.0;
                                    _7176 = _7220;
                                    _7177 = _7218;
                                    continue;
                                }
                                if (_7172)
                                {
                                    break;
                                }
                                vec4 _7235 = textureLod(tex11, _7189, 0.0);
                                vec4 _7178 = _7235;
                                float _7350 = (0.25 + (0.0500000007450580596923828125 * _16422)) + _7186;
                                float _7352 = abs(_7235.w - _16422);
                                float _7345;
                                if (_7352 < (2.0 * _7350))
                                {
                                    _7345 = clamp(2.0 - (_7352 / _7350), 0.0, 1.0);
                                }
                                else
                                {
                                    _7345 = 0.0;
                                }
                                if (_7345 < 1.0)
                                {
                                    vec2 _7241 = floor(_7191);
                                    vec2 _7242 = _7191 - _7241;
                                    int _7179 = 0;
                                    vec3 _7181 = vec3(0.0);
                                    float _7180 = 0.0;
                                    float _7362;
                                    for (;;)
                                    {
                                        if (!(_7179 < 4))
                                        {
                                            break;
                                        }
                                        int _7251 = _7179;
                                        vec2 _7257 = vec2(float(_7251 & 1), float(_7251 >> 1));
                                        vec2 _7260 = (_7241 + _7257) + vec2(0.5);
                                        vec4 _7268 = texelFetch(tex11, ivec2(int(_7260.x), int(_7260.y)), 0);
                                        vec2 _7272 = mix(vec2(1.0) - _7242, _7242, _7257);
                                        float _7367 = (0.25 + (0.0500000007450580596923828125 * _16422)) + _7186;
                                        float _7369 = abs(_7268.w - _16422);
                                        if (_7369 < (2.0 * _7367))
                                        {
                                            _7362 = clamp(2.0 - (_7369 / _7367), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _7362 = 0.0;
                                        }
                                        float _7278 = (_7272.x * _7272.y) * _7362;
                                        _7179++;
                                        _7181 += (_7268.xyz * _7278);
                                        _7180 += _7278;
                                        continue;
                                    }
                                    if (_7180 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _7298 = _7178;
                                        vec3 _7301 = mix(_7181 / vec3(_7180), _7298.xyz, vec3(_7345));
                                        vec4 _16719 = _7298;
                                        _16719.x = _7301.x;
                                        _16719.y = _7301.y;
                                        _16719.z = _7301.z;
                                        _7178 = _16719;
                                    }
                                }
                                _7172 = true;
                                _7173 = _7177 + (_7178.xyz * _7176);
                                break;
                            } while(false);
                            _7082 = _7173;
                        }
                        _7081 = vec4(_7082, _16424);
                        break;
                    } while(false);
                    vec3 _7605;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _7605 = _7081.xyz * _7081.w;
                            break;
                        }
                        _7605 = mix(_4934, _7081.xyz, vec3(_7081.w));
                        break;
                    } while(false);
                    float _5097 = 1.0 - clamp(dot(_4987, _4958), 0.0, 1.0);
                    float _5098 = _5097 * _5097;
                    float _4936;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _4936 = 1.0;
                    }
                    else
                    {
                        _4936 = _3933.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _5098) * _5098) * _5097), SceneWater_1.gWaterParams.y);
                    }
                    _3936 = max(_7605 - vec3(1.0), vec3(0.0)) * _4936;
                    vec3 _7661 = clamp(_7605, vec3(0.0), vec3(1.0));
                    vec3 _7629 = _7661 * 12.9200000762939453125;
                    vec3 _7633 = (pow(_7661, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _7623;
                    if (_7661.x <= 0.003130800090730190277099609375)
                    {
                        _7623 = _7629.x;
                    }
                    else
                    {
                        _7623 = _7633.x;
                    }
                    float _7624;
                    if (_7661.y <= 0.003130800090730190277099609375)
                    {
                        _7624 = _7629.y;
                    }
                    else
                    {
                        _7624 = _7633.y;
                    }
                    float _7625;
                    if (_7661.z <= 0.003130800090730190277099609375)
                    {
                        _7625 = _7629.z;
                    }
                    else
                    {
                        _7625 = _7633.z;
                    }
                    _3933 = vec4(vec3(_7623, _7624, _7625), _4936);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_4713 == 2)
                {
                    vec3 _7662;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _7662 = vNormal.xyz;
                    }
                    else
                    {
                        _7662 = _3949;
                    }
                    if (dot(_7662, vView.xyz) > 0.0)
                    {
                        _7662 = -_7662;
                    }
                    vec3 _7866 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7902 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7906 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7910 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _7911 = cross(_7906, _7910);
                    vec3 _7920 = vec3(dot(_7866, _7911), dot(_7866, cross(_7910, _7902)), dot(_7866, cross(_7902, _7906))) / vec3(dot(_7902, _7911));
                    vec3 _7687 = -vView.xyz;
                    vec3 _8011 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8015 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8019 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8020 = cross(_8015, _8019);
                    vec3 _7689 = normalize(vec3(dot(_7687, _8020), dot(_7687, cross(_8019, _8011)), dot(_7687, cross(_8011, _8015))) / vec3(dot(_8011, _8020)));
                    vec3 _8120 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8124 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8128 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _8129 = cross(_8124, _8128);
                    vec3 _7692 = normalize(vec3(dot(_7662, _8129), dot(_7662, cross(_8128, _8120)), dot(_7662, cross(_8120, _8124))) / vec3(dot(_8120, _8129)));
                    vec3 _7697 = normalize(vec3(_7692.xy * 0.00999999977648258209228515625, _7692.z));
                    vec3 _7663;
                    if (abs(_7697.z) < 0.89999997615814208984375)
                    {
                        _7663 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _7663 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _7706 = normalize(cross(_7663, _7697));
                    vec2 _7710 = _4699 * SceneWater_1.gWaterParams.x;
                    vec3 _7718 = normalize((_7697 + (_7706 * _7710.x)) + (cross(_7697, _7706) * _7710.y));
                    vec3 _7720 = reflect(-_7689, _7718);
                    float _7721 = dot(_7720, _7697);
                    vec3 _7664;
                    if (_7721 < 0.0)
                    {
                        _7664 = normalize(_7720 - (_7697 * (2.0 * _7721)));
                    }
                    else
                    {
                        _7664 = _7720;
                    }
                    float _8228 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _8249 = vec4(_7920, 1.0);
                    vec3 _8257 = vec3(dot(_8249, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_8249, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_8249, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _8296 = _8257 + (vec3(dot(_7697, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7697, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7697, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_8257.z))));
                    vec3 _7745 = normalize(vec3(dot(_7664, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_7664, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_7664, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _8334 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _16163;
                    float _16164;
                    float _16165;
                    float _16166;
                    float _16167;
                    do
                    {
                        vec2 _16199 = vec2(0.0);
                        float _16200 = 0.0;
                        float _16201 = 0.0;
                        float _16202 = 0.0;
                        float _16203 = 0.0;
                        bool _8356;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _8356 = true;
                        }
                        else
                        {
                            _8356 = _8228 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_8356)
                        {
                            _8356 = true;
                        }
                        else
                        {
                            _8356 = _8296.z <= 0.0500000007450580596923828125;
                        }
                        if (_8356)
                        {
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            _16166 = _16202;
                            _16167 = _16203;
                            break;
                        }
                        float _8411 = _7745.z;
                        float _8357;
                        if (_8411 < 0.0)
                        {
                            _8357 = min(SceneWater_1.gWaterSsr.params.z, (_8296.z - 0.0500000007450580596923828125) / (-_8411));
                        }
                        else
                        {
                            _8357 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_8357 <= 0.0)
                        {
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            _16166 = _16202;
                            _16167 = _16203;
                            break;
                        }
                        vec3 _8428 = _8296 + (_7745 * _8357);
                        float _8717 = _8296.z;
                        vec3 _8738 = vec3((((vec2(((_8296.x * SceneWater_1.gWaterSsr.projection.x) / _8717) + SceneWater_1.gWaterSsr.projection.z, -(((_8296.y * SceneWater_1.gWaterSsr.projection.y) / _8717) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8717);
                        float _8745 = _8428.z;
                        vec3 _8766 = vec3((((vec2(((_8428.x * SceneWater_1.gWaterSsr.projection.x) / _8745) + SceneWater_1.gWaterSsr.projection.z, -(((_8428.y * SceneWater_1.gWaterSsr.projection.y) / _8745) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _8745);
                        vec2 _8438 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _8440 = _8738.xy;
                        vec2 _8441 = _8766.xy - _8440;
                        float _8442 = length(_8441);
                        float _8770 = _8441.x;
                        float _8767;
                        if (_8770 > 0.0)
                        {
                            _8767 = min(1.0, (_8438.x - _8738.x) / _8770);
                        }
                        else
                        {
                            if (_8770 < 0.0)
                            {
                                _8767 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _8738.x) / _8770);
                            }
                            else
                            {
                                _8767 = 1.0;
                            }
                        }
                        float _8789 = _8441.y;
                        if (_8789 > 0.0)
                        {
                            _8767 = min(_8767, (_8438.y - _8738.y) / _8789);
                        }
                        else
                        {
                            if (_8789 < 0.0)
                            {
                                _8767 = min(_8767, (SceneWater_1.gWaterSsr.viewport.y - _8738.y) / _8789);
                            }
                        }
                        float _8810 = max(_8767, 0.0);
                        if ((_8442 * _8810) < 1.5)
                        {
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            _16166 = _16202;
                            _16167 = _16203;
                            break;
                        }
                        int _8451 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _8360 = -1.0;
                        _8356 = true;
                        bool _8358 = false;
                        float _8361 = _8296.z;
                        float _8362 = 0.0;
                        bool _8359 = true;
                        float _8363 = 0.0;
                        int _8364 = 0;
                        int _8365 = 0;
                        float _8453 = _8738.z;
                        float _8458 = float(_8451);
                        float _8462 = _8766.z - _8453;
                        float _8366;
                        float _8367;
                        bool _8368;
                        bool _8369;
                        bool _8370;
                        bool _8371;
                        bool _8372;
                        bool _8373;
                        bool _8374;
                        bool _8378;
                        float _8379;
                        float _8380;
                        for (;;)
                        {
                            if (!(_8364 < 128))
                            {
                                _8366 = -1.0;
                                break;
                            }
                            if (_8365 >= _8451)
                            {
                                _8366 = -1.0;
                                break;
                            }
                            float _8481 = (((float(_8365) + 1.0) - _8334) / _8458) * _8810;
                            float _8483 = 1.0 / mix(_8453, _8766.z, _8481);
                            float _8486 = (_8360 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_8356)
                            {
                                _8368 = !_8358;
                            }
                            else
                            {
                                _8368 = false;
                            }
                            if (_8368)
                            {
                                _8369 = _8360 > 0.0;
                            }
                            else
                            {
                                _8369 = false;
                            }
                            if (_8369)
                            {
                                _8370 = _8361 < _8486;
                            }
                            else
                            {
                                _8370 = false;
                            }
                            if (_8370)
                            {
                                _8371 = _8486 < _8483;
                            }
                            else
                            {
                                _8371 = false;
                            }
                            if (_8371)
                            {
                                float _8516 = ((1.0 / _8486) - _8453) / _8462;
                                if (_8516 > _8362)
                                {
                                    _8372 = _8516 < _8481;
                                }
                                else
                                {
                                    _8372 = false;
                                }
                                if (_8372)
                                {
                                    _8366 = _8516;
                                    _8367 = _8486;
                                }
                                else
                                {
                                    _8366 = _8481;
                                    _8367 = _8483;
                                }
                            }
                            else
                            {
                                _8372 = _8371;
                                _8366 = _8481;
                                _8367 = _8483;
                            }
                            if (!_8372)
                            {
                                _8365++;
                            }
                            if ((_8366 * _8442) >= 1.5)
                            {
                                float _8538 = _8366;
                                vec2 _8540 = mix(_8440, _8766.xy, vec2(_8538));
                                vec4 _8820 = texelFetch(tex11, ivec2(int(_8540.x), int(_8540.y)), 0);
                                float _8822 = _8820.w;
                                float _8543 = _8367 - _8822;
                                if (_8543 > 0.0)
                                {
                                    _8373 = _8356;
                                }
                                else
                                {
                                    _8373 = false;
                                }
                                if (_8373)
                                {
                                    _8374 = _8543 < (SceneWater_1.gWaterSsr.params.y + abs(_8367 - _8361));
                                }
                                else
                                {
                                    _8374 = false;
                                }
                                if (_8374)
                                {
                                    float _8375 = _8362;
                                    float _8376 = _8366;
                                    int _8377 = 0;
                                    for (;;)
                                    {
                                        if (!(_8377 < 5))
                                        {
                                            break;
                                        }
                                        float _8574 = (_8375 + _8376) * 0.5;
                                        vec2 _8578 = mix(_8440, _8766.xy, vec2(_8574));
                                        if ((1.0 / mix(_8453, _8766.z, _8574)) > texelFetch(tex11, ivec2(int(_8578.x), int(_8578.y)), 0).w)
                                        {
                                            _8379 = _8375;
                                            _8380 = _8574;
                                        }
                                        else
                                        {
                                            _8379 = _8574;
                                            _8380 = _8376;
                                        }
                                        _8375 = _8379;
                                        _8376 = _8380;
                                        _8377++;
                                        continue;
                                    }
                                    float _8596 = 1.0 / mix(_8453, _8766.z, _8375);
                                    float _8599 = 1.0 / mix(_8453, _8766.z, _8376);
                                    vec2 _8604 = mix(_8440, _8766.xy, vec2(_8376));
                                    if ((_8599 - texelFetch(tex11, ivec2(int(_8604.x), int(_8604.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_8599 - _8596)))
                                    {
                                        vec2 _8850 = mix(_8440, _8766.xy, vec2(_8375)) - vec2(0.5);
                                        vec2 _8851 = floor(_8850);
                                        vec2 _8852 = _8850 - _8851;
                                        vec2 _8854 = _8851 + vec2(0.5);
                                        vec2 _8856 = _8851 + vec2(1.5, 0.5);
                                        float _8858 = _8852.x;
                                        vec2 _8860 = _8851 + vec2(0.5, 1.5);
                                        vec2 _8862 = _8851 + vec2(1.5);
                                        float _8614 = _8596 - mix(mix(texelFetch(tex11, ivec2(int(_8854.x), int(_8854.y)), 0).w, texelFetch(tex11, ivec2(int(_8856.x), int(_8856.y)), 0).w, _8858), mix(texelFetch(tex11, ivec2(int(_8860.x), int(_8860.y)), 0).w, texelFetch(tex11, ivec2(int(_8862.x), int(_8862.y)), 0).w, _8858), _8852.y);
                                        vec2 _8918 = mix(_8440, _8766.xy, vec2(_8376)) - vec2(0.5);
                                        vec2 _8919 = floor(_8918);
                                        vec2 _8920 = _8918 - _8919;
                                        vec2 _8922 = _8919 + vec2(0.5);
                                        vec2 _8924 = _8919 + vec2(1.5, 0.5);
                                        float _8926 = _8920.x;
                                        vec2 _8928 = _8919 + vec2(0.5, 1.5);
                                        vec2 _8930 = _8919 + vec2(1.5);
                                        float _8619 = _8599 - mix(mix(texelFetch(tex11, ivec2(int(_8922.x), int(_8922.y)), 0).w, texelFetch(tex11, ivec2(int(_8924.x), int(_8924.y)), 0).w, _8926), mix(texelFetch(tex11, ivec2(int(_8928.x), int(_8928.y)), 0).w, texelFetch(tex11, ivec2(int(_8930.x), int(_8930.y)), 0).w, _8926), _8920.y);
                                        if (_8619 > _8614)
                                        {
                                            _8360 = max(_8375 + ((_8376 - _8375) * clamp((-_8614) / (_8619 - _8614), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _8360 = _8376;
                                        }
                                        _8366 = _8360;
                                        break;
                                    }
                                }
                                bool _8639 = _8543 <= 0.0;
                                if (_8359)
                                {
                                    _8378 = _8639;
                                }
                                else
                                {
                                    _8378 = false;
                                }
                                _8359 = _8378;
                                _8360 = _8822;
                                _8356 = _8639;
                            }
                            if (_8359)
                            {
                                _8363 = _8366;
                            }
                            _8358 = _8372;
                            _8361 = _8367;
                            _8362 = _8366;
                            _8364++;
                            continue;
                        }
                        if (_8366 < 0.0)
                        {
                            float _8989 = _8296.z;
                            float _8990 = _8428.z - _8989;
                            float _8983;
                            if (abs(_8990) > 9.9999997473787516355514526367188e-05)
                            {
                                _8983 = clamp(((1.0 / mix(_8453, _8766.z, _8363)) - _8989) / _8990, 0.0, 1.0);
                            }
                            else
                            {
                                _8983 = _8363;
                            }
                            float _9000 = _8983 * _8357;
                            _16203 = _9000;
                            _16163 = _16199;
                            _16164 = _16200;
                            _16165 = _16201;
                            _16166 = _16202;
                            _16167 = _9000;
                            break;
                        }
                        vec2 _16228 = mix(_8440, _8766.xy, vec2(_8366));
                        float _16229 = 1.0 / mix(_8453, _8766.z, _8366);
                        float _9007 = _8296.z;
                        float _9008 = _8428.z - _9007;
                        float _9001;
                        if (abs(_9008) > 9.9999997473787516355514526367188e-05)
                        {
                            _9001 = clamp(((1.0 / mix(_8453, _8766.z, _8366)) - _9007) / _9008, 0.0, 1.0);
                        }
                        else
                        {
                            _9001 = _8366;
                        }
                        float _9018 = _9001 * _8357;
                        float _16230 = _9018;
                        float _16232 = _9018;
                        vec2 _8685 = min(_16228 - SceneWater_1.gWaterSsr.viewport.xy, _8438 - _16228) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _8367 = clamp(min(_8685.x, _8685.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _8367 = 1.0;
                        }
                        _16163 = _16228;
                        _16164 = _16229;
                        _16165 = _16230;
                        _16166 = ((_8367 * clamp((_8411 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_16230 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _8228));
                        _16167 = _16232;
                        break;
                    } while(false);
                    vec3 _16129;
                    bool _16130;
                    do
                    {
                        vec3 _16142 = _7664;
                        bool _16143 = false;
                        if (_16165 > 0.0)
                        {
                            vec3 _9032 = (_7920 + (_7664 * _16165)) - SceneWater_1.gWaterProbe.xyz;
                            float _9033 = length(_9032);
                            if (_9033 > 0.5)
                            {
                                vec3 _9037 = _9032 / vec3(_9033);
                                _16142 = _9037;
                                _16129 = _9037;
                                _16130 = _16143;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _9065;
                            do
                            {
                                vec3 _9066 = _7920;
                                int _9075 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_9075 == 1)
                                {
                                    vec3 _9085 = _9066;
                                    vec2 _9091 = abs(_9085.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _9096 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_9091.x, _9091.y));
                                    if (_9096 <= 0.0)
                                    {
                                        _9065 = _7664;
                                        break;
                                    }
                                    vec3 _9101 = _9066;
                                    _9101.z = clamp(_9101.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _9066 = _9101;
                                    float _9067;
                                    if (abs(_7664.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9067 = _7664.x;
                                    }
                                    else
                                    {
                                        _9067 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9068;
                                    if (abs(_7664.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9068 = _7664.y;
                                    }
                                    else
                                    {
                                        _9068 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9069;
                                    if (abs(_7664.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _9069 = _7664.z;
                                    }
                                    else
                                    {
                                        _9069 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _9126 = _9067;
                                    vec3 _9129 = vec3(_9126, _9068, _9069);
                                    vec3 _9136 = max((SceneWater_1.gWaterBoxMax.xyz - _9066) / _9129, (SceneWater_1.gWaterBoxMin.xyz - _9066) / _9129);
                                    float _9141 = min(_9136.x, min(_9136.y, _9136.z));
                                    if (_9141 <= 0.0)
                                    {
                                        _9065 = _7664;
                                        break;
                                    }
                                    vec3 _9149 = normalize((_9066 + (_7664 * _9141)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_7664.z > 0.0)
                                    {
                                        _9067 = _9096 * clamp((_9149.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9067 = _9096;
                                    }
                                    _9065 = normalize(mix(_7664, _9149, vec3(_9067)));
                                    break;
                                }
                                if (_9075 == 2)
                                {
                                    vec3 _9173;
                                    do
                                    {
                                        vec3 _9177 = _9066 - SceneWater_1.gWaterProbe.xyz;
                                        float _9178 = dot(_9177, _7664);
                                        float _9181 = dot(_9177, _9177) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_9181 >= 0.0)
                                        {
                                            _9173 = _7664;
                                            break;
                                        }
                                        _9173 = normalize(_9177 + (_7664 * ((-_9178) + sqrt(max((_9178 * _9178) - _9181, 0.0)))));
                                        break;
                                    } while(false);
                                    _9065 = _9173;
                                    break;
                                }
                                _9065 = _7664;
                                break;
                            } while(false);
                            _16142 = _9065;
                            _16129 = _9065;
                            _16130 = _16143;
                            break;
                        }
                        _9196 = false;
                        vec3 _9022;
                        bool _9197;
                        do
                        {
                            _9022 = _7664;
                            float _9347 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _9211 = _7920 - SceneWater_1.gWaterProbe.xyz;
                            float _9213 = max(length(_9211), 0.5);
                            float _9198;
                            if (length(_9211) > 0.5)
                            {
                                _9198 = length(_9211) - textureLod(tex10, vec3(_9211.xzy), 0.0).w;
                            }
                            else
                            {
                                _9198 = -1.0;
                            }
                            float _9199;
                            if (_16167 > 0.0)
                            {
                                vec3 _9225 = _9211 + (_7664 * _16167);
                                vec3 _9378 = vec3(_9225.xzy);
                                vec3 _9380;
                                do
                                {
                                    vec3 _9384 = abs(_9378);
                                    float _9385 = _9384.x;
                                    float _9386 = _9384.y;
                                    float _9389 = max(_9385, max(_9386, _9384.z));
                                    vec3 _9391 = _9378 / vec3(_9389);
                                    vec3 _9406 = (((min(floor(((_9391 * 0.5) + vec3(0.5)) * _9347), vec3(_9347 - 1.0)) + vec3(0.5)) / vec3(_9347)) * 2.0) - vec3(1.0);
                                    if (_9385 >= _9389)
                                    {
                                        _9380 = vec3(_9391.x, _9406.yz);
                                        break;
                                    }
                                    if (_9386 >= _9389)
                                    {
                                        _9380 = vec3(_9406.x, _9391.y, _9406.z);
                                        break;
                                    }
                                    _9380 = vec3(_9406.xy, _9391.z);
                                    break;
                                } while(false);
                                _9198 = _16167;
                                _9199 = length(_9225) - textureLod(tex10, _9380, 0.0).w;
                            }
                            else
                            {
                                float _9222 = _9198;
                                _9198 = 0.0;
                                _9199 = _9222;
                            }
                            int _9200 = 1;
                            bool _9201;
                            float _9206;
                            vec3 _9444;
                            vec3 _9508;
                            for (;;)
                            {
                                bool _9230_ladder_break = false;
                                do
                                {
                                    if (!(_9200 <= 12))
                                    {
                                        _9230_ladder_break = true;
                                        break;
                                    }
                                    float _9239 = float(_9200) * 0.07916666567325592041015625;
                                    float _9242 = (_9213 * _9239) / (1.0 - _9239);
                                    if (_9242 <= _9198)
                                    {
                                        break;
                                    }
                                    vec3 _9248 = _9211 + (_7664 * _9242);
                                    vec3 _9442 = vec3(_9248.xzy);
                                    do
                                    {
                                        vec3 _9448 = abs(_9442);
                                        float _9449 = _9448.x;
                                        float _9450 = _9448.y;
                                        float _9453 = max(_9449, max(_9450, _9448.z));
                                        vec3 _9455 = _9442 / vec3(_9453);
                                        vec3 _9470 = (((min(floor(((_9455 * 0.5) + vec3(0.5)) * _9347), vec3(_9347 - 1.0)) + vec3(0.5)) / vec3(_9347)) * 2.0) - vec3(1.0);
                                        if (_9449 >= _9453)
                                        {
                                            _9444 = vec3(_9455.x, _9470.yz);
                                            break;
                                        }
                                        if (_9450 >= _9453)
                                        {
                                            _9444 = vec3(_9470.x, _9455.y, _9470.z);
                                            break;
                                        }
                                        _9444 = vec3(_9470.xy, _9455.z);
                                        break;
                                    } while(false);
                                    float _9436 = length(_9248) - textureLod(tex10, _9444, 0.0).w;
                                    if (_9436 >= 0.0)
                                    {
                                        _9201 = _9199 < 0.0;
                                    }
                                    else
                                    {
                                        _9201 = false;
                                    }
                                    if (_9201)
                                    {
                                        float _9202 = _9198;
                                        float _9203 = _9242;
                                        float _9204 = _9436;
                                        int _9205 = 0;
                                        for (;;)
                                        {
                                            if (!(_9205 < 5))
                                            {
                                                break;
                                            }
                                            float _9268 = _9203;
                                            float _9270 = (_9202 + _9268) * 0.5;
                                            vec3 _9272 = _9211 + (_7664 * _9270);
                                            vec3 _9506 = vec3(_9272.xzy);
                                            do
                                            {
                                                vec3 _9512 = abs(_9506);
                                                float _9513 = _9512.x;
                                                float _9514 = _9512.y;
                                                float _9517 = max(_9513, max(_9514, _9512.z));
                                                vec3 _9519 = _9506 / vec3(_9517);
                                                vec3 _9534 = (((min(floor(((_9519 * 0.5) + vec3(0.5)) * _9347), vec3(_9347 - 1.0)) + vec3(0.5)) / vec3(_9347)) * 2.0) - vec3(1.0);
                                                if (_9513 >= _9517)
                                                {
                                                    _9508 = vec3(_9519.x, _9534.yz);
                                                    break;
                                                }
                                                if (_9514 >= _9517)
                                                {
                                                    _9508 = vec3(_9534.x, _9519.y, _9534.z);
                                                    break;
                                                }
                                                _9508 = vec3(_9534.xy, _9519.z);
                                                break;
                                            } while(false);
                                            float _9500 = length(_9272) - textureLod(tex10, _9508, 0.0).w;
                                            if (_9500 >= 0.0)
                                            {
                                                _9203 = _9270;
                                                _9204 = _9500;
                                            }
                                            else
                                            {
                                                _9202 = _9270;
                                            }
                                            _9205++;
                                            continue;
                                        }
                                        vec3 _9286 = _9211 + (_7664 * _9203);
                                        if (_9204 <= ((0.5 + ((length(_9286) * 12.0) / _9347)) + (_9203 - _9202)))
                                        {
                                            vec3 _9301 = _9211 + (_7664 * _9202);
                                            float _9563 = length(_9301) - textureLod(tex10, vec3(_9301.xzy), 0.0).w;
                                            float _9578 = length(_9286) - textureLod(tex10, vec3(_9286.xzy), 0.0).w;
                                            if (_9578 > _9563)
                                            {
                                                _9206 = max(_9202 + ((_9203 - _9202) * clamp((-_9563) / (_9578 - _9563), -1.0, 2.0)), 0.5 * _9203);
                                            }
                                            else
                                            {
                                                _9206 = _9203;
                                            }
                                            _9022 = _9211 + (_7664 * _9206);
                                            _9196 = true;
                                            _9197 = true;
                                            _9230_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _9198 = _9242;
                                    _9199 = _9436;
                                    break;
                                } while(false);
                                if (_9230_ladder_break)
                                {
                                    break;
                                }
                                _9200++;
                                continue;
                            }
                            if (_9196)
                            {
                                break;
                            }
                            _9196 = true;
                            _9197 = false;
                            break;
                        } while(false);
                        if (_9197)
                        {
                            vec3 _9052 = normalize(_9022);
                            _16142 = _9052;
                            _16129 = _9052;
                            _16130 = _16143;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _16143 = true;
                            vec3 _9586;
                            do
                            {
                                vec3 _9590 = _7920 - SceneWater_1.gWaterFarProbe.xyz;
                                float _9591 = dot(_9590, _7664);
                                float _9594 = dot(_9590, _9590) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_9594 >= 0.0)
                                {
                                    _9586 = _7664;
                                    break;
                                }
                                _9586 = normalize(_9590 + (_7664 * ((-_9591) + sqrt(max((_9591 * _9591) - _9594, 0.0)))));
                                break;
                            } while(false);
                            _16142 = _9586;
                        }
                        _16129 = _16142;
                        _16130 = _16143;
                        break;
                    } while(false);
                    vec3 _9614 = vec3(_16129.xzy);
                    float _9629 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _9631;
                    do
                    {
                        if (_16130)
                        {
                            _9631 = textureLod(tex14, _9614, _9629);
                            break;
                        }
                        _9631 = textureLod(tex10, _9614, _9629);
                        break;
                    } while(false);
                    vec3 _7665;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _9651 = vec2(max(_8228, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _16102 = _7664;
                        vec3 _16103 = _7697;
                        vec2 _16106 = _9651 * _9651;
                        vec3 _9658 = _7697 - (_7664 * dot(_7697, _7664));
                        float _9659 = length(_9658);
                        vec3 _9646;
                        if (_9659 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_7664.z) < 0.89999997615814208984375)
                            {
                                _9646 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _9646 = vec3(1.0, 0.0, 0.0);
                            }
                            _9646 = normalize(cross(cross(_7664, _9646), _7664));
                        }
                        else
                        {
                            _9646 = _9658 / vec3(_9659);
                        }
                        vec3 _9680 = cross(_7664, _9646);
                        int _7666 = 0;
                        _7665 = _9631.xyz;
                        vec3 _9690;
                        bool _9691;
                        vec3 _9692;
                        for (;;)
                        {
                            if (!(_7666 < 32))
                            {
                                break;
                            }
                            if (_7666 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _9697 = SceneWater_1.gWaterLights.data[_7666].xyz - _7920;
                                float _9698 = length(_9697);
                                if (_9698 < 0.00999999977648258209228515625)
                                {
                                    _9690 = vec3(0.0);
                                    break;
                                }
                                vec3 _9703 = _9697 / vec3(_9698);
                                float _9705 = dot(_9703, _16102);
                                float _9709 = clamp(dot(_9703, _16103) * 20.0, 0.0, 1.0);
                                if (_9705 < 0.001000000047497451305389404296875)
                                {
                                    _9691 = true;
                                }
                                else
                                {
                                    _9691 = _9709 <= 0.0;
                                }
                                if (_9691)
                                {
                                    _9690 = vec3(0.0);
                                    break;
                                }
                                float _9721 = atan(SceneWater_1.gWaterLights.data[_7666].w / max(_9698, 5.0));
                                float _9722 = _9721 * _9721;
                                vec2 _9725 = _16106 + vec2(_9722);
                                vec2 _9732 = vec2(dot(_9703, _9680), dot(_9703, _9646)) / vec2(_9705);
                                float _9733 = _9732.x;
                                float _9735 = _9725.x;
                                float _9738 = _9732.y;
                                float _9740 = _9725.y;
                                float _9742 = (1.0 + ((_9733 * _9733) / _9735)) + ((_9738 * _9738) / _9740);
                                vec3 _9753 = SceneWater_1.gWaterLightColors.data[_7666].xyz * ((_9722 * _9709) / (((((sqrt(_9735 * _9740) * _9742) * _9742) * _9705) * _9705) * _9705));
                                if (max(_9753.x, max(_9753.y, _9753.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _9690 = vec3(0.0);
                                    break;
                                }
                                vec3 _9762 = SceneWater_1.gWaterLights.data[_7666].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _9763 = length(_9762);
                                if (_9763 > 0.00999999977648258209228515625)
                                {
                                    _9692 = _9753 * clamp(((textureLod(tex10, vec3((_9762 / vec3(_9763)).xzy), 0.0).w - _9763) / max(SceneWater_1.gWaterLightColors.data[_7666].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _9692 = _9753;
                                }
                                _9690 = _9692;
                                break;
                            } while(false);
                            _7666++;
                            _7665 += _9690;
                            continue;
                        }
                    }
                    else
                    {
                        _7665 = _9631.xyz;
                    }
                    vec4 _9810;
                    do
                    {
                        if (_16166 <= 0.0)
                        {
                            _9810 = vec4(0.0);
                            break;
                        }
                        float _9827 = ((_8228 * SceneWater_1.gWaterSsr.fade.y) * _16165) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16164, 0.0500000007450580596923828125)));
                        vec3 _9811;
                        if (false)
                        {
                            float _9843 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _9852 = clamp(log2(max(max(_9827, _9827 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _9812 = 0;
                            _9811 = vec3(0.0);
                            vec3 _10109;
                            float _10264;
                            float _10281;
                            float _10298;
                            for (;;)
                            {
                                if (!(_9812 < 4))
                                {
                                    break;
                                }
                                vec2 _9873 = vec2(_16163.x, clamp(_16163.y + ((((float(_9812) + _8334) * 0.5) - 1.0) * _9827), SceneWater_1.gWaterSsr.viewport.y, _9843));
                                _10108 = false;
                                do
                                {
                                    float _10122 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16164, 0.0500000007450580596923828125)));
                                    vec2 _10125 = _9873 / SceneWater_1.gWaterSsr.target.xy;
                                    int _10110 = 0;
                                    float _10111 = _9852;
                                    float _10112 = 1.0;
                                    vec3 _10113 = vec3(0.0);
                                    vec2 _10127 = _9873 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_10110 < 8))
                                        {
                                            break;
                                        }
                                        if (_10111 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _10141 = _10111;
                                        vec4 _10142 = textureLod(tex11, _10125, _10141);
                                        float _10269 = (0.25 + (0.0500000007450580596923828125 * _16164)) + (exp2(_10141) * _10122);
                                        float _10271 = abs(_10142.w - _16164);
                                        if (_10271 < (2.0 * _10269))
                                        {
                                            _10264 = clamp(2.0 - (_10271 / _10269), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10264 = 0.0;
                                        }
                                        float _10149 = _10112;
                                        float _10150 = _10264 * _10149;
                                        vec3 _10154 = _10113 + (_10142.xyz * _10150);
                                        float _10156 = _10149 - _10150;
                                        if (_10156 <= 0.001000000047497451305389404296875)
                                        {
                                            _10108 = true;
                                            _10109 = _10154;
                                            break;
                                        }
                                        _10110++;
                                        _10111 -= 1.0;
                                        _10112 = _10156;
                                        _10113 = _10154;
                                        continue;
                                    }
                                    if (_10108)
                                    {
                                        break;
                                    }
                                    vec4 _10171 = textureLod(tex11, _10125, 0.0);
                                    vec4 _10114 = _10171;
                                    float _10286 = (0.25 + (0.0500000007450580596923828125 * _16164)) + _10122;
                                    float _10288 = abs(_10171.w - _16164);
                                    if (_10288 < (2.0 * _10286))
                                    {
                                        _10281 = clamp(2.0 - (_10288 / _10286), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10281 = 0.0;
                                    }
                                    if (_10281 < 1.0)
                                    {
                                        vec2 _10177 = floor(_10127);
                                        vec2 _10178 = _10127 - _10177;
                                        int _10115 = 0;
                                        vec3 _10117 = vec3(0.0);
                                        float _10116 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_10115 < 4))
                                            {
                                                break;
                                            }
                                            int _10187 = _10115;
                                            vec2 _10193 = vec2(float(_10187 & 1), float(_10187 >> 1));
                                            vec2 _10196 = (_10177 + _10193) + vec2(0.5);
                                            vec4 _10204 = texelFetch(tex11, ivec2(int(_10196.x), int(_10196.y)), 0);
                                            vec2 _10208 = mix(vec2(1.0) - _10178, _10178, _10193);
                                            float _10303 = (0.25 + (0.0500000007450580596923828125 * _16164)) + _10122;
                                            float _10305 = abs(_10204.w - _16164);
                                            if (_10305 < (2.0 * _10303))
                                            {
                                                _10298 = clamp(2.0 - (_10305 / _10303), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _10298 = 0.0;
                                            }
                                            float _10214 = (_10208.x * _10208.y) * _10298;
                                            _10115++;
                                            _10117 += (_10204.xyz * _10214);
                                            _10116 += _10214;
                                            continue;
                                        }
                                        if (_10116 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _10234 = _10114;
                                            vec3 _10237 = mix(_10117 / vec3(_10116), _10234.xyz, vec3(_10281));
                                            vec4 _16739 = _10234;
                                            _16739.x = _10237.x;
                                            _16739.y = _10237.y;
                                            _16739.z = _10237.z;
                                            _10114 = _16739;
                                        }
                                    }
                                    _10108 = true;
                                    _10109 = _10113 + (_10114.xyz * _10112);
                                    break;
                                } while(false);
                                _9812++;
                                _9811 += _10109;
                                continue;
                            }
                            _9811 *= vec3(0.25);
                        }
                        else
                        {
                            _9901 = false;
                            vec3 _9902;
                            do
                            {
                                float _9915 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_16164, 0.0500000007450580596923828125)));
                                vec2 _9918 = _16163 / SceneWater_1.gWaterSsr.target.xy;
                                int _9903 = 0;
                                float _9904 = clamp(log2(max(_9827, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _9905 = 1.0;
                                vec3 _9906 = vec3(0.0);
                                vec2 _9920 = _16163 - vec2(0.5);
                                float _10057;
                                for (;;)
                                {
                                    if (!(_9903 < 8))
                                    {
                                        break;
                                    }
                                    if (_9904 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _9934 = _9904;
                                    vec4 _9935 = textureLod(tex11, _9918, _9934);
                                    float _10062 = (0.25 + (0.0500000007450580596923828125 * _16164)) + (exp2(_9934) * _9915);
                                    float _10064 = abs(_9935.w - _16164);
                                    if (_10064 < (2.0 * _10062))
                                    {
                                        _10057 = clamp(2.0 - (_10064 / _10062), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10057 = 0.0;
                                    }
                                    float _9942 = _9905;
                                    float _9943 = _10057 * _9942;
                                    vec3 _9947 = _9906 + (_9935.xyz * _9943);
                                    float _9949 = _9942 - _9943;
                                    if (_9949 <= 0.001000000047497451305389404296875)
                                    {
                                        _9901 = true;
                                        _9902 = _9947;
                                        break;
                                    }
                                    _9903++;
                                    _9904 -= 1.0;
                                    _9905 = _9949;
                                    _9906 = _9947;
                                    continue;
                                }
                                if (_9901)
                                {
                                    break;
                                }
                                vec4 _9964 = textureLod(tex11, _9918, 0.0);
                                vec4 _9907 = _9964;
                                float _10079 = (0.25 + (0.0500000007450580596923828125 * _16164)) + _9915;
                                float _10081 = abs(_9964.w - _16164);
                                float _10074;
                                if (_10081 < (2.0 * _10079))
                                {
                                    _10074 = clamp(2.0 - (_10081 / _10079), 0.0, 1.0);
                                }
                                else
                                {
                                    _10074 = 0.0;
                                }
                                if (_10074 < 1.0)
                                {
                                    vec2 _9970 = floor(_9920);
                                    vec2 _9971 = _9920 - _9970;
                                    int _9908 = 0;
                                    vec3 _9910 = vec3(0.0);
                                    float _9909 = 0.0;
                                    float _10091;
                                    for (;;)
                                    {
                                        if (!(_9908 < 4))
                                        {
                                            break;
                                        }
                                        int _9980 = _9908;
                                        vec2 _9986 = vec2(float(_9980 & 1), float(_9980 >> 1));
                                        vec2 _9989 = (_9970 + _9986) + vec2(0.5);
                                        vec4 _9997 = texelFetch(tex11, ivec2(int(_9989.x), int(_9989.y)), 0);
                                        vec2 _10001 = mix(vec2(1.0) - _9971, _9971, _9986);
                                        float _10096 = (0.25 + (0.0500000007450580596923828125 * _16164)) + _9915;
                                        float _10098 = abs(_9997.w - _16164);
                                        if (_10098 < (2.0 * _10096))
                                        {
                                            _10091 = clamp(2.0 - (_10098 / _10096), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _10091 = 0.0;
                                        }
                                        float _10007 = (_10001.x * _10001.y) * _10091;
                                        _9908++;
                                        _9910 += (_9997.xyz * _10007);
                                        _9909 += _10007;
                                        continue;
                                    }
                                    if (_9909 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _10027 = _9907;
                                        vec3 _10030 = mix(_9910 / vec3(_9909), _10027.xyz, vec3(_10074));
                                        vec4 _16733 = _10027;
                                        _16733.x = _10030.x;
                                        _16733.y = _10030.y;
                                        _16733.z = _10030.z;
                                        _9907 = _16733;
                                    }
                                }
                                _9901 = true;
                                _9902 = _9906 + (_9907.xyz * _9905);
                                break;
                            } while(false);
                            _9811 = _9902;
                        }
                        _9810 = vec4(_9811, _16166);
                        break;
                    } while(false);
                    vec3 _10334;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _10334 = _9810.xyz * _9810.w;
                            break;
                        }
                        _10334 = mix(_7665, _9810.xyz, vec3(_9810.w));
                        break;
                    } while(false);
                    float _7828 = 1.0 - clamp(dot(_7718, _7689), 0.0, 1.0);
                    float _7829 = _7828 * _7828;
                    float _7667;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _7667 = 1.0;
                    }
                    else
                    {
                        _7667 = _3934.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _7829) * _7829) * _7828), SceneWater_1.gWaterParams.y);
                    }
                    _3936 = max(_10334 - vec3(1.0), vec3(0.0)) * _7667;
                    vec3 _10390 = clamp(_10334, vec3(0.0), vec3(1.0));
                    vec3 _10358 = _10390 * 12.9200000762939453125;
                    vec3 _10362 = (pow(_10390, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _10352;
                    if (_10390.x <= 0.003130800090730190277099609375)
                    {
                        _10352 = _10358.x;
                    }
                    else
                    {
                        _10352 = _10362.x;
                    }
                    float _10353;
                    if (_10390.y <= 0.003130800090730190277099609375)
                    {
                        _10353 = _10358.y;
                    }
                    else
                    {
                        _10353 = _10362.y;
                    }
                    float _10354;
                    if (_10390.z <= 0.003130800090730190277099609375)
                    {
                        _10354 = _10358.z;
                    }
                    else
                    {
                        _10354 = _10362.z;
                    }
                    _3934 = vec4(vec3(_10352, _10353, _10354), _7667);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_4713 == 3)
                {
                    vec3 _10391;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _10391 = vNormal.xyz;
                    }
                    else
                    {
                        _10391 = _3949;
                    }
                    if (dot(_10391, vView.xyz) > 0.0)
                    {
                        _10391 = -_10391;
                    }
                    vec3 _10595 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10631 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10635 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10639 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10640 = cross(_10635, _10639);
                    vec3 _10649 = vec3(dot(_10595, _10640), dot(_10595, cross(_10639, _10631)), dot(_10595, cross(_10631, _10635))) / vec3(dot(_10631, _10640));
                    vec3 _10416 = -vView.xyz;
                    vec3 _10740 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10744 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10748 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10749 = cross(_10744, _10748);
                    vec3 _10418 = normalize(vec3(dot(_10416, _10749), dot(_10416, cross(_10748, _10740)), dot(_10416, cross(_10740, _10744))) / vec3(dot(_10740, _10749)));
                    vec3 _10849 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10853 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10857 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _10858 = cross(_10853, _10857);
                    vec3 _10421 = normalize(vec3(dot(_10391, _10858), dot(_10391, cross(_10857, _10849)), dot(_10391, cross(_10849, _10853))) / vec3(dot(_10849, _10858)));
                    vec3 _10426 = normalize(vec3(_10421.xy * 0.00999999977648258209228515625, _10421.z));
                    vec3 _10392;
                    if (abs(_10426.z) < 0.89999997615814208984375)
                    {
                        _10392 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _10392 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _10435 = normalize(cross(_10392, _10426));
                    vec2 _10439 = _4700 * SceneWater_1.gWaterParams.x;
                    vec3 _10447 = normalize((_10426 + (_10435 * _10439.x)) + (cross(_10426, _10435) * _10439.y));
                    vec3 _10449 = reflect(-_10418, _10447);
                    float _10450 = dot(_10449, _10426);
                    vec3 _10393;
                    if (_10450 < 0.0)
                    {
                        _10393 = normalize(_10449 - (_10426 * (2.0 * _10450)));
                    }
                    else
                    {
                        _10393 = _10449;
                    }
                    float _10957 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _10978 = vec4(_10649, 1.0);
                    vec3 _10986 = vec3(dot(_10978, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_10978, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_10978, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _11025 = _10986 + (vec3(dot(_10426, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10426, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10426, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_10986.z))));
                    vec3 _10474 = normalize(vec3(dot(_10393, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_10393, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_10393, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _11063 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _15905;
                    float _15906;
                    float _15907;
                    float _15908;
                    float _15909;
                    do
                    {
                        vec2 _15941 = vec2(0.0);
                        float _15942 = 0.0;
                        float _15943 = 0.0;
                        float _15944 = 0.0;
                        float _15945 = 0.0;
                        bool _11085;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _11085 = true;
                        }
                        else
                        {
                            _11085 = _10957 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_11085)
                        {
                            _11085 = true;
                        }
                        else
                        {
                            _11085 = _11025.z <= 0.0500000007450580596923828125;
                        }
                        if (_11085)
                        {
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            _15908 = _15944;
                            _15909 = _15945;
                            break;
                        }
                        float _11140 = _10474.z;
                        float _11086;
                        if (_11140 < 0.0)
                        {
                            _11086 = min(SceneWater_1.gWaterSsr.params.z, (_11025.z - 0.0500000007450580596923828125) / (-_11140));
                        }
                        else
                        {
                            _11086 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_11086 <= 0.0)
                        {
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            _15908 = _15944;
                            _15909 = _15945;
                            break;
                        }
                        vec3 _11157 = _11025 + (_10474 * _11086);
                        float _11446 = _11025.z;
                        vec3 _11467 = vec3((((vec2(((_11025.x * SceneWater_1.gWaterSsr.projection.x) / _11446) + SceneWater_1.gWaterSsr.projection.z, -(((_11025.y * SceneWater_1.gWaterSsr.projection.y) / _11446) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11446);
                        float _11474 = _11157.z;
                        vec3 _11495 = vec3((((vec2(((_11157.x * SceneWater_1.gWaterSsr.projection.x) / _11474) + SceneWater_1.gWaterSsr.projection.z, -(((_11157.y * SceneWater_1.gWaterSsr.projection.y) / _11474) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _11474);
                        vec2 _11167 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _11169 = _11467.xy;
                        vec2 _11170 = _11495.xy - _11169;
                        float _11171 = length(_11170);
                        float _11499 = _11170.x;
                        float _11496;
                        if (_11499 > 0.0)
                        {
                            _11496 = min(1.0, (_11167.x - _11467.x) / _11499);
                        }
                        else
                        {
                            if (_11499 < 0.0)
                            {
                                _11496 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _11467.x) / _11499);
                            }
                            else
                            {
                                _11496 = 1.0;
                            }
                        }
                        float _11518 = _11170.y;
                        if (_11518 > 0.0)
                        {
                            _11496 = min(_11496, (_11167.y - _11467.y) / _11518);
                        }
                        else
                        {
                            if (_11518 < 0.0)
                            {
                                _11496 = min(_11496, (SceneWater_1.gWaterSsr.viewport.y - _11467.y) / _11518);
                            }
                        }
                        float _11539 = max(_11496, 0.0);
                        if ((_11171 * _11539) < 1.5)
                        {
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            _15908 = _15944;
                            _15909 = _15945;
                            break;
                        }
                        int _11180 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _11089 = -1.0;
                        _11085 = true;
                        bool _11087 = false;
                        float _11090 = _11025.z;
                        float _11091 = 0.0;
                        bool _11088 = true;
                        float _11092 = 0.0;
                        int _11093 = 0;
                        int _11094 = 0;
                        float _11182 = _11467.z;
                        float _11187 = float(_11180);
                        float _11191 = _11495.z - _11182;
                        float _11095;
                        float _11096;
                        bool _11097;
                        bool _11098;
                        bool _11099;
                        bool _11100;
                        bool _11101;
                        bool _11102;
                        bool _11103;
                        bool _11107;
                        float _11108;
                        float _11109;
                        for (;;)
                        {
                            if (!(_11093 < 128))
                            {
                                _11095 = -1.0;
                                break;
                            }
                            if (_11094 >= _11180)
                            {
                                _11095 = -1.0;
                                break;
                            }
                            float _11210 = (((float(_11094) + 1.0) - _11063) / _11187) * _11539;
                            float _11212 = 1.0 / mix(_11182, _11495.z, _11210);
                            float _11215 = (_11089 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_11085)
                            {
                                _11097 = !_11087;
                            }
                            else
                            {
                                _11097 = false;
                            }
                            if (_11097)
                            {
                                _11098 = _11089 > 0.0;
                            }
                            else
                            {
                                _11098 = false;
                            }
                            if (_11098)
                            {
                                _11099 = _11090 < _11215;
                            }
                            else
                            {
                                _11099 = false;
                            }
                            if (_11099)
                            {
                                _11100 = _11215 < _11212;
                            }
                            else
                            {
                                _11100 = false;
                            }
                            if (_11100)
                            {
                                float _11245 = ((1.0 / _11215) - _11182) / _11191;
                                if (_11245 > _11091)
                                {
                                    _11101 = _11245 < _11210;
                                }
                                else
                                {
                                    _11101 = false;
                                }
                                if (_11101)
                                {
                                    _11095 = _11245;
                                    _11096 = _11215;
                                }
                                else
                                {
                                    _11095 = _11210;
                                    _11096 = _11212;
                                }
                            }
                            else
                            {
                                _11101 = _11100;
                                _11095 = _11210;
                                _11096 = _11212;
                            }
                            if (!_11101)
                            {
                                _11094++;
                            }
                            if ((_11095 * _11171) >= 1.5)
                            {
                                float _11267 = _11095;
                                vec2 _11269 = mix(_11169, _11495.xy, vec2(_11267));
                                vec4 _11549 = texelFetch(tex11, ivec2(int(_11269.x), int(_11269.y)), 0);
                                float _11551 = _11549.w;
                                float _11272 = _11096 - _11551;
                                if (_11272 > 0.0)
                                {
                                    _11102 = _11085;
                                }
                                else
                                {
                                    _11102 = false;
                                }
                                if (_11102)
                                {
                                    _11103 = _11272 < (SceneWater_1.gWaterSsr.params.y + abs(_11096 - _11090));
                                }
                                else
                                {
                                    _11103 = false;
                                }
                                if (_11103)
                                {
                                    float _11104 = _11091;
                                    float _11105 = _11095;
                                    int _11106 = 0;
                                    for (;;)
                                    {
                                        if (!(_11106 < 5))
                                        {
                                            break;
                                        }
                                        float _11303 = (_11104 + _11105) * 0.5;
                                        vec2 _11307 = mix(_11169, _11495.xy, vec2(_11303));
                                        if ((1.0 / mix(_11182, _11495.z, _11303)) > texelFetch(tex11, ivec2(int(_11307.x), int(_11307.y)), 0).w)
                                        {
                                            _11108 = _11104;
                                            _11109 = _11303;
                                        }
                                        else
                                        {
                                            _11108 = _11303;
                                            _11109 = _11105;
                                        }
                                        _11104 = _11108;
                                        _11105 = _11109;
                                        _11106++;
                                        continue;
                                    }
                                    float _11325 = 1.0 / mix(_11182, _11495.z, _11104);
                                    float _11328 = 1.0 / mix(_11182, _11495.z, _11105);
                                    vec2 _11333 = mix(_11169, _11495.xy, vec2(_11105));
                                    if ((_11328 - texelFetch(tex11, ivec2(int(_11333.x), int(_11333.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_11328 - _11325)))
                                    {
                                        vec2 _11579 = mix(_11169, _11495.xy, vec2(_11104)) - vec2(0.5);
                                        vec2 _11580 = floor(_11579);
                                        vec2 _11581 = _11579 - _11580;
                                        vec2 _11583 = _11580 + vec2(0.5);
                                        vec2 _11585 = _11580 + vec2(1.5, 0.5);
                                        float _11587 = _11581.x;
                                        vec2 _11589 = _11580 + vec2(0.5, 1.5);
                                        vec2 _11591 = _11580 + vec2(1.5);
                                        float _11343 = _11325 - mix(mix(texelFetch(tex11, ivec2(int(_11583.x), int(_11583.y)), 0).w, texelFetch(tex11, ivec2(int(_11585.x), int(_11585.y)), 0).w, _11587), mix(texelFetch(tex11, ivec2(int(_11589.x), int(_11589.y)), 0).w, texelFetch(tex11, ivec2(int(_11591.x), int(_11591.y)), 0).w, _11587), _11581.y);
                                        vec2 _11647 = mix(_11169, _11495.xy, vec2(_11105)) - vec2(0.5);
                                        vec2 _11648 = floor(_11647);
                                        vec2 _11649 = _11647 - _11648;
                                        vec2 _11651 = _11648 + vec2(0.5);
                                        vec2 _11653 = _11648 + vec2(1.5, 0.5);
                                        float _11655 = _11649.x;
                                        vec2 _11657 = _11648 + vec2(0.5, 1.5);
                                        vec2 _11659 = _11648 + vec2(1.5);
                                        float _11348 = _11328 - mix(mix(texelFetch(tex11, ivec2(int(_11651.x), int(_11651.y)), 0).w, texelFetch(tex11, ivec2(int(_11653.x), int(_11653.y)), 0).w, _11655), mix(texelFetch(tex11, ivec2(int(_11657.x), int(_11657.y)), 0).w, texelFetch(tex11, ivec2(int(_11659.x), int(_11659.y)), 0).w, _11655), _11649.y);
                                        if (_11348 > _11343)
                                        {
                                            _11089 = max(_11104 + ((_11105 - _11104) * clamp((-_11343) / (_11348 - _11343), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _11089 = _11105;
                                        }
                                        _11095 = _11089;
                                        break;
                                    }
                                }
                                bool _11368 = _11272 <= 0.0;
                                if (_11088)
                                {
                                    _11107 = _11368;
                                }
                                else
                                {
                                    _11107 = false;
                                }
                                _11088 = _11107;
                                _11089 = _11551;
                                _11085 = _11368;
                            }
                            if (_11088)
                            {
                                _11092 = _11095;
                            }
                            _11087 = _11101;
                            _11090 = _11096;
                            _11091 = _11095;
                            _11093++;
                            continue;
                        }
                        if (_11095 < 0.0)
                        {
                            float _11718 = _11025.z;
                            float _11719 = _11157.z - _11718;
                            float _11712;
                            if (abs(_11719) > 9.9999997473787516355514526367188e-05)
                            {
                                _11712 = clamp(((1.0 / mix(_11182, _11495.z, _11092)) - _11718) / _11719, 0.0, 1.0);
                            }
                            else
                            {
                                _11712 = _11092;
                            }
                            float _11729 = _11712 * _11086;
                            _15945 = _11729;
                            _15905 = _15941;
                            _15906 = _15942;
                            _15907 = _15943;
                            _15908 = _15944;
                            _15909 = _11729;
                            break;
                        }
                        vec2 _15970 = mix(_11169, _11495.xy, vec2(_11095));
                        float _15971 = 1.0 / mix(_11182, _11495.z, _11095);
                        float _11736 = _11025.z;
                        float _11737 = _11157.z - _11736;
                        float _11730;
                        if (abs(_11737) > 9.9999997473787516355514526367188e-05)
                        {
                            _11730 = clamp(((1.0 / mix(_11182, _11495.z, _11095)) - _11736) / _11737, 0.0, 1.0);
                        }
                        else
                        {
                            _11730 = _11095;
                        }
                        float _11747 = _11730 * _11086;
                        float _15972 = _11747;
                        float _15974 = _11747;
                        vec2 _11414 = min(_15970 - SceneWater_1.gWaterSsr.viewport.xy, _11167 - _15970) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _11096 = clamp(min(_11414.x, _11414.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _11096 = 1.0;
                        }
                        _15905 = _15970;
                        _15906 = _15971;
                        _15907 = _15972;
                        _15908 = ((_11096 * clamp((_11140 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_15972 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _10957));
                        _15909 = _15974;
                        break;
                    } while(false);
                    vec3 _15871;
                    bool _15872;
                    do
                    {
                        vec3 _15884 = _10393;
                        bool _15885 = false;
                        if (_15907 > 0.0)
                        {
                            vec3 _11761 = (_10649 + (_10393 * _15907)) - SceneWater_1.gWaterProbe.xyz;
                            float _11762 = length(_11761);
                            if (_11762 > 0.5)
                            {
                                vec3 _11766 = _11761 / vec3(_11762);
                                _15884 = _11766;
                                _15871 = _11766;
                                _15872 = _15885;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _11794;
                            do
                            {
                                vec3 _11795 = _10649;
                                int _11804 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_11804 == 1)
                                {
                                    vec3 _11814 = _11795;
                                    vec2 _11820 = abs(_11814.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _11825 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_11820.x, _11820.y));
                                    if (_11825 <= 0.0)
                                    {
                                        _11794 = _10393;
                                        break;
                                    }
                                    vec3 _11830 = _11795;
                                    _11830.z = clamp(_11830.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _11795 = _11830;
                                    float _11796;
                                    if (abs(_10393.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11796 = _10393.x;
                                    }
                                    else
                                    {
                                        _11796 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11797;
                                    if (abs(_10393.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11797 = _10393.y;
                                    }
                                    else
                                    {
                                        _11797 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11798;
                                    if (abs(_10393.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _11798 = _10393.z;
                                    }
                                    else
                                    {
                                        _11798 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _11855 = _11796;
                                    vec3 _11858 = vec3(_11855, _11797, _11798);
                                    vec3 _11865 = max((SceneWater_1.gWaterBoxMax.xyz - _11795) / _11858, (SceneWater_1.gWaterBoxMin.xyz - _11795) / _11858);
                                    float _11870 = min(_11865.x, min(_11865.y, _11865.z));
                                    if (_11870 <= 0.0)
                                    {
                                        _11794 = _10393;
                                        break;
                                    }
                                    vec3 _11878 = normalize((_11795 + (_10393 * _11870)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_10393.z > 0.0)
                                    {
                                        _11796 = _11825 * clamp((_11878.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11796 = _11825;
                                    }
                                    _11794 = normalize(mix(_10393, _11878, vec3(_11796)));
                                    break;
                                }
                                if (_11804 == 2)
                                {
                                    vec3 _11902;
                                    do
                                    {
                                        vec3 _11906 = _11795 - SceneWater_1.gWaterProbe.xyz;
                                        float _11907 = dot(_11906, _10393);
                                        float _11910 = dot(_11906, _11906) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_11910 >= 0.0)
                                        {
                                            _11902 = _10393;
                                            break;
                                        }
                                        _11902 = normalize(_11906 + (_10393 * ((-_11907) + sqrt(max((_11907 * _11907) - _11910, 0.0)))));
                                        break;
                                    } while(false);
                                    _11794 = _11902;
                                    break;
                                }
                                _11794 = _10393;
                                break;
                            } while(false);
                            _15884 = _11794;
                            _15871 = _11794;
                            _15872 = _15885;
                            break;
                        }
                        _11925 = false;
                        vec3 _11751;
                        bool _11926;
                        do
                        {
                            _11751 = _10393;
                            float _12076 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _11940 = _10649 - SceneWater_1.gWaterProbe.xyz;
                            float _11942 = max(length(_11940), 0.5);
                            float _11927;
                            if (length(_11940) > 0.5)
                            {
                                _11927 = length(_11940) - textureLod(tex10, vec3(_11940.xzy), 0.0).w;
                            }
                            else
                            {
                                _11927 = -1.0;
                            }
                            float _11928;
                            if (_15909 > 0.0)
                            {
                                vec3 _11954 = _11940 + (_10393 * _15909);
                                vec3 _12107 = vec3(_11954.xzy);
                                vec3 _12109;
                                do
                                {
                                    vec3 _12113 = abs(_12107);
                                    float _12114 = _12113.x;
                                    float _12115 = _12113.y;
                                    float _12118 = max(_12114, max(_12115, _12113.z));
                                    vec3 _12120 = _12107 / vec3(_12118);
                                    vec3 _12135 = (((min(floor(((_12120 * 0.5) + vec3(0.5)) * _12076), vec3(_12076 - 1.0)) + vec3(0.5)) / vec3(_12076)) * 2.0) - vec3(1.0);
                                    if (_12114 >= _12118)
                                    {
                                        _12109 = vec3(_12120.x, _12135.yz);
                                        break;
                                    }
                                    if (_12115 >= _12118)
                                    {
                                        _12109 = vec3(_12135.x, _12120.y, _12135.z);
                                        break;
                                    }
                                    _12109 = vec3(_12135.xy, _12120.z);
                                    break;
                                } while(false);
                                _11927 = _15909;
                                _11928 = length(_11954) - textureLod(tex10, _12109, 0.0).w;
                            }
                            else
                            {
                                float _11951 = _11927;
                                _11927 = 0.0;
                                _11928 = _11951;
                            }
                            int _11929 = 1;
                            bool _11930;
                            float _11935;
                            vec3 _12173;
                            vec3 _12237;
                            for (;;)
                            {
                                bool _11959_ladder_break = false;
                                do
                                {
                                    if (!(_11929 <= 12))
                                    {
                                        _11959_ladder_break = true;
                                        break;
                                    }
                                    float _11968 = float(_11929) * 0.07916666567325592041015625;
                                    float _11971 = (_11942 * _11968) / (1.0 - _11968);
                                    if (_11971 <= _11927)
                                    {
                                        break;
                                    }
                                    vec3 _11977 = _11940 + (_10393 * _11971);
                                    vec3 _12171 = vec3(_11977.xzy);
                                    do
                                    {
                                        vec3 _12177 = abs(_12171);
                                        float _12178 = _12177.x;
                                        float _12179 = _12177.y;
                                        float _12182 = max(_12178, max(_12179, _12177.z));
                                        vec3 _12184 = _12171 / vec3(_12182);
                                        vec3 _12199 = (((min(floor(((_12184 * 0.5) + vec3(0.5)) * _12076), vec3(_12076 - 1.0)) + vec3(0.5)) / vec3(_12076)) * 2.0) - vec3(1.0);
                                        if (_12178 >= _12182)
                                        {
                                            _12173 = vec3(_12184.x, _12199.yz);
                                            break;
                                        }
                                        if (_12179 >= _12182)
                                        {
                                            _12173 = vec3(_12199.x, _12184.y, _12199.z);
                                            break;
                                        }
                                        _12173 = vec3(_12199.xy, _12184.z);
                                        break;
                                    } while(false);
                                    float _12165 = length(_11977) - textureLod(tex10, _12173, 0.0).w;
                                    if (_12165 >= 0.0)
                                    {
                                        _11930 = _11928 < 0.0;
                                    }
                                    else
                                    {
                                        _11930 = false;
                                    }
                                    if (_11930)
                                    {
                                        float _11931 = _11927;
                                        float _11932 = _11971;
                                        float _11933 = _12165;
                                        int _11934 = 0;
                                        for (;;)
                                        {
                                            if (!(_11934 < 5))
                                            {
                                                break;
                                            }
                                            float _11997 = _11932;
                                            float _11999 = (_11931 + _11997) * 0.5;
                                            vec3 _12001 = _11940 + (_10393 * _11999);
                                            vec3 _12235 = vec3(_12001.xzy);
                                            do
                                            {
                                                vec3 _12241 = abs(_12235);
                                                float _12242 = _12241.x;
                                                float _12243 = _12241.y;
                                                float _12246 = max(_12242, max(_12243, _12241.z));
                                                vec3 _12248 = _12235 / vec3(_12246);
                                                vec3 _12263 = (((min(floor(((_12248 * 0.5) + vec3(0.5)) * _12076), vec3(_12076 - 1.0)) + vec3(0.5)) / vec3(_12076)) * 2.0) - vec3(1.0);
                                                if (_12242 >= _12246)
                                                {
                                                    _12237 = vec3(_12248.x, _12263.yz);
                                                    break;
                                                }
                                                if (_12243 >= _12246)
                                                {
                                                    _12237 = vec3(_12263.x, _12248.y, _12263.z);
                                                    break;
                                                }
                                                _12237 = vec3(_12263.xy, _12248.z);
                                                break;
                                            } while(false);
                                            float _12229 = length(_12001) - textureLod(tex10, _12237, 0.0).w;
                                            if (_12229 >= 0.0)
                                            {
                                                _11932 = _11999;
                                                _11933 = _12229;
                                            }
                                            else
                                            {
                                                _11931 = _11999;
                                            }
                                            _11934++;
                                            continue;
                                        }
                                        vec3 _12015 = _11940 + (_10393 * _11932);
                                        if (_11933 <= ((0.5 + ((length(_12015) * 12.0) / _12076)) + (_11932 - _11931)))
                                        {
                                            vec3 _12030 = _11940 + (_10393 * _11931);
                                            float _12292 = length(_12030) - textureLod(tex10, vec3(_12030.xzy), 0.0).w;
                                            float _12307 = length(_12015) - textureLod(tex10, vec3(_12015.xzy), 0.0).w;
                                            if (_12307 > _12292)
                                            {
                                                _11935 = max(_11931 + ((_11932 - _11931) * clamp((-_12292) / (_12307 - _12292), -1.0, 2.0)), 0.5 * _11932);
                                            }
                                            else
                                            {
                                                _11935 = _11932;
                                            }
                                            _11751 = _11940 + (_10393 * _11935);
                                            _11925 = true;
                                            _11926 = true;
                                            _11959_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _11927 = _11971;
                                    _11928 = _12165;
                                    break;
                                } while(false);
                                if (_11959_ladder_break)
                                {
                                    break;
                                }
                                _11929++;
                                continue;
                            }
                            if (_11925)
                            {
                                break;
                            }
                            _11925 = true;
                            _11926 = false;
                            break;
                        } while(false);
                        if (_11926)
                        {
                            vec3 _11781 = normalize(_11751);
                            _15884 = _11781;
                            _15871 = _11781;
                            _15872 = _15885;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _15885 = true;
                            vec3 _12315;
                            do
                            {
                                vec3 _12319 = _10649 - SceneWater_1.gWaterFarProbe.xyz;
                                float _12320 = dot(_12319, _10393);
                                float _12323 = dot(_12319, _12319) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_12323 >= 0.0)
                                {
                                    _12315 = _10393;
                                    break;
                                }
                                _12315 = normalize(_12319 + (_10393 * ((-_12320) + sqrt(max((_12320 * _12320) - _12323, 0.0)))));
                                break;
                            } while(false);
                            _15884 = _12315;
                        }
                        _15871 = _15884;
                        _15872 = _15885;
                        break;
                    } while(false);
                    vec3 _12343 = vec3(_15871.xzy);
                    float _12358 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _12360;
                    do
                    {
                        if (_15872)
                        {
                            _12360 = textureLod(tex14, _12343, _12358);
                            break;
                        }
                        _12360 = textureLod(tex10, _12343, _12358);
                        break;
                    } while(false);
                    vec3 _10394;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _12380 = vec2(max(_10957, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _15844 = _10393;
                        vec3 _15845 = _10426;
                        vec2 _15848 = _12380 * _12380;
                        vec3 _12387 = _10426 - (_10393 * dot(_10426, _10393));
                        float _12388 = length(_12387);
                        vec3 _12375;
                        if (_12388 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_10393.z) < 0.89999997615814208984375)
                            {
                                _12375 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _12375 = vec3(1.0, 0.0, 0.0);
                            }
                            _12375 = normalize(cross(cross(_10393, _12375), _10393));
                        }
                        else
                        {
                            _12375 = _12387 / vec3(_12388);
                        }
                        vec3 _12409 = cross(_10393, _12375);
                        int _10395 = 0;
                        _10394 = _12360.xyz;
                        vec3 _12419;
                        bool _12420;
                        vec3 _12421;
                        for (;;)
                        {
                            if (!(_10395 < 32))
                            {
                                break;
                            }
                            if (_10395 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _12426 = SceneWater_1.gWaterLights.data[_10395].xyz - _10649;
                                float _12427 = length(_12426);
                                if (_12427 < 0.00999999977648258209228515625)
                                {
                                    _12419 = vec3(0.0);
                                    break;
                                }
                                vec3 _12432 = _12426 / vec3(_12427);
                                float _12434 = dot(_12432, _15844);
                                float _12438 = clamp(dot(_12432, _15845) * 20.0, 0.0, 1.0);
                                if (_12434 < 0.001000000047497451305389404296875)
                                {
                                    _12420 = true;
                                }
                                else
                                {
                                    _12420 = _12438 <= 0.0;
                                }
                                if (_12420)
                                {
                                    _12419 = vec3(0.0);
                                    break;
                                }
                                float _12450 = atan(SceneWater_1.gWaterLights.data[_10395].w / max(_12427, 5.0));
                                float _12451 = _12450 * _12450;
                                vec2 _12454 = _15848 + vec2(_12451);
                                vec2 _12461 = vec2(dot(_12432, _12409), dot(_12432, _12375)) / vec2(_12434);
                                float _12462 = _12461.x;
                                float _12464 = _12454.x;
                                float _12467 = _12461.y;
                                float _12469 = _12454.y;
                                float _12471 = (1.0 + ((_12462 * _12462) / _12464)) + ((_12467 * _12467) / _12469);
                                vec3 _12482 = SceneWater_1.gWaterLightColors.data[_10395].xyz * ((_12451 * _12438) / (((((sqrt(_12464 * _12469) * _12471) * _12471) * _12434) * _12434) * _12434));
                                if (max(_12482.x, max(_12482.y, _12482.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _12419 = vec3(0.0);
                                    break;
                                }
                                vec3 _12491 = SceneWater_1.gWaterLights.data[_10395].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _12492 = length(_12491);
                                if (_12492 > 0.00999999977648258209228515625)
                                {
                                    _12421 = _12482 * clamp(((textureLod(tex10, vec3((_12491 / vec3(_12492)).xzy), 0.0).w - _12492) / max(SceneWater_1.gWaterLightColors.data[_10395].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _12421 = _12482;
                                }
                                _12419 = _12421;
                                break;
                            } while(false);
                            _10395++;
                            _10394 += _12419;
                            continue;
                        }
                    }
                    else
                    {
                        _10394 = _12360.xyz;
                    }
                    vec4 _12539;
                    do
                    {
                        if (_15908 <= 0.0)
                        {
                            _12539 = vec4(0.0);
                            break;
                        }
                        float _12556 = ((_10957 * SceneWater_1.gWaterSsr.fade.y) * _15907) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15906, 0.0500000007450580596923828125)));
                        vec3 _12540;
                        if (false)
                        {
                            float _12572 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _12581 = clamp(log2(max(max(_12556, _12556 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _12541 = 0;
                            _12540 = vec3(0.0);
                            vec3 _12838;
                            float _12993;
                            float _13010;
                            float _13027;
                            for (;;)
                            {
                                if (!(_12541 < 4))
                                {
                                    break;
                                }
                                vec2 _12602 = vec2(_15905.x, clamp(_15905.y + ((((float(_12541) + _11063) * 0.5) - 1.0) * _12556), SceneWater_1.gWaterSsr.viewport.y, _12572));
                                _12837 = false;
                                do
                                {
                                    float _12851 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15906, 0.0500000007450580596923828125)));
                                    vec2 _12854 = _12602 / SceneWater_1.gWaterSsr.target.xy;
                                    int _12839 = 0;
                                    float _12840 = _12581;
                                    float _12841 = 1.0;
                                    vec3 _12842 = vec3(0.0);
                                    vec2 _12856 = _12602 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_12839 < 8))
                                        {
                                            break;
                                        }
                                        if (_12840 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _12870 = _12840;
                                        vec4 _12871 = textureLod(tex11, _12854, _12870);
                                        float _12998 = (0.25 + (0.0500000007450580596923828125 * _15906)) + (exp2(_12870) * _12851);
                                        float _13000 = abs(_12871.w - _15906);
                                        if (_13000 < (2.0 * _12998))
                                        {
                                            _12993 = clamp(2.0 - (_13000 / _12998), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12993 = 0.0;
                                        }
                                        float _12878 = _12841;
                                        float _12879 = _12993 * _12878;
                                        vec3 _12883 = _12842 + (_12871.xyz * _12879);
                                        float _12885 = _12878 - _12879;
                                        if (_12885 <= 0.001000000047497451305389404296875)
                                        {
                                            _12837 = true;
                                            _12838 = _12883;
                                            break;
                                        }
                                        _12839++;
                                        _12840 -= 1.0;
                                        _12841 = _12885;
                                        _12842 = _12883;
                                        continue;
                                    }
                                    if (_12837)
                                    {
                                        break;
                                    }
                                    vec4 _12900 = textureLod(tex11, _12854, 0.0);
                                    vec4 _12843 = _12900;
                                    float _13015 = (0.25 + (0.0500000007450580596923828125 * _15906)) + _12851;
                                    float _13017 = abs(_12900.w - _15906);
                                    if (_13017 < (2.0 * _13015))
                                    {
                                        _13010 = clamp(2.0 - (_13017 / _13015), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13010 = 0.0;
                                    }
                                    if (_13010 < 1.0)
                                    {
                                        vec2 _12906 = floor(_12856);
                                        vec2 _12907 = _12856 - _12906;
                                        int _12844 = 0;
                                        vec3 _12846 = vec3(0.0);
                                        float _12845 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_12844 < 4))
                                            {
                                                break;
                                            }
                                            int _12916 = _12844;
                                            vec2 _12922 = vec2(float(_12916 & 1), float(_12916 >> 1));
                                            vec2 _12925 = (_12906 + _12922) + vec2(0.5);
                                            vec4 _12933 = texelFetch(tex11, ivec2(int(_12925.x), int(_12925.y)), 0);
                                            vec2 _12937 = mix(vec2(1.0) - _12907, _12907, _12922);
                                            float _13032 = (0.25 + (0.0500000007450580596923828125 * _15906)) + _12851;
                                            float _13034 = abs(_12933.w - _15906);
                                            if (_13034 < (2.0 * _13032))
                                            {
                                                _13027 = clamp(2.0 - (_13034 / _13032), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _13027 = 0.0;
                                            }
                                            float _12943 = (_12937.x * _12937.y) * _13027;
                                            _12844++;
                                            _12846 += (_12933.xyz * _12943);
                                            _12845 += _12943;
                                            continue;
                                        }
                                        if (_12845 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _12963 = _12843;
                                            vec3 _12966 = mix(_12846 / vec3(_12845), _12963.xyz, vec3(_13010));
                                            vec4 _16753 = _12963;
                                            _16753.x = _12966.x;
                                            _16753.y = _12966.y;
                                            _16753.z = _12966.z;
                                            _12843 = _16753;
                                        }
                                    }
                                    _12837 = true;
                                    _12838 = _12842 + (_12843.xyz * _12841);
                                    break;
                                } while(false);
                                _12541++;
                                _12540 += _12838;
                                continue;
                            }
                            _12540 *= vec3(0.25);
                        }
                        else
                        {
                            _12630 = false;
                            vec3 _12631;
                            do
                            {
                                float _12644 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_15906, 0.0500000007450580596923828125)));
                                vec2 _12647 = _15905 / SceneWater_1.gWaterSsr.target.xy;
                                int _12632 = 0;
                                float _12633 = clamp(log2(max(_12556, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _12634 = 1.0;
                                vec3 _12635 = vec3(0.0);
                                vec2 _12649 = _15905 - vec2(0.5);
                                float _12786;
                                for (;;)
                                {
                                    if (!(_12632 < 8))
                                    {
                                        break;
                                    }
                                    if (_12633 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _12663 = _12633;
                                    vec4 _12664 = textureLod(tex11, _12647, _12663);
                                    float _12791 = (0.25 + (0.0500000007450580596923828125 * _15906)) + (exp2(_12663) * _12644);
                                    float _12793 = abs(_12664.w - _15906);
                                    if (_12793 < (2.0 * _12791))
                                    {
                                        _12786 = clamp(2.0 - (_12793 / _12791), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _12786 = 0.0;
                                    }
                                    float _12671 = _12634;
                                    float _12672 = _12786 * _12671;
                                    vec3 _12676 = _12635 + (_12664.xyz * _12672);
                                    float _12678 = _12671 - _12672;
                                    if (_12678 <= 0.001000000047497451305389404296875)
                                    {
                                        _12630 = true;
                                        _12631 = _12676;
                                        break;
                                    }
                                    _12632++;
                                    _12633 -= 1.0;
                                    _12634 = _12678;
                                    _12635 = _12676;
                                    continue;
                                }
                                if (_12630)
                                {
                                    break;
                                }
                                vec4 _12693 = textureLod(tex11, _12647, 0.0);
                                vec4 _12636 = _12693;
                                float _12808 = (0.25 + (0.0500000007450580596923828125 * _15906)) + _12644;
                                float _12810 = abs(_12693.w - _15906);
                                float _12803;
                                if (_12810 < (2.0 * _12808))
                                {
                                    _12803 = clamp(2.0 - (_12810 / _12808), 0.0, 1.0);
                                }
                                else
                                {
                                    _12803 = 0.0;
                                }
                                if (_12803 < 1.0)
                                {
                                    vec2 _12699 = floor(_12649);
                                    vec2 _12700 = _12649 - _12699;
                                    int _12637 = 0;
                                    vec3 _12639 = vec3(0.0);
                                    float _12638 = 0.0;
                                    float _12820;
                                    for (;;)
                                    {
                                        if (!(_12637 < 4))
                                        {
                                            break;
                                        }
                                        int _12709 = _12637;
                                        vec2 _12715 = vec2(float(_12709 & 1), float(_12709 >> 1));
                                        vec2 _12718 = (_12699 + _12715) + vec2(0.5);
                                        vec4 _12726 = texelFetch(tex11, ivec2(int(_12718.x), int(_12718.y)), 0);
                                        vec2 _12730 = mix(vec2(1.0) - _12700, _12700, _12715);
                                        float _12825 = (0.25 + (0.0500000007450580596923828125 * _15906)) + _12644;
                                        float _12827 = abs(_12726.w - _15906);
                                        if (_12827 < (2.0 * _12825))
                                        {
                                            _12820 = clamp(2.0 - (_12827 / _12825), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _12820 = 0.0;
                                        }
                                        float _12736 = (_12730.x * _12730.y) * _12820;
                                        _12637++;
                                        _12639 += (_12726.xyz * _12736);
                                        _12638 += _12736;
                                        continue;
                                    }
                                    if (_12638 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _12756 = _12636;
                                        vec3 _12759 = mix(_12639 / vec3(_12638), _12756.xyz, vec3(_12803));
                                        vec4 _16747 = _12756;
                                        _16747.x = _12759.x;
                                        _16747.y = _12759.y;
                                        _16747.z = _12759.z;
                                        _12636 = _16747;
                                    }
                                }
                                _12630 = true;
                                _12631 = _12635 + (_12636.xyz * _12634);
                                break;
                            } while(false);
                            _12540 = _12631;
                        }
                        _12539 = vec4(_12540, _15908);
                        break;
                    } while(false);
                    vec3 _13063;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _13063 = _12539.xyz * _12539.w;
                            break;
                        }
                        _13063 = mix(_10394, _12539.xyz, vec3(_12539.w));
                        break;
                    } while(false);
                    float _10557 = 1.0 - clamp(dot(_10447, _10418), 0.0, 1.0);
                    float _10558 = _10557 * _10557;
                    float _10396;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _10396 = 1.0;
                    }
                    else
                    {
                        _10396 = _3935.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _10558) * _10558) * _10557), SceneWater_1.gWaterParams.y);
                    }
                    _3936 = max(_13063 - vec3(1.0), vec3(0.0)) * _10396;
                    vec3 _13119 = clamp(_13063, vec3(0.0), vec3(1.0));
                    vec3 _13087 = _13119 * 12.9200000762939453125;
                    vec3 _13091 = (pow(_13119, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _13081;
                    if (_13119.x <= 0.003130800090730190277099609375)
                    {
                        _13081 = _13087.x;
                    }
                    else
                    {
                        _13081 = _13091.x;
                    }
                    float _13082;
                    if (_13119.y <= 0.003130800090730190277099609375)
                    {
                        _13082 = _13087.y;
                    }
                    else
                    {
                        _13082 = _13091.y;
                    }
                    float _13083;
                    if (_13119.z <= 0.003130800090730190277099609375)
                    {
                        _13083 = _13087.z;
                    }
                    else
                    {
                        _13083 = _13091.z;
                    }
                    _3935 = vec4(vec3(_13081, _13082, _13083), _10396);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _3927 = _3909;
    }
    else
    {
        _3927 = vDiffuse;
    }
    vec4 _13120;
    if (STAGES > 0)
    {
        int _13160 = S0_COLOR_ARG1 & 15;
        vec4 _13157;
        if (_13160 == 0)
        {
            _13157 = _3927;
        }
        else
        {
            if (_13160 == 2)
            {
                _13157 = _4436;
            }
            else
            {
                if (_13160 == 3)
                {
                    _13157 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13157 = _3927;
                }
            }
        }
        int _13177 = S0_COLOR_ARG2 & 15;
        vec4 _13174;
        if (_13177 == 0)
        {
            _13174 = _3927;
        }
        else
        {
            if (_13177 == 2)
            {
                _13174 = _4436;
            }
            else
            {
                if (_13177 == 3)
                {
                    _13174 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13174 = _3927;
                }
            }
        }
        vec4 _13191;
        if (S0_COLOR_OP == 2)
        {
            _13191 = _13157;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _13191 = _13174;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _13191 = _13157 * _13174;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _13191 = (_13157 * _13174) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _13191 = _13157 + _13174;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _13191 = mix(_13174, _13157, vec4(_4436.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _13191 = mix(_13174, _13157, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _13191 = mix(_13174, _13157, vec4(_3927.w));
                                    }
                                    else
                                    {
                                        _13191 = _3927;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13243 = S0_ALPHA_ARG1 & 15;
        vec4 _13240;
        if (_13243 == 0)
        {
            _13240 = _3927;
        }
        else
        {
            if (_13243 == 2)
            {
                _13240 = _4436;
            }
            else
            {
                if (_13243 == 3)
                {
                    _13240 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13240 = _3927;
                }
            }
        }
        int _13260 = S0_ALPHA_ARG2 & 15;
        vec4 _13257;
        if (_13260 == 0)
        {
            _13257 = _3927;
        }
        else
        {
            if (_13260 == 2)
            {
                _13257 = _4436;
            }
            else
            {
                if (_13260 == 3)
                {
                    _13257 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13257 = _3927;
                }
            }
        }
        vec4 _13274;
        if (S0_ALPHA_OP == 2)
        {
            _13274 = _13240;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _13274 = _13257;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _13274 = _13240 * _13257;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _13274 = (_13240 * _13257) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _13274 = _13240 + _13257;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _13274 = mix(_13257, _13240, vec4(_4436.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _13274 = mix(_13257, _13240, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _13274 = mix(_13257, _13240, vec4(_3927.w));
                                    }
                                    else
                                    {
                                        _13274 = _3927;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13120 = vec4(_13191.xyz, _13274.w);
    }
    else
    {
        _13120 = _3927;
    }
    if (STAGES > 1)
    {
        int _13337 = S1_COLOR_ARG1 & 15;
        vec4 _13334;
        if (_13337 == 0)
        {
            _13334 = _3927;
        }
        else
        {
            if (_13337 == 2)
            {
                _13334 = _3933;
            }
            else
            {
                if (_13337 == 3)
                {
                    _13334 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13334 = _13120;
                }
            }
        }
        int _13354 = S1_COLOR_ARG2 & 15;
        vec4 _13351;
        if (_13354 == 0)
        {
            _13351 = _3927;
        }
        else
        {
            if (_13354 == 2)
            {
                _13351 = _3933;
            }
            else
            {
                if (_13354 == 3)
                {
                    _13351 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13351 = _13120;
                }
            }
        }
        vec4 _13368;
        if (S1_COLOR_OP == 2)
        {
            _13368 = _13334;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _13368 = _13351;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _13368 = _13334 * _13351;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _13368 = (_13334 * _13351) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _13368 = _13334 + _13351;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _13368 = mix(_13351, _13334, vec4(_3933.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _13368 = mix(_13351, _13334, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _13368 = mix(_13351, _13334, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13368 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13420 = S1_ALPHA_ARG1 & 15;
        vec4 _13417;
        if (_13420 == 0)
        {
            _13417 = _3927;
        }
        else
        {
            if (_13420 == 2)
            {
                _13417 = _3933;
            }
            else
            {
                if (_13420 == 3)
                {
                    _13417 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13417 = _13120;
                }
            }
        }
        int _13437 = S1_ALPHA_ARG2 & 15;
        vec4 _13434;
        if (_13437 == 0)
        {
            _13434 = _3927;
        }
        else
        {
            if (_13437 == 2)
            {
                _13434 = _3933;
            }
            else
            {
                if (_13437 == 3)
                {
                    _13434 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13434 = _13120;
                }
            }
        }
        vec4 _13451;
        if (S1_ALPHA_OP == 2)
        {
            _13451 = _13417;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _13451 = _13434;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _13451 = _13417 * _13434;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _13451 = (_13417 * _13434) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _13451 = _13417 + _13434;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _13451 = mix(_13434, _13417, vec4(_3933.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _13451 = mix(_13434, _13417, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _13451 = mix(_13434, _13417, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13451 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13120 = vec4(_13368.xyz, _13451.w);
    }
    if (STAGES > 2)
    {
        int _13514 = S2_COLOR_ARG1 & 15;
        vec4 _13511;
        if (_13514 == 0)
        {
            _13511 = _3927;
        }
        else
        {
            if (_13514 == 2)
            {
                _13511 = _3934;
            }
            else
            {
                if (_13514 == 3)
                {
                    _13511 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13511 = _13120;
                }
            }
        }
        int _13531 = S2_COLOR_ARG2 & 15;
        vec4 _13528;
        if (_13531 == 0)
        {
            _13528 = _3927;
        }
        else
        {
            if (_13531 == 2)
            {
                _13528 = _3934;
            }
            else
            {
                if (_13531 == 3)
                {
                    _13528 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13528 = _13120;
                }
            }
        }
        vec4 _13545;
        if (S2_COLOR_OP == 2)
        {
            _13545 = _13511;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _13545 = _13528;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _13545 = _13511 * _13528;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _13545 = (_13511 * _13528) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _13545 = _13511 + _13528;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _13545 = mix(_13528, _13511, vec4(_3934.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _13545 = mix(_13528, _13511, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _13545 = mix(_13528, _13511, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13545 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13597 = S2_ALPHA_ARG1 & 15;
        vec4 _13594;
        if (_13597 == 0)
        {
            _13594 = _3927;
        }
        else
        {
            if (_13597 == 2)
            {
                _13594 = _3934;
            }
            else
            {
                if (_13597 == 3)
                {
                    _13594 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13594 = _13120;
                }
            }
        }
        int _13614 = S2_ALPHA_ARG2 & 15;
        vec4 _13611;
        if (_13614 == 0)
        {
            _13611 = _3927;
        }
        else
        {
            if (_13614 == 2)
            {
                _13611 = _3934;
            }
            else
            {
                if (_13614 == 3)
                {
                    _13611 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13611 = _13120;
                }
            }
        }
        vec4 _13628;
        if (S2_ALPHA_OP == 2)
        {
            _13628 = _13594;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _13628 = _13611;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _13628 = _13594 * _13611;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _13628 = (_13594 * _13611) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _13628 = _13594 + _13611;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _13628 = mix(_13611, _13594, vec4(_3934.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _13628 = mix(_13611, _13594, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _13628 = mix(_13611, _13594, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13628 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13120 = vec4(_13545.xyz, _13628.w);
    }
    if (STAGES > 3)
    {
        int _13691 = S3_COLOR_ARG1 & 15;
        vec4 _13688;
        if (_13691 == 0)
        {
            _13688 = _3927;
        }
        else
        {
            if (_13691 == 2)
            {
                _13688 = _3935;
            }
            else
            {
                if (_13691 == 3)
                {
                    _13688 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13688 = _13120;
                }
            }
        }
        int _13708 = S3_COLOR_ARG2 & 15;
        vec4 _13705;
        if (_13708 == 0)
        {
            _13705 = _3927;
        }
        else
        {
            if (_13708 == 2)
            {
                _13705 = _3935;
            }
            else
            {
                if (_13708 == 3)
                {
                    _13705 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13705 = _13120;
                }
            }
        }
        vec4 _13722;
        if (S3_COLOR_OP == 2)
        {
            _13722 = _13688;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _13722 = _13705;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _13722 = _13688 * _13705;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _13722 = (_13688 * _13705) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _13722 = _13688 + _13705;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _13722 = mix(_13705, _13688, vec4(_3935.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _13722 = mix(_13705, _13688, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _13722 = mix(_13705, _13688, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13722 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _13774 = S3_ALPHA_ARG1 & 15;
        vec4 _13771;
        if (_13774 == 0)
        {
            _13771 = _3927;
        }
        else
        {
            if (_13774 == 2)
            {
                _13771 = _3935;
            }
            else
            {
                if (_13774 == 3)
                {
                    _13771 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13771 = _13120;
                }
            }
        }
        int _13791 = S3_ALPHA_ARG2 & 15;
        vec4 _13788;
        if (_13791 == 0)
        {
            _13788 = _3927;
        }
        else
        {
            if (_13791 == 2)
            {
                _13788 = _3935;
            }
            else
            {
                if (_13791 == 3)
                {
                    _13788 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _13788 = _13120;
                }
            }
        }
        vec4 _13805;
        if (S3_ALPHA_OP == 2)
        {
            _13805 = _13771;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _13805 = _13788;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _13805 = _13771 * _13788;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _13805 = (_13771 * _13788) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _13805 = _13771 + _13788;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _13805 = mix(_13788, _13771, vec4(_3935.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _13805 = mix(_13788, _13771, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _13805 = mix(_13788, _13771, vec4(_13120.w));
                                    }
                                    else
                                    {
                                        _13805 = _13120;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _13120 = vec4(_13722.xyz, _13805.w);
    }
    vec4 _16581 = _13120;
    vec4 _16582 = _13120;
    vec4 _16583 = _13120;
    vec3 _16584 = _3936;
    if (lit)
    {
        vec4 _4125 = vec4(0.0, 0.0, 0.0, _3909.w);
        vec4 _13854;
        if (STAGES > 0)
        {
            int _13894 = S0_COLOR_ARG1 & 15;
            vec4 _13891;
            if (_13894 == 0)
            {
                _13891 = _4125;
            }
            else
            {
                if (_13894 == 2)
                {
                    _13891 = _4436;
                }
                else
                {
                    if (_13894 == 3)
                    {
                        _13891 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13891 = _4125;
                    }
                }
            }
            int _13911 = S0_COLOR_ARG2 & 15;
            vec4 _13908;
            if (_13911 == 0)
            {
                _13908 = _4125;
            }
            else
            {
                if (_13911 == 2)
                {
                    _13908 = _4436;
                }
                else
                {
                    if (_13911 == 3)
                    {
                        _13908 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13908 = _4125;
                    }
                }
            }
            vec4 _13925;
            if (S0_COLOR_OP == 2)
            {
                _13925 = _13891;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _13925 = _13908;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _13925 = _13891 * _13908;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _13925 = (_13891 * _13908) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _13925 = _13891 + _13908;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _13925 = mix(_13908, _13891, vec4(_4436.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _13925 = mix(_13908, _13891, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _13925 = mix(_13908, _13891, vec4(_3909.w));
                                        }
                                        else
                                        {
                                            _13925 = _4125;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _13977 = S0_ALPHA_ARG1 & 15;
            vec4 _13974;
            if (_13977 == 0)
            {
                _13974 = _4125;
            }
            else
            {
                if (_13977 == 2)
                {
                    _13974 = _4436;
                }
                else
                {
                    if (_13977 == 3)
                    {
                        _13974 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13974 = _4125;
                    }
                }
            }
            int _13994 = S0_ALPHA_ARG2 & 15;
            vec4 _13991;
            if (_13994 == 0)
            {
                _13991 = _4125;
            }
            else
            {
                if (_13994 == 2)
                {
                    _13991 = _4436;
                }
                else
                {
                    if (_13994 == 3)
                    {
                        _13991 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _13991 = _4125;
                    }
                }
            }
            vec4 _14008;
            if (S0_ALPHA_OP == 2)
            {
                _14008 = _13974;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14008 = _13991;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14008 = _13974 * _13991;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14008 = (_13974 * _13991) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14008 = _13974 + _13991;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14008 = mix(_13991, _13974, vec4(_4436.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14008 = mix(_13991, _13974, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14008 = mix(_13991, _13974, vec4(_3909.w));
                                        }
                                        else
                                        {
                                            _14008 = _4125;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13854 = vec4(_13925.xyz, _14008.w);
        }
        else
        {
            _13854 = _4125;
        }
        if (STAGES > 1)
        {
            int _14071 = S1_COLOR_ARG1 & 15;
            vec4 _14068;
            if (_14071 == 0)
            {
                _14068 = _4125;
            }
            else
            {
                if (_14071 == 2)
                {
                    _14068 = _3933;
                }
                else
                {
                    if (_14071 == 3)
                    {
                        _14068 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14068 = _13854;
                    }
                }
            }
            int _14088 = S1_COLOR_ARG2 & 15;
            vec4 _14085;
            if (_14088 == 0)
            {
                _14085 = _4125;
            }
            else
            {
                if (_14088 == 2)
                {
                    _14085 = _3933;
                }
                else
                {
                    if (_14088 == 3)
                    {
                        _14085 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14085 = _13854;
                    }
                }
            }
            vec4 _14102;
            if (S1_COLOR_OP == 2)
            {
                _14102 = _14068;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14102 = _14085;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14102 = _14068 * _14085;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14102 = (_14068 * _14085) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14102 = _14068 + _14085;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14102 = mix(_14085, _14068, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14102 = mix(_14085, _14068, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14102 = mix(_14085, _14068, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14102 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14154 = S1_ALPHA_ARG1 & 15;
            vec4 _14151;
            if (_14154 == 0)
            {
                _14151 = _4125;
            }
            else
            {
                if (_14154 == 2)
                {
                    _14151 = _3933;
                }
                else
                {
                    if (_14154 == 3)
                    {
                        _14151 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14151 = _13854;
                    }
                }
            }
            int _14171 = S1_ALPHA_ARG2 & 15;
            vec4 _14168;
            if (_14171 == 0)
            {
                _14168 = _4125;
            }
            else
            {
                if (_14171 == 2)
                {
                    _14168 = _3933;
                }
                else
                {
                    if (_14171 == 3)
                    {
                        _14168 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14168 = _13854;
                    }
                }
            }
            vec4 _14185;
            if (S1_ALPHA_OP == 2)
            {
                _14185 = _14151;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14185 = _14168;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14185 = _14151 * _14168;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14185 = (_14151 * _14168) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14185 = _14151 + _14168;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14185 = mix(_14168, _14151, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14185 = mix(_14168, _14151, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14185 = mix(_14168, _14151, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14185 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13854 = vec4(_14102.xyz, _14185.w);
        }
        if (STAGES > 2)
        {
            int _14248 = S2_COLOR_ARG1 & 15;
            vec4 _14245;
            if (_14248 == 0)
            {
                _14245 = _4125;
            }
            else
            {
                if (_14248 == 2)
                {
                    _14245 = _3934;
                }
                else
                {
                    if (_14248 == 3)
                    {
                        _14245 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14245 = _13854;
                    }
                }
            }
            int _14265 = S2_COLOR_ARG2 & 15;
            vec4 _14262;
            if (_14265 == 0)
            {
                _14262 = _4125;
            }
            else
            {
                if (_14265 == 2)
                {
                    _14262 = _3934;
                }
                else
                {
                    if (_14265 == 3)
                    {
                        _14262 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14262 = _13854;
                    }
                }
            }
            vec4 _14279;
            if (S2_COLOR_OP == 2)
            {
                _14279 = _14245;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _14279 = _14262;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _14279 = _14245 * _14262;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _14279 = (_14245 * _14262) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _14279 = _14245 + _14262;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _14279 = mix(_14262, _14245, vec4(_3934.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _14279 = mix(_14262, _14245, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _14279 = mix(_14262, _14245, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14279 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14331 = S2_ALPHA_ARG1 & 15;
            vec4 _14328;
            if (_14331 == 0)
            {
                _14328 = _4125;
            }
            else
            {
                if (_14331 == 2)
                {
                    _14328 = _3934;
                }
                else
                {
                    if (_14331 == 3)
                    {
                        _14328 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14328 = _13854;
                    }
                }
            }
            int _14348 = S2_ALPHA_ARG2 & 15;
            vec4 _14345;
            if (_14348 == 0)
            {
                _14345 = _4125;
            }
            else
            {
                if (_14348 == 2)
                {
                    _14345 = _3934;
                }
                else
                {
                    if (_14348 == 3)
                    {
                        _14345 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14345 = _13854;
                    }
                }
            }
            vec4 _14362;
            if (S2_ALPHA_OP == 2)
            {
                _14362 = _14328;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _14362 = _14345;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _14362 = _14328 * _14345;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _14362 = (_14328 * _14345) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _14362 = _14328 + _14345;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _14362 = mix(_14345, _14328, vec4(_3934.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _14362 = mix(_14345, _14328, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _14362 = mix(_14345, _14328, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14362 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13854 = vec4(_14279.xyz, _14362.w);
        }
        if (STAGES > 3)
        {
            int _14425 = S3_COLOR_ARG1 & 15;
            vec4 _14422;
            if (_14425 == 0)
            {
                _14422 = _4125;
            }
            else
            {
                if (_14425 == 2)
                {
                    _14422 = _3935;
                }
                else
                {
                    if (_14425 == 3)
                    {
                        _14422 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14422 = _13854;
                    }
                }
            }
            int _14442 = S3_COLOR_ARG2 & 15;
            vec4 _14439;
            if (_14442 == 0)
            {
                _14439 = _4125;
            }
            else
            {
                if (_14442 == 2)
                {
                    _14439 = _3935;
                }
                else
                {
                    if (_14442 == 3)
                    {
                        _14439 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14439 = _13854;
                    }
                }
            }
            vec4 _14456;
            if (S3_COLOR_OP == 2)
            {
                _14456 = _14422;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _14456 = _14439;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _14456 = _14422 * _14439;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _14456 = (_14422 * _14439) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _14456 = _14422 + _14439;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _14456 = mix(_14439, _14422, vec4(_3935.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _14456 = mix(_14439, _14422, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _14456 = mix(_14439, _14422, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14456 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14508 = S3_ALPHA_ARG1 & 15;
            vec4 _14505;
            if (_14508 == 0)
            {
                _14505 = _4125;
            }
            else
            {
                if (_14508 == 2)
                {
                    _14505 = _3935;
                }
                else
                {
                    if (_14508 == 3)
                    {
                        _14505 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14505 = _13854;
                    }
                }
            }
            int _14525 = S3_ALPHA_ARG2 & 15;
            vec4 _14522;
            if (_14525 == 0)
            {
                _14522 = _4125;
            }
            else
            {
                if (_14525 == 2)
                {
                    _14522 = _3935;
                }
                else
                {
                    if (_14525 == 3)
                    {
                        _14522 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14522 = _13854;
                    }
                }
            }
            vec4 _14539;
            if (S3_ALPHA_OP == 2)
            {
                _14539 = _14505;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _14539 = _14522;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _14539 = _14505 * _14522;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _14539 = (_14505 * _14522) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _14539 = _14505 + _14522;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _14539 = mix(_14522, _14505, vec4(_3935.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _14539 = mix(_14522, _14505, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _14539 = mix(_14522, _14505, vec4(_13854.w));
                                        }
                                        else
                                        {
                                            _14539 = _13854;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _13854 = vec4(_14456.xyz, _14539.w);
        }
        _16582 = _13854;
        vec4 _14589;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _14589 = vec4(clamp(_3909.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3909.w);
                break;
            }
            _14589 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3909.w);
            break;
        } while(false);
        vec4 _14633;
        if (STAGES > 0)
        {
            int _14673 = S0_COLOR_ARG1 & 15;
            vec4 _14670;
            if (_14673 == 0)
            {
                _14670 = _14589;
            }
            else
            {
                if (_14673 == 2)
                {
                    _14670 = _4436;
                }
                else
                {
                    if (_14673 == 3)
                    {
                        _14670 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14670 = _14589;
                    }
                }
            }
            int _14690 = S0_COLOR_ARG2 & 15;
            vec4 _14687;
            if (_14690 == 0)
            {
                _14687 = _14589;
            }
            else
            {
                if (_14690 == 2)
                {
                    _14687 = _4436;
                }
                else
                {
                    if (_14690 == 3)
                    {
                        _14687 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14687 = _14589;
                    }
                }
            }
            vec4 _14704;
            if (S0_COLOR_OP == 2)
            {
                _14704 = _14670;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _14704 = _14687;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _14704 = _14670 * _14687;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _14704 = (_14670 * _14687) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _14704 = _14670 + _14687;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _14704 = mix(_14687, _14670, vec4(_4436.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _14704 = mix(_14687, _14670, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _14704 = mix(_14687, _14670, vec4(_14589.w));
                                        }
                                        else
                                        {
                                            _14704 = _14589;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14756 = S0_ALPHA_ARG1 & 15;
            vec4 _14753;
            if (_14756 == 0)
            {
                _14753 = _14589;
            }
            else
            {
                if (_14756 == 2)
                {
                    _14753 = _4436;
                }
                else
                {
                    if (_14756 == 3)
                    {
                        _14753 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14753 = _14589;
                    }
                }
            }
            int _14773 = S0_ALPHA_ARG2 & 15;
            vec4 _14770;
            if (_14773 == 0)
            {
                _14770 = _14589;
            }
            else
            {
                if (_14773 == 2)
                {
                    _14770 = _4436;
                }
                else
                {
                    if (_14773 == 3)
                    {
                        _14770 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14770 = _14589;
                    }
                }
            }
            vec4 _14787;
            if (S0_ALPHA_OP == 2)
            {
                _14787 = _14753;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _14787 = _14770;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _14787 = _14753 * _14770;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _14787 = (_14753 * _14770) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _14787 = _14753 + _14770;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _14787 = mix(_14770, _14753, vec4(_4436.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _14787 = mix(_14770, _14753, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _14787 = mix(_14770, _14753, vec4(_14589.w));
                                        }
                                        else
                                        {
                                            _14787 = _14589;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14633 = vec4(_14704.xyz, _14787.w);
        }
        else
        {
            _14633 = _14589;
        }
        if (STAGES > 1)
        {
            int _14850 = S1_COLOR_ARG1 & 15;
            vec4 _14847;
            if (_14850 == 0)
            {
                _14847 = _14589;
            }
            else
            {
                if (_14850 == 2)
                {
                    _14847 = _3933;
                }
                else
                {
                    if (_14850 == 3)
                    {
                        _14847 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14847 = _14633;
                    }
                }
            }
            int _14867 = S1_COLOR_ARG2 & 15;
            vec4 _14864;
            if (_14867 == 0)
            {
                _14864 = _14589;
            }
            else
            {
                if (_14867 == 2)
                {
                    _14864 = _3933;
                }
                else
                {
                    if (_14867 == 3)
                    {
                        _14864 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14864 = _14633;
                    }
                }
            }
            vec4 _14881;
            if (S1_COLOR_OP == 2)
            {
                _14881 = _14847;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _14881 = _14864;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _14881 = _14847 * _14864;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _14881 = (_14847 * _14864) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _14881 = _14847 + _14864;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _14881 = mix(_14864, _14847, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _14881 = mix(_14864, _14847, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _14881 = mix(_14864, _14847, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _14881 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _14933 = S1_ALPHA_ARG1 & 15;
            vec4 _14930;
            if (_14933 == 0)
            {
                _14930 = _14589;
            }
            else
            {
                if (_14933 == 2)
                {
                    _14930 = _3933;
                }
                else
                {
                    if (_14933 == 3)
                    {
                        _14930 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14930 = _14633;
                    }
                }
            }
            int _14950 = S1_ALPHA_ARG2 & 15;
            vec4 _14947;
            if (_14950 == 0)
            {
                _14947 = _14589;
            }
            else
            {
                if (_14950 == 2)
                {
                    _14947 = _3933;
                }
                else
                {
                    if (_14950 == 3)
                    {
                        _14947 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _14947 = _14633;
                    }
                }
            }
            vec4 _14964;
            if (S1_ALPHA_OP == 2)
            {
                _14964 = _14930;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _14964 = _14947;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _14964 = _14930 * _14947;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _14964 = (_14930 * _14947) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _14964 = _14930 + _14947;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _14964 = mix(_14947, _14930, vec4(_3933.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _14964 = mix(_14947, _14930, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _14964 = mix(_14947, _14930, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _14964 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14633 = vec4(_14881.xyz, _14964.w);
        }
        if (STAGES > 2)
        {
            int _15027 = S2_COLOR_ARG1 & 15;
            vec4 _15024;
            if (_15027 == 0)
            {
                _15024 = _14589;
            }
            else
            {
                if (_15027 == 2)
                {
                    _15024 = _3934;
                }
                else
                {
                    if (_15027 == 3)
                    {
                        _15024 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15024 = _14633;
                    }
                }
            }
            int _15044 = S2_COLOR_ARG2 & 15;
            vec4 _15041;
            if (_15044 == 0)
            {
                _15041 = _14589;
            }
            else
            {
                if (_15044 == 2)
                {
                    _15041 = _3934;
                }
                else
                {
                    if (_15044 == 3)
                    {
                        _15041 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15041 = _14633;
                    }
                }
            }
            vec4 _15058;
            if (S2_COLOR_OP == 2)
            {
                _15058 = _15024;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15058 = _15041;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15058 = _15024 * _15041;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15058 = (_15024 * _15041) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15058 = _15024 + _15041;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15058 = mix(_15041, _15024, vec4(_3934.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15058 = mix(_15041, _15024, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15058 = mix(_15041, _15024, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _15058 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15110 = S2_ALPHA_ARG1 & 15;
            vec4 _15107;
            if (_15110 == 0)
            {
                _15107 = _14589;
            }
            else
            {
                if (_15110 == 2)
                {
                    _15107 = _3934;
                }
                else
                {
                    if (_15110 == 3)
                    {
                        _15107 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15107 = _14633;
                    }
                }
            }
            int _15127 = S2_ALPHA_ARG2 & 15;
            vec4 _15124;
            if (_15127 == 0)
            {
                _15124 = _14589;
            }
            else
            {
                if (_15127 == 2)
                {
                    _15124 = _3934;
                }
                else
                {
                    if (_15127 == 3)
                    {
                        _15124 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15124 = _14633;
                    }
                }
            }
            vec4 _15141;
            if (S2_ALPHA_OP == 2)
            {
                _15141 = _15107;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15141 = _15124;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15141 = _15107 * _15124;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15141 = (_15107 * _15124) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15141 = _15107 + _15124;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15141 = mix(_15124, _15107, vec4(_3934.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15141 = mix(_15124, _15107, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15141 = mix(_15124, _15107, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _15141 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14633 = vec4(_15058.xyz, _15141.w);
        }
        if (STAGES > 3)
        {
            int _15204 = S3_COLOR_ARG1 & 15;
            vec4 _15201;
            if (_15204 == 0)
            {
                _15201 = _14589;
            }
            else
            {
                if (_15204 == 2)
                {
                    _15201 = _3935;
                }
                else
                {
                    if (_15204 == 3)
                    {
                        _15201 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15201 = _14633;
                    }
                }
            }
            int _15221 = S3_COLOR_ARG2 & 15;
            vec4 _15218;
            if (_15221 == 0)
            {
                _15218 = _14589;
            }
            else
            {
                if (_15221 == 2)
                {
                    _15218 = _3935;
                }
                else
                {
                    if (_15221 == 3)
                    {
                        _15218 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15218 = _14633;
                    }
                }
            }
            vec4 _15235;
            if (S3_COLOR_OP == 2)
            {
                _15235 = _15201;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15235 = _15218;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15235 = _15201 * _15218;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15235 = (_15201 * _15218) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15235 = _15201 + _15218;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15235 = mix(_15218, _15201, vec4(_3935.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15235 = mix(_15218, _15201, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15235 = mix(_15218, _15201, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _15235 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15287 = S3_ALPHA_ARG1 & 15;
            vec4 _15284;
            if (_15287 == 0)
            {
                _15284 = _14589;
            }
            else
            {
                if (_15287 == 2)
                {
                    _15284 = _3935;
                }
                else
                {
                    if (_15287 == 3)
                    {
                        _15284 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15284 = _14633;
                    }
                }
            }
            int _15304 = S3_ALPHA_ARG2 & 15;
            vec4 _15301;
            if (_15304 == 0)
            {
                _15301 = _14589;
            }
            else
            {
                if (_15304 == 2)
                {
                    _15301 = _3935;
                }
                else
                {
                    if (_15304 == 3)
                    {
                        _15301 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15301 = _14633;
                    }
                }
            }
            vec4 _15318;
            if (S3_ALPHA_OP == 2)
            {
                _15318 = _15284;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _15318 = _15301;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _15318 = _15284 * _15301;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _15318 = (_15284 * _15301) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _15318 = _15284 + _15301;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _15318 = mix(_15301, _15284, vec4(_3935.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _15318 = mix(_15301, _15284, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _15318 = mix(_15301, _15284, vec4(_14633.w));
                                        }
                                        else
                                        {
                                            _15318 = _14633;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _14633 = vec4(_15235.xyz, _15318.w);
        }
        _16583 = _14633;
    }
    if (ALPHA_TEST != 0)
    {
        if (_16581.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _16590 = _16581;
    vec4 _16591 = _16582;
    vec4 _16592 = _16583;
    vec3 _16593 = _16584;
    vec3 _15367;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _15428 = length(vNormal.xyz);
        vec3 _15425;
        if (_15428 > 9.9999999747524270787835121154785e-07)
        {
            _15425 = vNormal.xyz / vec3(_15428);
        }
        else
        {
            _15425 = vec3(0.0, 0.0, -1.0);
        }
        _15367 = _15425;
    }
    else
    {
        vec3 _15421 = dFdx(vView.xyz);
        vec3 _15424 = dFdy(vView.xyz);
        vec3 _15396 = normalize(cross(_15421, _15424));
        vec3 _15390;
        if (dot(_15396, vView.xyz) > 0.0)
        {
            _15390 = -_15396;
        }
        else
        {
            _15390 = _15396;
        }
        float _15403 = length(vNormal.xyz);
        if (_15403 > 9.9999999747524270787835121154785e-07)
        {
            _15390 = vNormal.xyz / vec3(_15403);
        }
        else
        {
            _15390 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_15390, _15390) < (-0.89999997615814208984375))
        {
            _15390 = -_15390;
        }
        _15367 = _15390;
    }
    vec3 _15437;
    if (lit)
    {
        vec3 _15542 = clamp(_16590.xyz, vec3(0.0), vec3(1.0));
        vec3 _15548 = abs(_15542);
        vec3 _15550 = _15548 * vec3(0.077399380505084991455078125);
        vec3 _15555 = pow((_15548 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15543;
        if (_15548.x <= 0.040449999272823333740234375)
        {
            _15543 = _15550.x;
        }
        else
        {
            _15543 = _15555.x;
        }
        float _15544;
        if (_15548.y <= 0.040449999272823333740234375)
        {
            _15544 = _15550.y;
        }
        else
        {
            _15544 = _15555.y;
        }
        float _15545;
        if (_15548.z <= 0.040449999272823333740234375)
        {
            _15545 = _15550.z;
        }
        else
        {
            _15545 = _15555.z;
        }
        vec3 _15587 = clamp(_16591.xyz, vec3(0.0), vec3(1.0));
        vec3 _15593 = abs(_15587);
        vec3 _15595 = _15593 * vec3(0.077399380505084991455078125);
        vec3 _15600 = pow((_15593 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _15588;
        if (_15593.x <= 0.040449999272823333740234375)
        {
            _15588 = _15595.x;
        }
        else
        {
            _15588 = _15600.x;
        }
        float _15589;
        if (_15593.y <= 0.040449999272823333740234375)
        {
            _15589 = _15595.y;
        }
        else
        {
            _15589 = _15600.y;
        }
        float _15590;
        if (_15593.z <= 0.040449999272823333740234375)
        {
            _15590 = _15595.z;
        }
        else
        {
            _15590 = _15600.z;
        }
        _15437 = max((vec3(ivec3(sign(_15542))) * vec3(_15543, _15544, _15545)) - (vec3(ivec3(sign(_15587))) * vec3(_15588, _15589, _15590)), vec3(0.0));
    }
    else
    {
        _15437 = vec3(0.0);
    }
    bool _15636 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _15438;
    if (lit)
    {
        _15438 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _15438 = false;
    }
    float _15439;
    if (_15438)
    {
        _15439 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _15439 = 0.0;
    }
    if (_15636)
    {
        _15439 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _15778 = vec4(_15437, _15439);
    int _15440;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _15440 = 3;
        }
        else
        {
            _15440 = 1;
        }
    }
    else
    {
        _15440 = 0;
    }
    vec3 _15658 = _15367 / vec3((abs(_15367.x) + abs(_15367.y)) + abs(_15367.z));
    vec2 _15644;
    if (_15658.z < 0.0)
    {
        float _15645;
        if (_15658.x >= 0.0)
        {
            _15645 = 1.0;
        }
        else
        {
            _15645 = -1.0;
        }
        float _15646;
        if (_15658.y >= 0.0)
        {
            _15646 = 1.0;
        }
        else
        {
            _15646 = -1.0;
        }
        _15644 = (vec2(1.0) - abs(_15658.yx)) * vec2(_15645, _15646);
    }
    else
    {
        _15644 = _15658.xy;
    }
    if (lit)
    {
        int _15503 = _15440;
        if (_15636)
        {
            _15440 = 1024;
        }
        else
        {
            _15440 = 0;
        }
        _15439 = float((_15503 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _15440);
    }
    else
    {
        _15439 = 0.0;
    }
    vec4 _15779 = vec4((_15644 * 0.5) + vec2(0.5), (-1.0) - clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _15439);
    float _15687;
    if (vView.w != 0.0)
    {
        _15687 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _15687 = 1.0;
    }
    vec4 _15780 = vec4(SceneEnvironment_1.gFogColor.xyz, _15687);
    vec3 _15712 = clamp(_16592.xyz, vec3(0.0), vec3(1.0));
    vec3 _15718 = abs(_15712);
    vec3 _15720 = _15718 * vec3(0.077399380505084991455078125);
    vec3 _15725 = pow((_15718 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _15713;
    if (_15718.x <= 0.040449999272823333740234375)
    {
        _15713 = _15720.x;
    }
    else
    {
        _15713 = _15725.x;
    }
    float _15714;
    if (_15718.y <= 0.040449999272823333740234375)
    {
        _15714 = _15720.y;
    }
    else
    {
        _15714 = _15725.y;
    }
    float _15715;
    if (_15718.z <= 0.040449999272823333740234375)
    {
        _15715 = _15720.z;
    }
    else
    {
        _15715 = _15725.z;
    }
    vec4 _15525 = vec4(vec3(ivec3(sign(_15712))) * vec3(_15713, _15714, _15715), 1.0);
    vec3 _15528 = _15525.xyz + _16593;
    vec4 _16759 = _15525;
    _16759.x = _15528.x;
    _16759.y = _15528.y;
    _16759.z = _15528.z;
    rhi_FragColor = _15778;
    rhi_FragColor1 = _15779;
    rhi_FragColor2 = _15780;
    rhi_FragColor3 = _16759;
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

