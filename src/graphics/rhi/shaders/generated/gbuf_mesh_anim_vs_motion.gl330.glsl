#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (VSGMeshAnimated SCENE_MOTION=1), не править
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

layout(location = 0) in vec3 inPos;
layout(location = 1) in vec3 inNormal;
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
    vec4 _775 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _779 = _775 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2944 = vec4(_779.x, _779.y * rhi.flipY, (2.0 * _779.z) - _779.w, _779.w);
    vec4 _2952 = vec4(_779.xy - (SceneView_1.gViewMotion.xy * _779.w), _779.zw);
    vec4 _2953 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    vec4 _2946 = vec4(((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz, 0.0);
    float _764;
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _764 = 1.0;
    }
    else
    {
        _764 = 0.0;
    }
    vec4 _2996 = _2944;
    vec4 _2997 = vec4(1.0);
    vec4 _2998 = _2946;
    vec4 _2999 = vec4(_775.xyz, _764);
    vec2 _3000 = vec2(0.0);
    vec2 _3001 = vec2(0.0);
    vec2 _3002 = vec2(0.0);
    vec4 _3004 = _2952;
    vec4 _3005 = _2953;
    vec2 _1041;
    do
    {
        vec2 _1042 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1041 = _1042;
            break;
        }
        bool _1068 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1070 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1043;
        float _1044;
        if (_1070)
        {
            float _1074 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1043 = sin(_1074);
            _1044 = cos(_1074);
        }
        else
        {
            _1043 = 0.0;
            _1044 = 1.0;
        }
        bool _1079 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1045;
        if (_1079)
        {
            if (_1068)
            {
                _1045 = _1070;
            }
            else
            {
                _1045 = false;
            }
            _1045 = !_1045;
        }
        else
        {
            _1045 = false;
        }
        vec2 _1046;
        if (_1045)
        {
            vec2 _1092 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1046 = _1092 - trunc(_1092);
        }
        else
        {
            _1046 = vec2(0.0);
        }
        bool _1097 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1097)
        {
            float _1099 = SceneFrame_1.gFrameTime.x * 4.5;
            _1043 = sin(_1099);
            _1044 = cos(_1099);
        }
        int _1103 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1068)
        {
            if (_1079)
            {
                _1042 += _1046;
            }
            else
            {
                if (_1070)
                {
                    vec2 _1190 = _1042 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1191 = _1190.y;
                    float _1194 = _1190.x;
                    _1042 = vec2(((_1191 * _1043) + (_1044 * _1194)) + SceneMaterial_1.gUvParams.data[0].x, ((_1191 * _1044) - (_1043 * _1194)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1363;
                        do
                        {
                            vec3 _1364 = inPos;
                            bool _1371 = _1103 == 3;
                            if (_1371)
                            {
                                _1364 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1377 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1382 = _1377.z;
                                _1364 = vec3(-_1377.x, -_1377.y, _1382);
                                if (abs(_1382) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3047 = _1364;
                                    _3047.z = 0.001000000047497451305389404296875;
                                    _1364 = _3047;
                                }
                                else
                                {
                                    if (_1364.z > 1.0)
                                    {
                                        vec3 _3045 = _1364;
                                        _3045.z = 1.0;
                                        _1364 = _3045;
                                    }
                                    else
                                    {
                                        if (_1364.z < (-1.0))
                                        {
                                            vec3 _3043 = _1364;
                                            _3043.z = -1.0;
                                            _1364 = _3043;
                                        }
                                    }
                                }
                                vec3 _1404 = _1364;
                                _1404.x = clamp(_1404.x, -1.0, 1.0);
                                _1364 = _1404;
                            }
                            if (_1103 == 0)
                            {
                                if (_1364.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3051 = _1364;
                                    _3051.z = 9.9999997473787516355514526367188e-06;
                                    _1364 = _3051;
                                }
                                float _1487 = abs(_1364.z);
                                _1363 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1364.x) * 0.5) / _1487) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1364.y) * 0.5) / _1487) + 0.5);
                                break;
                            }
                            bool _1434 = _1103 == 1;
                            bool _1365;
                            if (_1434)
                            {
                                _1365 = true;
                            }
                            else
                            {
                                _1365 = _1103 == 2;
                            }
                            if (_1365)
                            {
                                float _1366;
                                if (_1434)
                                {
                                    _1366 = acos(_1364.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1366 = 1.0 - (_1364.z * 0.5);
                                }
                                float _1466 = acos(_1364.x);
                                float _1367;
                                if (_1364.y < 0.0)
                                {
                                    _1367 = 6.28318500518798828125 - _1466;
                                }
                                else
                                {
                                    _1367 = _1466;
                                }
                                _1363 = vec2(_1367 * 0.15915493667125701904296875, _1366);
                                break;
                            }
                            if (_1371)
                            {
                                _1363 = vec2((_1364.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1364.z * 0.25));
                                break;
                            }
                            _1363 = _1042;
                            break;
                        } while(false);
                        _1042 = _1363;
                    }
                }
            }
            _1041 = _1042;
            break;
        }
        if (_1079)
        {
            _1042 += _1046;
        }
        if (_1070)
        {
            vec2 _1113 = _1042 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1114 = _1113.y;
            float _1117 = _1113.x;
            _1042 = vec2(((_1114 * _1043) + (_1044 * _1117)) + SceneMaterial_1.gUvParams.data[0].x, ((_1114 * _1044) - (_1043 * _1117)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1133 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1133)
        {
            vec2 _1220;
            do
            {
                vec3 _1221 = inPos;
                bool _1228 = _1103 == 3;
                if (_1228)
                {
                    _1221 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1234 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1239 = _1234.z;
                    _1221 = vec3(-_1234.x, -_1234.y, _1239);
                    if (abs(_1239) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3031 = _1221;
                        _3031.z = 9.9999997473787516355514526367188e-06;
                        _1221 = _3031;
                    }
                    else
                    {
                        if (_1221.z > 1.0)
                        {
                            vec3 _3029 = _1221;
                            _3029.z = 1.0;
                            _1221 = _3029;
                        }
                        else
                        {
                            if (_1221.z < (-1.0))
                            {
                                vec3 _3027 = _1221;
                                _3027.z = -1.0;
                                _1221 = _3027;
                            }
                        }
                    }
                    vec3 _1261 = _1221;
                    _1261.x = clamp(_1261.x, -1.0, 1.0);
                    _1221 = _1261;
                }
                if (_1103 == 0)
                {
                    if (_1221.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3035 = _1221;
                        _3035.z = 9.9999997473787516355514526367188e-06;
                        _1221 = _3035;
                    }
                    float _1344 = abs(_1221.z);
                    _1220 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1221.x) * 0.5) / _1344) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1221.y) * 0.5) / _1344) + 0.5);
                    break;
                }
                bool _1291 = _1103 == 1;
                bool _1222;
                if (_1291)
                {
                    _1222 = true;
                }
                else
                {
                    _1222 = _1103 == 2;
                }
                if (_1222)
                {
                    float _1223;
                    if (_1291)
                    {
                        _1223 = acos(_1221.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1223 = 1.0 - (_1221.z * 0.5);
                    }
                    float _1323 = acos(_1221.x);
                    float _1224;
                    if (_1221.y < 0.0)
                    {
                        _1224 = 6.28318500518798828125 - _1323;
                    }
                    else
                    {
                        _1224 = _1323;
                    }
                    _1220 = vec2(_1224 * 0.15915493667125701904296875, _1223);
                    break;
                }
                if (_1228)
                {
                    _1220 = vec2((_1221.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1221.z * 0.25));
                    break;
                }
                _1220 = _1042;
                break;
            } while(false);
            _1042 = _1220;
        }
        if (_1097)
        {
            float _1145 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1152 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1047;
            if (_1133)
            {
                _1047 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1047 = 0.00999999977648258209228515625;
            }
            vec2 _3037 = _1042;
            _3037.y = _3037.y + (((_1152 * _1044) - (_1145 * _1043)) * _1047);
            _3037.x = _3037.x + (((_1145 * _1044) + (_1152 * _1043)) * _1047);
            _1042 = _3037;
        }
        _1041 = _1042;
        break;
    } while(false);
    vec2 _1505;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1505 = _1041;
    }
    else
    {
        _1505 = vec2(0.0);
    }
    _3000 = _1505;
    vec2 _1517;
    do
    {
        vec2 _1518 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1517 = _1518;
            break;
        }
        bool _1544 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1546 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1519;
        float _1520;
        if (_1546)
        {
            float _1550 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1519 = sin(_1550);
            _1520 = cos(_1550);
        }
        else
        {
            _1519 = 0.0;
            _1520 = 1.0;
        }
        bool _1555 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1521;
        if (_1555)
        {
            if (_1544)
            {
                _1521 = _1546;
            }
            else
            {
                _1521 = false;
            }
            _1521 = !_1521;
        }
        else
        {
            _1521 = false;
        }
        vec2 _1522;
        if (_1521)
        {
            vec2 _1568 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1522 = _1568 - trunc(_1568);
        }
        else
        {
            _1522 = vec2(0.0);
        }
        bool _1573 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1573)
        {
            float _1575 = SceneFrame_1.gFrameTime.x * 4.5;
            _1519 = sin(_1575);
            _1520 = cos(_1575);
        }
        int _1579 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1544)
        {
            if (_1555)
            {
                _1518 += _1522;
            }
            else
            {
                if (_1546)
                {
                    vec2 _1666 = _1518 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1667 = _1666.y;
                    float _1670 = _1666.x;
                    _1518 = vec2(((_1667 * _1519) + (_1520 * _1670)) + SceneMaterial_1.gUvParams.data[1].x, ((_1667 * _1520) - (_1519 * _1670)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1839;
                        do
                        {
                            vec3 _1840 = inPos;
                            bool _1847 = _1579 == 3;
                            if (_1847)
                            {
                                _1840 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1853 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1858 = _1853.z;
                                _1840 = vec3(-_1853.x, -_1853.y, _1858);
                                if (abs(_1858) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3073 = _1840;
                                    _3073.z = 0.001000000047497451305389404296875;
                                    _1840 = _3073;
                                }
                                else
                                {
                                    if (_1840.z > 1.0)
                                    {
                                        vec3 _3071 = _1840;
                                        _3071.z = 1.0;
                                        _1840 = _3071;
                                    }
                                    else
                                    {
                                        if (_1840.z < (-1.0))
                                        {
                                            vec3 _3069 = _1840;
                                            _3069.z = -1.0;
                                            _1840 = _3069;
                                        }
                                    }
                                }
                                vec3 _1880 = _1840;
                                _1880.x = clamp(_1880.x, -1.0, 1.0);
                                _1840 = _1880;
                            }
                            if (_1579 == 0)
                            {
                                if (_1840.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3077 = _1840;
                                    _3077.z = 9.9999997473787516355514526367188e-06;
                                    _1840 = _3077;
                                }
                                float _1963 = abs(_1840.z);
                                _1839 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1840.x) * 0.5) / _1963) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1840.y) * 0.5) / _1963) + 0.5);
                                break;
                            }
                            bool _1910 = _1579 == 1;
                            bool _1841;
                            if (_1910)
                            {
                                _1841 = true;
                            }
                            else
                            {
                                _1841 = _1579 == 2;
                            }
                            if (_1841)
                            {
                                float _1842;
                                if (_1910)
                                {
                                    _1842 = acos(_1840.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1842 = 1.0 - (_1840.z * 0.5);
                                }
                                float _1942 = acos(_1840.x);
                                float _1843;
                                if (_1840.y < 0.0)
                                {
                                    _1843 = 6.28318500518798828125 - _1942;
                                }
                                else
                                {
                                    _1843 = _1942;
                                }
                                _1839 = vec2(_1843 * 0.15915493667125701904296875, _1842);
                                break;
                            }
                            if (_1847)
                            {
                                _1839 = vec2((_1840.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1840.z * 0.25));
                                break;
                            }
                            _1839 = _1518;
                            break;
                        } while(false);
                        _1518 = _1839;
                    }
                }
            }
            _1517 = _1518;
            break;
        }
        if (_1555)
        {
            _1518 += _1522;
        }
        if (_1546)
        {
            vec2 _1589 = _1518 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1590 = _1589.y;
            float _1593 = _1589.x;
            _1518 = vec2(((_1590 * _1519) + (_1520 * _1593)) + SceneMaterial_1.gUvParams.data[1].x, ((_1590 * _1520) - (_1519 * _1593)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1609 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1609)
        {
            vec2 _1696;
            do
            {
                vec3 _1697 = inPos;
                bool _1704 = _1579 == 3;
                if (_1704)
                {
                    _1697 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1710 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1715 = _1710.z;
                    _1697 = vec3(-_1710.x, -_1710.y, _1715);
                    if (abs(_1715) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3057 = _1697;
                        _3057.z = 9.9999997473787516355514526367188e-06;
                        _1697 = _3057;
                    }
                    else
                    {
                        if (_1697.z > 1.0)
                        {
                            vec3 _3055 = _1697;
                            _3055.z = 1.0;
                            _1697 = _3055;
                        }
                        else
                        {
                            if (_1697.z < (-1.0))
                            {
                                vec3 _3053 = _1697;
                                _3053.z = -1.0;
                                _1697 = _3053;
                            }
                        }
                    }
                    vec3 _1737 = _1697;
                    _1737.x = clamp(_1737.x, -1.0, 1.0);
                    _1697 = _1737;
                }
                if (_1579 == 0)
                {
                    if (_1697.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3061 = _1697;
                        _3061.z = 9.9999997473787516355514526367188e-06;
                        _1697 = _3061;
                    }
                    float _1820 = abs(_1697.z);
                    _1696 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1697.x) * 0.5) / _1820) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1697.y) * 0.5) / _1820) + 0.5);
                    break;
                }
                bool _1767 = _1579 == 1;
                bool _1698;
                if (_1767)
                {
                    _1698 = true;
                }
                else
                {
                    _1698 = _1579 == 2;
                }
                if (_1698)
                {
                    float _1699;
                    if (_1767)
                    {
                        _1699 = acos(_1697.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1699 = 1.0 - (_1697.z * 0.5);
                    }
                    float _1799 = acos(_1697.x);
                    float _1700;
                    if (_1697.y < 0.0)
                    {
                        _1700 = 6.28318500518798828125 - _1799;
                    }
                    else
                    {
                        _1700 = _1799;
                    }
                    _1696 = vec2(_1700 * 0.15915493667125701904296875, _1699);
                    break;
                }
                if (_1704)
                {
                    _1696 = vec2((_1697.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1697.z * 0.25));
                    break;
                }
                _1696 = _1518;
                break;
            } while(false);
            _1518 = _1696;
        }
        if (_1573)
        {
            float _1621 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1628 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1523;
            if (_1609)
            {
                _1523 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1523 = 0.00999999977648258209228515625;
            }
            vec2 _3063 = _1518;
            _3063.y = _3063.y + (((_1628 * _1520) - (_1621 * _1519)) * _1523);
            _3063.x = _3063.x + (((_1621 * _1520) + (_1628 * _1519)) * _1523);
            _1518 = _3063;
        }
        _1517 = _1518;
        break;
    } while(false);
    vec2 _1981;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1981 = _1517;
    }
    else
    {
        _1981 = vec2(0.0);
    }
    _3001 = _1981;
    vec2 _1993;
    do
    {
        vec2 _1994 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _1993 = _1994;
            break;
        }
        bool _2020 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2022 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _1995;
        float _1996;
        if (_2022)
        {
            float _2026 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _1995 = sin(_2026);
            _1996 = cos(_2026);
        }
        else
        {
            _1995 = 0.0;
            _1996 = 1.0;
        }
        bool _2031 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _1997;
        if (_2031)
        {
            if (_2020)
            {
                _1997 = _2022;
            }
            else
            {
                _1997 = false;
            }
            _1997 = !_1997;
        }
        else
        {
            _1997 = false;
        }
        vec2 _1998;
        if (_1997)
        {
            vec2 _2044 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _1998 = _2044 - trunc(_2044);
        }
        else
        {
            _1998 = vec2(0.0);
        }
        bool _2049 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2049)
        {
            float _2051 = SceneFrame_1.gFrameTime.x * 4.5;
            _1995 = sin(_2051);
            _1996 = cos(_2051);
        }
        int _2055 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2020)
        {
            if (_2031)
            {
                _1994 += _1998;
            }
            else
            {
                if (_2022)
                {
                    vec2 _2142 = _1994 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2143 = _2142.y;
                    float _2146 = _2142.x;
                    _1994 = vec2(((_2143 * _1995) + (_1996 * _2146)) + SceneMaterial_1.gUvParams.data[2].x, ((_2143 * _1996) - (_1995 * _2146)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2315;
                        do
                        {
                            vec3 _2316 = inPos;
                            bool _2323 = _2055 == 3;
                            if (_2323)
                            {
                                _2316 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2329 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2334 = _2329.z;
                                _2316 = vec3(-_2329.x, -_2329.y, _2334);
                                if (abs(_2334) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3099 = _2316;
                                    _3099.z = 0.001000000047497451305389404296875;
                                    _2316 = _3099;
                                }
                                else
                                {
                                    if (_2316.z > 1.0)
                                    {
                                        vec3 _3097 = _2316;
                                        _3097.z = 1.0;
                                        _2316 = _3097;
                                    }
                                    else
                                    {
                                        if (_2316.z < (-1.0))
                                        {
                                            vec3 _3095 = _2316;
                                            _3095.z = -1.0;
                                            _2316 = _3095;
                                        }
                                    }
                                }
                                vec3 _2356 = _2316;
                                _2356.x = clamp(_2356.x, -1.0, 1.0);
                                _2316 = _2356;
                            }
                            if (_2055 == 0)
                            {
                                if (_2316.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3103 = _2316;
                                    _3103.z = 9.9999997473787516355514526367188e-06;
                                    _2316 = _3103;
                                }
                                float _2439 = abs(_2316.z);
                                _2315 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2316.x) * 0.5) / _2439) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2316.y) * 0.5) / _2439) + 0.5);
                                break;
                            }
                            bool _2386 = _2055 == 1;
                            bool _2317;
                            if (_2386)
                            {
                                _2317 = true;
                            }
                            else
                            {
                                _2317 = _2055 == 2;
                            }
                            if (_2317)
                            {
                                float _2318;
                                if (_2386)
                                {
                                    _2318 = acos(_2316.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2318 = 1.0 - (_2316.z * 0.5);
                                }
                                float _2418 = acos(_2316.x);
                                float _2319;
                                if (_2316.y < 0.0)
                                {
                                    _2319 = 6.28318500518798828125 - _2418;
                                }
                                else
                                {
                                    _2319 = _2418;
                                }
                                _2315 = vec2(_2319 * 0.15915493667125701904296875, _2318);
                                break;
                            }
                            if (_2323)
                            {
                                _2315 = vec2((_2316.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2316.z * 0.25));
                                break;
                            }
                            _2315 = _1994;
                            break;
                        } while(false);
                        _1994 = _2315;
                    }
                }
            }
            _1993 = _1994;
            break;
        }
        if (_2031)
        {
            _1994 += _1998;
        }
        if (_2022)
        {
            vec2 _2065 = _1994 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2066 = _2065.y;
            float _2069 = _2065.x;
            _1994 = vec2(((_2066 * _1995) + (_1996 * _2069)) + SceneMaterial_1.gUvParams.data[2].x, ((_2066 * _1996) - (_1995 * _2069)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2085 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2085)
        {
            vec2 _2172;
            do
            {
                vec3 _2173 = inPos;
                bool _2180 = _2055 == 3;
                if (_2180)
                {
                    _2173 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2186 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2191 = _2186.z;
                    _2173 = vec3(-_2186.x, -_2186.y, _2191);
                    if (abs(_2191) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3083 = _2173;
                        _3083.z = 9.9999997473787516355514526367188e-06;
                        _2173 = _3083;
                    }
                    else
                    {
                        if (_2173.z > 1.0)
                        {
                            vec3 _3081 = _2173;
                            _3081.z = 1.0;
                            _2173 = _3081;
                        }
                        else
                        {
                            if (_2173.z < (-1.0))
                            {
                                vec3 _3079 = _2173;
                                _3079.z = -1.0;
                                _2173 = _3079;
                            }
                        }
                    }
                    vec3 _2213 = _2173;
                    _2213.x = clamp(_2213.x, -1.0, 1.0);
                    _2173 = _2213;
                }
                if (_2055 == 0)
                {
                    if (_2173.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3087 = _2173;
                        _3087.z = 9.9999997473787516355514526367188e-06;
                        _2173 = _3087;
                    }
                    float _2296 = abs(_2173.z);
                    _2172 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2173.x) * 0.5) / _2296) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2173.y) * 0.5) / _2296) + 0.5);
                    break;
                }
                bool _2243 = _2055 == 1;
                bool _2174;
                if (_2243)
                {
                    _2174 = true;
                }
                else
                {
                    _2174 = _2055 == 2;
                }
                if (_2174)
                {
                    float _2175;
                    if (_2243)
                    {
                        _2175 = acos(_2173.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2175 = 1.0 - (_2173.z * 0.5);
                    }
                    float _2275 = acos(_2173.x);
                    float _2176;
                    if (_2173.y < 0.0)
                    {
                        _2176 = 6.28318500518798828125 - _2275;
                    }
                    else
                    {
                        _2176 = _2275;
                    }
                    _2172 = vec2(_2176 * 0.15915493667125701904296875, _2175);
                    break;
                }
                if (_2180)
                {
                    _2172 = vec2((_2173.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2173.z * 0.25));
                    break;
                }
                _2172 = _1994;
                break;
            } while(false);
            _1994 = _2172;
        }
        if (_2049)
        {
            float _2097 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2104 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1999;
            if (_2085)
            {
                _1999 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1999 = 0.00999999977648258209228515625;
            }
            vec2 _3089 = _1994;
            _3089.y = _3089.y + (((_2104 * _1996) - (_2097 * _1995)) * _1999);
            _3089.x = _3089.x + (((_2097 * _1996) + (_2104 * _1995)) * _1999);
            _1994 = _3089;
        }
        _1993 = _1994;
        break;
    } while(false);
    vec2 _2457;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2457 = _1993;
    }
    else
    {
        _2457 = vec2(0.0);
    }
    _3002 = _2457;
    vec2 _2469;
    do
    {
        vec2 _2470 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2469 = _2470;
            break;
        }
        bool _2496 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2498 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2471;
        float _2472;
        if (_2498)
        {
            float _2502 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2471 = sin(_2502);
            _2472 = cos(_2502);
        }
        else
        {
            _2471 = 0.0;
            _2472 = 1.0;
        }
        bool _2507 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2473;
        if (_2507)
        {
            if (_2496)
            {
                _2473 = _2498;
            }
            else
            {
                _2473 = false;
            }
            _2473 = !_2473;
        }
        else
        {
            _2473 = false;
        }
        vec2 _2474;
        if (_2473)
        {
            vec2 _2520 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2474 = _2520 - trunc(_2520);
        }
        else
        {
            _2474 = vec2(0.0);
        }
        bool _2525 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2525)
        {
            float _2527 = SceneFrame_1.gFrameTime.x * 4.5;
            _2471 = sin(_2527);
            _2472 = cos(_2527);
        }
        int _2531 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2496)
        {
            if (_2507)
            {
                _2470 += _2474;
            }
            else
            {
                if (_2498)
                {
                    vec2 _2618 = _2470 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2619 = _2618.y;
                    float _2622 = _2618.x;
                    _2470 = vec2(((_2619 * _2471) + (_2472 * _2622)) + SceneMaterial_1.gUvParams.data[3].x, ((_2619 * _2472) - (_2471 * _2622)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2791;
                        do
                        {
                            vec3 _2792 = inPos;
                            bool _2799 = _2531 == 3;
                            if (_2799)
                            {
                                _2792 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2805 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2810 = _2805.z;
                                _2792 = vec3(-_2805.x, -_2805.y, _2810);
                                if (abs(_2810) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3125 = _2792;
                                    _3125.z = 0.001000000047497451305389404296875;
                                    _2792 = _3125;
                                }
                                else
                                {
                                    if (_2792.z > 1.0)
                                    {
                                        vec3 _3123 = _2792;
                                        _3123.z = 1.0;
                                        _2792 = _3123;
                                    }
                                    else
                                    {
                                        if (_2792.z < (-1.0))
                                        {
                                            vec3 _3121 = _2792;
                                            _3121.z = -1.0;
                                            _2792 = _3121;
                                        }
                                    }
                                }
                                vec3 _2832 = _2792;
                                _2832.x = clamp(_2832.x, -1.0, 1.0);
                                _2792 = _2832;
                            }
                            if (_2531 == 0)
                            {
                                if (_2792.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3129 = _2792;
                                    _3129.z = 9.9999997473787516355514526367188e-06;
                                    _2792 = _3129;
                                }
                                float _2915 = abs(_2792.z);
                                _2791 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2792.x) * 0.5) / _2915) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2792.y) * 0.5) / _2915) + 0.5);
                                break;
                            }
                            bool _2862 = _2531 == 1;
                            bool _2793;
                            if (_2862)
                            {
                                _2793 = true;
                            }
                            else
                            {
                                _2793 = _2531 == 2;
                            }
                            if (_2793)
                            {
                                float _2794;
                                if (_2862)
                                {
                                    _2794 = acos(_2792.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2794 = 1.0 - (_2792.z * 0.5);
                                }
                                float _2894 = acos(_2792.x);
                                float _2795;
                                if (_2792.y < 0.0)
                                {
                                    _2795 = 6.28318500518798828125 - _2894;
                                }
                                else
                                {
                                    _2795 = _2894;
                                }
                                _2791 = vec2(_2795 * 0.15915493667125701904296875, _2794);
                                break;
                            }
                            if (_2799)
                            {
                                _2791 = vec2((_2792.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2792.z * 0.25));
                                break;
                            }
                            _2791 = _2470;
                            break;
                        } while(false);
                        _2470 = _2791;
                    }
                }
            }
            _2469 = _2470;
            break;
        }
        if (_2507)
        {
            _2470 += _2474;
        }
        if (_2498)
        {
            vec2 _2541 = _2470 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2542 = _2541.y;
            float _2545 = _2541.x;
            _2470 = vec2(((_2542 * _2471) + (_2472 * _2545)) + SceneMaterial_1.gUvParams.data[3].x, ((_2542 * _2472) - (_2471 * _2545)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2561 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2561)
        {
            vec2 _2648;
            do
            {
                vec3 _2649 = inPos;
                bool _2656 = _2531 == 3;
                if (_2656)
                {
                    _2649 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2662 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2667 = _2662.z;
                    _2649 = vec3(-_2662.x, -_2662.y, _2667);
                    if (abs(_2667) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3109 = _2649;
                        _3109.z = 9.9999997473787516355514526367188e-06;
                        _2649 = _3109;
                    }
                    else
                    {
                        if (_2649.z > 1.0)
                        {
                            vec3 _3107 = _2649;
                            _3107.z = 1.0;
                            _2649 = _3107;
                        }
                        else
                        {
                            if (_2649.z < (-1.0))
                            {
                                vec3 _3105 = _2649;
                                _3105.z = -1.0;
                                _2649 = _3105;
                            }
                        }
                    }
                    vec3 _2689 = _2649;
                    _2689.x = clamp(_2689.x, -1.0, 1.0);
                    _2649 = _2689;
                }
                if (_2531 == 0)
                {
                    if (_2649.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3113 = _2649;
                        _3113.z = 9.9999997473787516355514526367188e-06;
                        _2649 = _3113;
                    }
                    float _2772 = abs(_2649.z);
                    _2648 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2649.x) * 0.5) / _2772) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2649.y) * 0.5) / _2772) + 0.5);
                    break;
                }
                bool _2719 = _2531 == 1;
                bool _2650;
                if (_2719)
                {
                    _2650 = true;
                }
                else
                {
                    _2650 = _2531 == 2;
                }
                if (_2650)
                {
                    float _2651;
                    if (_2719)
                    {
                        _2651 = acos(_2649.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2651 = 1.0 - (_2649.z * 0.5);
                    }
                    float _2751 = acos(_2649.x);
                    float _2652;
                    if (_2649.y < 0.0)
                    {
                        _2652 = 6.28318500518798828125 - _2751;
                    }
                    else
                    {
                        _2652 = _2751;
                    }
                    _2648 = vec2(_2652 * 0.15915493667125701904296875, _2651);
                    break;
                }
                if (_2656)
                {
                    _2648 = vec2((_2649.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2649.z * 0.25));
                    break;
                }
                _2648 = _2470;
                break;
            } while(false);
            _2470 = _2648;
        }
        if (_2525)
        {
            float _2573 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2580 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2475;
            if (_2561)
            {
                _2475 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2475 = 0.00999999977648258209228515625;
            }
            vec2 _3115 = _2470;
            _3115.y = _3115.y + (((_2580 * _2472) - (_2573 * _2471)) * _2475);
            _3115.x = _3115.x + (((_2573 * _2472) + (_2580 * _2471)) * _2475);
            _2470 = _3115;
        }
        _2469 = _2470;
        break;
    } while(false);
    vec2 _2933;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2933 = _2469;
    }
    else
    {
        _2933 = vec2(0.0);
    }
    gl_Position = _2996;
    vDiffuse = _2997;
    vNormal = _2998;
    vView = _2999;
    vUv0 = _3000;
    vUv1 = _3001;
    vUv2 = _3002;
    vUv3 = _2933;
    vMotionCur = _3004;
    vMotionPrev = _3005;
}

