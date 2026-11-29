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
} SceneEnvironment_1;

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
    vec4 _2917 = inDiffuse.zyxw;
    vec4 _2918 = vec4(0.0);
    vec2 _2919 = vec2(0.0);
    vec2 _2920 = vec2(0.0);
    vec2 _2921 = vec2(0.0);
    float _2923 = 1.0;
    vec4 _797 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _801 = _797 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2916 = vec4(_801.x, _801.y * rhi.flipY, (2.0 * _801.z) - _801.w, _801.w);
    vec4 _2924 = vec4(_801.xy - (SceneView_1.gViewMotion.xy * _801.w), _801.zw);
    vec4 _2925 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _2923 = clamp((SceneEnvironment_1.gFogRange.y - abs(_797.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    vec4 _2968 = _2916;
    vec4 _2969 = _2917;
    vec4 _2970 = _2918;
    vec2 _2971 = _2919;
    vec2 _2972 = _2920;
    vec2 _2973 = _2921;
    float _2975 = _2923;
    vec4 _2976 = _2924;
    vec4 _2977 = _2925;
    vec2 _1013;
    do
    {
        vec2 _1014 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1013 = _1014;
            break;
        }
        bool _1040 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1042 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1015;
        float _1016;
        if (_1042)
        {
            float _1046 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1015 = sin(_1046);
            _1016 = cos(_1046);
        }
        else
        {
            _1015 = 0.0;
            _1016 = 1.0;
        }
        bool _1051 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1017;
        if (_1051)
        {
            if (_1040)
            {
                _1017 = _1042;
            }
            else
            {
                _1017 = false;
            }
            _1017 = !_1017;
        }
        else
        {
            _1017 = false;
        }
        vec2 _1018;
        if (_1017)
        {
            vec2 _1064 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1018 = _1064 - trunc(_1064);
        }
        else
        {
            _1018 = vec2(0.0);
        }
        bool _1069 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1069)
        {
            float _1071 = SceneFrame_1.gFrameTime.x * 4.5;
            _1015 = sin(_1071);
            _1016 = cos(_1071);
        }
        int _1075 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1040)
        {
            if (_1051)
            {
                _1014 += _1018;
            }
            else
            {
                if (_1042)
                {
                    vec2 _1162 = _1014 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1163 = _1162.y;
                    float _1166 = _1162.x;
                    _1014 = vec2(((_1163 * _1015) + (_1016 * _1166)) + SceneMaterial_1.gUvParams.data[0].x, ((_1163 * _1016) - (_1015 * _1166)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1335;
                        do
                        {
                            vec3 _1336 = inPos;
                            bool _1343 = _1075 == 3;
                            if (_1343)
                            {
                                _1336 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1349 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1354 = _1349.z;
                                _1336 = vec3(-_1349.x, -_1349.y, _1354);
                                if (abs(_1354) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3019 = _1336;
                                    _3019.z = 0.001000000047497451305389404296875;
                                    _1336 = _3019;
                                }
                                else
                                {
                                    if (_1336.z > 1.0)
                                    {
                                        vec3 _3017 = _1336;
                                        _3017.z = 1.0;
                                        _1336 = _3017;
                                    }
                                    else
                                    {
                                        if (_1336.z < (-1.0))
                                        {
                                            vec3 _3015 = _1336;
                                            _3015.z = -1.0;
                                            _1336 = _3015;
                                        }
                                    }
                                }
                                vec3 _1376 = _1336;
                                _1376.x = clamp(_1376.x, -1.0, 1.0);
                                _1336 = _1376;
                            }
                            if (_1075 == 0)
                            {
                                if (_1336.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3023 = _1336;
                                    _3023.z = 9.9999997473787516355514526367188e-06;
                                    _1336 = _3023;
                                }
                                float _1459 = abs(_1336.z);
                                _1335 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1336.x) * 0.5) / _1459) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1336.y) * 0.5) / _1459) + 0.5);
                                break;
                            }
                            bool _1406 = _1075 == 1;
                            bool _1337;
                            if (_1406)
                            {
                                _1337 = true;
                            }
                            else
                            {
                                _1337 = _1075 == 2;
                            }
                            if (_1337)
                            {
                                float _1338;
                                if (_1406)
                                {
                                    _1338 = acos(_1336.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1338 = 1.0 - (_1336.z * 0.5);
                                }
                                float _1438 = acos(_1336.x);
                                float _1339;
                                if (_1336.y < 0.0)
                                {
                                    _1339 = 6.28318500518798828125 - _1438;
                                }
                                else
                                {
                                    _1339 = _1438;
                                }
                                _1335 = vec2(_1339 * 0.15915493667125701904296875, _1338);
                                break;
                            }
                            if (_1343)
                            {
                                _1335 = vec2((_1336.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1336.z * 0.25));
                                break;
                            }
                            _1335 = _1014;
                            break;
                        } while(false);
                        _1014 = _1335;
                    }
                }
            }
            _1013 = _1014;
            break;
        }
        if (_1051)
        {
            _1014 += _1018;
        }
        if (_1042)
        {
            vec2 _1085 = _1014 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1086 = _1085.y;
            float _1089 = _1085.x;
            _1014 = vec2(((_1086 * _1015) + (_1016 * _1089)) + SceneMaterial_1.gUvParams.data[0].x, ((_1086 * _1016) - (_1015 * _1089)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1105 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1105)
        {
            vec2 _1192;
            do
            {
                vec3 _1193 = inPos;
                bool _1200 = _1075 == 3;
                if (_1200)
                {
                    _1193 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1206 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1211 = _1206.z;
                    _1193 = vec3(-_1206.x, -_1206.y, _1211);
                    if (abs(_1211) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3003 = _1193;
                        _3003.z = 9.9999997473787516355514526367188e-06;
                        _1193 = _3003;
                    }
                    else
                    {
                        if (_1193.z > 1.0)
                        {
                            vec3 _3001 = _1193;
                            _3001.z = 1.0;
                            _1193 = _3001;
                        }
                        else
                        {
                            if (_1193.z < (-1.0))
                            {
                                vec3 _2999 = _1193;
                                _2999.z = -1.0;
                                _1193 = _2999;
                            }
                        }
                    }
                    vec3 _1233 = _1193;
                    _1233.x = clamp(_1233.x, -1.0, 1.0);
                    _1193 = _1233;
                }
                if (_1075 == 0)
                {
                    if (_1193.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3007 = _1193;
                        _3007.z = 9.9999997473787516355514526367188e-06;
                        _1193 = _3007;
                    }
                    float _1316 = abs(_1193.z);
                    _1192 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1193.x) * 0.5) / _1316) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1193.y) * 0.5) / _1316) + 0.5);
                    break;
                }
                bool _1263 = _1075 == 1;
                bool _1194;
                if (_1263)
                {
                    _1194 = true;
                }
                else
                {
                    _1194 = _1075 == 2;
                }
                if (_1194)
                {
                    float _1195;
                    if (_1263)
                    {
                        _1195 = acos(_1193.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1195 = 1.0 - (_1193.z * 0.5);
                    }
                    float _1295 = acos(_1193.x);
                    float _1196;
                    if (_1193.y < 0.0)
                    {
                        _1196 = 6.28318500518798828125 - _1295;
                    }
                    else
                    {
                        _1196 = _1295;
                    }
                    _1192 = vec2(_1196 * 0.15915493667125701904296875, _1195);
                    break;
                }
                if (_1200)
                {
                    _1192 = vec2((_1193.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1193.z * 0.25));
                    break;
                }
                _1192 = _1014;
                break;
            } while(false);
            _1014 = _1192;
        }
        if (_1069)
        {
            float _1117 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1124 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1019;
            if (_1105)
            {
                _1019 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1019 = 0.00999999977648258209228515625;
            }
            vec2 _3009 = _1014;
            _3009.y = _3009.y + (((_1124 * _1016) - (_1117 * _1015)) * _1019);
            _3009.x = _3009.x + (((_1117 * _1016) + (_1124 * _1015)) * _1019);
            _1014 = _3009;
        }
        _1013 = _1014;
        break;
    } while(false);
    vec2 _1477;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1477 = _1013;
    }
    else
    {
        _1477 = vec2(0.0);
    }
    _2971 = _1477;
    vec2 _1489;
    do
    {
        vec2 _1490 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1489 = _1490;
            break;
        }
        bool _1516 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1518 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1491;
        float _1492;
        if (_1518)
        {
            float _1522 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1491 = sin(_1522);
            _1492 = cos(_1522);
        }
        else
        {
            _1491 = 0.0;
            _1492 = 1.0;
        }
        bool _1527 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1493;
        if (_1527)
        {
            if (_1516)
            {
                _1493 = _1518;
            }
            else
            {
                _1493 = false;
            }
            _1493 = !_1493;
        }
        else
        {
            _1493 = false;
        }
        vec2 _1494;
        if (_1493)
        {
            vec2 _1540 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1494 = _1540 - trunc(_1540);
        }
        else
        {
            _1494 = vec2(0.0);
        }
        bool _1545 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1545)
        {
            float _1547 = SceneFrame_1.gFrameTime.x * 4.5;
            _1491 = sin(_1547);
            _1492 = cos(_1547);
        }
        int _1551 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1516)
        {
            if (_1527)
            {
                _1490 += _1494;
            }
            else
            {
                if (_1518)
                {
                    vec2 _1638 = _1490 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1639 = _1638.y;
                    float _1642 = _1638.x;
                    _1490 = vec2(((_1639 * _1491) + (_1492 * _1642)) + SceneMaterial_1.gUvParams.data[1].x, ((_1639 * _1492) - (_1491 * _1642)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1811;
                        do
                        {
                            vec3 _1812 = inPos;
                            bool _1819 = _1551 == 3;
                            if (_1819)
                            {
                                _1812 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1825 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1830 = _1825.z;
                                _1812 = vec3(-_1825.x, -_1825.y, _1830);
                                if (abs(_1830) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3045 = _1812;
                                    _3045.z = 0.001000000047497451305389404296875;
                                    _1812 = _3045;
                                }
                                else
                                {
                                    if (_1812.z > 1.0)
                                    {
                                        vec3 _3043 = _1812;
                                        _3043.z = 1.0;
                                        _1812 = _3043;
                                    }
                                    else
                                    {
                                        if (_1812.z < (-1.0))
                                        {
                                            vec3 _3041 = _1812;
                                            _3041.z = -1.0;
                                            _1812 = _3041;
                                        }
                                    }
                                }
                                vec3 _1852 = _1812;
                                _1852.x = clamp(_1852.x, -1.0, 1.0);
                                _1812 = _1852;
                            }
                            if (_1551 == 0)
                            {
                                if (_1812.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3049 = _1812;
                                    _3049.z = 9.9999997473787516355514526367188e-06;
                                    _1812 = _3049;
                                }
                                float _1935 = abs(_1812.z);
                                _1811 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1812.x) * 0.5) / _1935) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1812.y) * 0.5) / _1935) + 0.5);
                                break;
                            }
                            bool _1882 = _1551 == 1;
                            bool _1813;
                            if (_1882)
                            {
                                _1813 = true;
                            }
                            else
                            {
                                _1813 = _1551 == 2;
                            }
                            if (_1813)
                            {
                                float _1814;
                                if (_1882)
                                {
                                    _1814 = acos(_1812.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1814 = 1.0 - (_1812.z * 0.5);
                                }
                                float _1914 = acos(_1812.x);
                                float _1815;
                                if (_1812.y < 0.0)
                                {
                                    _1815 = 6.28318500518798828125 - _1914;
                                }
                                else
                                {
                                    _1815 = _1914;
                                }
                                _1811 = vec2(_1815 * 0.15915493667125701904296875, _1814);
                                break;
                            }
                            if (_1819)
                            {
                                _1811 = vec2((_1812.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1812.z * 0.25));
                                break;
                            }
                            _1811 = _1490;
                            break;
                        } while(false);
                        _1490 = _1811;
                    }
                }
            }
            _1489 = _1490;
            break;
        }
        if (_1527)
        {
            _1490 += _1494;
        }
        if (_1518)
        {
            vec2 _1561 = _1490 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1562 = _1561.y;
            float _1565 = _1561.x;
            _1490 = vec2(((_1562 * _1491) + (_1492 * _1565)) + SceneMaterial_1.gUvParams.data[1].x, ((_1562 * _1492) - (_1491 * _1565)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1581 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1581)
        {
            vec2 _1668;
            do
            {
                vec3 _1669 = inPos;
                bool _1676 = _1551 == 3;
                if (_1676)
                {
                    _1669 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1682 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1687 = _1682.z;
                    _1669 = vec3(-_1682.x, -_1682.y, _1687);
                    if (abs(_1687) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3029 = _1669;
                        _3029.z = 9.9999997473787516355514526367188e-06;
                        _1669 = _3029;
                    }
                    else
                    {
                        if (_1669.z > 1.0)
                        {
                            vec3 _3027 = _1669;
                            _3027.z = 1.0;
                            _1669 = _3027;
                        }
                        else
                        {
                            if (_1669.z < (-1.0))
                            {
                                vec3 _3025 = _1669;
                                _3025.z = -1.0;
                                _1669 = _3025;
                            }
                        }
                    }
                    vec3 _1709 = _1669;
                    _1709.x = clamp(_1709.x, -1.0, 1.0);
                    _1669 = _1709;
                }
                if (_1551 == 0)
                {
                    if (_1669.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3033 = _1669;
                        _3033.z = 9.9999997473787516355514526367188e-06;
                        _1669 = _3033;
                    }
                    float _1792 = abs(_1669.z);
                    _1668 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1669.x) * 0.5) / _1792) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1669.y) * 0.5) / _1792) + 0.5);
                    break;
                }
                bool _1739 = _1551 == 1;
                bool _1670;
                if (_1739)
                {
                    _1670 = true;
                }
                else
                {
                    _1670 = _1551 == 2;
                }
                if (_1670)
                {
                    float _1671;
                    if (_1739)
                    {
                        _1671 = acos(_1669.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1671 = 1.0 - (_1669.z * 0.5);
                    }
                    float _1771 = acos(_1669.x);
                    float _1672;
                    if (_1669.y < 0.0)
                    {
                        _1672 = 6.28318500518798828125 - _1771;
                    }
                    else
                    {
                        _1672 = _1771;
                    }
                    _1668 = vec2(_1672 * 0.15915493667125701904296875, _1671);
                    break;
                }
                if (_1676)
                {
                    _1668 = vec2((_1669.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1669.z * 0.25));
                    break;
                }
                _1668 = _1490;
                break;
            } while(false);
            _1490 = _1668;
        }
        if (_1545)
        {
            float _1593 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1600 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1495;
            if (_1581)
            {
                _1495 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1495 = 0.00999999977648258209228515625;
            }
            vec2 _3035 = _1490;
            _3035.y = _3035.y + (((_1600 * _1492) - (_1593 * _1491)) * _1495);
            _3035.x = _3035.x + (((_1593 * _1492) + (_1600 * _1491)) * _1495);
            _1490 = _3035;
        }
        _1489 = _1490;
        break;
    } while(false);
    vec2 _1953;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1953 = _1489;
    }
    else
    {
        _1953 = vec2(0.0);
    }
    _2972 = _1953;
    vec2 _1965;
    do
    {
        vec2 _1966 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _1965 = _1966;
            break;
        }
        bool _1992 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _1994 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _1967;
        float _1968;
        if (_1994)
        {
            float _1998 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _1967 = sin(_1998);
            _1968 = cos(_1998);
        }
        else
        {
            _1967 = 0.0;
            _1968 = 1.0;
        }
        bool _2003 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _1969;
        if (_2003)
        {
            if (_1992)
            {
                _1969 = _1994;
            }
            else
            {
                _1969 = false;
            }
            _1969 = !_1969;
        }
        else
        {
            _1969 = false;
        }
        vec2 _1970;
        if (_1969)
        {
            vec2 _2016 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _1970 = _2016 - trunc(_2016);
        }
        else
        {
            _1970 = vec2(0.0);
        }
        bool _2021 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2021)
        {
            float _2023 = SceneFrame_1.gFrameTime.x * 4.5;
            _1967 = sin(_2023);
            _1968 = cos(_2023);
        }
        int _2027 = SceneMaterial_1.gUvMode.z >> 8;
        if (_1992)
        {
            if (_2003)
            {
                _1966 += _1970;
            }
            else
            {
                if (_1994)
                {
                    vec2 _2114 = _1966 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2115 = _2114.y;
                    float _2118 = _2114.x;
                    _1966 = vec2(((_2115 * _1967) + (_1968 * _2118)) + SceneMaterial_1.gUvParams.data[2].x, ((_2115 * _1968) - (_1967 * _2118)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2287;
                        do
                        {
                            vec3 _2288 = inPos;
                            bool _2295 = _2027 == 3;
                            if (_2295)
                            {
                                _2288 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2301 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2306 = _2301.z;
                                _2288 = vec3(-_2301.x, -_2301.y, _2306);
                                if (abs(_2306) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3071 = _2288;
                                    _3071.z = 0.001000000047497451305389404296875;
                                    _2288 = _3071;
                                }
                                else
                                {
                                    if (_2288.z > 1.0)
                                    {
                                        vec3 _3069 = _2288;
                                        _3069.z = 1.0;
                                        _2288 = _3069;
                                    }
                                    else
                                    {
                                        if (_2288.z < (-1.0))
                                        {
                                            vec3 _3067 = _2288;
                                            _3067.z = -1.0;
                                            _2288 = _3067;
                                        }
                                    }
                                }
                                vec3 _2328 = _2288;
                                _2328.x = clamp(_2328.x, -1.0, 1.0);
                                _2288 = _2328;
                            }
                            if (_2027 == 0)
                            {
                                if (_2288.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3075 = _2288;
                                    _3075.z = 9.9999997473787516355514526367188e-06;
                                    _2288 = _3075;
                                }
                                float _2411 = abs(_2288.z);
                                _2287 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2288.x) * 0.5) / _2411) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2288.y) * 0.5) / _2411) + 0.5);
                                break;
                            }
                            bool _2358 = _2027 == 1;
                            bool _2289;
                            if (_2358)
                            {
                                _2289 = true;
                            }
                            else
                            {
                                _2289 = _2027 == 2;
                            }
                            if (_2289)
                            {
                                float _2290;
                                if (_2358)
                                {
                                    _2290 = acos(_2288.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2290 = 1.0 - (_2288.z * 0.5);
                                }
                                float _2390 = acos(_2288.x);
                                float _2291;
                                if (_2288.y < 0.0)
                                {
                                    _2291 = 6.28318500518798828125 - _2390;
                                }
                                else
                                {
                                    _2291 = _2390;
                                }
                                _2287 = vec2(_2291 * 0.15915493667125701904296875, _2290);
                                break;
                            }
                            if (_2295)
                            {
                                _2287 = vec2((_2288.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2288.z * 0.25));
                                break;
                            }
                            _2287 = _1966;
                            break;
                        } while(false);
                        _1966 = _2287;
                    }
                }
            }
            _1965 = _1966;
            break;
        }
        if (_2003)
        {
            _1966 += _1970;
        }
        if (_1994)
        {
            vec2 _2037 = _1966 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2038 = _2037.y;
            float _2041 = _2037.x;
            _1966 = vec2(((_2038 * _1967) + (_1968 * _2041)) + SceneMaterial_1.gUvParams.data[2].x, ((_2038 * _1968) - (_1967 * _2041)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2057 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2057)
        {
            vec2 _2144;
            do
            {
                vec3 _2145 = inPos;
                bool _2152 = _2027 == 3;
                if (_2152)
                {
                    _2145 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2158 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2163 = _2158.z;
                    _2145 = vec3(-_2158.x, -_2158.y, _2163);
                    if (abs(_2163) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3055 = _2145;
                        _3055.z = 9.9999997473787516355514526367188e-06;
                        _2145 = _3055;
                    }
                    else
                    {
                        if (_2145.z > 1.0)
                        {
                            vec3 _3053 = _2145;
                            _3053.z = 1.0;
                            _2145 = _3053;
                        }
                        else
                        {
                            if (_2145.z < (-1.0))
                            {
                                vec3 _3051 = _2145;
                                _3051.z = -1.0;
                                _2145 = _3051;
                            }
                        }
                    }
                    vec3 _2185 = _2145;
                    _2185.x = clamp(_2185.x, -1.0, 1.0);
                    _2145 = _2185;
                }
                if (_2027 == 0)
                {
                    if (_2145.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3059 = _2145;
                        _3059.z = 9.9999997473787516355514526367188e-06;
                        _2145 = _3059;
                    }
                    float _2268 = abs(_2145.z);
                    _2144 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2145.x) * 0.5) / _2268) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2145.y) * 0.5) / _2268) + 0.5);
                    break;
                }
                bool _2215 = _2027 == 1;
                bool _2146;
                if (_2215)
                {
                    _2146 = true;
                }
                else
                {
                    _2146 = _2027 == 2;
                }
                if (_2146)
                {
                    float _2147;
                    if (_2215)
                    {
                        _2147 = acos(_2145.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2147 = 1.0 - (_2145.z * 0.5);
                    }
                    float _2247 = acos(_2145.x);
                    float _2148;
                    if (_2145.y < 0.0)
                    {
                        _2148 = 6.28318500518798828125 - _2247;
                    }
                    else
                    {
                        _2148 = _2247;
                    }
                    _2144 = vec2(_2148 * 0.15915493667125701904296875, _2147);
                    break;
                }
                if (_2152)
                {
                    _2144 = vec2((_2145.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2145.z * 0.25));
                    break;
                }
                _2144 = _1966;
                break;
            } while(false);
            _1966 = _2144;
        }
        if (_2021)
        {
            float _2069 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2076 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1971;
            if (_2057)
            {
                _1971 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1971 = 0.00999999977648258209228515625;
            }
            vec2 _3061 = _1966;
            _3061.y = _3061.y + (((_2076 * _1968) - (_2069 * _1967)) * _1971);
            _3061.x = _3061.x + (((_2069 * _1968) + (_2076 * _1967)) * _1971);
            _1966 = _3061;
        }
        _1965 = _1966;
        break;
    } while(false);
    vec2 _2429;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2429 = _1965;
    }
    else
    {
        _2429 = vec2(0.0);
    }
    _2973 = _2429;
    vec2 _2441;
    do
    {
        vec2 _2442 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2441 = _2442;
            break;
        }
        bool _2468 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2470 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2443;
        float _2444;
        if (_2470)
        {
            float _2474 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2443 = sin(_2474);
            _2444 = cos(_2474);
        }
        else
        {
            _2443 = 0.0;
            _2444 = 1.0;
        }
        bool _2479 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2445;
        if (_2479)
        {
            if (_2468)
            {
                _2445 = _2470;
            }
            else
            {
                _2445 = false;
            }
            _2445 = !_2445;
        }
        else
        {
            _2445 = false;
        }
        vec2 _2446;
        if (_2445)
        {
            vec2 _2492 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2446 = _2492 - trunc(_2492);
        }
        else
        {
            _2446 = vec2(0.0);
        }
        bool _2497 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2497)
        {
            float _2499 = SceneFrame_1.gFrameTime.x * 4.5;
            _2443 = sin(_2499);
            _2444 = cos(_2499);
        }
        int _2503 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2468)
        {
            if (_2479)
            {
                _2442 += _2446;
            }
            else
            {
                if (_2470)
                {
                    vec2 _2590 = _2442 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2591 = _2590.y;
                    float _2594 = _2590.x;
                    _2442 = vec2(((_2591 * _2443) + (_2444 * _2594)) + SceneMaterial_1.gUvParams.data[3].x, ((_2591 * _2444) - (_2443 * _2594)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2763;
                        do
                        {
                            vec3 _2764 = inPos;
                            bool _2771 = _2503 == 3;
                            if (_2771)
                            {
                                _2764 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2777 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2782 = _2777.z;
                                _2764 = vec3(-_2777.x, -_2777.y, _2782);
                                if (abs(_2782) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3097 = _2764;
                                    _3097.z = 0.001000000047497451305389404296875;
                                    _2764 = _3097;
                                }
                                else
                                {
                                    if (_2764.z > 1.0)
                                    {
                                        vec3 _3095 = _2764;
                                        _3095.z = 1.0;
                                        _2764 = _3095;
                                    }
                                    else
                                    {
                                        if (_2764.z < (-1.0))
                                        {
                                            vec3 _3093 = _2764;
                                            _3093.z = -1.0;
                                            _2764 = _3093;
                                        }
                                    }
                                }
                                vec3 _2804 = _2764;
                                _2804.x = clamp(_2804.x, -1.0, 1.0);
                                _2764 = _2804;
                            }
                            if (_2503 == 0)
                            {
                                if (_2764.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3101 = _2764;
                                    _3101.z = 9.9999997473787516355514526367188e-06;
                                    _2764 = _3101;
                                }
                                float _2887 = abs(_2764.z);
                                _2763 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2764.x) * 0.5) / _2887) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2764.y) * 0.5) / _2887) + 0.5);
                                break;
                            }
                            bool _2834 = _2503 == 1;
                            bool _2765;
                            if (_2834)
                            {
                                _2765 = true;
                            }
                            else
                            {
                                _2765 = _2503 == 2;
                            }
                            if (_2765)
                            {
                                float _2766;
                                if (_2834)
                                {
                                    _2766 = acos(_2764.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2766 = 1.0 - (_2764.z * 0.5);
                                }
                                float _2866 = acos(_2764.x);
                                float _2767;
                                if (_2764.y < 0.0)
                                {
                                    _2767 = 6.28318500518798828125 - _2866;
                                }
                                else
                                {
                                    _2767 = _2866;
                                }
                                _2763 = vec2(_2767 * 0.15915493667125701904296875, _2766);
                                break;
                            }
                            if (_2771)
                            {
                                _2763 = vec2((_2764.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2764.z * 0.25));
                                break;
                            }
                            _2763 = _2442;
                            break;
                        } while(false);
                        _2442 = _2763;
                    }
                }
            }
            _2441 = _2442;
            break;
        }
        if (_2479)
        {
            _2442 += _2446;
        }
        if (_2470)
        {
            vec2 _2513 = _2442 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2514 = _2513.y;
            float _2517 = _2513.x;
            _2442 = vec2(((_2514 * _2443) + (_2444 * _2517)) + SceneMaterial_1.gUvParams.data[3].x, ((_2514 * _2444) - (_2443 * _2517)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2533 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2533)
        {
            vec2 _2620;
            do
            {
                vec3 _2621 = inPos;
                bool _2628 = _2503 == 3;
                if (_2628)
                {
                    _2621 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2634 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2639 = _2634.z;
                    _2621 = vec3(-_2634.x, -_2634.y, _2639);
                    if (abs(_2639) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3081 = _2621;
                        _3081.z = 9.9999997473787516355514526367188e-06;
                        _2621 = _3081;
                    }
                    else
                    {
                        if (_2621.z > 1.0)
                        {
                            vec3 _3079 = _2621;
                            _3079.z = 1.0;
                            _2621 = _3079;
                        }
                        else
                        {
                            if (_2621.z < (-1.0))
                            {
                                vec3 _3077 = _2621;
                                _3077.z = -1.0;
                                _2621 = _3077;
                            }
                        }
                    }
                    vec3 _2661 = _2621;
                    _2661.x = clamp(_2661.x, -1.0, 1.0);
                    _2621 = _2661;
                }
                if (_2503 == 0)
                {
                    if (_2621.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3085 = _2621;
                        _3085.z = 9.9999997473787516355514526367188e-06;
                        _2621 = _3085;
                    }
                    float _2744 = abs(_2621.z);
                    _2620 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2621.x) * 0.5) / _2744) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2621.y) * 0.5) / _2744) + 0.5);
                    break;
                }
                bool _2691 = _2503 == 1;
                bool _2622;
                if (_2691)
                {
                    _2622 = true;
                }
                else
                {
                    _2622 = _2503 == 2;
                }
                if (_2622)
                {
                    float _2623;
                    if (_2691)
                    {
                        _2623 = acos(_2621.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2623 = 1.0 - (_2621.z * 0.5);
                    }
                    float _2723 = acos(_2621.x);
                    float _2624;
                    if (_2621.y < 0.0)
                    {
                        _2624 = 6.28318500518798828125 - _2723;
                    }
                    else
                    {
                        _2624 = _2723;
                    }
                    _2620 = vec2(_2624 * 0.15915493667125701904296875, _2623);
                    break;
                }
                if (_2628)
                {
                    _2620 = vec2((_2621.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2621.z * 0.25));
                    break;
                }
                _2620 = _2442;
                break;
            } while(false);
            _2442 = _2620;
        }
        if (_2497)
        {
            float _2545 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2552 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2447;
            if (_2533)
            {
                _2447 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2447 = 0.00999999977648258209228515625;
            }
            vec2 _3087 = _2442;
            _3087.y = _3087.y + (((_2552 * _2444) - (_2545 * _2443)) * _2447);
            _3087.x = _3087.x + (((_2545 * _2444) + (_2552 * _2443)) * _2447);
            _2442 = _3087;
        }
        _2441 = _2442;
        break;
    } while(false);
    vec2 _2905;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2905 = _2441;
    }
    else
    {
        _2905 = vec2(0.0);
    }
    gl_Position = _2968;
    vDiffuse = _2969;
    vSpecular = _2970;
    vUv0 = _2971;
    vUv1 = _2972;
    vUv2 = _2973;
    vUv3 = _2905;
    vFog = _2975;
    vMotionCur = _2976;
    vMotionPrev = _2977;
    gl_PointSize = 1.0;
}

