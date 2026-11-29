#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshAnimated SCENE_DISCARD=0), не править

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
} SceneObject_1;

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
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
out vec4 vSpecular;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out float vFog;

void main()
{
    int fade;
    if ((SceneObject_1.gObjectFlags.w & 4) != 0)
    {
        fade = (SceneObject_1.gObjectFlags.w >> 8) & 255;
    }
    else
    {
        fade = -1;
    }
    bool _54 = (SceneObject_1.gObjectFlags.w & 2) != 0;
    vec4 _3811;
    vec4 _3812;
    vec4 _3813;
    vec2 _3814;
    vec2 _3815;
    vec2 _3816;
    float _3818;
    do
    {
        vec2 _3847 = vec2(0.0);
        vec2 _3848 = vec2(0.0);
        vec2 _3849 = vec2(0.0);
        float _3851 = 1.0;
        vec4 _1242 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1247 = _1242 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _3844 = vec4(_1247.x, _1247.y * rhi.flipY, (2.0 * _1247.z) - _1247.w, _1247.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _3851 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1242.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _3845;
        vec4 _3846;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _3845 = vec4(1.0);
            _3846 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1276 = _3845;
                vec3 _1281 = _1276.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _3921 = _1276;
                _3921.x = _1281.x;
                _3921.y = _1281.y;
                _3921.z = _1281.z;
                _3845 = _3921;
            }
            _3811 = _3844;
            _3812 = _3845;
            _3813 = _3846;
            _3814 = _3847;
            _3815 = _3848;
            _3816 = _3849;
            _3818 = _3851;
            break;
        }
        vec3 _1217;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1217 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1217 = vec3(0.0);
        }
        vec4 _1717;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1717 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1717 = vec4(0.0);
                break;
            }
            _1717 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1730;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1730 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1730 = vec4(0.0);
                break;
            }
            _1730 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1743;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1743 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1743 = vec4(0.0);
                break;
            }
            _1743 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1756;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1756 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1756 = vec4(0.0);
                break;
            }
            _1756 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1221 = 0;
        vec3 _1218 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1219 = vec3(0.0);
        vec3 _1220 = vec3(0.0);
        vec3 _1341 = _1242.xyz;
        float _1222;
        bool _1223;
        vec3 _1224;
        float _1225;
        for (;;)
        {
            if (!(_1221 < 8))
            {
                break;
            }
            if (_1221 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1360 = _1221;
            int _1366 = int(SceneEnvironment_1.gLights.data[_1360].attenuation.w);
            if (_1366 == 3)
            {
                _1224 = -normalize((vec4(SceneEnvironment_1.gLights.data[_1360].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
                _1225 = 1.0;
            }
            else
            {
                vec3 _1376 = (vec4(SceneEnvironment_1.gLights.data[_1360].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz - _1341;
                float _1378 = max(length(_1376), 9.9999999747524270787835121154785e-07);
                vec3 _1380 = _1376 / vec3(_1378);
                if (_1378 > SceneEnvironment_1.gLights.data[_1360].position.w)
                {
                    _1222 = 0.0;
                }
                else
                {
                    _1222 = 1.0 / max((SceneEnvironment_1.gLights.data[_1360].attenuation.x + (SceneEnvironment_1.gLights.data[_1360].attenuation.y * _1378)) + ((SceneEnvironment_1.gLights.data[_1360].attenuation.z * _1378) * _1378), 9.9999999747524270787835121154785e-07);
                }
                if (_1366 == 2)
                {
                    float _1409 = dot(-_1380, normalize((vec4(SceneEnvironment_1.gLights.data[_1360].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz));
                    if (_1409 <= SceneEnvironment_1.gLights.data[_1360].spot.y)
                    {
                        _1225 = 0.0;
                    }
                    else
                    {
                        if (_1409 < SceneEnvironment_1.gLights.data[_1360].spot.x)
                        {
                            _1225 = _1222 * pow(max((_1409 - SceneEnvironment_1.gLights.data[_1360].spot.y) / max(SceneEnvironment_1.gLights.data[_1360].spot.x - SceneEnvironment_1.gLights.data[_1360].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1360].direction.w);
                        }
                        else
                        {
                            _1225 = _1222;
                        }
                    }
                }
                else
                {
                    _1225 = _1222;
                }
                _1224 = _1380;
            }
            float _1446 = max(dot(_1217, _1224), 0.0);
            if (_54)
            {
                _1223 = _1446 > 0.0;
            }
            else
            {
                _1223 = false;
            }
            if (_1223)
            {
                _1220 += ((SceneEnvironment_1.gLights.data[_1360].specular.xyz * pow(max(dot(_1217, normalize(_1224 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1225);
            }
            _1221++;
            _1218 += (SceneEnvironment_1.gLights.data[_1360].ambient.xyz * _1225);
            _1219 += ((SceneEnvironment_1.gLights.data[_1360].diffuse.xyz * _1446) * _1225);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1223 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1223 = false;
        }
        if (_1223)
        {
            vec3 _1868 = clamp((_1743.xyz + (_1730.xyz * _1218)) + (_1717.xyz * _1219), vec3(0.0), vec3(1.0));
            vec4 _3932 = _3845;
            _3932.x = _1868.x;
            _3932.y = _1868.y;
            _3932.z = _1868.z;
            _3845 = _3932;
        }
        else
        {
            vec3 _1516 = min(clamp(((_1743.xyz + (_1730.xyz * _1218)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1717.xyz * _1219), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _3926 = _3845;
            _3926.x = _1516.x;
            _3926.y = _1516.y;
            _3926.z = _1516.z;
            _3845 = _3926;
        }
        vec4 _3938 = _3845;
        _3938.w = _1717.w;
        _3845 = _3938;
        if (fade >= 0)
        {
            _1223 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1223 = false;
        }
        if (_1223)
        {
            float _1549 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1549 > 0.9900000095367431640625)
            {
                _1222 = 1.0;
            }
            else
            {
                _1222 = _1549;
            }
            vec4 _3940 = _3845;
            _3940.w = _1222;
            _3845 = _3940;
        }
        vec4 _1559 = vec4(clamp(_1756.xyz * _1220, vec3(0.0), vec3(1.0)), 0.0);
        _3846 = _1559;
        _3811 = _3844;
        _3812 = _3845;
        _3813 = _1559;
        _3814 = _3847;
        _3815 = _3848;
        _3816 = _3849;
        _3818 = _3851;
        break;
    } while(false);
    vec4 _3895 = _3811;
    vec4 _3896 = _3812;
    vec4 _3897 = _3813;
    vec2 _3898 = _3814;
    vec2 _3899 = _3815;
    vec2 _3900 = _3816;
    float _3902 = _3818;
    vec2 _1886;
    do
    {
        vec2 _1887 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1886 = _1887;
            break;
        }
        bool _1915 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1917 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1888;
        float _1889;
        if (_1917)
        {
            float _1921 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1888 = sin(_1921);
            _1889 = cos(_1921);
        }
        else
        {
            _1888 = 0.0;
            _1889 = 1.0;
        }
        bool _1926 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1890;
        if (_1926)
        {
            if (_1915)
            {
                _1890 = _1917;
            }
            else
            {
                _1890 = false;
            }
            _1890 = !_1890;
        }
        else
        {
            _1890 = false;
        }
        vec2 _1891;
        if (_1890)
        {
            vec2 _1939 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1891 = _1939 - trunc(_1939);
        }
        else
        {
            _1891 = vec2(0.0);
        }
        bool _1944 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1944)
        {
            float _1946 = SceneFrame_1.gFrameTime.x * 4.5;
            _1888 = sin(_1946);
            _1889 = cos(_1946);
        }
        int _1950 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1915)
        {
            if (_1926)
            {
                _1887 += _1891;
            }
            else
            {
                if (_1917)
                {
                    vec2 _1963 = _1887 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1964 = _1963.y;
                    float _1967 = _1963.x;
                    _1887 = vec2(((_1964 * _1888) + (_1889 * _1967)) + SceneMaterial_1.gUvParams.data[0].x, ((_1964 * _1889) - (_1888 * _1967)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2065;
                        do
                        {
                            vec3 _2066 = inPos;
                            bool _2073 = _1950 == 3;
                            if (_2073)
                            {
                                _2066 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2079 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2084 = _2079.z;
                                _2066 = vec3(-_2079.x, -_2079.y, _2084);
                                if (abs(_2084) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3946 = _2066;
                                    _3946.z = 0.001000000047497451305389404296875;
                                    _2066 = _3946;
                                }
                                else
                                {
                                    if (_2066.z > 1.0)
                                    {
                                        vec3 _3944 = _2066;
                                        _3944.z = 1.0;
                                        _2066 = _3944;
                                    }
                                    else
                                    {
                                        if (_2066.z < (-1.0))
                                        {
                                            vec3 _3942 = _2066;
                                            _3942.z = -1.0;
                                            _2066 = _3942;
                                        }
                                    }
                                }
                                vec3 _2106 = _2066;
                                _2106.x = clamp(_2106.x, -1.0, 1.0);
                                _2066 = _2106;
                            }
                            if (_1950 == 0)
                            {
                                if (_2066.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3950 = _2066;
                                    _3950.z = 9.9999997473787516355514526367188e-06;
                                    _2066 = _3950;
                                }
                                float _2144 = abs(_2066.z);
                                _2065 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2066.x) * 0.5) / _2144) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2066.y) * 0.5) / _2144) + 0.5);
                                break;
                            }
                            bool _2161 = _1950 == 1;
                            bool _2067;
                            if (_2161)
                            {
                                _2067 = true;
                            }
                            else
                            {
                                _2067 = _1950 == 2;
                            }
                            if (_2067)
                            {
                                float _2068;
                                if (_2161)
                                {
                                    _2068 = acos(_2066.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2068 = 1.0 - (_2066.z * 0.5);
                                }
                                float _2181 = acos(_2066.x);
                                float _2069;
                                if (_2066.y < 0.0)
                                {
                                    _2069 = 6.28318500518798828125 - _2181;
                                }
                                else
                                {
                                    _2069 = _2181;
                                }
                                _2065 = vec2(_2069 * 0.15915493667125701904296875, _2068);
                                break;
                            }
                            if (_2073)
                            {
                                _2065 = vec2((_2066.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2066.z * 0.25));
                                break;
                            }
                            _2065 = _1887;
                            break;
                        } while(false);
                        _1887 = _2065;
                    }
                }
            }
            _1886 = _1887;
            break;
        }
        if (_1926)
        {
            _1887 += _1891;
        }
        if (_1917)
        {
            vec2 _1997 = _1887 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1998 = _1997.y;
            float _2001 = _1997.x;
            _1887 = vec2(((_1998 * _1888) + (_1889 * _2001)) + SceneMaterial_1.gUvParams.data[0].x, ((_1998 * _1889) - (_1888 * _2001)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2017 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2017)
        {
            vec2 _2208;
            do
            {
                vec3 _2209 = inPos;
                bool _2216 = _1950 == 3;
                if (_2216)
                {
                    _2209 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2222 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2227 = _2222.z;
                    _2209 = vec3(-_2222.x, -_2222.y, _2227);
                    if (abs(_2227) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3956 = _2209;
                        _3956.z = 9.9999997473787516355514526367188e-06;
                        _2209 = _3956;
                    }
                    else
                    {
                        if (_2209.z > 1.0)
                        {
                            vec3 _3954 = _2209;
                            _3954.z = 1.0;
                            _2209 = _3954;
                        }
                        else
                        {
                            if (_2209.z < (-1.0))
                            {
                                vec3 _3952 = _2209;
                                _3952.z = -1.0;
                                _2209 = _3952;
                            }
                        }
                    }
                    vec3 _2249 = _2209;
                    _2249.x = clamp(_2249.x, -1.0, 1.0);
                    _2209 = _2249;
                }
                if (_1950 == 0)
                {
                    if (_2209.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3960 = _2209;
                        _3960.z = 9.9999997473787516355514526367188e-06;
                        _2209 = _3960;
                    }
                    float _2287 = abs(_2209.z);
                    _2208 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2209.x) * 0.5) / _2287) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2209.y) * 0.5) / _2287) + 0.5);
                    break;
                }
                bool _2304 = _1950 == 1;
                bool _2210;
                if (_2304)
                {
                    _2210 = true;
                }
                else
                {
                    _2210 = _1950 == 2;
                }
                if (_2210)
                {
                    float _2211;
                    if (_2304)
                    {
                        _2211 = acos(_2209.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2211 = 1.0 - (_2209.z * 0.5);
                    }
                    float _2324 = acos(_2209.x);
                    float _2212;
                    if (_2209.y < 0.0)
                    {
                        _2212 = 6.28318500518798828125 - _2324;
                    }
                    else
                    {
                        _2212 = _2324;
                    }
                    _2208 = vec2(_2212 * 0.15915493667125701904296875, _2211);
                    break;
                }
                if (_2216)
                {
                    _2208 = vec2((_2209.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2209.z * 0.25));
                    break;
                }
                _2208 = _1887;
                break;
            } while(false);
            _1887 = _2208;
        }
        if (_1944)
        {
            float _2029 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2036 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1892;
            if (_2017)
            {
                _1892 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1892 = 0.00999999977648258209228515625;
            }
            vec2 _3962 = _1887;
            _3962.y = _3962.y + (((_2036 * _1889) - (_2029 * _1888)) * _1892);
            _3962.x = _3962.x + (((_2029 * _1889) + (_2036 * _1888)) * _1892);
            _1887 = _3962;
        }
        _1886 = _1887;
        break;
    } while(false);
    vec2 _2350;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2350 = _1886;
    }
    else
    {
        _2350 = vec2(0.0);
    }
    _3898 = _2350;
    vec2 _2362;
    do
    {
        vec2 _2363 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2362 = _2363;
            break;
        }
        bool _2391 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2393 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2364;
        float _2365;
        if (_2393)
        {
            float _2397 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2364 = sin(_2397);
            _2365 = cos(_2397);
        }
        else
        {
            _2364 = 0.0;
            _2365 = 1.0;
        }
        bool _2402 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2366;
        if (_2402)
        {
            if (_2391)
            {
                _2366 = _2393;
            }
            else
            {
                _2366 = false;
            }
            _2366 = !_2366;
        }
        else
        {
            _2366 = false;
        }
        vec2 _2367;
        if (_2366)
        {
            vec2 _2415 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2367 = _2415 - trunc(_2415);
        }
        else
        {
            _2367 = vec2(0.0);
        }
        bool _2420 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2420)
        {
            float _2422 = SceneFrame_1.gFrameTime.x * 4.5;
            _2364 = sin(_2422);
            _2365 = cos(_2422);
        }
        int _2426 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2391)
        {
            if (_2402)
            {
                _2363 += _2367;
            }
            else
            {
                if (_2393)
                {
                    vec2 _2439 = _2363 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2440 = _2439.y;
                    float _2443 = _2439.x;
                    _2363 = vec2(((_2440 * _2364) + (_2365 * _2443)) + SceneMaterial_1.gUvParams.data[1].x, ((_2440 * _2365) - (_2364 * _2443)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2541;
                        do
                        {
                            vec3 _2542 = inPos;
                            bool _2549 = _2426 == 3;
                            if (_2549)
                            {
                                _2542 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2555 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2560 = _2555.z;
                                _2542 = vec3(-_2555.x, -_2555.y, _2560);
                                if (abs(_2560) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3972 = _2542;
                                    _3972.z = 0.001000000047497451305389404296875;
                                    _2542 = _3972;
                                }
                                else
                                {
                                    if (_2542.z > 1.0)
                                    {
                                        vec3 _3970 = _2542;
                                        _3970.z = 1.0;
                                        _2542 = _3970;
                                    }
                                    else
                                    {
                                        if (_2542.z < (-1.0))
                                        {
                                            vec3 _3968 = _2542;
                                            _3968.z = -1.0;
                                            _2542 = _3968;
                                        }
                                    }
                                }
                                vec3 _2582 = _2542;
                                _2582.x = clamp(_2582.x, -1.0, 1.0);
                                _2542 = _2582;
                            }
                            if (_2426 == 0)
                            {
                                if (_2542.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3976 = _2542;
                                    _3976.z = 9.9999997473787516355514526367188e-06;
                                    _2542 = _3976;
                                }
                                float _2620 = abs(_2542.z);
                                _2541 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2542.x) * 0.5) / _2620) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2542.y) * 0.5) / _2620) + 0.5);
                                break;
                            }
                            bool _2637 = _2426 == 1;
                            bool _2543;
                            if (_2637)
                            {
                                _2543 = true;
                            }
                            else
                            {
                                _2543 = _2426 == 2;
                            }
                            if (_2543)
                            {
                                float _2544;
                                if (_2637)
                                {
                                    _2544 = acos(_2542.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2544 = 1.0 - (_2542.z * 0.5);
                                }
                                float _2657 = acos(_2542.x);
                                float _2545;
                                if (_2542.y < 0.0)
                                {
                                    _2545 = 6.28318500518798828125 - _2657;
                                }
                                else
                                {
                                    _2545 = _2657;
                                }
                                _2541 = vec2(_2545 * 0.15915493667125701904296875, _2544);
                                break;
                            }
                            if (_2549)
                            {
                                _2541 = vec2((_2542.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2542.z * 0.25));
                                break;
                            }
                            _2541 = _2363;
                            break;
                        } while(false);
                        _2363 = _2541;
                    }
                }
            }
            _2362 = _2363;
            break;
        }
        if (_2402)
        {
            _2363 += _2367;
        }
        if (_2393)
        {
            vec2 _2473 = _2363 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2474 = _2473.y;
            float _2477 = _2473.x;
            _2363 = vec2(((_2474 * _2364) + (_2365 * _2477)) + SceneMaterial_1.gUvParams.data[1].x, ((_2474 * _2365) - (_2364 * _2477)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2493 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2493)
        {
            vec2 _2684;
            do
            {
                vec3 _2685 = inPos;
                bool _2692 = _2426 == 3;
                if (_2692)
                {
                    _2685 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2698 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2703 = _2698.z;
                    _2685 = vec3(-_2698.x, -_2698.y, _2703);
                    if (abs(_2703) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3982 = _2685;
                        _3982.z = 9.9999997473787516355514526367188e-06;
                        _2685 = _3982;
                    }
                    else
                    {
                        if (_2685.z > 1.0)
                        {
                            vec3 _3980 = _2685;
                            _3980.z = 1.0;
                            _2685 = _3980;
                        }
                        else
                        {
                            if (_2685.z < (-1.0))
                            {
                                vec3 _3978 = _2685;
                                _3978.z = -1.0;
                                _2685 = _3978;
                            }
                        }
                    }
                    vec3 _2725 = _2685;
                    _2725.x = clamp(_2725.x, -1.0, 1.0);
                    _2685 = _2725;
                }
                if (_2426 == 0)
                {
                    if (_2685.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3986 = _2685;
                        _3986.z = 9.9999997473787516355514526367188e-06;
                        _2685 = _3986;
                    }
                    float _2763 = abs(_2685.z);
                    _2684 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2685.x) * 0.5) / _2763) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2685.y) * 0.5) / _2763) + 0.5);
                    break;
                }
                bool _2780 = _2426 == 1;
                bool _2686;
                if (_2780)
                {
                    _2686 = true;
                }
                else
                {
                    _2686 = _2426 == 2;
                }
                if (_2686)
                {
                    float _2687;
                    if (_2780)
                    {
                        _2687 = acos(_2685.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2687 = 1.0 - (_2685.z * 0.5);
                    }
                    float _2800 = acos(_2685.x);
                    float _2688;
                    if (_2685.y < 0.0)
                    {
                        _2688 = 6.28318500518798828125 - _2800;
                    }
                    else
                    {
                        _2688 = _2800;
                    }
                    _2684 = vec2(_2688 * 0.15915493667125701904296875, _2687);
                    break;
                }
                if (_2692)
                {
                    _2684 = vec2((_2685.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2685.z * 0.25));
                    break;
                }
                _2684 = _2363;
                break;
            } while(false);
            _2363 = _2684;
        }
        if (_2420)
        {
            float _2505 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2512 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2368;
            if (_2493)
            {
                _2368 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2368 = 0.00999999977648258209228515625;
            }
            vec2 _3988 = _2363;
            _3988.y = _3988.y + (((_2512 * _2365) - (_2505 * _2364)) * _2368);
            _3988.x = _3988.x + (((_2505 * _2365) + (_2512 * _2364)) * _2368);
            _2363 = _3988;
        }
        _2362 = _2363;
        break;
    } while(false);
    vec2 _2826;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _2826 = _2362;
    }
    else
    {
        _2826 = vec2(0.0);
    }
    _3899 = _2826;
    vec2 _2838;
    do
    {
        vec2 _2839 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2838 = _2839;
            break;
        }
        bool _2867 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2869 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2840;
        float _2841;
        if (_2869)
        {
            float _2873 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2840 = sin(_2873);
            _2841 = cos(_2873);
        }
        else
        {
            _2840 = 0.0;
            _2841 = 1.0;
        }
        bool _2878 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2842;
        if (_2878)
        {
            if (_2867)
            {
                _2842 = _2869;
            }
            else
            {
                _2842 = false;
            }
            _2842 = !_2842;
        }
        else
        {
            _2842 = false;
        }
        vec2 _2843;
        if (_2842)
        {
            vec2 _2891 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2843 = _2891 - trunc(_2891);
        }
        else
        {
            _2843 = vec2(0.0);
        }
        bool _2896 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2896)
        {
            float _2898 = SceneFrame_1.gFrameTime.x * 4.5;
            _2840 = sin(_2898);
            _2841 = cos(_2898);
        }
        int _2902 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2867)
        {
            if (_2878)
            {
                _2839 += _2843;
            }
            else
            {
                if (_2869)
                {
                    vec2 _2915 = _2839 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2916 = _2915.y;
                    float _2919 = _2915.x;
                    _2839 = vec2(((_2916 * _2840) + (_2841 * _2919)) + SceneMaterial_1.gUvParams.data[2].x, ((_2916 * _2841) - (_2840 * _2919)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3017;
                        do
                        {
                            vec3 _3018 = inPos;
                            bool _3025 = _2902 == 3;
                            if (_3025)
                            {
                                _3018 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3031 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3036 = _3031.z;
                                _3018 = vec3(-_3031.x, -_3031.y, _3036);
                                if (abs(_3036) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3998 = _3018;
                                    _3998.z = 0.001000000047497451305389404296875;
                                    _3018 = _3998;
                                }
                                else
                                {
                                    if (_3018.z > 1.0)
                                    {
                                        vec3 _3996 = _3018;
                                        _3996.z = 1.0;
                                        _3018 = _3996;
                                    }
                                    else
                                    {
                                        if (_3018.z < (-1.0))
                                        {
                                            vec3 _3994 = _3018;
                                            _3994.z = -1.0;
                                            _3018 = _3994;
                                        }
                                    }
                                }
                                vec3 _3058 = _3018;
                                _3058.x = clamp(_3058.x, -1.0, 1.0);
                                _3018 = _3058;
                            }
                            if (_2902 == 0)
                            {
                                if (_3018.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4002 = _3018;
                                    _4002.z = 9.9999997473787516355514526367188e-06;
                                    _3018 = _4002;
                                }
                                float _3096 = abs(_3018.z);
                                _3017 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3018.x) * 0.5) / _3096) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3018.y) * 0.5) / _3096) + 0.5);
                                break;
                            }
                            bool _3113 = _2902 == 1;
                            bool _3019;
                            if (_3113)
                            {
                                _3019 = true;
                            }
                            else
                            {
                                _3019 = _2902 == 2;
                            }
                            if (_3019)
                            {
                                float _3020;
                                if (_3113)
                                {
                                    _3020 = acos(_3018.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3020 = 1.0 - (_3018.z * 0.5);
                                }
                                float _3133 = acos(_3018.x);
                                float _3021;
                                if (_3018.y < 0.0)
                                {
                                    _3021 = 6.28318500518798828125 - _3133;
                                }
                                else
                                {
                                    _3021 = _3133;
                                }
                                _3017 = vec2(_3021 * 0.15915493667125701904296875, _3020);
                                break;
                            }
                            if (_3025)
                            {
                                _3017 = vec2((_3018.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3018.z * 0.25));
                                break;
                            }
                            _3017 = _2839;
                            break;
                        } while(false);
                        _2839 = _3017;
                    }
                }
            }
            _2838 = _2839;
            break;
        }
        if (_2878)
        {
            _2839 += _2843;
        }
        if (_2869)
        {
            vec2 _2949 = _2839 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2950 = _2949.y;
            float _2953 = _2949.x;
            _2839 = vec2(((_2950 * _2840) + (_2841 * _2953)) + SceneMaterial_1.gUvParams.data[2].x, ((_2950 * _2841) - (_2840 * _2953)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2969 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2969)
        {
            vec2 _3160;
            do
            {
                vec3 _3161 = inPos;
                bool _3168 = _2902 == 3;
                if (_3168)
                {
                    _3161 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3174 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3179 = _3174.z;
                    _3161 = vec3(-_3174.x, -_3174.y, _3179);
                    if (abs(_3179) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4008 = _3161;
                        _4008.z = 9.9999997473787516355514526367188e-06;
                        _3161 = _4008;
                    }
                    else
                    {
                        if (_3161.z > 1.0)
                        {
                            vec3 _4006 = _3161;
                            _4006.z = 1.0;
                            _3161 = _4006;
                        }
                        else
                        {
                            if (_3161.z < (-1.0))
                            {
                                vec3 _4004 = _3161;
                                _4004.z = -1.0;
                                _3161 = _4004;
                            }
                        }
                    }
                    vec3 _3201 = _3161;
                    _3201.x = clamp(_3201.x, -1.0, 1.0);
                    _3161 = _3201;
                }
                if (_2902 == 0)
                {
                    if (_3161.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4012 = _3161;
                        _4012.z = 9.9999997473787516355514526367188e-06;
                        _3161 = _4012;
                    }
                    float _3239 = abs(_3161.z);
                    _3160 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3161.x) * 0.5) / _3239) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3161.y) * 0.5) / _3239) + 0.5);
                    break;
                }
                bool _3256 = _2902 == 1;
                bool _3162;
                if (_3256)
                {
                    _3162 = true;
                }
                else
                {
                    _3162 = _2902 == 2;
                }
                if (_3162)
                {
                    float _3163;
                    if (_3256)
                    {
                        _3163 = acos(_3161.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3163 = 1.0 - (_3161.z * 0.5);
                    }
                    float _3276 = acos(_3161.x);
                    float _3164;
                    if (_3161.y < 0.0)
                    {
                        _3164 = 6.28318500518798828125 - _3276;
                    }
                    else
                    {
                        _3164 = _3276;
                    }
                    _3160 = vec2(_3164 * 0.15915493667125701904296875, _3163);
                    break;
                }
                if (_3168)
                {
                    _3160 = vec2((_3161.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3161.z * 0.25));
                    break;
                }
                _3160 = _2839;
                break;
            } while(false);
            _2839 = _3160;
        }
        if (_2896)
        {
            float _2981 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2988 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2844;
            if (_2969)
            {
                _2844 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2844 = 0.00999999977648258209228515625;
            }
            vec2 _4014 = _2839;
            _4014.y = _4014.y + (((_2988 * _2841) - (_2981 * _2840)) * _2844);
            _4014.x = _4014.x + (((_2981 * _2841) + (_2988 * _2840)) * _2844);
            _2839 = _4014;
        }
        _2838 = _2839;
        break;
    } while(false);
    vec2 _3302;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3302 = _2838;
    }
    else
    {
        _3302 = vec2(0.0);
    }
    _3900 = _3302;
    vec2 _3314;
    do
    {
        vec2 _3315 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3314 = _3315;
            break;
        }
        bool _3343 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3345 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3316;
        float _3317;
        if (_3345)
        {
            float _3349 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3316 = sin(_3349);
            _3317 = cos(_3349);
        }
        else
        {
            _3316 = 0.0;
            _3317 = 1.0;
        }
        bool _3354 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3318;
        if (_3354)
        {
            if (_3343)
            {
                _3318 = _3345;
            }
            else
            {
                _3318 = false;
            }
            _3318 = !_3318;
        }
        else
        {
            _3318 = false;
        }
        vec2 _3319;
        if (_3318)
        {
            vec2 _3367 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3319 = _3367 - trunc(_3367);
        }
        else
        {
            _3319 = vec2(0.0);
        }
        bool _3372 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3372)
        {
            float _3374 = SceneFrame_1.gFrameTime.x * 4.5;
            _3316 = sin(_3374);
            _3317 = cos(_3374);
        }
        int _3378 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3343)
        {
            if (_3354)
            {
                _3315 += _3319;
            }
            else
            {
                if (_3345)
                {
                    vec2 _3391 = _3315 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3392 = _3391.y;
                    float _3395 = _3391.x;
                    _3315 = vec2(((_3392 * _3316) + (_3317 * _3395)) + SceneMaterial_1.gUvParams.data[3].x, ((_3392 * _3317) - (_3316 * _3395)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3493;
                        do
                        {
                            vec3 _3494 = inPos;
                            bool _3501 = _3378 == 3;
                            if (_3501)
                            {
                                _3494 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3507 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3512 = _3507.z;
                                _3494 = vec3(-_3507.x, -_3507.y, _3512);
                                if (abs(_3512) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4024 = _3494;
                                    _4024.z = 0.001000000047497451305389404296875;
                                    _3494 = _4024;
                                }
                                else
                                {
                                    if (_3494.z > 1.0)
                                    {
                                        vec3 _4022 = _3494;
                                        _4022.z = 1.0;
                                        _3494 = _4022;
                                    }
                                    else
                                    {
                                        if (_3494.z < (-1.0))
                                        {
                                            vec3 _4020 = _3494;
                                            _4020.z = -1.0;
                                            _3494 = _4020;
                                        }
                                    }
                                }
                                vec3 _3534 = _3494;
                                _3534.x = clamp(_3534.x, -1.0, 1.0);
                                _3494 = _3534;
                            }
                            if (_3378 == 0)
                            {
                                if (_3494.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4028 = _3494;
                                    _4028.z = 9.9999997473787516355514526367188e-06;
                                    _3494 = _4028;
                                }
                                float _3572 = abs(_3494.z);
                                _3493 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3494.x) * 0.5) / _3572) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3494.y) * 0.5) / _3572) + 0.5);
                                break;
                            }
                            bool _3589 = _3378 == 1;
                            bool _3495;
                            if (_3589)
                            {
                                _3495 = true;
                            }
                            else
                            {
                                _3495 = _3378 == 2;
                            }
                            if (_3495)
                            {
                                float _3496;
                                if (_3589)
                                {
                                    _3496 = acos(_3494.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3496 = 1.0 - (_3494.z * 0.5);
                                }
                                float _3609 = acos(_3494.x);
                                float _3497;
                                if (_3494.y < 0.0)
                                {
                                    _3497 = 6.28318500518798828125 - _3609;
                                }
                                else
                                {
                                    _3497 = _3609;
                                }
                                _3493 = vec2(_3497 * 0.15915493667125701904296875, _3496);
                                break;
                            }
                            if (_3501)
                            {
                                _3493 = vec2((_3494.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3494.z * 0.25));
                                break;
                            }
                            _3493 = _3315;
                            break;
                        } while(false);
                        _3315 = _3493;
                    }
                }
            }
            _3314 = _3315;
            break;
        }
        if (_3354)
        {
            _3315 += _3319;
        }
        if (_3345)
        {
            vec2 _3425 = _3315 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3426 = _3425.y;
            float _3429 = _3425.x;
            _3315 = vec2(((_3426 * _3316) + (_3317 * _3429)) + SceneMaterial_1.gUvParams.data[3].x, ((_3426 * _3317) - (_3316 * _3429)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3445 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3445)
        {
            vec2 _3636;
            do
            {
                vec3 _3637 = inPos;
                bool _3644 = _3378 == 3;
                if (_3644)
                {
                    _3637 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3650 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3655 = _3650.z;
                    _3637 = vec3(-_3650.x, -_3650.y, _3655);
                    if (abs(_3655) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4034 = _3637;
                        _4034.z = 9.9999997473787516355514526367188e-06;
                        _3637 = _4034;
                    }
                    else
                    {
                        if (_3637.z > 1.0)
                        {
                            vec3 _4032 = _3637;
                            _4032.z = 1.0;
                            _3637 = _4032;
                        }
                        else
                        {
                            if (_3637.z < (-1.0))
                            {
                                vec3 _4030 = _3637;
                                _4030.z = -1.0;
                                _3637 = _4030;
                            }
                        }
                    }
                    vec3 _3677 = _3637;
                    _3677.x = clamp(_3677.x, -1.0, 1.0);
                    _3637 = _3677;
                }
                if (_3378 == 0)
                {
                    if (_3637.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4038 = _3637;
                        _4038.z = 9.9999997473787516355514526367188e-06;
                        _3637 = _4038;
                    }
                    float _3715 = abs(_3637.z);
                    _3636 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3637.x) * 0.5) / _3715) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3637.y) * 0.5) / _3715) + 0.5);
                    break;
                }
                bool _3732 = _3378 == 1;
                bool _3638;
                if (_3732)
                {
                    _3638 = true;
                }
                else
                {
                    _3638 = _3378 == 2;
                }
                if (_3638)
                {
                    float _3639;
                    if (_3732)
                    {
                        _3639 = acos(_3637.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3639 = 1.0 - (_3637.z * 0.5);
                    }
                    float _3752 = acos(_3637.x);
                    float _3640;
                    if (_3637.y < 0.0)
                    {
                        _3640 = 6.28318500518798828125 - _3752;
                    }
                    else
                    {
                        _3640 = _3752;
                    }
                    _3636 = vec2(_3640 * 0.15915493667125701904296875, _3639);
                    break;
                }
                if (_3644)
                {
                    _3636 = vec2((_3637.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3637.z * 0.25));
                    break;
                }
                _3636 = _3315;
                break;
            } while(false);
            _3315 = _3636;
        }
        if (_3372)
        {
            float _3457 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3464 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3320;
            if (_3445)
            {
                _3320 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3320 = 0.00999999977648258209228515625;
            }
            vec2 _4040 = _3315;
            _4040.y = _4040.y + (((_3464 * _3317) - (_3457 * _3316)) * _3320);
            _4040.x = _4040.x + (((_3457 * _3317) + (_3464 * _3316)) * _3320);
            _3315 = _4040;
        }
        _3314 = _3315;
        break;
    } while(false);
    vec2 _3778;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3778 = _3314;
    }
    else
    {
        _3778 = vec2(0.0);
    }
    gl_Position = _3895;
    vDiffuse = _3896;
    vSpecular = _3897;
    vUv0 = _3898;
    vUv1 = _3899;
    vUv2 = _3900;
    vUv3 = _3778;
    vFog = _3902;
    gl_PointSize = 1.0;
}

