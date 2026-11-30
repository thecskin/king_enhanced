#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (VSGMeshColorAnimated SCENE_MOTION=1), не править
invariant gl_Position;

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

layout(std140) uniform SceneObject
{
    _MatrixStorage_float4x4_ColMajorstd140 gWorld;
    ivec4 gObjectFlags;
    _Array_std140_vector_float_4_4 gEnvMatrix;
    vec4 gEnvCamera;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevWorld;
    vec4 gObjectMotion;
} SceneObject_1;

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

layout(location = 2) in vec4 inDiffuse;
layout(location = 0) in vec3 inPos;
layout(location = 4) in vec2 inUv0;
layout(location = 5) in vec2 inUv1;
layout(location = 6) in vec2 inUv2;
layout(location = 7) in vec2 inUv3;
out vec4 vDiffuse;
out vec4 vNormal;
out vec4 vView;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out vec4 vMotionCur;
out vec4 vMotionPrev;

void main()
{
    vec4 _785 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _789 = _785 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2954 = vec4(_789.x, _789.y * rhi.flipY, (2.0 * _789.z) - _789.w, _789.w);
    vec4 _2962 = vec4(_789.xy - (SceneView_1.gViewMotion.xy * _789.w), _789.zw);
    vec4 _2963 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    vec4 _2956 = vec4(((vec4(vec3(0.0), 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz, 0.0);
    float _774;
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _774 = 1.0;
    }
    else
    {
        _774 = 0.0;
    }
    vec4 _3006 = _2954;
    vec4 _3007 = inDiffuse.zyxw;
    vec4 _3008 = _2956;
    vec4 _3009 = vec4(_785.xyz, _774);
    vec2 _3010 = vec2(0.0);
    vec2 _3011 = vec2(0.0);
    vec2 _3012 = vec2(0.0);
    vec4 _3014 = _2962;
    vec4 _3015 = _2963;
    vec2 _1051;
    do
    {
        vec2 _1052 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1051 = _1052;
            break;
        }
        bool _1078 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1080 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1053;
        float _1054;
        if (_1080)
        {
            float _1084 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1053 = sin(_1084);
            _1054 = cos(_1084);
        }
        else
        {
            _1053 = 0.0;
            _1054 = 1.0;
        }
        bool _1089 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1055;
        if (_1089)
        {
            if (_1078)
            {
                _1055 = _1080;
            }
            else
            {
                _1055 = false;
            }
            _1055 = !_1055;
        }
        else
        {
            _1055 = false;
        }
        vec2 _1056;
        if (_1055)
        {
            vec2 _1102 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1056 = _1102 - trunc(_1102);
        }
        else
        {
            _1056 = vec2(0.0);
        }
        bool _1107 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1107)
        {
            float _1109 = SceneFrame_1.gFrameTime.x * 4.5;
            _1053 = sin(_1109);
            _1054 = cos(_1109);
        }
        int _1113 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1078)
        {
            if (_1089)
            {
                _1052 += _1056;
            }
            else
            {
                if (_1080)
                {
                    vec2 _1200 = _1052 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1201 = _1200.y;
                    float _1204 = _1200.x;
                    _1052 = vec2(((_1201 * _1053) + (_1054 * _1204)) + SceneMaterial_1.gUvParams.data[0].x, ((_1201 * _1054) - (_1053 * _1204)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1373;
                        do
                        {
                            vec3 _1374 = inPos;
                            bool _1381 = _1113 == 3;
                            if (_1381)
                            {
                                _1374 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1387 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1392 = _1387.z;
                                _1374 = vec3(-_1387.x, -_1387.y, _1392);
                                if (abs(_1392) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3057 = _1374;
                                    _3057.z = 0.001000000047497451305389404296875;
                                    _1374 = _3057;
                                }
                                else
                                {
                                    if (_1374.z > 1.0)
                                    {
                                        vec3 _3055 = _1374;
                                        _3055.z = 1.0;
                                        _1374 = _3055;
                                    }
                                    else
                                    {
                                        if (_1374.z < (-1.0))
                                        {
                                            vec3 _3053 = _1374;
                                            _3053.z = -1.0;
                                            _1374 = _3053;
                                        }
                                    }
                                }
                                vec3 _1414 = _1374;
                                _1414.x = clamp(_1414.x, -1.0, 1.0);
                                _1374 = _1414;
                            }
                            if (_1113 == 0)
                            {
                                if (_1374.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3061 = _1374;
                                    _3061.z = 9.9999997473787516355514526367188e-06;
                                    _1374 = _3061;
                                }
                                float _1497 = abs(_1374.z);
                                _1373 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1374.x) * 0.5) / _1497) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1374.y) * 0.5) / _1497) + 0.5);
                                break;
                            }
                            bool _1444 = _1113 == 1;
                            bool _1375;
                            if (_1444)
                            {
                                _1375 = true;
                            }
                            else
                            {
                                _1375 = _1113 == 2;
                            }
                            if (_1375)
                            {
                                float _1376;
                                if (_1444)
                                {
                                    _1376 = acos(_1374.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1376 = 1.0 - (_1374.z * 0.5);
                                }
                                float _1476 = acos(_1374.x);
                                float _1377;
                                if (_1374.y < 0.0)
                                {
                                    _1377 = 6.28318500518798828125 - _1476;
                                }
                                else
                                {
                                    _1377 = _1476;
                                }
                                _1373 = vec2(_1377 * 0.15915493667125701904296875, _1376);
                                break;
                            }
                            if (_1381)
                            {
                                _1373 = vec2((_1374.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1374.z * 0.25));
                                break;
                            }
                            _1373 = _1052;
                            break;
                        } while(false);
                        _1052 = _1373;
                    }
                }
            }
            _1051 = _1052;
            break;
        }
        if (_1089)
        {
            _1052 += _1056;
        }
        if (_1080)
        {
            vec2 _1123 = _1052 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1124 = _1123.y;
            float _1127 = _1123.x;
            _1052 = vec2(((_1124 * _1053) + (_1054 * _1127)) + SceneMaterial_1.gUvParams.data[0].x, ((_1124 * _1054) - (_1053 * _1127)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1143 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1143)
        {
            vec2 _1230;
            do
            {
                vec3 _1231 = inPos;
                bool _1238 = _1113 == 3;
                if (_1238)
                {
                    _1231 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1244 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1249 = _1244.z;
                    _1231 = vec3(-_1244.x, -_1244.y, _1249);
                    if (abs(_1249) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3041 = _1231;
                        _3041.z = 9.9999997473787516355514526367188e-06;
                        _1231 = _3041;
                    }
                    else
                    {
                        if (_1231.z > 1.0)
                        {
                            vec3 _3039 = _1231;
                            _3039.z = 1.0;
                            _1231 = _3039;
                        }
                        else
                        {
                            if (_1231.z < (-1.0))
                            {
                                vec3 _3037 = _1231;
                                _3037.z = -1.0;
                                _1231 = _3037;
                            }
                        }
                    }
                    vec3 _1271 = _1231;
                    _1271.x = clamp(_1271.x, -1.0, 1.0);
                    _1231 = _1271;
                }
                if (_1113 == 0)
                {
                    if (_1231.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3045 = _1231;
                        _3045.z = 9.9999997473787516355514526367188e-06;
                        _1231 = _3045;
                    }
                    float _1354 = abs(_1231.z);
                    _1230 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1231.x) * 0.5) / _1354) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1231.y) * 0.5) / _1354) + 0.5);
                    break;
                }
                bool _1301 = _1113 == 1;
                bool _1232;
                if (_1301)
                {
                    _1232 = true;
                }
                else
                {
                    _1232 = _1113 == 2;
                }
                if (_1232)
                {
                    float _1233;
                    if (_1301)
                    {
                        _1233 = acos(_1231.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1233 = 1.0 - (_1231.z * 0.5);
                    }
                    float _1333 = acos(_1231.x);
                    float _1234;
                    if (_1231.y < 0.0)
                    {
                        _1234 = 6.28318500518798828125 - _1333;
                    }
                    else
                    {
                        _1234 = _1333;
                    }
                    _1230 = vec2(_1234 * 0.15915493667125701904296875, _1233);
                    break;
                }
                if (_1238)
                {
                    _1230 = vec2((_1231.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1231.z * 0.25));
                    break;
                }
                _1230 = _1052;
                break;
            } while(false);
            _1052 = _1230;
        }
        if (_1107)
        {
            float _1155 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1162 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1057;
            if (_1143)
            {
                _1057 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1057 = 0.00999999977648258209228515625;
            }
            vec2 _3047 = _1052;
            _3047.y = _3047.y + (((_1162 * _1054) - (_1155 * _1053)) * _1057);
            _3047.x = _3047.x + (((_1155 * _1054) + (_1162 * _1053)) * _1057);
            _1052 = _3047;
        }
        _1051 = _1052;
        break;
    } while(false);
    vec2 _1515;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1515 = _1051;
    }
    else
    {
        _1515 = vec2(0.0);
    }
    _3010 = _1515;
    vec2 _1527;
    do
    {
        vec2 _1528 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1527 = _1528;
            break;
        }
        bool _1554 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1556 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1529;
        float _1530;
        if (_1556)
        {
            float _1560 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1529 = sin(_1560);
            _1530 = cos(_1560);
        }
        else
        {
            _1529 = 0.0;
            _1530 = 1.0;
        }
        bool _1565 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1531;
        if (_1565)
        {
            if (_1554)
            {
                _1531 = _1556;
            }
            else
            {
                _1531 = false;
            }
            _1531 = !_1531;
        }
        else
        {
            _1531 = false;
        }
        vec2 _1532;
        if (_1531)
        {
            vec2 _1578 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1532 = _1578 - trunc(_1578);
        }
        else
        {
            _1532 = vec2(0.0);
        }
        bool _1583 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1583)
        {
            float _1585 = SceneFrame_1.gFrameTime.x * 4.5;
            _1529 = sin(_1585);
            _1530 = cos(_1585);
        }
        int _1589 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1554)
        {
            if (_1565)
            {
                _1528 += _1532;
            }
            else
            {
                if (_1556)
                {
                    vec2 _1676 = _1528 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1677 = _1676.y;
                    float _1680 = _1676.x;
                    _1528 = vec2(((_1677 * _1529) + (_1530 * _1680)) + SceneMaterial_1.gUvParams.data[1].x, ((_1677 * _1530) - (_1529 * _1680)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1849;
                        do
                        {
                            vec3 _1850 = inPos;
                            bool _1857 = _1589 == 3;
                            if (_1857)
                            {
                                _1850 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1863 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1868 = _1863.z;
                                _1850 = vec3(-_1863.x, -_1863.y, _1868);
                                if (abs(_1868) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3083 = _1850;
                                    _3083.z = 0.001000000047497451305389404296875;
                                    _1850 = _3083;
                                }
                                else
                                {
                                    if (_1850.z > 1.0)
                                    {
                                        vec3 _3081 = _1850;
                                        _3081.z = 1.0;
                                        _1850 = _3081;
                                    }
                                    else
                                    {
                                        if (_1850.z < (-1.0))
                                        {
                                            vec3 _3079 = _1850;
                                            _3079.z = -1.0;
                                            _1850 = _3079;
                                        }
                                    }
                                }
                                vec3 _1890 = _1850;
                                _1890.x = clamp(_1890.x, -1.0, 1.0);
                                _1850 = _1890;
                            }
                            if (_1589 == 0)
                            {
                                if (_1850.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3087 = _1850;
                                    _3087.z = 9.9999997473787516355514526367188e-06;
                                    _1850 = _3087;
                                }
                                float _1973 = abs(_1850.z);
                                _1849 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1850.x) * 0.5) / _1973) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1850.y) * 0.5) / _1973) + 0.5);
                                break;
                            }
                            bool _1920 = _1589 == 1;
                            bool _1851;
                            if (_1920)
                            {
                                _1851 = true;
                            }
                            else
                            {
                                _1851 = _1589 == 2;
                            }
                            if (_1851)
                            {
                                float _1852;
                                if (_1920)
                                {
                                    _1852 = acos(_1850.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1852 = 1.0 - (_1850.z * 0.5);
                                }
                                float _1952 = acos(_1850.x);
                                float _1853;
                                if (_1850.y < 0.0)
                                {
                                    _1853 = 6.28318500518798828125 - _1952;
                                }
                                else
                                {
                                    _1853 = _1952;
                                }
                                _1849 = vec2(_1853 * 0.15915493667125701904296875, _1852);
                                break;
                            }
                            if (_1857)
                            {
                                _1849 = vec2((_1850.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1850.z * 0.25));
                                break;
                            }
                            _1849 = _1528;
                            break;
                        } while(false);
                        _1528 = _1849;
                    }
                }
            }
            _1527 = _1528;
            break;
        }
        if (_1565)
        {
            _1528 += _1532;
        }
        if (_1556)
        {
            vec2 _1599 = _1528 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1600 = _1599.y;
            float _1603 = _1599.x;
            _1528 = vec2(((_1600 * _1529) + (_1530 * _1603)) + SceneMaterial_1.gUvParams.data[1].x, ((_1600 * _1530) - (_1529 * _1603)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1619 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1619)
        {
            vec2 _1706;
            do
            {
                vec3 _1707 = inPos;
                bool _1714 = _1589 == 3;
                if (_1714)
                {
                    _1707 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1720 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1725 = _1720.z;
                    _1707 = vec3(-_1720.x, -_1720.y, _1725);
                    if (abs(_1725) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3067 = _1707;
                        _3067.z = 9.9999997473787516355514526367188e-06;
                        _1707 = _3067;
                    }
                    else
                    {
                        if (_1707.z > 1.0)
                        {
                            vec3 _3065 = _1707;
                            _3065.z = 1.0;
                            _1707 = _3065;
                        }
                        else
                        {
                            if (_1707.z < (-1.0))
                            {
                                vec3 _3063 = _1707;
                                _3063.z = -1.0;
                                _1707 = _3063;
                            }
                        }
                    }
                    vec3 _1747 = _1707;
                    _1747.x = clamp(_1747.x, -1.0, 1.0);
                    _1707 = _1747;
                }
                if (_1589 == 0)
                {
                    if (_1707.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3071 = _1707;
                        _3071.z = 9.9999997473787516355514526367188e-06;
                        _1707 = _3071;
                    }
                    float _1830 = abs(_1707.z);
                    _1706 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1707.x) * 0.5) / _1830) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1707.y) * 0.5) / _1830) + 0.5);
                    break;
                }
                bool _1777 = _1589 == 1;
                bool _1708;
                if (_1777)
                {
                    _1708 = true;
                }
                else
                {
                    _1708 = _1589 == 2;
                }
                if (_1708)
                {
                    float _1709;
                    if (_1777)
                    {
                        _1709 = acos(_1707.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1709 = 1.0 - (_1707.z * 0.5);
                    }
                    float _1809 = acos(_1707.x);
                    float _1710;
                    if (_1707.y < 0.0)
                    {
                        _1710 = 6.28318500518798828125 - _1809;
                    }
                    else
                    {
                        _1710 = _1809;
                    }
                    _1706 = vec2(_1710 * 0.15915493667125701904296875, _1709);
                    break;
                }
                if (_1714)
                {
                    _1706 = vec2((_1707.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1707.z * 0.25));
                    break;
                }
                _1706 = _1528;
                break;
            } while(false);
            _1528 = _1706;
        }
        if (_1583)
        {
            float _1631 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1638 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1533;
            if (_1619)
            {
                _1533 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1533 = 0.00999999977648258209228515625;
            }
            vec2 _3073 = _1528;
            _3073.y = _3073.y + (((_1638 * _1530) - (_1631 * _1529)) * _1533);
            _3073.x = _3073.x + (((_1631 * _1530) + (_1638 * _1529)) * _1533);
            _1528 = _3073;
        }
        _1527 = _1528;
        break;
    } while(false);
    vec2 _1991;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1991 = _1527;
    }
    else
    {
        _1991 = vec2(0.0);
    }
    _3011 = _1991;
    vec2 _2003;
    do
    {
        vec2 _2004 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2003 = _2004;
            break;
        }
        bool _2030 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2032 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2005;
        float _2006;
        if (_2032)
        {
            float _2036 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2005 = sin(_2036);
            _2006 = cos(_2036);
        }
        else
        {
            _2005 = 0.0;
            _2006 = 1.0;
        }
        bool _2041 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2007;
        if (_2041)
        {
            if (_2030)
            {
                _2007 = _2032;
            }
            else
            {
                _2007 = false;
            }
            _2007 = !_2007;
        }
        else
        {
            _2007 = false;
        }
        vec2 _2008;
        if (_2007)
        {
            vec2 _2054 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2008 = _2054 - trunc(_2054);
        }
        else
        {
            _2008 = vec2(0.0);
        }
        bool _2059 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2059)
        {
            float _2061 = SceneFrame_1.gFrameTime.x * 4.5;
            _2005 = sin(_2061);
            _2006 = cos(_2061);
        }
        int _2065 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2030)
        {
            if (_2041)
            {
                _2004 += _2008;
            }
            else
            {
                if (_2032)
                {
                    vec2 _2152 = _2004 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2153 = _2152.y;
                    float _2156 = _2152.x;
                    _2004 = vec2(((_2153 * _2005) + (_2006 * _2156)) + SceneMaterial_1.gUvParams.data[2].x, ((_2153 * _2006) - (_2005 * _2156)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2325;
                        do
                        {
                            vec3 _2326 = inPos;
                            bool _2333 = _2065 == 3;
                            if (_2333)
                            {
                                _2326 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2339 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2344 = _2339.z;
                                _2326 = vec3(-_2339.x, -_2339.y, _2344);
                                if (abs(_2344) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3109 = _2326;
                                    _3109.z = 0.001000000047497451305389404296875;
                                    _2326 = _3109;
                                }
                                else
                                {
                                    if (_2326.z > 1.0)
                                    {
                                        vec3 _3107 = _2326;
                                        _3107.z = 1.0;
                                        _2326 = _3107;
                                    }
                                    else
                                    {
                                        if (_2326.z < (-1.0))
                                        {
                                            vec3 _3105 = _2326;
                                            _3105.z = -1.0;
                                            _2326 = _3105;
                                        }
                                    }
                                }
                                vec3 _2366 = _2326;
                                _2366.x = clamp(_2366.x, -1.0, 1.0);
                                _2326 = _2366;
                            }
                            if (_2065 == 0)
                            {
                                if (_2326.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3113 = _2326;
                                    _3113.z = 9.9999997473787516355514526367188e-06;
                                    _2326 = _3113;
                                }
                                float _2449 = abs(_2326.z);
                                _2325 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2326.x) * 0.5) / _2449) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2326.y) * 0.5) / _2449) + 0.5);
                                break;
                            }
                            bool _2396 = _2065 == 1;
                            bool _2327;
                            if (_2396)
                            {
                                _2327 = true;
                            }
                            else
                            {
                                _2327 = _2065 == 2;
                            }
                            if (_2327)
                            {
                                float _2328;
                                if (_2396)
                                {
                                    _2328 = acos(_2326.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2328 = 1.0 - (_2326.z * 0.5);
                                }
                                float _2428 = acos(_2326.x);
                                float _2329;
                                if (_2326.y < 0.0)
                                {
                                    _2329 = 6.28318500518798828125 - _2428;
                                }
                                else
                                {
                                    _2329 = _2428;
                                }
                                _2325 = vec2(_2329 * 0.15915493667125701904296875, _2328);
                                break;
                            }
                            if (_2333)
                            {
                                _2325 = vec2((_2326.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2326.z * 0.25));
                                break;
                            }
                            _2325 = _2004;
                            break;
                        } while(false);
                        _2004 = _2325;
                    }
                }
            }
            _2003 = _2004;
            break;
        }
        if (_2041)
        {
            _2004 += _2008;
        }
        if (_2032)
        {
            vec2 _2075 = _2004 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2076 = _2075.y;
            float _2079 = _2075.x;
            _2004 = vec2(((_2076 * _2005) + (_2006 * _2079)) + SceneMaterial_1.gUvParams.data[2].x, ((_2076 * _2006) - (_2005 * _2079)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2095 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2095)
        {
            vec2 _2182;
            do
            {
                vec3 _2183 = inPos;
                bool _2190 = _2065 == 3;
                if (_2190)
                {
                    _2183 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2196 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2201 = _2196.z;
                    _2183 = vec3(-_2196.x, -_2196.y, _2201);
                    if (abs(_2201) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3093 = _2183;
                        _3093.z = 9.9999997473787516355514526367188e-06;
                        _2183 = _3093;
                    }
                    else
                    {
                        if (_2183.z > 1.0)
                        {
                            vec3 _3091 = _2183;
                            _3091.z = 1.0;
                            _2183 = _3091;
                        }
                        else
                        {
                            if (_2183.z < (-1.0))
                            {
                                vec3 _3089 = _2183;
                                _3089.z = -1.0;
                                _2183 = _3089;
                            }
                        }
                    }
                    vec3 _2223 = _2183;
                    _2223.x = clamp(_2223.x, -1.0, 1.0);
                    _2183 = _2223;
                }
                if (_2065 == 0)
                {
                    if (_2183.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3097 = _2183;
                        _3097.z = 9.9999997473787516355514526367188e-06;
                        _2183 = _3097;
                    }
                    float _2306 = abs(_2183.z);
                    _2182 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2183.x) * 0.5) / _2306) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2183.y) * 0.5) / _2306) + 0.5);
                    break;
                }
                bool _2253 = _2065 == 1;
                bool _2184;
                if (_2253)
                {
                    _2184 = true;
                }
                else
                {
                    _2184 = _2065 == 2;
                }
                if (_2184)
                {
                    float _2185;
                    if (_2253)
                    {
                        _2185 = acos(_2183.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2185 = 1.0 - (_2183.z * 0.5);
                    }
                    float _2285 = acos(_2183.x);
                    float _2186;
                    if (_2183.y < 0.0)
                    {
                        _2186 = 6.28318500518798828125 - _2285;
                    }
                    else
                    {
                        _2186 = _2285;
                    }
                    _2182 = vec2(_2186 * 0.15915493667125701904296875, _2185);
                    break;
                }
                if (_2190)
                {
                    _2182 = vec2((_2183.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2183.z * 0.25));
                    break;
                }
                _2182 = _2004;
                break;
            } while(false);
            _2004 = _2182;
        }
        if (_2059)
        {
            float _2107 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2114 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2009;
            if (_2095)
            {
                _2009 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2009 = 0.00999999977648258209228515625;
            }
            vec2 _3099 = _2004;
            _3099.y = _3099.y + (((_2114 * _2006) - (_2107 * _2005)) * _2009);
            _3099.x = _3099.x + (((_2107 * _2006) + (_2114 * _2005)) * _2009);
            _2004 = _3099;
        }
        _2003 = _2004;
        break;
    } while(false);
    vec2 _2467;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2467 = _2003;
    }
    else
    {
        _2467 = vec2(0.0);
    }
    _3012 = _2467;
    vec2 _2479;
    do
    {
        vec2 _2480 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2479 = _2480;
            break;
        }
        bool _2506 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2508 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2481;
        float _2482;
        if (_2508)
        {
            float _2512 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2481 = sin(_2512);
            _2482 = cos(_2512);
        }
        else
        {
            _2481 = 0.0;
            _2482 = 1.0;
        }
        bool _2517 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2483;
        if (_2517)
        {
            if (_2506)
            {
                _2483 = _2508;
            }
            else
            {
                _2483 = false;
            }
            _2483 = !_2483;
        }
        else
        {
            _2483 = false;
        }
        vec2 _2484;
        if (_2483)
        {
            vec2 _2530 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2484 = _2530 - trunc(_2530);
        }
        else
        {
            _2484 = vec2(0.0);
        }
        bool _2535 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2535)
        {
            float _2537 = SceneFrame_1.gFrameTime.x * 4.5;
            _2481 = sin(_2537);
            _2482 = cos(_2537);
        }
        int _2541 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2506)
        {
            if (_2517)
            {
                _2480 += _2484;
            }
            else
            {
                if (_2508)
                {
                    vec2 _2628 = _2480 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2629 = _2628.y;
                    float _2632 = _2628.x;
                    _2480 = vec2(((_2629 * _2481) + (_2482 * _2632)) + SceneMaterial_1.gUvParams.data[3].x, ((_2629 * _2482) - (_2481 * _2632)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2801;
                        do
                        {
                            vec3 _2802 = inPos;
                            bool _2809 = _2541 == 3;
                            if (_2809)
                            {
                                _2802 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2815 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2820 = _2815.z;
                                _2802 = vec3(-_2815.x, -_2815.y, _2820);
                                if (abs(_2820) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3135 = _2802;
                                    _3135.z = 0.001000000047497451305389404296875;
                                    _2802 = _3135;
                                }
                                else
                                {
                                    if (_2802.z > 1.0)
                                    {
                                        vec3 _3133 = _2802;
                                        _3133.z = 1.0;
                                        _2802 = _3133;
                                    }
                                    else
                                    {
                                        if (_2802.z < (-1.0))
                                        {
                                            vec3 _3131 = _2802;
                                            _3131.z = -1.0;
                                            _2802 = _3131;
                                        }
                                    }
                                }
                                vec3 _2842 = _2802;
                                _2842.x = clamp(_2842.x, -1.0, 1.0);
                                _2802 = _2842;
                            }
                            if (_2541 == 0)
                            {
                                if (_2802.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3139 = _2802;
                                    _3139.z = 9.9999997473787516355514526367188e-06;
                                    _2802 = _3139;
                                }
                                float _2925 = abs(_2802.z);
                                _2801 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2802.x) * 0.5) / _2925) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2802.y) * 0.5) / _2925) + 0.5);
                                break;
                            }
                            bool _2872 = _2541 == 1;
                            bool _2803;
                            if (_2872)
                            {
                                _2803 = true;
                            }
                            else
                            {
                                _2803 = _2541 == 2;
                            }
                            if (_2803)
                            {
                                float _2804;
                                if (_2872)
                                {
                                    _2804 = acos(_2802.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2804 = 1.0 - (_2802.z * 0.5);
                                }
                                float _2904 = acos(_2802.x);
                                float _2805;
                                if (_2802.y < 0.0)
                                {
                                    _2805 = 6.28318500518798828125 - _2904;
                                }
                                else
                                {
                                    _2805 = _2904;
                                }
                                _2801 = vec2(_2805 * 0.15915493667125701904296875, _2804);
                                break;
                            }
                            if (_2809)
                            {
                                _2801 = vec2((_2802.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2802.z * 0.25));
                                break;
                            }
                            _2801 = _2480;
                            break;
                        } while(false);
                        _2480 = _2801;
                    }
                }
            }
            _2479 = _2480;
            break;
        }
        if (_2517)
        {
            _2480 += _2484;
        }
        if (_2508)
        {
            vec2 _2551 = _2480 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2552 = _2551.y;
            float _2555 = _2551.x;
            _2480 = vec2(((_2552 * _2481) + (_2482 * _2555)) + SceneMaterial_1.gUvParams.data[3].x, ((_2552 * _2482) - (_2481 * _2555)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2571 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2571)
        {
            vec2 _2658;
            do
            {
                vec3 _2659 = inPos;
                bool _2666 = _2541 == 3;
                if (_2666)
                {
                    _2659 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2672 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2677 = _2672.z;
                    _2659 = vec3(-_2672.x, -_2672.y, _2677);
                    if (abs(_2677) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3119 = _2659;
                        _3119.z = 9.9999997473787516355514526367188e-06;
                        _2659 = _3119;
                    }
                    else
                    {
                        if (_2659.z > 1.0)
                        {
                            vec3 _3117 = _2659;
                            _3117.z = 1.0;
                            _2659 = _3117;
                        }
                        else
                        {
                            if (_2659.z < (-1.0))
                            {
                                vec3 _3115 = _2659;
                                _3115.z = -1.0;
                                _2659 = _3115;
                            }
                        }
                    }
                    vec3 _2699 = _2659;
                    _2699.x = clamp(_2699.x, -1.0, 1.0);
                    _2659 = _2699;
                }
                if (_2541 == 0)
                {
                    if (_2659.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3123 = _2659;
                        _3123.z = 9.9999997473787516355514526367188e-06;
                        _2659 = _3123;
                    }
                    float _2782 = abs(_2659.z);
                    _2658 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2659.x) * 0.5) / _2782) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2659.y) * 0.5) / _2782) + 0.5);
                    break;
                }
                bool _2729 = _2541 == 1;
                bool _2660;
                if (_2729)
                {
                    _2660 = true;
                }
                else
                {
                    _2660 = _2541 == 2;
                }
                if (_2660)
                {
                    float _2661;
                    if (_2729)
                    {
                        _2661 = acos(_2659.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2661 = 1.0 - (_2659.z * 0.5);
                    }
                    float _2761 = acos(_2659.x);
                    float _2662;
                    if (_2659.y < 0.0)
                    {
                        _2662 = 6.28318500518798828125 - _2761;
                    }
                    else
                    {
                        _2662 = _2761;
                    }
                    _2658 = vec2(_2662 * 0.15915493667125701904296875, _2661);
                    break;
                }
                if (_2666)
                {
                    _2658 = vec2((_2659.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2659.z * 0.25));
                    break;
                }
                _2658 = _2480;
                break;
            } while(false);
            _2480 = _2658;
        }
        if (_2535)
        {
            float _2583 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2590 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2485;
            if (_2571)
            {
                _2485 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2485 = 0.00999999977648258209228515625;
            }
            vec2 _3125 = _2480;
            _3125.y = _3125.y + (((_2590 * _2482) - (_2583 * _2481)) * _2485);
            _3125.x = _3125.x + (((_2583 * _2482) + (_2590 * _2481)) * _2485);
            _2480 = _3125;
        }
        _2479 = _2480;
        break;
    } while(false);
    vec2 _2943;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2943 = _2479;
    }
    else
    {
        _2943 = vec2(0.0);
    }
    gl_Position = _3006;
    vDiffuse = _3007;
    vNormal = _3008;
    vView = _3009;
    vUv0 = _3010;
    vUv1 = _3011;
    vUv2 = _3012;
    vUv3 = _2943;
    vMotionCur = _3014;
    vMotionPrev = _3015;
}

