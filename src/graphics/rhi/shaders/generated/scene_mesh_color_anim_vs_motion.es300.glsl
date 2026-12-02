#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshColorAnimated SCENE_DISCARD=0 SCENE_MOTION=1), не править

struct _MatrixStorage_float4x4_ColMajorstd140
{
    vec4 data[4];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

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

struct _Array_std140_vector_int_4_4
{
    ivec4 data[4];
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

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    vec4 gViewMotion;
} SceneView_1;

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

struct RhiConstants_std140
{
    float flipY;
};

uniform RhiConstants_std140 rhi;

layout(location = 0) in vec3 inPos;
layout(location = 2) in vec4 inDiffuse;
layout(location = 4) in vec2 inUv0;
layout(location = 5) in vec2 inUv1;
layout(location = 6) in vec2 inUv2;
layout(location = 7) in vec2 inUv3;
out vec4 vDiffuse;
out vec4 vSpecular;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out float vFog;
out vec4 vMotionCur;
out vec4 vMotionPrev;

void main()
{
    vec4 _2956 = inDiffuse.zyxw;
    if (SceneEnvironment_1.gCabDimming.x != 0.0)
    {
        vec4 _809 = _2956;
        vec3 _814 = _809.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
        vec4 _3039 = _809;
        _3039.x = _814.x;
        _3039.y = _814.y;
        _3039.z = _814.z;
        _2956 = _3039;
    }
    vec4 _2957 = vec4(0.0);
    vec2 _2958 = vec2(0.0);
    vec2 _2959 = vec2(0.0);
    vec2 _2960 = vec2(0.0);
    float _2962 = 1.0;
    vec4 _836 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _840 = _836 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2955 = vec4(_840.x, _840.y * rhi.flipY, (2.0 * _840.z) - _840.w, _840.w);
    vec4 _2963 = vec4(_840.xy - (SceneView_1.gViewMotion.xy * _840.w), _840.zw);
    vec4 _2964 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _2962 = clamp((SceneEnvironment_1.gFogRange.y - abs(_836.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    vec4 _3007 = _2955;
    vec4 _3008 = _2956;
    vec4 _3009 = _2957;
    vec2 _3010 = _2958;
    vec2 _3011 = _2959;
    vec2 _3012 = _2960;
    float _3014 = _2962;
    vec4 _3015 = _2963;
    vec4 _3016 = _2964;
    vec2 _1052;
    do
    {
        vec2 _1053 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1052 = _1053;
            break;
        }
        bool _1079 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1081 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1054;
        float _1055;
        if (_1081)
        {
            float _1085 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1054 = sin(_1085);
            _1055 = cos(_1085);
        }
        else
        {
            _1054 = 0.0;
            _1055 = 1.0;
        }
        bool _1090 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1056;
        if (_1090)
        {
            if (_1079)
            {
                _1056 = _1081;
            }
            else
            {
                _1056 = false;
            }
            _1056 = !_1056;
        }
        else
        {
            _1056 = false;
        }
        vec2 _1057;
        if (_1056)
        {
            vec2 _1103 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1057 = _1103 - trunc(_1103);
        }
        else
        {
            _1057 = vec2(0.0);
        }
        bool _1108 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1108)
        {
            float _1110 = SceneFrame_1.gFrameTime.x * 4.5;
            _1054 = sin(_1110);
            _1055 = cos(_1110);
        }
        int _1114 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1079)
        {
            if (_1090)
            {
                _1053 += _1057;
            }
            else
            {
                if (_1081)
                {
                    vec2 _1201 = _1053 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1202 = _1201.y;
                    float _1205 = _1201.x;
                    _1053 = vec2(((_1202 * _1054) + (_1055 * _1205)) + SceneMaterial_1.gUvParams.data[0].x, ((_1202 * _1055) - (_1054 * _1205)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1374;
                        do
                        {
                            vec3 _1375 = inPos;
                            bool _1382 = _1114 == 3;
                            if (_1382)
                            {
                                _1375 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1388 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1393 = _1388.z;
                                _1375 = vec3(-_1388.x, -_1388.y, _1393);
                                if (abs(_1393) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3064 = _1375;
                                    _3064.z = 0.001000000047497451305389404296875;
                                    _1375 = _3064;
                                }
                                else
                                {
                                    if (_1375.z > 1.0)
                                    {
                                        vec3 _3062 = _1375;
                                        _3062.z = 1.0;
                                        _1375 = _3062;
                                    }
                                    else
                                    {
                                        if (_1375.z < (-1.0))
                                        {
                                            vec3 _3060 = _1375;
                                            _3060.z = -1.0;
                                            _1375 = _3060;
                                        }
                                    }
                                }
                                vec3 _1415 = _1375;
                                _1415.x = clamp(_1415.x, -1.0, 1.0);
                                _1375 = _1415;
                            }
                            if (_1114 == 0)
                            {
                                if (_1375.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3068 = _1375;
                                    _3068.z = 9.9999997473787516355514526367188e-06;
                                    _1375 = _3068;
                                }
                                float _1498 = abs(_1375.z);
                                _1374 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1375.x) * 0.5) / _1498) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1375.y) * 0.5) / _1498) + 0.5);
                                break;
                            }
                            bool _1445 = _1114 == 1;
                            bool _1376;
                            if (_1445)
                            {
                                _1376 = true;
                            }
                            else
                            {
                                _1376 = _1114 == 2;
                            }
                            if (_1376)
                            {
                                float _1377;
                                if (_1445)
                                {
                                    _1377 = acos(_1375.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1377 = 1.0 - (_1375.z * 0.5);
                                }
                                float _1477 = acos(_1375.x);
                                float _1378;
                                if (_1375.y < 0.0)
                                {
                                    _1378 = 6.28318500518798828125 - _1477;
                                }
                                else
                                {
                                    _1378 = _1477;
                                }
                                _1374 = vec2(_1378 * 0.15915493667125701904296875, _1377);
                                break;
                            }
                            if (_1382)
                            {
                                _1374 = vec2((_1375.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1375.z * 0.25));
                                break;
                            }
                            _1374 = _1053;
                            break;
                        } while(false);
                        _1053 = _1374;
                    }
                }
            }
            _1052 = _1053;
            break;
        }
        if (_1090)
        {
            _1053 += _1057;
        }
        if (_1081)
        {
            vec2 _1124 = _1053 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1125 = _1124.y;
            float _1128 = _1124.x;
            _1053 = vec2(((_1125 * _1054) + (_1055 * _1128)) + SceneMaterial_1.gUvParams.data[0].x, ((_1125 * _1055) - (_1054 * _1128)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1144 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1144)
        {
            vec2 _1231;
            do
            {
                vec3 _1232 = inPos;
                bool _1239 = _1114 == 3;
                if (_1239)
                {
                    _1232 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1245 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1250 = _1245.z;
                    _1232 = vec3(-_1245.x, -_1245.y, _1250);
                    if (abs(_1250) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3048 = _1232;
                        _3048.z = 9.9999997473787516355514526367188e-06;
                        _1232 = _3048;
                    }
                    else
                    {
                        if (_1232.z > 1.0)
                        {
                            vec3 _3046 = _1232;
                            _3046.z = 1.0;
                            _1232 = _3046;
                        }
                        else
                        {
                            if (_1232.z < (-1.0))
                            {
                                vec3 _3044 = _1232;
                                _3044.z = -1.0;
                                _1232 = _3044;
                            }
                        }
                    }
                    vec3 _1272 = _1232;
                    _1272.x = clamp(_1272.x, -1.0, 1.0);
                    _1232 = _1272;
                }
                if (_1114 == 0)
                {
                    if (_1232.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3052 = _1232;
                        _3052.z = 9.9999997473787516355514526367188e-06;
                        _1232 = _3052;
                    }
                    float _1355 = abs(_1232.z);
                    _1231 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1232.x) * 0.5) / _1355) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1232.y) * 0.5) / _1355) + 0.5);
                    break;
                }
                bool _1302 = _1114 == 1;
                bool _1233;
                if (_1302)
                {
                    _1233 = true;
                }
                else
                {
                    _1233 = _1114 == 2;
                }
                if (_1233)
                {
                    float _1234;
                    if (_1302)
                    {
                        _1234 = acos(_1232.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1234 = 1.0 - (_1232.z * 0.5);
                    }
                    float _1334 = acos(_1232.x);
                    float _1235;
                    if (_1232.y < 0.0)
                    {
                        _1235 = 6.28318500518798828125 - _1334;
                    }
                    else
                    {
                        _1235 = _1334;
                    }
                    _1231 = vec2(_1235 * 0.15915493667125701904296875, _1234);
                    break;
                }
                if (_1239)
                {
                    _1231 = vec2((_1232.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1232.z * 0.25));
                    break;
                }
                _1231 = _1053;
                break;
            } while(false);
            _1053 = _1231;
        }
        if (_1108)
        {
            float _1156 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1163 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1058;
            if (_1144)
            {
                _1058 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1058 = 0.00999999977648258209228515625;
            }
            vec2 _3054 = _1053;
            _3054.y = _3054.y + (((_1163 * _1055) - (_1156 * _1054)) * _1058);
            _3054.x = _3054.x + (((_1156 * _1055) + (_1163 * _1054)) * _1058);
            _1053 = _3054;
        }
        _1052 = _1053;
        break;
    } while(false);
    vec2 _1516;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1516 = _1052;
    }
    else
    {
        _1516 = vec2(0.0);
    }
    _3010 = _1516;
    vec2 _1528;
    do
    {
        vec2 _1529 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1528 = _1529;
            break;
        }
        bool _1555 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1557 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1530;
        float _1531;
        if (_1557)
        {
            float _1561 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1530 = sin(_1561);
            _1531 = cos(_1561);
        }
        else
        {
            _1530 = 0.0;
            _1531 = 1.0;
        }
        bool _1566 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1532;
        if (_1566)
        {
            if (_1555)
            {
                _1532 = _1557;
            }
            else
            {
                _1532 = false;
            }
            _1532 = !_1532;
        }
        else
        {
            _1532 = false;
        }
        vec2 _1533;
        if (_1532)
        {
            vec2 _1579 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1533 = _1579 - trunc(_1579);
        }
        else
        {
            _1533 = vec2(0.0);
        }
        bool _1584 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1584)
        {
            float _1586 = SceneFrame_1.gFrameTime.x * 4.5;
            _1530 = sin(_1586);
            _1531 = cos(_1586);
        }
        int _1590 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1555)
        {
            if (_1566)
            {
                _1529 += _1533;
            }
            else
            {
                if (_1557)
                {
                    vec2 _1677 = _1529 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1678 = _1677.y;
                    float _1681 = _1677.x;
                    _1529 = vec2(((_1678 * _1530) + (_1531 * _1681)) + SceneMaterial_1.gUvParams.data[1].x, ((_1678 * _1531) - (_1530 * _1681)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1850;
                        do
                        {
                            vec3 _1851 = inPos;
                            bool _1858 = _1590 == 3;
                            if (_1858)
                            {
                                _1851 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1864 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1869 = _1864.z;
                                _1851 = vec3(-_1864.x, -_1864.y, _1869);
                                if (abs(_1869) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3090 = _1851;
                                    _3090.z = 0.001000000047497451305389404296875;
                                    _1851 = _3090;
                                }
                                else
                                {
                                    if (_1851.z > 1.0)
                                    {
                                        vec3 _3088 = _1851;
                                        _3088.z = 1.0;
                                        _1851 = _3088;
                                    }
                                    else
                                    {
                                        if (_1851.z < (-1.0))
                                        {
                                            vec3 _3086 = _1851;
                                            _3086.z = -1.0;
                                            _1851 = _3086;
                                        }
                                    }
                                }
                                vec3 _1891 = _1851;
                                _1891.x = clamp(_1891.x, -1.0, 1.0);
                                _1851 = _1891;
                            }
                            if (_1590 == 0)
                            {
                                if (_1851.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3094 = _1851;
                                    _3094.z = 9.9999997473787516355514526367188e-06;
                                    _1851 = _3094;
                                }
                                float _1974 = abs(_1851.z);
                                _1850 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1851.x) * 0.5) / _1974) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1851.y) * 0.5) / _1974) + 0.5);
                                break;
                            }
                            bool _1921 = _1590 == 1;
                            bool _1852;
                            if (_1921)
                            {
                                _1852 = true;
                            }
                            else
                            {
                                _1852 = _1590 == 2;
                            }
                            if (_1852)
                            {
                                float _1853;
                                if (_1921)
                                {
                                    _1853 = acos(_1851.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1853 = 1.0 - (_1851.z * 0.5);
                                }
                                float _1953 = acos(_1851.x);
                                float _1854;
                                if (_1851.y < 0.0)
                                {
                                    _1854 = 6.28318500518798828125 - _1953;
                                }
                                else
                                {
                                    _1854 = _1953;
                                }
                                _1850 = vec2(_1854 * 0.15915493667125701904296875, _1853);
                                break;
                            }
                            if (_1858)
                            {
                                _1850 = vec2((_1851.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1851.z * 0.25));
                                break;
                            }
                            _1850 = _1529;
                            break;
                        } while(false);
                        _1529 = _1850;
                    }
                }
            }
            _1528 = _1529;
            break;
        }
        if (_1566)
        {
            _1529 += _1533;
        }
        if (_1557)
        {
            vec2 _1600 = _1529 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1601 = _1600.y;
            float _1604 = _1600.x;
            _1529 = vec2(((_1601 * _1530) + (_1531 * _1604)) + SceneMaterial_1.gUvParams.data[1].x, ((_1601 * _1531) - (_1530 * _1604)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1620 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1620)
        {
            vec2 _1707;
            do
            {
                vec3 _1708 = inPos;
                bool _1715 = _1590 == 3;
                if (_1715)
                {
                    _1708 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1721 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1726 = _1721.z;
                    _1708 = vec3(-_1721.x, -_1721.y, _1726);
                    if (abs(_1726) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3074 = _1708;
                        _3074.z = 9.9999997473787516355514526367188e-06;
                        _1708 = _3074;
                    }
                    else
                    {
                        if (_1708.z > 1.0)
                        {
                            vec3 _3072 = _1708;
                            _3072.z = 1.0;
                            _1708 = _3072;
                        }
                        else
                        {
                            if (_1708.z < (-1.0))
                            {
                                vec3 _3070 = _1708;
                                _3070.z = -1.0;
                                _1708 = _3070;
                            }
                        }
                    }
                    vec3 _1748 = _1708;
                    _1748.x = clamp(_1748.x, -1.0, 1.0);
                    _1708 = _1748;
                }
                if (_1590 == 0)
                {
                    if (_1708.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3078 = _1708;
                        _3078.z = 9.9999997473787516355514526367188e-06;
                        _1708 = _3078;
                    }
                    float _1831 = abs(_1708.z);
                    _1707 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1708.x) * 0.5) / _1831) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1708.y) * 0.5) / _1831) + 0.5);
                    break;
                }
                bool _1778 = _1590 == 1;
                bool _1709;
                if (_1778)
                {
                    _1709 = true;
                }
                else
                {
                    _1709 = _1590 == 2;
                }
                if (_1709)
                {
                    float _1710;
                    if (_1778)
                    {
                        _1710 = acos(_1708.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1710 = 1.0 - (_1708.z * 0.5);
                    }
                    float _1810 = acos(_1708.x);
                    float _1711;
                    if (_1708.y < 0.0)
                    {
                        _1711 = 6.28318500518798828125 - _1810;
                    }
                    else
                    {
                        _1711 = _1810;
                    }
                    _1707 = vec2(_1711 * 0.15915493667125701904296875, _1710);
                    break;
                }
                if (_1715)
                {
                    _1707 = vec2((_1708.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1708.z * 0.25));
                    break;
                }
                _1707 = _1529;
                break;
            } while(false);
            _1529 = _1707;
        }
        if (_1584)
        {
            float _1632 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1639 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1534;
            if (_1620)
            {
                _1534 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1534 = 0.00999999977648258209228515625;
            }
            vec2 _3080 = _1529;
            _3080.y = _3080.y + (((_1639 * _1531) - (_1632 * _1530)) * _1534);
            _3080.x = _3080.x + (((_1632 * _1531) + (_1639 * _1530)) * _1534);
            _1529 = _3080;
        }
        _1528 = _1529;
        break;
    } while(false);
    vec2 _1992;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1992 = _1528;
    }
    else
    {
        _1992 = vec2(0.0);
    }
    _3011 = _1992;
    vec2 _2004;
    do
    {
        vec2 _2005 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2004 = _2005;
            break;
        }
        bool _2031 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2033 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2006;
        float _2007;
        if (_2033)
        {
            float _2037 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2006 = sin(_2037);
            _2007 = cos(_2037);
        }
        else
        {
            _2006 = 0.0;
            _2007 = 1.0;
        }
        bool _2042 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2008;
        if (_2042)
        {
            if (_2031)
            {
                _2008 = _2033;
            }
            else
            {
                _2008 = false;
            }
            _2008 = !_2008;
        }
        else
        {
            _2008 = false;
        }
        vec2 _2009;
        if (_2008)
        {
            vec2 _2055 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2009 = _2055 - trunc(_2055);
        }
        else
        {
            _2009 = vec2(0.0);
        }
        bool _2060 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2060)
        {
            float _2062 = SceneFrame_1.gFrameTime.x * 4.5;
            _2006 = sin(_2062);
            _2007 = cos(_2062);
        }
        int _2066 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2031)
        {
            if (_2042)
            {
                _2005 += _2009;
            }
            else
            {
                if (_2033)
                {
                    vec2 _2153 = _2005 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2154 = _2153.y;
                    float _2157 = _2153.x;
                    _2005 = vec2(((_2154 * _2006) + (_2007 * _2157)) + SceneMaterial_1.gUvParams.data[2].x, ((_2154 * _2007) - (_2006 * _2157)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2326;
                        do
                        {
                            vec3 _2327 = inPos;
                            bool _2334 = _2066 == 3;
                            if (_2334)
                            {
                                _2327 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2340 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2345 = _2340.z;
                                _2327 = vec3(-_2340.x, -_2340.y, _2345);
                                if (abs(_2345) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3116 = _2327;
                                    _3116.z = 0.001000000047497451305389404296875;
                                    _2327 = _3116;
                                }
                                else
                                {
                                    if (_2327.z > 1.0)
                                    {
                                        vec3 _3114 = _2327;
                                        _3114.z = 1.0;
                                        _2327 = _3114;
                                    }
                                    else
                                    {
                                        if (_2327.z < (-1.0))
                                        {
                                            vec3 _3112 = _2327;
                                            _3112.z = -1.0;
                                            _2327 = _3112;
                                        }
                                    }
                                }
                                vec3 _2367 = _2327;
                                _2367.x = clamp(_2367.x, -1.0, 1.0);
                                _2327 = _2367;
                            }
                            if (_2066 == 0)
                            {
                                if (_2327.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3120 = _2327;
                                    _3120.z = 9.9999997473787516355514526367188e-06;
                                    _2327 = _3120;
                                }
                                float _2450 = abs(_2327.z);
                                _2326 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2327.x) * 0.5) / _2450) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2327.y) * 0.5) / _2450) + 0.5);
                                break;
                            }
                            bool _2397 = _2066 == 1;
                            bool _2328;
                            if (_2397)
                            {
                                _2328 = true;
                            }
                            else
                            {
                                _2328 = _2066 == 2;
                            }
                            if (_2328)
                            {
                                float _2329;
                                if (_2397)
                                {
                                    _2329 = acos(_2327.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2329 = 1.0 - (_2327.z * 0.5);
                                }
                                float _2429 = acos(_2327.x);
                                float _2330;
                                if (_2327.y < 0.0)
                                {
                                    _2330 = 6.28318500518798828125 - _2429;
                                }
                                else
                                {
                                    _2330 = _2429;
                                }
                                _2326 = vec2(_2330 * 0.15915493667125701904296875, _2329);
                                break;
                            }
                            if (_2334)
                            {
                                _2326 = vec2((_2327.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2327.z * 0.25));
                                break;
                            }
                            _2326 = _2005;
                            break;
                        } while(false);
                        _2005 = _2326;
                    }
                }
            }
            _2004 = _2005;
            break;
        }
        if (_2042)
        {
            _2005 += _2009;
        }
        if (_2033)
        {
            vec2 _2076 = _2005 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2077 = _2076.y;
            float _2080 = _2076.x;
            _2005 = vec2(((_2077 * _2006) + (_2007 * _2080)) + SceneMaterial_1.gUvParams.data[2].x, ((_2077 * _2007) - (_2006 * _2080)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2096 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2096)
        {
            vec2 _2183;
            do
            {
                vec3 _2184 = inPos;
                bool _2191 = _2066 == 3;
                if (_2191)
                {
                    _2184 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2197 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2202 = _2197.z;
                    _2184 = vec3(-_2197.x, -_2197.y, _2202);
                    if (abs(_2202) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3100 = _2184;
                        _3100.z = 9.9999997473787516355514526367188e-06;
                        _2184 = _3100;
                    }
                    else
                    {
                        if (_2184.z > 1.0)
                        {
                            vec3 _3098 = _2184;
                            _3098.z = 1.0;
                            _2184 = _3098;
                        }
                        else
                        {
                            if (_2184.z < (-1.0))
                            {
                                vec3 _3096 = _2184;
                                _3096.z = -1.0;
                                _2184 = _3096;
                            }
                        }
                    }
                    vec3 _2224 = _2184;
                    _2224.x = clamp(_2224.x, -1.0, 1.0);
                    _2184 = _2224;
                }
                if (_2066 == 0)
                {
                    if (_2184.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3104 = _2184;
                        _3104.z = 9.9999997473787516355514526367188e-06;
                        _2184 = _3104;
                    }
                    float _2307 = abs(_2184.z);
                    _2183 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2184.x) * 0.5) / _2307) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2184.y) * 0.5) / _2307) + 0.5);
                    break;
                }
                bool _2254 = _2066 == 1;
                bool _2185;
                if (_2254)
                {
                    _2185 = true;
                }
                else
                {
                    _2185 = _2066 == 2;
                }
                if (_2185)
                {
                    float _2186;
                    if (_2254)
                    {
                        _2186 = acos(_2184.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2186 = 1.0 - (_2184.z * 0.5);
                    }
                    float _2286 = acos(_2184.x);
                    float _2187;
                    if (_2184.y < 0.0)
                    {
                        _2187 = 6.28318500518798828125 - _2286;
                    }
                    else
                    {
                        _2187 = _2286;
                    }
                    _2183 = vec2(_2187 * 0.15915493667125701904296875, _2186);
                    break;
                }
                if (_2191)
                {
                    _2183 = vec2((_2184.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2184.z * 0.25));
                    break;
                }
                _2183 = _2005;
                break;
            } while(false);
            _2005 = _2183;
        }
        if (_2060)
        {
            float _2108 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2115 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2010;
            if (_2096)
            {
                _2010 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2010 = 0.00999999977648258209228515625;
            }
            vec2 _3106 = _2005;
            _3106.y = _3106.y + (((_2115 * _2007) - (_2108 * _2006)) * _2010);
            _3106.x = _3106.x + (((_2108 * _2007) + (_2115 * _2006)) * _2010);
            _2005 = _3106;
        }
        _2004 = _2005;
        break;
    } while(false);
    vec2 _2468;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2468 = _2004;
    }
    else
    {
        _2468 = vec2(0.0);
    }
    _3012 = _2468;
    vec2 _2480;
    do
    {
        vec2 _2481 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2480 = _2481;
            break;
        }
        bool _2507 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2509 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2482;
        float _2483;
        if (_2509)
        {
            float _2513 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2482 = sin(_2513);
            _2483 = cos(_2513);
        }
        else
        {
            _2482 = 0.0;
            _2483 = 1.0;
        }
        bool _2518 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2484;
        if (_2518)
        {
            if (_2507)
            {
                _2484 = _2509;
            }
            else
            {
                _2484 = false;
            }
            _2484 = !_2484;
        }
        else
        {
            _2484 = false;
        }
        vec2 _2485;
        if (_2484)
        {
            vec2 _2531 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2485 = _2531 - trunc(_2531);
        }
        else
        {
            _2485 = vec2(0.0);
        }
        bool _2536 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2536)
        {
            float _2538 = SceneFrame_1.gFrameTime.x * 4.5;
            _2482 = sin(_2538);
            _2483 = cos(_2538);
        }
        int _2542 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2507)
        {
            if (_2518)
            {
                _2481 += _2485;
            }
            else
            {
                if (_2509)
                {
                    vec2 _2629 = _2481 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2630 = _2629.y;
                    float _2633 = _2629.x;
                    _2481 = vec2(((_2630 * _2482) + (_2483 * _2633)) + SceneMaterial_1.gUvParams.data[3].x, ((_2630 * _2483) - (_2482 * _2633)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2802;
                        do
                        {
                            vec3 _2803 = inPos;
                            bool _2810 = _2542 == 3;
                            if (_2810)
                            {
                                _2803 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2816 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2821 = _2816.z;
                                _2803 = vec3(-_2816.x, -_2816.y, _2821);
                                if (abs(_2821) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3142 = _2803;
                                    _3142.z = 0.001000000047497451305389404296875;
                                    _2803 = _3142;
                                }
                                else
                                {
                                    if (_2803.z > 1.0)
                                    {
                                        vec3 _3140 = _2803;
                                        _3140.z = 1.0;
                                        _2803 = _3140;
                                    }
                                    else
                                    {
                                        if (_2803.z < (-1.0))
                                        {
                                            vec3 _3138 = _2803;
                                            _3138.z = -1.0;
                                            _2803 = _3138;
                                        }
                                    }
                                }
                                vec3 _2843 = _2803;
                                _2843.x = clamp(_2843.x, -1.0, 1.0);
                                _2803 = _2843;
                            }
                            if (_2542 == 0)
                            {
                                if (_2803.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3146 = _2803;
                                    _3146.z = 9.9999997473787516355514526367188e-06;
                                    _2803 = _3146;
                                }
                                float _2926 = abs(_2803.z);
                                _2802 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2803.x) * 0.5) / _2926) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2803.y) * 0.5) / _2926) + 0.5);
                                break;
                            }
                            bool _2873 = _2542 == 1;
                            bool _2804;
                            if (_2873)
                            {
                                _2804 = true;
                            }
                            else
                            {
                                _2804 = _2542 == 2;
                            }
                            if (_2804)
                            {
                                float _2805;
                                if (_2873)
                                {
                                    _2805 = acos(_2803.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2805 = 1.0 - (_2803.z * 0.5);
                                }
                                float _2905 = acos(_2803.x);
                                float _2806;
                                if (_2803.y < 0.0)
                                {
                                    _2806 = 6.28318500518798828125 - _2905;
                                }
                                else
                                {
                                    _2806 = _2905;
                                }
                                _2802 = vec2(_2806 * 0.15915493667125701904296875, _2805);
                                break;
                            }
                            if (_2810)
                            {
                                _2802 = vec2((_2803.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2803.z * 0.25));
                                break;
                            }
                            _2802 = _2481;
                            break;
                        } while(false);
                        _2481 = _2802;
                    }
                }
            }
            _2480 = _2481;
            break;
        }
        if (_2518)
        {
            _2481 += _2485;
        }
        if (_2509)
        {
            vec2 _2552 = _2481 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2553 = _2552.y;
            float _2556 = _2552.x;
            _2481 = vec2(((_2553 * _2482) + (_2483 * _2556)) + SceneMaterial_1.gUvParams.data[3].x, ((_2553 * _2483) - (_2482 * _2556)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2572 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2572)
        {
            vec2 _2659;
            do
            {
                vec3 _2660 = inPos;
                bool _2667 = _2542 == 3;
                if (_2667)
                {
                    _2660 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2673 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2678 = _2673.z;
                    _2660 = vec3(-_2673.x, -_2673.y, _2678);
                    if (abs(_2678) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3126 = _2660;
                        _3126.z = 9.9999997473787516355514526367188e-06;
                        _2660 = _3126;
                    }
                    else
                    {
                        if (_2660.z > 1.0)
                        {
                            vec3 _3124 = _2660;
                            _3124.z = 1.0;
                            _2660 = _3124;
                        }
                        else
                        {
                            if (_2660.z < (-1.0))
                            {
                                vec3 _3122 = _2660;
                                _3122.z = -1.0;
                                _2660 = _3122;
                            }
                        }
                    }
                    vec3 _2700 = _2660;
                    _2700.x = clamp(_2700.x, -1.0, 1.0);
                    _2660 = _2700;
                }
                if (_2542 == 0)
                {
                    if (_2660.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3130 = _2660;
                        _3130.z = 9.9999997473787516355514526367188e-06;
                        _2660 = _3130;
                    }
                    float _2783 = abs(_2660.z);
                    _2659 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2660.x) * 0.5) / _2783) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2660.y) * 0.5) / _2783) + 0.5);
                    break;
                }
                bool _2730 = _2542 == 1;
                bool _2661;
                if (_2730)
                {
                    _2661 = true;
                }
                else
                {
                    _2661 = _2542 == 2;
                }
                if (_2661)
                {
                    float _2662;
                    if (_2730)
                    {
                        _2662 = acos(_2660.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2662 = 1.0 - (_2660.z * 0.5);
                    }
                    float _2762 = acos(_2660.x);
                    float _2663;
                    if (_2660.y < 0.0)
                    {
                        _2663 = 6.28318500518798828125 - _2762;
                    }
                    else
                    {
                        _2663 = _2762;
                    }
                    _2659 = vec2(_2663 * 0.15915493667125701904296875, _2662);
                    break;
                }
                if (_2667)
                {
                    _2659 = vec2((_2660.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2660.z * 0.25));
                    break;
                }
                _2659 = _2481;
                break;
            } while(false);
            _2481 = _2659;
        }
        if (_2536)
        {
            float _2584 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2591 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2486;
            if (_2572)
            {
                _2486 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2486 = 0.00999999977648258209228515625;
            }
            vec2 _3132 = _2481;
            _3132.y = _3132.y + (((_2591 * _2483) - (_2584 * _2482)) * _2486);
            _3132.x = _3132.x + (((_2584 * _2483) + (_2591 * _2482)) * _2486);
            _2481 = _3132;
        }
        _2480 = _2481;
        break;
    } while(false);
    vec2 _2944;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2944 = _2480;
    }
    else
    {
        _2944 = vec2(0.0);
    }
    gl_Position = _3007;
    vDiffuse = _3008;
    vSpecular = _3009;
    vUv0 = _3010;
    vUv1 = _3011;
    vUv2 = _3012;
    vUv3 = _2944;
    vFog = _3014;
    vMotionCur = _3015;
    vMotionPrev = _3016;
    gl_PointSize = 1.0;
}

