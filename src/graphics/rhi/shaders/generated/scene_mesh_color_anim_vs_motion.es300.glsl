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

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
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
    _Array_std140_vector_float_4_6 gDials;
    vec4 gDialTint;
    _MatrixStorage_float4x4_ColMajorstd140 gDialClipToWorld;
    vec4 gDialViewport;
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
    vec4 _2958 = inDiffuse.zyxw;
    if (SceneEnvironment_1.gCabDimming.x != 0.0)
    {
        vec4 _811 = _2958;
        vec3 _816 = _811.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
        vec4 _3041 = _811;
        _3041.x = _816.x;
        _3041.y = _816.y;
        _3041.z = _816.z;
        _2958 = _3041;
    }
    vec4 _2959 = vec4(0.0);
    vec2 _2960 = vec2(0.0);
    vec2 _2961 = vec2(0.0);
    vec2 _2962 = vec2(0.0);
    float _2964 = 1.0;
    vec4 _838 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _842 = _838 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2957 = vec4(_842.x, _842.y * rhi.flipY, (2.0 * _842.z) - _842.w, _842.w);
    vec4 _2965 = vec4(_842.xy - (SceneView_1.gViewMotion.xy * _842.w), _842.zw);
    vec4 _2966 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _2964 = clamp((SceneEnvironment_1.gFogRange.y - abs(_838.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    vec4 _3009 = _2957;
    vec4 _3010 = _2958;
    vec4 _3011 = _2959;
    vec2 _3012 = _2960;
    vec2 _3013 = _2961;
    vec2 _3014 = _2962;
    float _3016 = _2964;
    vec4 _3017 = _2965;
    vec4 _3018 = _2966;
    vec2 _1054;
    do
    {
        vec2 _1055 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1054 = _1055;
            break;
        }
        bool _1081 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1083 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1056;
        float _1057;
        if (_1083)
        {
            float _1087 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1056 = sin(_1087);
            _1057 = cos(_1087);
        }
        else
        {
            _1056 = 0.0;
            _1057 = 1.0;
        }
        bool _1092 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1058;
        if (_1092)
        {
            if (_1081)
            {
                _1058 = _1083;
            }
            else
            {
                _1058 = false;
            }
            _1058 = !_1058;
        }
        else
        {
            _1058 = false;
        }
        vec2 _1059;
        if (_1058)
        {
            vec2 _1105 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1059 = _1105 - trunc(_1105);
        }
        else
        {
            _1059 = vec2(0.0);
        }
        bool _1110 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1110)
        {
            float _1112 = SceneFrame_1.gFrameTime.x * 4.5;
            _1056 = sin(_1112);
            _1057 = cos(_1112);
        }
        int _1116 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1081)
        {
            if (_1092)
            {
                _1055 += _1059;
            }
            else
            {
                if (_1083)
                {
                    vec2 _1203 = _1055 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1204 = _1203.y;
                    float _1207 = _1203.x;
                    _1055 = vec2(((_1204 * _1056) + (_1057 * _1207)) + SceneMaterial_1.gUvParams.data[0].x, ((_1204 * _1057) - (_1056 * _1207)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1376;
                        do
                        {
                            vec3 _1377 = inPos;
                            bool _1384 = _1116 == 3;
                            if (_1384)
                            {
                                _1377 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1390 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1395 = _1390.z;
                                _1377 = vec3(-_1390.x, -_1390.y, _1395);
                                if (abs(_1395) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3066 = _1377;
                                    _3066.z = 0.001000000047497451305389404296875;
                                    _1377 = _3066;
                                }
                                else
                                {
                                    if (_1377.z > 1.0)
                                    {
                                        vec3 _3064 = _1377;
                                        _3064.z = 1.0;
                                        _1377 = _3064;
                                    }
                                    else
                                    {
                                        if (_1377.z < (-1.0))
                                        {
                                            vec3 _3062 = _1377;
                                            _3062.z = -1.0;
                                            _1377 = _3062;
                                        }
                                    }
                                }
                                vec3 _1417 = _1377;
                                _1417.x = clamp(_1417.x, -1.0, 1.0);
                                _1377 = _1417;
                            }
                            if (_1116 == 0)
                            {
                                if (_1377.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3070 = _1377;
                                    _3070.z = 9.9999997473787516355514526367188e-06;
                                    _1377 = _3070;
                                }
                                float _1500 = abs(_1377.z);
                                _1376 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1377.x) * 0.5) / _1500) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1377.y) * 0.5) / _1500) + 0.5);
                                break;
                            }
                            bool _1447 = _1116 == 1;
                            bool _1378;
                            if (_1447)
                            {
                                _1378 = true;
                            }
                            else
                            {
                                _1378 = _1116 == 2;
                            }
                            if (_1378)
                            {
                                float _1379;
                                if (_1447)
                                {
                                    _1379 = acos(_1377.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1379 = 1.0 - (_1377.z * 0.5);
                                }
                                float _1479 = acos(_1377.x);
                                float _1380;
                                if (_1377.y < 0.0)
                                {
                                    _1380 = 6.28318500518798828125 - _1479;
                                }
                                else
                                {
                                    _1380 = _1479;
                                }
                                _1376 = vec2(_1380 * 0.15915493667125701904296875, _1379);
                                break;
                            }
                            if (_1384)
                            {
                                _1376 = vec2((_1377.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1377.z * 0.25));
                                break;
                            }
                            _1376 = _1055;
                            break;
                        } while(false);
                        _1055 = _1376;
                    }
                }
            }
            _1054 = _1055;
            break;
        }
        if (_1092)
        {
            _1055 += _1059;
        }
        if (_1083)
        {
            vec2 _1126 = _1055 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1127 = _1126.y;
            float _1130 = _1126.x;
            _1055 = vec2(((_1127 * _1056) + (_1057 * _1130)) + SceneMaterial_1.gUvParams.data[0].x, ((_1127 * _1057) - (_1056 * _1130)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1146 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1146)
        {
            vec2 _1233;
            do
            {
                vec3 _1234 = inPos;
                bool _1241 = _1116 == 3;
                if (_1241)
                {
                    _1234 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1247 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1252 = _1247.z;
                    _1234 = vec3(-_1247.x, -_1247.y, _1252);
                    if (abs(_1252) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3050 = _1234;
                        _3050.z = 9.9999997473787516355514526367188e-06;
                        _1234 = _3050;
                    }
                    else
                    {
                        if (_1234.z > 1.0)
                        {
                            vec3 _3048 = _1234;
                            _3048.z = 1.0;
                            _1234 = _3048;
                        }
                        else
                        {
                            if (_1234.z < (-1.0))
                            {
                                vec3 _3046 = _1234;
                                _3046.z = -1.0;
                                _1234 = _3046;
                            }
                        }
                    }
                    vec3 _1274 = _1234;
                    _1274.x = clamp(_1274.x, -1.0, 1.0);
                    _1234 = _1274;
                }
                if (_1116 == 0)
                {
                    if (_1234.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3054 = _1234;
                        _3054.z = 9.9999997473787516355514526367188e-06;
                        _1234 = _3054;
                    }
                    float _1357 = abs(_1234.z);
                    _1233 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1234.x) * 0.5) / _1357) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1234.y) * 0.5) / _1357) + 0.5);
                    break;
                }
                bool _1304 = _1116 == 1;
                bool _1235;
                if (_1304)
                {
                    _1235 = true;
                }
                else
                {
                    _1235 = _1116 == 2;
                }
                if (_1235)
                {
                    float _1236;
                    if (_1304)
                    {
                        _1236 = acos(_1234.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1236 = 1.0 - (_1234.z * 0.5);
                    }
                    float _1336 = acos(_1234.x);
                    float _1237;
                    if (_1234.y < 0.0)
                    {
                        _1237 = 6.28318500518798828125 - _1336;
                    }
                    else
                    {
                        _1237 = _1336;
                    }
                    _1233 = vec2(_1237 * 0.15915493667125701904296875, _1236);
                    break;
                }
                if (_1241)
                {
                    _1233 = vec2((_1234.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1234.z * 0.25));
                    break;
                }
                _1233 = _1055;
                break;
            } while(false);
            _1055 = _1233;
        }
        if (_1110)
        {
            float _1158 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1165 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1060;
            if (_1146)
            {
                _1060 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1060 = 0.00999999977648258209228515625;
            }
            vec2 _3056 = _1055;
            _3056.y = _3056.y + (((_1165 * _1057) - (_1158 * _1056)) * _1060);
            _3056.x = _3056.x + (((_1158 * _1057) + (_1165 * _1056)) * _1060);
            _1055 = _3056;
        }
        _1054 = _1055;
        break;
    } while(false);
    vec2 _1518;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1518 = _1054;
    }
    else
    {
        _1518 = vec2(0.0);
    }
    _3012 = _1518;
    vec2 _1530;
    do
    {
        vec2 _1531 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1530 = _1531;
            break;
        }
        bool _1557 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1559 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1532;
        float _1533;
        if (_1559)
        {
            float _1563 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1532 = sin(_1563);
            _1533 = cos(_1563);
        }
        else
        {
            _1532 = 0.0;
            _1533 = 1.0;
        }
        bool _1568 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1534;
        if (_1568)
        {
            if (_1557)
            {
                _1534 = _1559;
            }
            else
            {
                _1534 = false;
            }
            _1534 = !_1534;
        }
        else
        {
            _1534 = false;
        }
        vec2 _1535;
        if (_1534)
        {
            vec2 _1581 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1535 = _1581 - trunc(_1581);
        }
        else
        {
            _1535 = vec2(0.0);
        }
        bool _1586 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1586)
        {
            float _1588 = SceneFrame_1.gFrameTime.x * 4.5;
            _1532 = sin(_1588);
            _1533 = cos(_1588);
        }
        int _1592 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1557)
        {
            if (_1568)
            {
                _1531 += _1535;
            }
            else
            {
                if (_1559)
                {
                    vec2 _1679 = _1531 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1680 = _1679.y;
                    float _1683 = _1679.x;
                    _1531 = vec2(((_1680 * _1532) + (_1533 * _1683)) + SceneMaterial_1.gUvParams.data[1].x, ((_1680 * _1533) - (_1532 * _1683)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1852;
                        do
                        {
                            vec3 _1853 = inPos;
                            bool _1860 = _1592 == 3;
                            if (_1860)
                            {
                                _1853 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1866 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1871 = _1866.z;
                                _1853 = vec3(-_1866.x, -_1866.y, _1871);
                                if (abs(_1871) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3092 = _1853;
                                    _3092.z = 0.001000000047497451305389404296875;
                                    _1853 = _3092;
                                }
                                else
                                {
                                    if (_1853.z > 1.0)
                                    {
                                        vec3 _3090 = _1853;
                                        _3090.z = 1.0;
                                        _1853 = _3090;
                                    }
                                    else
                                    {
                                        if (_1853.z < (-1.0))
                                        {
                                            vec3 _3088 = _1853;
                                            _3088.z = -1.0;
                                            _1853 = _3088;
                                        }
                                    }
                                }
                                vec3 _1893 = _1853;
                                _1893.x = clamp(_1893.x, -1.0, 1.0);
                                _1853 = _1893;
                            }
                            if (_1592 == 0)
                            {
                                if (_1853.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3096 = _1853;
                                    _3096.z = 9.9999997473787516355514526367188e-06;
                                    _1853 = _3096;
                                }
                                float _1976 = abs(_1853.z);
                                _1852 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1853.x) * 0.5) / _1976) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1853.y) * 0.5) / _1976) + 0.5);
                                break;
                            }
                            bool _1923 = _1592 == 1;
                            bool _1854;
                            if (_1923)
                            {
                                _1854 = true;
                            }
                            else
                            {
                                _1854 = _1592 == 2;
                            }
                            if (_1854)
                            {
                                float _1855;
                                if (_1923)
                                {
                                    _1855 = acos(_1853.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1855 = 1.0 - (_1853.z * 0.5);
                                }
                                float _1955 = acos(_1853.x);
                                float _1856;
                                if (_1853.y < 0.0)
                                {
                                    _1856 = 6.28318500518798828125 - _1955;
                                }
                                else
                                {
                                    _1856 = _1955;
                                }
                                _1852 = vec2(_1856 * 0.15915493667125701904296875, _1855);
                                break;
                            }
                            if (_1860)
                            {
                                _1852 = vec2((_1853.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1853.z * 0.25));
                                break;
                            }
                            _1852 = _1531;
                            break;
                        } while(false);
                        _1531 = _1852;
                    }
                }
            }
            _1530 = _1531;
            break;
        }
        if (_1568)
        {
            _1531 += _1535;
        }
        if (_1559)
        {
            vec2 _1602 = _1531 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1603 = _1602.y;
            float _1606 = _1602.x;
            _1531 = vec2(((_1603 * _1532) + (_1533 * _1606)) + SceneMaterial_1.gUvParams.data[1].x, ((_1603 * _1533) - (_1532 * _1606)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1622 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1622)
        {
            vec2 _1709;
            do
            {
                vec3 _1710 = inPos;
                bool _1717 = _1592 == 3;
                if (_1717)
                {
                    _1710 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1723 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1728 = _1723.z;
                    _1710 = vec3(-_1723.x, -_1723.y, _1728);
                    if (abs(_1728) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3076 = _1710;
                        _3076.z = 9.9999997473787516355514526367188e-06;
                        _1710 = _3076;
                    }
                    else
                    {
                        if (_1710.z > 1.0)
                        {
                            vec3 _3074 = _1710;
                            _3074.z = 1.0;
                            _1710 = _3074;
                        }
                        else
                        {
                            if (_1710.z < (-1.0))
                            {
                                vec3 _3072 = _1710;
                                _3072.z = -1.0;
                                _1710 = _3072;
                            }
                        }
                    }
                    vec3 _1750 = _1710;
                    _1750.x = clamp(_1750.x, -1.0, 1.0);
                    _1710 = _1750;
                }
                if (_1592 == 0)
                {
                    if (_1710.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3080 = _1710;
                        _3080.z = 9.9999997473787516355514526367188e-06;
                        _1710 = _3080;
                    }
                    float _1833 = abs(_1710.z);
                    _1709 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1710.x) * 0.5) / _1833) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1710.y) * 0.5) / _1833) + 0.5);
                    break;
                }
                bool _1780 = _1592 == 1;
                bool _1711;
                if (_1780)
                {
                    _1711 = true;
                }
                else
                {
                    _1711 = _1592 == 2;
                }
                if (_1711)
                {
                    float _1712;
                    if (_1780)
                    {
                        _1712 = acos(_1710.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1712 = 1.0 - (_1710.z * 0.5);
                    }
                    float _1812 = acos(_1710.x);
                    float _1713;
                    if (_1710.y < 0.0)
                    {
                        _1713 = 6.28318500518798828125 - _1812;
                    }
                    else
                    {
                        _1713 = _1812;
                    }
                    _1709 = vec2(_1713 * 0.15915493667125701904296875, _1712);
                    break;
                }
                if (_1717)
                {
                    _1709 = vec2((_1710.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1710.z * 0.25));
                    break;
                }
                _1709 = _1531;
                break;
            } while(false);
            _1531 = _1709;
        }
        if (_1586)
        {
            float _1634 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1641 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1536;
            if (_1622)
            {
                _1536 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1536 = 0.00999999977648258209228515625;
            }
            vec2 _3082 = _1531;
            _3082.y = _3082.y + (((_1641 * _1533) - (_1634 * _1532)) * _1536);
            _3082.x = _3082.x + (((_1634 * _1533) + (_1641 * _1532)) * _1536);
            _1531 = _3082;
        }
        _1530 = _1531;
        break;
    } while(false);
    vec2 _1994;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1994 = _1530;
    }
    else
    {
        _1994 = vec2(0.0);
    }
    _3013 = _1994;
    vec2 _2006;
    do
    {
        vec2 _2007 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2006 = _2007;
            break;
        }
        bool _2033 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2035 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2008;
        float _2009;
        if (_2035)
        {
            float _2039 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2008 = sin(_2039);
            _2009 = cos(_2039);
        }
        else
        {
            _2008 = 0.0;
            _2009 = 1.0;
        }
        bool _2044 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2010;
        if (_2044)
        {
            if (_2033)
            {
                _2010 = _2035;
            }
            else
            {
                _2010 = false;
            }
            _2010 = !_2010;
        }
        else
        {
            _2010 = false;
        }
        vec2 _2011;
        if (_2010)
        {
            vec2 _2057 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2011 = _2057 - trunc(_2057);
        }
        else
        {
            _2011 = vec2(0.0);
        }
        bool _2062 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2062)
        {
            float _2064 = SceneFrame_1.gFrameTime.x * 4.5;
            _2008 = sin(_2064);
            _2009 = cos(_2064);
        }
        int _2068 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2033)
        {
            if (_2044)
            {
                _2007 += _2011;
            }
            else
            {
                if (_2035)
                {
                    vec2 _2155 = _2007 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2156 = _2155.y;
                    float _2159 = _2155.x;
                    _2007 = vec2(((_2156 * _2008) + (_2009 * _2159)) + SceneMaterial_1.gUvParams.data[2].x, ((_2156 * _2009) - (_2008 * _2159)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2328;
                        do
                        {
                            vec3 _2329 = inPos;
                            bool _2336 = _2068 == 3;
                            if (_2336)
                            {
                                _2329 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2342 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2347 = _2342.z;
                                _2329 = vec3(-_2342.x, -_2342.y, _2347);
                                if (abs(_2347) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3118 = _2329;
                                    _3118.z = 0.001000000047497451305389404296875;
                                    _2329 = _3118;
                                }
                                else
                                {
                                    if (_2329.z > 1.0)
                                    {
                                        vec3 _3116 = _2329;
                                        _3116.z = 1.0;
                                        _2329 = _3116;
                                    }
                                    else
                                    {
                                        if (_2329.z < (-1.0))
                                        {
                                            vec3 _3114 = _2329;
                                            _3114.z = -1.0;
                                            _2329 = _3114;
                                        }
                                    }
                                }
                                vec3 _2369 = _2329;
                                _2369.x = clamp(_2369.x, -1.0, 1.0);
                                _2329 = _2369;
                            }
                            if (_2068 == 0)
                            {
                                if (_2329.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3122 = _2329;
                                    _3122.z = 9.9999997473787516355514526367188e-06;
                                    _2329 = _3122;
                                }
                                float _2452 = abs(_2329.z);
                                _2328 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2329.x) * 0.5) / _2452) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2329.y) * 0.5) / _2452) + 0.5);
                                break;
                            }
                            bool _2399 = _2068 == 1;
                            bool _2330;
                            if (_2399)
                            {
                                _2330 = true;
                            }
                            else
                            {
                                _2330 = _2068 == 2;
                            }
                            if (_2330)
                            {
                                float _2331;
                                if (_2399)
                                {
                                    _2331 = acos(_2329.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2331 = 1.0 - (_2329.z * 0.5);
                                }
                                float _2431 = acos(_2329.x);
                                float _2332;
                                if (_2329.y < 0.0)
                                {
                                    _2332 = 6.28318500518798828125 - _2431;
                                }
                                else
                                {
                                    _2332 = _2431;
                                }
                                _2328 = vec2(_2332 * 0.15915493667125701904296875, _2331);
                                break;
                            }
                            if (_2336)
                            {
                                _2328 = vec2((_2329.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2329.z * 0.25));
                                break;
                            }
                            _2328 = _2007;
                            break;
                        } while(false);
                        _2007 = _2328;
                    }
                }
            }
            _2006 = _2007;
            break;
        }
        if (_2044)
        {
            _2007 += _2011;
        }
        if (_2035)
        {
            vec2 _2078 = _2007 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2079 = _2078.y;
            float _2082 = _2078.x;
            _2007 = vec2(((_2079 * _2008) + (_2009 * _2082)) + SceneMaterial_1.gUvParams.data[2].x, ((_2079 * _2009) - (_2008 * _2082)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2098 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2098)
        {
            vec2 _2185;
            do
            {
                vec3 _2186 = inPos;
                bool _2193 = _2068 == 3;
                if (_2193)
                {
                    _2186 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2199 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2204 = _2199.z;
                    _2186 = vec3(-_2199.x, -_2199.y, _2204);
                    if (abs(_2204) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3102 = _2186;
                        _3102.z = 9.9999997473787516355514526367188e-06;
                        _2186 = _3102;
                    }
                    else
                    {
                        if (_2186.z > 1.0)
                        {
                            vec3 _3100 = _2186;
                            _3100.z = 1.0;
                            _2186 = _3100;
                        }
                        else
                        {
                            if (_2186.z < (-1.0))
                            {
                                vec3 _3098 = _2186;
                                _3098.z = -1.0;
                                _2186 = _3098;
                            }
                        }
                    }
                    vec3 _2226 = _2186;
                    _2226.x = clamp(_2226.x, -1.0, 1.0);
                    _2186 = _2226;
                }
                if (_2068 == 0)
                {
                    if (_2186.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3106 = _2186;
                        _3106.z = 9.9999997473787516355514526367188e-06;
                        _2186 = _3106;
                    }
                    float _2309 = abs(_2186.z);
                    _2185 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2186.x) * 0.5) / _2309) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2186.y) * 0.5) / _2309) + 0.5);
                    break;
                }
                bool _2256 = _2068 == 1;
                bool _2187;
                if (_2256)
                {
                    _2187 = true;
                }
                else
                {
                    _2187 = _2068 == 2;
                }
                if (_2187)
                {
                    float _2188;
                    if (_2256)
                    {
                        _2188 = acos(_2186.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2188 = 1.0 - (_2186.z * 0.5);
                    }
                    float _2288 = acos(_2186.x);
                    float _2189;
                    if (_2186.y < 0.0)
                    {
                        _2189 = 6.28318500518798828125 - _2288;
                    }
                    else
                    {
                        _2189 = _2288;
                    }
                    _2185 = vec2(_2189 * 0.15915493667125701904296875, _2188);
                    break;
                }
                if (_2193)
                {
                    _2185 = vec2((_2186.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2186.z * 0.25));
                    break;
                }
                _2185 = _2007;
                break;
            } while(false);
            _2007 = _2185;
        }
        if (_2062)
        {
            float _2110 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2117 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2012;
            if (_2098)
            {
                _2012 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2012 = 0.00999999977648258209228515625;
            }
            vec2 _3108 = _2007;
            _3108.y = _3108.y + (((_2117 * _2009) - (_2110 * _2008)) * _2012);
            _3108.x = _3108.x + (((_2110 * _2009) + (_2117 * _2008)) * _2012);
            _2007 = _3108;
        }
        _2006 = _2007;
        break;
    } while(false);
    vec2 _2470;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2470 = _2006;
    }
    else
    {
        _2470 = vec2(0.0);
    }
    _3014 = _2470;
    vec2 _2482;
    do
    {
        vec2 _2483 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2482 = _2483;
            break;
        }
        bool _2509 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2511 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2484;
        float _2485;
        if (_2511)
        {
            float _2515 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2484 = sin(_2515);
            _2485 = cos(_2515);
        }
        else
        {
            _2484 = 0.0;
            _2485 = 1.0;
        }
        bool _2520 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2486;
        if (_2520)
        {
            if (_2509)
            {
                _2486 = _2511;
            }
            else
            {
                _2486 = false;
            }
            _2486 = !_2486;
        }
        else
        {
            _2486 = false;
        }
        vec2 _2487;
        if (_2486)
        {
            vec2 _2533 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2487 = _2533 - trunc(_2533);
        }
        else
        {
            _2487 = vec2(0.0);
        }
        bool _2538 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2538)
        {
            float _2540 = SceneFrame_1.gFrameTime.x * 4.5;
            _2484 = sin(_2540);
            _2485 = cos(_2540);
        }
        int _2544 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2509)
        {
            if (_2520)
            {
                _2483 += _2487;
            }
            else
            {
                if (_2511)
                {
                    vec2 _2631 = _2483 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2632 = _2631.y;
                    float _2635 = _2631.x;
                    _2483 = vec2(((_2632 * _2484) + (_2485 * _2635)) + SceneMaterial_1.gUvParams.data[3].x, ((_2632 * _2485) - (_2484 * _2635)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2804;
                        do
                        {
                            vec3 _2805 = inPos;
                            bool _2812 = _2544 == 3;
                            if (_2812)
                            {
                                _2805 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2818 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2823 = _2818.z;
                                _2805 = vec3(-_2818.x, -_2818.y, _2823);
                                if (abs(_2823) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3144 = _2805;
                                    _3144.z = 0.001000000047497451305389404296875;
                                    _2805 = _3144;
                                }
                                else
                                {
                                    if (_2805.z > 1.0)
                                    {
                                        vec3 _3142 = _2805;
                                        _3142.z = 1.0;
                                        _2805 = _3142;
                                    }
                                    else
                                    {
                                        if (_2805.z < (-1.0))
                                        {
                                            vec3 _3140 = _2805;
                                            _3140.z = -1.0;
                                            _2805 = _3140;
                                        }
                                    }
                                }
                                vec3 _2845 = _2805;
                                _2845.x = clamp(_2845.x, -1.0, 1.0);
                                _2805 = _2845;
                            }
                            if (_2544 == 0)
                            {
                                if (_2805.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3148 = _2805;
                                    _3148.z = 9.9999997473787516355514526367188e-06;
                                    _2805 = _3148;
                                }
                                float _2928 = abs(_2805.z);
                                _2804 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2805.x) * 0.5) / _2928) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2805.y) * 0.5) / _2928) + 0.5);
                                break;
                            }
                            bool _2875 = _2544 == 1;
                            bool _2806;
                            if (_2875)
                            {
                                _2806 = true;
                            }
                            else
                            {
                                _2806 = _2544 == 2;
                            }
                            if (_2806)
                            {
                                float _2807;
                                if (_2875)
                                {
                                    _2807 = acos(_2805.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2807 = 1.0 - (_2805.z * 0.5);
                                }
                                float _2907 = acos(_2805.x);
                                float _2808;
                                if (_2805.y < 0.0)
                                {
                                    _2808 = 6.28318500518798828125 - _2907;
                                }
                                else
                                {
                                    _2808 = _2907;
                                }
                                _2804 = vec2(_2808 * 0.15915493667125701904296875, _2807);
                                break;
                            }
                            if (_2812)
                            {
                                _2804 = vec2((_2805.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2805.z * 0.25));
                                break;
                            }
                            _2804 = _2483;
                            break;
                        } while(false);
                        _2483 = _2804;
                    }
                }
            }
            _2482 = _2483;
            break;
        }
        if (_2520)
        {
            _2483 += _2487;
        }
        if (_2511)
        {
            vec2 _2554 = _2483 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2555 = _2554.y;
            float _2558 = _2554.x;
            _2483 = vec2(((_2555 * _2484) + (_2485 * _2558)) + SceneMaterial_1.gUvParams.data[3].x, ((_2555 * _2485) - (_2484 * _2558)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2574 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2574)
        {
            vec2 _2661;
            do
            {
                vec3 _2662 = inPos;
                bool _2669 = _2544 == 3;
                if (_2669)
                {
                    _2662 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2675 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2680 = _2675.z;
                    _2662 = vec3(-_2675.x, -_2675.y, _2680);
                    if (abs(_2680) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3128 = _2662;
                        _3128.z = 9.9999997473787516355514526367188e-06;
                        _2662 = _3128;
                    }
                    else
                    {
                        if (_2662.z > 1.0)
                        {
                            vec3 _3126 = _2662;
                            _3126.z = 1.0;
                            _2662 = _3126;
                        }
                        else
                        {
                            if (_2662.z < (-1.0))
                            {
                                vec3 _3124 = _2662;
                                _3124.z = -1.0;
                                _2662 = _3124;
                            }
                        }
                    }
                    vec3 _2702 = _2662;
                    _2702.x = clamp(_2702.x, -1.0, 1.0);
                    _2662 = _2702;
                }
                if (_2544 == 0)
                {
                    if (_2662.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3132 = _2662;
                        _3132.z = 9.9999997473787516355514526367188e-06;
                        _2662 = _3132;
                    }
                    float _2785 = abs(_2662.z);
                    _2661 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2662.x) * 0.5) / _2785) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2662.y) * 0.5) / _2785) + 0.5);
                    break;
                }
                bool _2732 = _2544 == 1;
                bool _2663;
                if (_2732)
                {
                    _2663 = true;
                }
                else
                {
                    _2663 = _2544 == 2;
                }
                if (_2663)
                {
                    float _2664;
                    if (_2732)
                    {
                        _2664 = acos(_2662.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2664 = 1.0 - (_2662.z * 0.5);
                    }
                    float _2764 = acos(_2662.x);
                    float _2665;
                    if (_2662.y < 0.0)
                    {
                        _2665 = 6.28318500518798828125 - _2764;
                    }
                    else
                    {
                        _2665 = _2764;
                    }
                    _2661 = vec2(_2665 * 0.15915493667125701904296875, _2664);
                    break;
                }
                if (_2669)
                {
                    _2661 = vec2((_2662.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2662.z * 0.25));
                    break;
                }
                _2661 = _2483;
                break;
            } while(false);
            _2483 = _2661;
        }
        if (_2538)
        {
            float _2586 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2593 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2488;
            if (_2574)
            {
                _2488 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2488 = 0.00999999977648258209228515625;
            }
            vec2 _3134 = _2483;
            _3134.y = _3134.y + (((_2593 * _2485) - (_2586 * _2484)) * _2488);
            _3134.x = _3134.x + (((_2586 * _2485) + (_2593 * _2484)) * _2488);
            _2483 = _3134;
        }
        _2482 = _2483;
        break;
    } while(false);
    vec2 _2946;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2946 = _2482;
    }
    else
    {
        _2946 = vec2(0.0);
    }
    gl_Position = _3009;
    vDiffuse = _3010;
    vSpecular = _3011;
    vUv0 = _3012;
    vUv1 = _3013;
    vUv2 = _3014;
    vUv3 = _2946;
    vFog = _3016;
    vMotionCur = _3017;
    vMotionPrev = _3018;
    gl_PointSize = 1.0;
}

