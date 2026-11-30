#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshColorAnimated SCENE_DISCARD=0), не править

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

void main()
{
    vec4 _2836 = inDiffuse.zyxw;
    if (SceneEnvironment_1.gCabDimming.x != 0.0)
    {
        vec4 _771 = _2836;
        vec3 _776 = _771.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
        vec4 _2903 = _771;
        _2903.x = _776.x;
        _2903.y = _776.y;
        _2903.z = _776.z;
        _2836 = _2903;
    }
    vec4 _2837 = vec4(0.0);
    vec2 _2838 = vec2(0.0);
    vec2 _2839 = vec2(0.0);
    vec2 _2840 = vec2(0.0);
    float _2842 = 1.0;
    vec4 _798 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _802 = _798 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _2835 = vec4(_802.x, _802.y * rhi.flipY, (2.0 * _802.z) - _802.w, _802.w);
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _2842 = clamp((SceneEnvironment_1.gFogRange.y - abs(_798.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    vec4 _2877 = _2835;
    vec4 _2878 = _2836;
    vec4 _2879 = _2837;
    vec2 _2880 = _2838;
    vec2 _2881 = _2839;
    vec2 _2882 = _2840;
    float _2884 = _2842;
    vec2 _932;
    do
    {
        vec2 _933 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _932 = _933;
            break;
        }
        bool _959 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _961 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _934;
        float _935;
        if (_961)
        {
            float _965 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _934 = sin(_965);
            _935 = cos(_965);
        }
        else
        {
            _934 = 0.0;
            _935 = 1.0;
        }
        bool _970 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _936;
        if (_970)
        {
            if (_959)
            {
                _936 = _961;
            }
            else
            {
                _936 = false;
            }
            _936 = !_936;
        }
        else
        {
            _936 = false;
        }
        vec2 _937;
        if (_936)
        {
            vec2 _983 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _937 = _983 - trunc(_983);
        }
        else
        {
            _937 = vec2(0.0);
        }
        bool _988 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_988)
        {
            float _990 = SceneFrame_1.gFrameTime.x * 4.5;
            _934 = sin(_990);
            _935 = cos(_990);
        }
        int _994 = SceneMaterial_1.gUvMode.x >> 8;
        if (_959)
        {
            if (_970)
            {
                _933 += _937;
            }
            else
            {
                if (_961)
                {
                    vec2 _1081 = _933 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1082 = _1081.y;
                    float _1085 = _1081.x;
                    _933 = vec2(((_1082 * _934) + (_935 * _1085)) + SceneMaterial_1.gUvParams.data[0].x, ((_1082 * _935) - (_934 * _1085)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _1254;
                        do
                        {
                            vec3 _1255 = inPos;
                            bool _1262 = _994 == 3;
                            if (_1262)
                            {
                                _1255 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1268 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1273 = _1268.z;
                                _1255 = vec3(-_1268.x, -_1268.y, _1273);
                                if (abs(_1273) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _2928 = _1255;
                                    _2928.z = 0.001000000047497451305389404296875;
                                    _1255 = _2928;
                                }
                                else
                                {
                                    if (_1255.z > 1.0)
                                    {
                                        vec3 _2926 = _1255;
                                        _2926.z = 1.0;
                                        _1255 = _2926;
                                    }
                                    else
                                    {
                                        if (_1255.z < (-1.0))
                                        {
                                            vec3 _2924 = _1255;
                                            _2924.z = -1.0;
                                            _1255 = _2924;
                                        }
                                    }
                                }
                                vec3 _1295 = _1255;
                                _1295.x = clamp(_1295.x, -1.0, 1.0);
                                _1255 = _1295;
                            }
                            if (_994 == 0)
                            {
                                if (_1255.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _2932 = _1255;
                                    _2932.z = 9.9999997473787516355514526367188e-06;
                                    _1255 = _2932;
                                }
                                float _1378 = abs(_1255.z);
                                _1254 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1255.x) * 0.5) / _1378) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1255.y) * 0.5) / _1378) + 0.5);
                                break;
                            }
                            bool _1325 = _994 == 1;
                            bool _1256;
                            if (_1325)
                            {
                                _1256 = true;
                            }
                            else
                            {
                                _1256 = _994 == 2;
                            }
                            if (_1256)
                            {
                                float _1257;
                                if (_1325)
                                {
                                    _1257 = acos(_1255.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1257 = 1.0 - (_1255.z * 0.5);
                                }
                                float _1357 = acos(_1255.x);
                                float _1258;
                                if (_1255.y < 0.0)
                                {
                                    _1258 = 6.28318500518798828125 - _1357;
                                }
                                else
                                {
                                    _1258 = _1357;
                                }
                                _1254 = vec2(_1258 * 0.15915493667125701904296875, _1257);
                                break;
                            }
                            if (_1262)
                            {
                                _1254 = vec2((_1255.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1255.z * 0.25));
                                break;
                            }
                            _1254 = _933;
                            break;
                        } while(false);
                        _933 = _1254;
                    }
                }
            }
            _932 = _933;
            break;
        }
        if (_970)
        {
            _933 += _937;
        }
        if (_961)
        {
            vec2 _1004 = _933 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1005 = _1004.y;
            float _1008 = _1004.x;
            _933 = vec2(((_1005 * _934) + (_935 * _1008)) + SceneMaterial_1.gUvParams.data[0].x, ((_1005 * _935) - (_934 * _1008)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _1024 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_1024)
        {
            vec2 _1111;
            do
            {
                vec3 _1112 = inPos;
                bool _1119 = _994 == 3;
                if (_1119)
                {
                    _1112 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1125 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1130 = _1125.z;
                    _1112 = vec3(-_1125.x, -_1125.y, _1130);
                    if (abs(_1130) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2912 = _1112;
                        _2912.z = 9.9999997473787516355514526367188e-06;
                        _1112 = _2912;
                    }
                    else
                    {
                        if (_1112.z > 1.0)
                        {
                            vec3 _2910 = _1112;
                            _2910.z = 1.0;
                            _1112 = _2910;
                        }
                        else
                        {
                            if (_1112.z < (-1.0))
                            {
                                vec3 _2908 = _1112;
                                _2908.z = -1.0;
                                _1112 = _2908;
                            }
                        }
                    }
                    vec3 _1152 = _1112;
                    _1152.x = clamp(_1152.x, -1.0, 1.0);
                    _1112 = _1152;
                }
                if (_994 == 0)
                {
                    if (_1112.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2916 = _1112;
                        _2916.z = 9.9999997473787516355514526367188e-06;
                        _1112 = _2916;
                    }
                    float _1235 = abs(_1112.z);
                    _1111 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _1112.x) * 0.5) / _1235) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _1112.y) * 0.5) / _1235) + 0.5);
                    break;
                }
                bool _1182 = _994 == 1;
                bool _1113;
                if (_1182)
                {
                    _1113 = true;
                }
                else
                {
                    _1113 = _994 == 2;
                }
                if (_1113)
                {
                    float _1114;
                    if (_1182)
                    {
                        _1114 = acos(_1112.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1114 = 1.0 - (_1112.z * 0.5);
                    }
                    float _1214 = acos(_1112.x);
                    float _1115;
                    if (_1112.y < 0.0)
                    {
                        _1115 = 6.28318500518798828125 - _1214;
                    }
                    else
                    {
                        _1115 = _1214;
                    }
                    _1111 = vec2(_1115 * 0.15915493667125701904296875, _1114);
                    break;
                }
                if (_1119)
                {
                    _1111 = vec2((_1112.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1112.z * 0.25));
                    break;
                }
                _1111 = _933;
                break;
            } while(false);
            _933 = _1111;
        }
        if (_988)
        {
            float _1036 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1043 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _938;
            if (_1024)
            {
                _938 = 0.00124999997206032276153564453125;
            }
            else
            {
                _938 = 0.00999999977648258209228515625;
            }
            vec2 _2918 = _933;
            _2918.y = _2918.y + (((_1043 * _935) - (_1036 * _934)) * _938);
            _2918.x = _2918.x + (((_1036 * _935) + (_1043 * _934)) * _938);
            _933 = _2918;
        }
        _932 = _933;
        break;
    } while(false);
    vec2 _1396;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1396 = _932;
    }
    else
    {
        _1396 = vec2(0.0);
    }
    _2880 = _1396;
    vec2 _1408;
    do
    {
        vec2 _1409 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _1408 = _1409;
            break;
        }
        bool _1435 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _1437 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _1410;
        float _1411;
        if (_1437)
        {
            float _1441 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _1410 = sin(_1441);
            _1411 = cos(_1441);
        }
        else
        {
            _1410 = 0.0;
            _1411 = 1.0;
        }
        bool _1446 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _1412;
        if (_1446)
        {
            if (_1435)
            {
                _1412 = _1437;
            }
            else
            {
                _1412 = false;
            }
            _1412 = !_1412;
        }
        else
        {
            _1412 = false;
        }
        vec2 _1413;
        if (_1412)
        {
            vec2 _1459 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _1413 = _1459 - trunc(_1459);
        }
        else
        {
            _1413 = vec2(0.0);
        }
        bool _1464 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_1464)
        {
            float _1466 = SceneFrame_1.gFrameTime.x * 4.5;
            _1410 = sin(_1466);
            _1411 = cos(_1466);
        }
        int _1470 = SceneMaterial_1.gUvMode.y >> 8;
        if (_1435)
        {
            if (_1446)
            {
                _1409 += _1413;
            }
            else
            {
                if (_1437)
                {
                    vec2 _1557 = _1409 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _1558 = _1557.y;
                    float _1561 = _1557.x;
                    _1409 = vec2(((_1558 * _1410) + (_1411 * _1561)) + SceneMaterial_1.gUvParams.data[1].x, ((_1558 * _1411) - (_1410 * _1561)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _1730;
                        do
                        {
                            vec3 _1731 = inPos;
                            bool _1738 = _1470 == 3;
                            if (_1738)
                            {
                                _1731 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _1744 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _1749 = _1744.z;
                                _1731 = vec3(-_1744.x, -_1744.y, _1749);
                                if (abs(_1749) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _2954 = _1731;
                                    _2954.z = 0.001000000047497451305389404296875;
                                    _1731 = _2954;
                                }
                                else
                                {
                                    if (_1731.z > 1.0)
                                    {
                                        vec3 _2952 = _1731;
                                        _2952.z = 1.0;
                                        _1731 = _2952;
                                    }
                                    else
                                    {
                                        if (_1731.z < (-1.0))
                                        {
                                            vec3 _2950 = _1731;
                                            _2950.z = -1.0;
                                            _1731 = _2950;
                                        }
                                    }
                                }
                                vec3 _1771 = _1731;
                                _1771.x = clamp(_1771.x, -1.0, 1.0);
                                _1731 = _1771;
                            }
                            if (_1470 == 0)
                            {
                                if (_1731.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _2958 = _1731;
                                    _2958.z = 9.9999997473787516355514526367188e-06;
                                    _1731 = _2958;
                                }
                                float _1854 = abs(_1731.z);
                                _1730 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1731.x) * 0.5) / _1854) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1731.y) * 0.5) / _1854) + 0.5);
                                break;
                            }
                            bool _1801 = _1470 == 1;
                            bool _1732;
                            if (_1801)
                            {
                                _1732 = true;
                            }
                            else
                            {
                                _1732 = _1470 == 2;
                            }
                            if (_1732)
                            {
                                float _1733;
                                if (_1801)
                                {
                                    _1733 = acos(_1731.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _1733 = 1.0 - (_1731.z * 0.5);
                                }
                                float _1833 = acos(_1731.x);
                                float _1734;
                                if (_1731.y < 0.0)
                                {
                                    _1734 = 6.28318500518798828125 - _1833;
                                }
                                else
                                {
                                    _1734 = _1833;
                                }
                                _1730 = vec2(_1734 * 0.15915493667125701904296875, _1733);
                                break;
                            }
                            if (_1738)
                            {
                                _1730 = vec2((_1731.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1731.z * 0.25));
                                break;
                            }
                            _1730 = _1409;
                            break;
                        } while(false);
                        _1409 = _1730;
                    }
                }
            }
            _1408 = _1409;
            break;
        }
        if (_1446)
        {
            _1409 += _1413;
        }
        if (_1437)
        {
            vec2 _1480 = _1409 - SceneMaterial_1.gUvParams.data[1].xy;
            float _1481 = _1480.y;
            float _1484 = _1480.x;
            _1409 = vec2(((_1481 * _1410) + (_1411 * _1484)) + SceneMaterial_1.gUvParams.data[1].x, ((_1481 * _1411) - (_1410 * _1484)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _1500 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_1500)
        {
            vec2 _1587;
            do
            {
                vec3 _1588 = inPos;
                bool _1595 = _1470 == 3;
                if (_1595)
                {
                    _1588 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _1601 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _1606 = _1601.z;
                    _1588 = vec3(-_1601.x, -_1601.y, _1606);
                    if (abs(_1606) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2938 = _1588;
                        _2938.z = 9.9999997473787516355514526367188e-06;
                        _1588 = _2938;
                    }
                    else
                    {
                        if (_1588.z > 1.0)
                        {
                            vec3 _2936 = _1588;
                            _2936.z = 1.0;
                            _1588 = _2936;
                        }
                        else
                        {
                            if (_1588.z < (-1.0))
                            {
                                vec3 _2934 = _1588;
                                _2934.z = -1.0;
                                _1588 = _2934;
                            }
                        }
                    }
                    vec3 _1628 = _1588;
                    _1628.x = clamp(_1628.x, -1.0, 1.0);
                    _1588 = _1628;
                }
                if (_1470 == 0)
                {
                    if (_1588.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2942 = _1588;
                        _2942.z = 9.9999997473787516355514526367188e-06;
                        _1588 = _2942;
                    }
                    float _1711 = abs(_1588.z);
                    _1587 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _1588.x) * 0.5) / _1711) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _1588.y) * 0.5) / _1711) + 0.5);
                    break;
                }
                bool _1658 = _1470 == 1;
                bool _1589;
                if (_1658)
                {
                    _1589 = true;
                }
                else
                {
                    _1589 = _1470 == 2;
                }
                if (_1589)
                {
                    float _1590;
                    if (_1658)
                    {
                        _1590 = acos(_1588.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _1590 = 1.0 - (_1588.z * 0.5);
                    }
                    float _1690 = acos(_1588.x);
                    float _1591;
                    if (_1588.y < 0.0)
                    {
                        _1591 = 6.28318500518798828125 - _1690;
                    }
                    else
                    {
                        _1591 = _1690;
                    }
                    _1587 = vec2(_1591 * 0.15915493667125701904296875, _1590);
                    break;
                }
                if (_1595)
                {
                    _1587 = vec2((_1588.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_1588.z * 0.25));
                    break;
                }
                _1587 = _1409;
                break;
            } while(false);
            _1409 = _1587;
        }
        if (_1464)
        {
            float _1512 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1519 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1414;
            if (_1500)
            {
                _1414 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1414 = 0.00999999977648258209228515625;
            }
            vec2 _2944 = _1409;
            _2944.y = _2944.y + (((_1519 * _1411) - (_1512 * _1410)) * _1414);
            _2944.x = _2944.x + (((_1512 * _1411) + (_1519 * _1410)) * _1414);
            _1409 = _2944;
        }
        _1408 = _1409;
        break;
    } while(false);
    vec2 _1872;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1872 = _1408;
    }
    else
    {
        _1872 = vec2(0.0);
    }
    _2881 = _1872;
    vec2 _1884;
    do
    {
        vec2 _1885 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _1884 = _1885;
            break;
        }
        bool _1911 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _1913 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _1886;
        float _1887;
        if (_1913)
        {
            float _1917 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _1886 = sin(_1917);
            _1887 = cos(_1917);
        }
        else
        {
            _1886 = 0.0;
            _1887 = 1.0;
        }
        bool _1922 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _1888;
        if (_1922)
        {
            if (_1911)
            {
                _1888 = _1913;
            }
            else
            {
                _1888 = false;
            }
            _1888 = !_1888;
        }
        else
        {
            _1888 = false;
        }
        vec2 _1889;
        if (_1888)
        {
            vec2 _1935 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _1889 = _1935 - trunc(_1935);
        }
        else
        {
            _1889 = vec2(0.0);
        }
        bool _1940 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_1940)
        {
            float _1942 = SceneFrame_1.gFrameTime.x * 4.5;
            _1886 = sin(_1942);
            _1887 = cos(_1942);
        }
        int _1946 = SceneMaterial_1.gUvMode.z >> 8;
        if (_1911)
        {
            if (_1922)
            {
                _1885 += _1889;
            }
            else
            {
                if (_1913)
                {
                    vec2 _2033 = _1885 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2034 = _2033.y;
                    float _2037 = _2033.x;
                    _1885 = vec2(((_2034 * _1886) + (_1887 * _2037)) + SceneMaterial_1.gUvParams.data[2].x, ((_2034 * _1887) - (_1886 * _2037)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _2206;
                        do
                        {
                            vec3 _2207 = inPos;
                            bool _2214 = _1946 == 3;
                            if (_2214)
                            {
                                _2207 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2220 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2225 = _2220.z;
                                _2207 = vec3(-_2220.x, -_2220.y, _2225);
                                if (abs(_2225) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _2980 = _2207;
                                    _2980.z = 0.001000000047497451305389404296875;
                                    _2207 = _2980;
                                }
                                else
                                {
                                    if (_2207.z > 1.0)
                                    {
                                        vec3 _2978 = _2207;
                                        _2978.z = 1.0;
                                        _2207 = _2978;
                                    }
                                    else
                                    {
                                        if (_2207.z < (-1.0))
                                        {
                                            vec3 _2976 = _2207;
                                            _2976.z = -1.0;
                                            _2207 = _2976;
                                        }
                                    }
                                }
                                vec3 _2247 = _2207;
                                _2247.x = clamp(_2247.x, -1.0, 1.0);
                                _2207 = _2247;
                            }
                            if (_1946 == 0)
                            {
                                if (_2207.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _2984 = _2207;
                                    _2984.z = 9.9999997473787516355514526367188e-06;
                                    _2207 = _2984;
                                }
                                float _2330 = abs(_2207.z);
                                _2206 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2207.x) * 0.5) / _2330) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2207.y) * 0.5) / _2330) + 0.5);
                                break;
                            }
                            bool _2277 = _1946 == 1;
                            bool _2208;
                            if (_2277)
                            {
                                _2208 = true;
                            }
                            else
                            {
                                _2208 = _1946 == 2;
                            }
                            if (_2208)
                            {
                                float _2209;
                                if (_2277)
                                {
                                    _2209 = acos(_2207.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2209 = 1.0 - (_2207.z * 0.5);
                                }
                                float _2309 = acos(_2207.x);
                                float _2210;
                                if (_2207.y < 0.0)
                                {
                                    _2210 = 6.28318500518798828125 - _2309;
                                }
                                else
                                {
                                    _2210 = _2309;
                                }
                                _2206 = vec2(_2210 * 0.15915493667125701904296875, _2209);
                                break;
                            }
                            if (_2214)
                            {
                                _2206 = vec2((_2207.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2207.z * 0.25));
                                break;
                            }
                            _2206 = _1885;
                            break;
                        } while(false);
                        _1885 = _2206;
                    }
                }
            }
            _1884 = _1885;
            break;
        }
        if (_1922)
        {
            _1885 += _1889;
        }
        if (_1913)
        {
            vec2 _1956 = _1885 - SceneMaterial_1.gUvParams.data[2].xy;
            float _1957 = _1956.y;
            float _1960 = _1956.x;
            _1885 = vec2(((_1957 * _1886) + (_1887 * _1960)) + SceneMaterial_1.gUvParams.data[2].x, ((_1957 * _1887) - (_1886 * _1960)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _1976 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_1976)
        {
            vec2 _2063;
            do
            {
                vec3 _2064 = inPos;
                bool _2071 = _1946 == 3;
                if (_2071)
                {
                    _2064 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2077 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2082 = _2077.z;
                    _2064 = vec3(-_2077.x, -_2077.y, _2082);
                    if (abs(_2082) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2964 = _2064;
                        _2964.z = 9.9999997473787516355514526367188e-06;
                        _2064 = _2964;
                    }
                    else
                    {
                        if (_2064.z > 1.0)
                        {
                            vec3 _2962 = _2064;
                            _2962.z = 1.0;
                            _2064 = _2962;
                        }
                        else
                        {
                            if (_2064.z < (-1.0))
                            {
                                vec3 _2960 = _2064;
                                _2960.z = -1.0;
                                _2064 = _2960;
                            }
                        }
                    }
                    vec3 _2104 = _2064;
                    _2104.x = clamp(_2104.x, -1.0, 1.0);
                    _2064 = _2104;
                }
                if (_1946 == 0)
                {
                    if (_2064.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2968 = _2064;
                        _2968.z = 9.9999997473787516355514526367188e-06;
                        _2064 = _2968;
                    }
                    float _2187 = abs(_2064.z);
                    _2063 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _2064.x) * 0.5) / _2187) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _2064.y) * 0.5) / _2187) + 0.5);
                    break;
                }
                bool _2134 = _1946 == 1;
                bool _2065;
                if (_2134)
                {
                    _2065 = true;
                }
                else
                {
                    _2065 = _1946 == 2;
                }
                if (_2065)
                {
                    float _2066;
                    if (_2134)
                    {
                        _2066 = acos(_2064.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2066 = 1.0 - (_2064.z * 0.5);
                    }
                    float _2166 = acos(_2064.x);
                    float _2067;
                    if (_2064.y < 0.0)
                    {
                        _2067 = 6.28318500518798828125 - _2166;
                    }
                    else
                    {
                        _2067 = _2166;
                    }
                    _2063 = vec2(_2067 * 0.15915493667125701904296875, _2066);
                    break;
                }
                if (_2071)
                {
                    _2063 = vec2((_2064.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2064.z * 0.25));
                    break;
                }
                _2063 = _1885;
                break;
            } while(false);
            _1885 = _2063;
        }
        if (_1940)
        {
            float _1988 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _1995 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1890;
            if (_1976)
            {
                _1890 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1890 = 0.00999999977648258209228515625;
            }
            vec2 _2970 = _1885;
            _2970.y = _2970.y + (((_1995 * _1887) - (_1988 * _1886)) * _1890);
            _2970.x = _2970.x + (((_1988 * _1887) + (_1995 * _1886)) * _1890);
            _1885 = _2970;
        }
        _1884 = _1885;
        break;
    } while(false);
    vec2 _2348;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _2348 = _1884;
    }
    else
    {
        _2348 = vec2(0.0);
    }
    _2882 = _2348;
    vec2 _2360;
    do
    {
        vec2 _2361 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _2360 = _2361;
            break;
        }
        bool _2387 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _2389 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _2362;
        float _2363;
        if (_2389)
        {
            float _2393 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _2362 = sin(_2393);
            _2363 = cos(_2393);
        }
        else
        {
            _2362 = 0.0;
            _2363 = 1.0;
        }
        bool _2398 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _2364;
        if (_2398)
        {
            if (_2387)
            {
                _2364 = _2389;
            }
            else
            {
                _2364 = false;
            }
            _2364 = !_2364;
        }
        else
        {
            _2364 = false;
        }
        vec2 _2365;
        if (_2364)
        {
            vec2 _2411 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _2365 = _2411 - trunc(_2411);
        }
        else
        {
            _2365 = vec2(0.0);
        }
        bool _2416 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_2416)
        {
            float _2418 = SceneFrame_1.gFrameTime.x * 4.5;
            _2362 = sin(_2418);
            _2363 = cos(_2418);
        }
        int _2422 = SceneMaterial_1.gUvMode.w >> 8;
        if (_2387)
        {
            if (_2398)
            {
                _2361 += _2365;
            }
            else
            {
                if (_2389)
                {
                    vec2 _2509 = _2361 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _2510 = _2509.y;
                    float _2513 = _2509.x;
                    _2361 = vec2(((_2510 * _2362) + (_2363 * _2513)) + SceneMaterial_1.gUvParams.data[3].x, ((_2510 * _2363) - (_2362 * _2513)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _2682;
                        do
                        {
                            vec3 _2683 = inPos;
                            bool _2690 = _2422 == 3;
                            if (_2690)
                            {
                                _2683 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2696 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2701 = _2696.z;
                                _2683 = vec3(-_2696.x, -_2696.y, _2701);
                                if (abs(_2701) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3006 = _2683;
                                    _3006.z = 0.001000000047497451305389404296875;
                                    _2683 = _3006;
                                }
                                else
                                {
                                    if (_2683.z > 1.0)
                                    {
                                        vec3 _3004 = _2683;
                                        _3004.z = 1.0;
                                        _2683 = _3004;
                                    }
                                    else
                                    {
                                        if (_2683.z < (-1.0))
                                        {
                                            vec3 _3002 = _2683;
                                            _3002.z = -1.0;
                                            _2683 = _3002;
                                        }
                                    }
                                }
                                vec3 _2723 = _2683;
                                _2723.x = clamp(_2723.x, -1.0, 1.0);
                                _2683 = _2723;
                            }
                            if (_2422 == 0)
                            {
                                if (_2683.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3010 = _2683;
                                    _3010.z = 9.9999997473787516355514526367188e-06;
                                    _2683 = _3010;
                                }
                                float _2806 = abs(_2683.z);
                                _2682 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2683.x) * 0.5) / _2806) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2683.y) * 0.5) / _2806) + 0.5);
                                break;
                            }
                            bool _2753 = _2422 == 1;
                            bool _2684;
                            if (_2753)
                            {
                                _2684 = true;
                            }
                            else
                            {
                                _2684 = _2422 == 2;
                            }
                            if (_2684)
                            {
                                float _2685;
                                if (_2753)
                                {
                                    _2685 = acos(_2683.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2685 = 1.0 - (_2683.z * 0.5);
                                }
                                float _2785 = acos(_2683.x);
                                float _2686;
                                if (_2683.y < 0.0)
                                {
                                    _2686 = 6.28318500518798828125 - _2785;
                                }
                                else
                                {
                                    _2686 = _2785;
                                }
                                _2682 = vec2(_2686 * 0.15915493667125701904296875, _2685);
                                break;
                            }
                            if (_2690)
                            {
                                _2682 = vec2((_2683.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2683.z * 0.25));
                                break;
                            }
                            _2682 = _2361;
                            break;
                        } while(false);
                        _2361 = _2682;
                    }
                }
            }
            _2360 = _2361;
            break;
        }
        if (_2398)
        {
            _2361 += _2365;
        }
        if (_2389)
        {
            vec2 _2432 = _2361 - SceneMaterial_1.gUvParams.data[3].xy;
            float _2433 = _2432.y;
            float _2436 = _2432.x;
            _2361 = vec2(((_2433 * _2362) + (_2363 * _2436)) + SceneMaterial_1.gUvParams.data[3].x, ((_2433 * _2363) - (_2362 * _2436)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _2452 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_2452)
        {
            vec2 _2539;
            do
            {
                vec3 _2540 = inPos;
                bool _2547 = _2422 == 3;
                if (_2547)
                {
                    _2540 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2553 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2558 = _2553.z;
                    _2540 = vec3(-_2553.x, -_2553.y, _2558);
                    if (abs(_2558) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2990 = _2540;
                        _2990.z = 9.9999997473787516355514526367188e-06;
                        _2540 = _2990;
                    }
                    else
                    {
                        if (_2540.z > 1.0)
                        {
                            vec3 _2988 = _2540;
                            _2988.z = 1.0;
                            _2540 = _2988;
                        }
                        else
                        {
                            if (_2540.z < (-1.0))
                            {
                                vec3 _2986 = _2540;
                                _2986.z = -1.0;
                                _2540 = _2986;
                            }
                        }
                    }
                    vec3 _2580 = _2540;
                    _2580.x = clamp(_2580.x, -1.0, 1.0);
                    _2540 = _2580;
                }
                if (_2422 == 0)
                {
                    if (_2540.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _2994 = _2540;
                        _2994.z = 9.9999997473787516355514526367188e-06;
                        _2540 = _2994;
                    }
                    float _2663 = abs(_2540.z);
                    _2539 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _2540.x) * 0.5) / _2663) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _2540.y) * 0.5) / _2663) + 0.5);
                    break;
                }
                bool _2610 = _2422 == 1;
                bool _2541;
                if (_2610)
                {
                    _2541 = true;
                }
                else
                {
                    _2541 = _2422 == 2;
                }
                if (_2541)
                {
                    float _2542;
                    if (_2610)
                    {
                        _2542 = acos(_2540.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2542 = 1.0 - (_2540.z * 0.5);
                    }
                    float _2642 = acos(_2540.x);
                    float _2543;
                    if (_2540.y < 0.0)
                    {
                        _2543 = 6.28318500518798828125 - _2642;
                    }
                    else
                    {
                        _2543 = _2642;
                    }
                    _2539 = vec2(_2543 * 0.15915493667125701904296875, _2542);
                    break;
                }
                if (_2547)
                {
                    _2539 = vec2((_2540.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2540.z * 0.25));
                    break;
                }
                _2539 = _2361;
                break;
            } while(false);
            _2361 = _2539;
        }
        if (_2416)
        {
            float _2464 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2471 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2366;
            if (_2452)
            {
                _2366 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2366 = 0.00999999977648258209228515625;
            }
            vec2 _2996 = _2361;
            _2996.y = _2996.y + (((_2471 * _2363) - (_2464 * _2362)) * _2366);
            _2996.x = _2996.x + (((_2464 * _2363) + (_2471 * _2362)) * _2366);
            _2361 = _2996;
        }
        _2360 = _2361;
        break;
    } while(false);
    vec2 _2824;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _2824 = _2360;
    }
    else
    {
        _2824 = vec2(0.0);
    }
    gl_Position = _2877;
    vDiffuse = _2878;
    vSpecular = _2879;
    vUv0 = _2880;
    vUv1 = _2881;
    vUv2 = _2882;
    vUv3 = _2824;
    vFog = _2884;
    gl_PointSize = 1.0;
}

