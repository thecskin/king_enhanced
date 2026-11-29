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
    vec4 _3815;
    vec4 _3816;
    vec4 _3817;
    vec2 _3818;
    vec2 _3819;
    vec2 _3820;
    float _3822;
    do
    {
        vec2 _3851 = vec2(0.0);
        vec2 _3852 = vec2(0.0);
        vec2 _3853 = vec2(0.0);
        float _3855 = 1.0;
        vec4 _1264 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1269 = _1264 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _3848 = vec4(_1269.x, _1269.y * rhi.flipY, (2.0 * _1269.z) - _1269.w, _1269.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _3855 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1264.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _3849;
        vec4 _3850;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _3849 = vec4(1.0);
            _3850 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1298 = _3849;
                vec3 _1303 = _1298.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _3925 = _1298;
                _3925.x = _1303.x;
                _3925.y = _1303.y;
                _3925.z = _1303.z;
                _3849 = _3925;
            }
            _3815 = _3848;
            _3816 = _3849;
            _3817 = _3850;
            _3818 = _3851;
            _3819 = _3852;
            _3820 = _3853;
            _3822 = _3855;
            break;
        }
        vec3 _1238;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1238 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1238 = vec3(0.0);
        }
        vec4 _1749;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1749 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1749 = vec4(0.0);
                break;
            }
            _1749 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1762;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1762 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1762 = vec4(0.0);
                break;
            }
            _1762 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1775;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1775 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1775 = vec4(0.0);
                break;
            }
            _1775 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1788;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1788 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1788 = vec4(0.0);
                break;
            }
            _1788 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1242 = 0;
        vec3 _1239 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1240 = vec3(0.0);
        vec3 _1241 = vec3(0.0);
        vec3 _1367 = _1264.xyz;
        float _1243;
        bool _1244;
        vec3 _1245;
        vec3 _1246;
        float _1247;
        for (;;)
        {
            if (!(_1242 < 8))
            {
                break;
            }
            if (_1242 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1382 = _1242;
            int _1388 = int(SceneEnvironment_1.gLights.data[_1382].attenuation.w);
            bool _1391 = SceneEnvironment_1.gLights.data[_1382].spot.z != 0.0;
            if (_1391)
            {
                _1245 = SceneEnvironment_1.gLights.data[_1382].direction.xyz;
            }
            else
            {
                _1245 = (vec4(SceneEnvironment_1.gLights.data[_1382].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1388 == 3)
            {
                _1246 = -normalize(_1245);
                _1247 = 1.0;
            }
            else
            {
                if (_1391)
                {
                    _1246 = SceneEnvironment_1.gLights.data[_1382].position.xyz;
                }
                else
                {
                    _1246 = (vec4(SceneEnvironment_1.gLights.data[_1382].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1419 = _1246 - _1367;
                float _1421 = max(length(_1419), 9.9999999747524270787835121154785e-07);
                vec3 _1423 = _1419 / vec3(_1421);
                if (_1421 > SceneEnvironment_1.gLights.data[_1382].position.w)
                {
                    _1243 = 0.0;
                }
                else
                {
                    _1243 = 1.0 / max((SceneEnvironment_1.gLights.data[_1382].attenuation.x + (SceneEnvironment_1.gLights.data[_1382].attenuation.y * _1421)) + ((SceneEnvironment_1.gLights.data[_1382].attenuation.z * _1421) * _1421), 9.9999999747524270787835121154785e-07);
                }
                if (_1388 == 2)
                {
                    float _1447 = dot(-_1423, normalize(_1245));
                    if (_1447 <= SceneEnvironment_1.gLights.data[_1382].spot.y)
                    {
                        _1247 = 0.0;
                    }
                    else
                    {
                        if (_1447 < SceneEnvironment_1.gLights.data[_1382].spot.x)
                        {
                            _1247 = _1243 * pow(max((_1447 - SceneEnvironment_1.gLights.data[_1382].spot.y) / max(SceneEnvironment_1.gLights.data[_1382].spot.x - SceneEnvironment_1.gLights.data[_1382].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1382].direction.w);
                        }
                        else
                        {
                            _1247 = _1243;
                        }
                    }
                }
                else
                {
                    _1247 = _1243;
                }
                _1246 = _1423;
            }
            float _1478 = max(dot(_1238, _1246), 0.0);
            if (_54)
            {
                _1244 = _1478 > 0.0;
            }
            else
            {
                _1244 = false;
            }
            if (_1244)
            {
                _1241 += ((SceneEnvironment_1.gLights.data[_1382].specular.xyz * pow(max(dot(_1238, normalize(_1246 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1247);
            }
            _1242++;
            _1239 += (SceneEnvironment_1.gLights.data[_1382].ambient.xyz * _1247);
            _1240 += ((SceneEnvironment_1.gLights.data[_1382].diffuse.xyz * _1478) * _1247);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1244 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1244 = false;
        }
        if (_1244)
        {
            vec3 _1872 = clamp((_1775.xyz + (_1762.xyz * _1239)) + (_1749.xyz * _1240), vec3(0.0), vec3(1.0));
            vec4 _3936 = _3849;
            _3936.x = _1872.x;
            _3936.y = _1872.y;
            _3936.z = _1872.z;
            _3849 = _3936;
        }
        else
        {
            vec3 _1548 = min(clamp(((_1775.xyz + (_1762.xyz * _1239)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1749.xyz * _1240), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _3930 = _3849;
            _3930.x = _1548.x;
            _3930.y = _1548.y;
            _3930.z = _1548.z;
            _3849 = _3930;
        }
        vec4 _3942 = _3849;
        _3942.w = _1749.w;
        _3849 = _3942;
        if (fade >= 0)
        {
            _1244 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1244 = false;
        }
        if (_1244)
        {
            float _1581 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1581 > 0.9900000095367431640625)
            {
                _1243 = 1.0;
            }
            else
            {
                _1243 = _1581;
            }
            vec4 _3944 = _3849;
            _3944.w = _1243;
            _3849 = _3944;
        }
        vec4 _1591 = vec4(clamp(_1788.xyz * _1241, vec3(0.0), vec3(1.0)), 0.0);
        _3850 = _1591;
        _3815 = _3848;
        _3816 = _3849;
        _3817 = _1591;
        _3818 = _3851;
        _3819 = _3852;
        _3820 = _3853;
        _3822 = _3855;
        break;
    } while(false);
    vec4 _3899 = _3815;
    vec4 _3900 = _3816;
    vec4 _3901 = _3817;
    vec2 _3902 = _3818;
    vec2 _3903 = _3819;
    vec2 _3904 = _3820;
    float _3906 = _3822;
    vec2 _1890;
    do
    {
        vec2 _1891 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1890 = _1891;
            break;
        }
        bool _1919 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1921 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1892;
        float _1893;
        if (_1921)
        {
            float _1925 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1892 = sin(_1925);
            _1893 = cos(_1925);
        }
        else
        {
            _1892 = 0.0;
            _1893 = 1.0;
        }
        bool _1930 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1894;
        if (_1930)
        {
            if (_1919)
            {
                _1894 = _1921;
            }
            else
            {
                _1894 = false;
            }
            _1894 = !_1894;
        }
        else
        {
            _1894 = false;
        }
        vec2 _1895;
        if (_1894)
        {
            vec2 _1943 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1895 = _1943 - trunc(_1943);
        }
        else
        {
            _1895 = vec2(0.0);
        }
        bool _1948 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1948)
        {
            float _1950 = SceneFrame_1.gFrameTime.x * 4.5;
            _1892 = sin(_1950);
            _1893 = cos(_1950);
        }
        int _1954 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1919)
        {
            if (_1930)
            {
                _1891 += _1895;
            }
            else
            {
                if (_1921)
                {
                    vec2 _1967 = _1891 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1968 = _1967.y;
                    float _1971 = _1967.x;
                    _1891 = vec2(((_1968 * _1892) + (_1893 * _1971)) + SceneMaterial_1.gUvParams.data[0].x, ((_1968 * _1893) - (_1892 * _1971)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2069;
                        do
                        {
                            vec3 _2070 = inPos;
                            bool _2077 = _1954 == 3;
                            if (_2077)
                            {
                                _2070 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2083 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2088 = _2083.z;
                                _2070 = vec3(-_2083.x, -_2083.y, _2088);
                                if (abs(_2088) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3950 = _2070;
                                    _3950.z = 0.001000000047497451305389404296875;
                                    _2070 = _3950;
                                }
                                else
                                {
                                    if (_2070.z > 1.0)
                                    {
                                        vec3 _3948 = _2070;
                                        _3948.z = 1.0;
                                        _2070 = _3948;
                                    }
                                    else
                                    {
                                        if (_2070.z < (-1.0))
                                        {
                                            vec3 _3946 = _2070;
                                            _3946.z = -1.0;
                                            _2070 = _3946;
                                        }
                                    }
                                }
                                vec3 _2110 = _2070;
                                _2110.x = clamp(_2110.x, -1.0, 1.0);
                                _2070 = _2110;
                            }
                            if (_1954 == 0)
                            {
                                if (_2070.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3954 = _2070;
                                    _3954.z = 9.9999997473787516355514526367188e-06;
                                    _2070 = _3954;
                                }
                                float _2148 = abs(_2070.z);
                                _2069 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2070.x) * 0.5) / _2148) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2070.y) * 0.5) / _2148) + 0.5);
                                break;
                            }
                            bool _2165 = _1954 == 1;
                            bool _2071;
                            if (_2165)
                            {
                                _2071 = true;
                            }
                            else
                            {
                                _2071 = _1954 == 2;
                            }
                            if (_2071)
                            {
                                float _2072;
                                if (_2165)
                                {
                                    _2072 = acos(_2070.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2072 = 1.0 - (_2070.z * 0.5);
                                }
                                float _2185 = acos(_2070.x);
                                float _2073;
                                if (_2070.y < 0.0)
                                {
                                    _2073 = 6.28318500518798828125 - _2185;
                                }
                                else
                                {
                                    _2073 = _2185;
                                }
                                _2069 = vec2(_2073 * 0.15915493667125701904296875, _2072);
                                break;
                            }
                            if (_2077)
                            {
                                _2069 = vec2((_2070.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2070.z * 0.25));
                                break;
                            }
                            _2069 = _1891;
                            break;
                        } while(false);
                        _1891 = _2069;
                    }
                }
            }
            _1890 = _1891;
            break;
        }
        if (_1930)
        {
            _1891 += _1895;
        }
        if (_1921)
        {
            vec2 _2001 = _1891 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2002 = _2001.y;
            float _2005 = _2001.x;
            _1891 = vec2(((_2002 * _1892) + (_1893 * _2005)) + SceneMaterial_1.gUvParams.data[0].x, ((_2002 * _1893) - (_1892 * _2005)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2021 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2021)
        {
            vec2 _2212;
            do
            {
                vec3 _2213 = inPos;
                bool _2220 = _1954 == 3;
                if (_2220)
                {
                    _2213 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2226 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2231 = _2226.z;
                    _2213 = vec3(-_2226.x, -_2226.y, _2231);
                    if (abs(_2231) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3960 = _2213;
                        _3960.z = 9.9999997473787516355514526367188e-06;
                        _2213 = _3960;
                    }
                    else
                    {
                        if (_2213.z > 1.0)
                        {
                            vec3 _3958 = _2213;
                            _3958.z = 1.0;
                            _2213 = _3958;
                        }
                        else
                        {
                            if (_2213.z < (-1.0))
                            {
                                vec3 _3956 = _2213;
                                _3956.z = -1.0;
                                _2213 = _3956;
                            }
                        }
                    }
                    vec3 _2253 = _2213;
                    _2253.x = clamp(_2253.x, -1.0, 1.0);
                    _2213 = _2253;
                }
                if (_1954 == 0)
                {
                    if (_2213.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3964 = _2213;
                        _3964.z = 9.9999997473787516355514526367188e-06;
                        _2213 = _3964;
                    }
                    float _2291 = abs(_2213.z);
                    _2212 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2213.x) * 0.5) / _2291) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2213.y) * 0.5) / _2291) + 0.5);
                    break;
                }
                bool _2308 = _1954 == 1;
                bool _2214;
                if (_2308)
                {
                    _2214 = true;
                }
                else
                {
                    _2214 = _1954 == 2;
                }
                if (_2214)
                {
                    float _2215;
                    if (_2308)
                    {
                        _2215 = acos(_2213.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2215 = 1.0 - (_2213.z * 0.5);
                    }
                    float _2328 = acos(_2213.x);
                    float _2216;
                    if (_2213.y < 0.0)
                    {
                        _2216 = 6.28318500518798828125 - _2328;
                    }
                    else
                    {
                        _2216 = _2328;
                    }
                    _2212 = vec2(_2216 * 0.15915493667125701904296875, _2215);
                    break;
                }
                if (_2220)
                {
                    _2212 = vec2((_2213.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2213.z * 0.25));
                    break;
                }
                _2212 = _1891;
                break;
            } while(false);
            _1891 = _2212;
        }
        if (_1948)
        {
            float _2033 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2040 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1896;
            if (_2021)
            {
                _1896 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1896 = 0.00999999977648258209228515625;
            }
            vec2 _3966 = _1891;
            _3966.y = _3966.y + (((_2040 * _1893) - (_2033 * _1892)) * _1896);
            _3966.x = _3966.x + (((_2033 * _1893) + (_2040 * _1892)) * _1896);
            _1891 = _3966;
        }
        _1890 = _1891;
        break;
    } while(false);
    vec2 _2354;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2354 = _1890;
    }
    else
    {
        _2354 = vec2(0.0);
    }
    _3902 = _2354;
    vec2 _2366;
    do
    {
        vec2 _2367 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2366 = _2367;
            break;
        }
        bool _2395 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2397 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2368;
        float _2369;
        if (_2397)
        {
            float _2401 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2368 = sin(_2401);
            _2369 = cos(_2401);
        }
        else
        {
            _2368 = 0.0;
            _2369 = 1.0;
        }
        bool _2406 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2370;
        if (_2406)
        {
            if (_2395)
            {
                _2370 = _2397;
            }
            else
            {
                _2370 = false;
            }
            _2370 = !_2370;
        }
        else
        {
            _2370 = false;
        }
        vec2 _2371;
        if (_2370)
        {
            vec2 _2419 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2371 = _2419 - trunc(_2419);
        }
        else
        {
            _2371 = vec2(0.0);
        }
        bool _2424 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2424)
        {
            float _2426 = SceneFrame_1.gFrameTime.x * 4.5;
            _2368 = sin(_2426);
            _2369 = cos(_2426);
        }
        int _2430 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2395)
        {
            if (_2406)
            {
                _2367 += _2371;
            }
            else
            {
                if (_2397)
                {
                    vec2 _2443 = _2367 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2444 = _2443.y;
                    float _2447 = _2443.x;
                    _2367 = vec2(((_2444 * _2368) + (_2369 * _2447)) + SceneMaterial_1.gUvParams.data[1].x, ((_2444 * _2369) - (_2368 * _2447)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2545;
                        do
                        {
                            vec3 _2546 = inPos;
                            bool _2553 = _2430 == 3;
                            if (_2553)
                            {
                                _2546 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2559 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2564 = _2559.z;
                                _2546 = vec3(-_2559.x, -_2559.y, _2564);
                                if (abs(_2564) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3976 = _2546;
                                    _3976.z = 0.001000000047497451305389404296875;
                                    _2546 = _3976;
                                }
                                else
                                {
                                    if (_2546.z > 1.0)
                                    {
                                        vec3 _3974 = _2546;
                                        _3974.z = 1.0;
                                        _2546 = _3974;
                                    }
                                    else
                                    {
                                        if (_2546.z < (-1.0))
                                        {
                                            vec3 _3972 = _2546;
                                            _3972.z = -1.0;
                                            _2546 = _3972;
                                        }
                                    }
                                }
                                vec3 _2586 = _2546;
                                _2586.x = clamp(_2586.x, -1.0, 1.0);
                                _2546 = _2586;
                            }
                            if (_2430 == 0)
                            {
                                if (_2546.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3980 = _2546;
                                    _3980.z = 9.9999997473787516355514526367188e-06;
                                    _2546 = _3980;
                                }
                                float _2624 = abs(_2546.z);
                                _2545 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2546.x) * 0.5) / _2624) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2546.y) * 0.5) / _2624) + 0.5);
                                break;
                            }
                            bool _2641 = _2430 == 1;
                            bool _2547;
                            if (_2641)
                            {
                                _2547 = true;
                            }
                            else
                            {
                                _2547 = _2430 == 2;
                            }
                            if (_2547)
                            {
                                float _2548;
                                if (_2641)
                                {
                                    _2548 = acos(_2546.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2548 = 1.0 - (_2546.z * 0.5);
                                }
                                float _2661 = acos(_2546.x);
                                float _2549;
                                if (_2546.y < 0.0)
                                {
                                    _2549 = 6.28318500518798828125 - _2661;
                                }
                                else
                                {
                                    _2549 = _2661;
                                }
                                _2545 = vec2(_2549 * 0.15915493667125701904296875, _2548);
                                break;
                            }
                            if (_2553)
                            {
                                _2545 = vec2((_2546.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2546.z * 0.25));
                                break;
                            }
                            _2545 = _2367;
                            break;
                        } while(false);
                        _2367 = _2545;
                    }
                }
            }
            _2366 = _2367;
            break;
        }
        if (_2406)
        {
            _2367 += _2371;
        }
        if (_2397)
        {
            vec2 _2477 = _2367 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2478 = _2477.y;
            float _2481 = _2477.x;
            _2367 = vec2(((_2478 * _2368) + (_2369 * _2481)) + SceneMaterial_1.gUvParams.data[1].x, ((_2478 * _2369) - (_2368 * _2481)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2497 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2497)
        {
            vec2 _2688;
            do
            {
                vec3 _2689 = inPos;
                bool _2696 = _2430 == 3;
                if (_2696)
                {
                    _2689 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2702 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2707 = _2702.z;
                    _2689 = vec3(-_2702.x, -_2702.y, _2707);
                    if (abs(_2707) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3986 = _2689;
                        _3986.z = 9.9999997473787516355514526367188e-06;
                        _2689 = _3986;
                    }
                    else
                    {
                        if (_2689.z > 1.0)
                        {
                            vec3 _3984 = _2689;
                            _3984.z = 1.0;
                            _2689 = _3984;
                        }
                        else
                        {
                            if (_2689.z < (-1.0))
                            {
                                vec3 _3982 = _2689;
                                _3982.z = -1.0;
                                _2689 = _3982;
                            }
                        }
                    }
                    vec3 _2729 = _2689;
                    _2729.x = clamp(_2729.x, -1.0, 1.0);
                    _2689 = _2729;
                }
                if (_2430 == 0)
                {
                    if (_2689.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3990 = _2689;
                        _3990.z = 9.9999997473787516355514526367188e-06;
                        _2689 = _3990;
                    }
                    float _2767 = abs(_2689.z);
                    _2688 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2689.x) * 0.5) / _2767) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2689.y) * 0.5) / _2767) + 0.5);
                    break;
                }
                bool _2784 = _2430 == 1;
                bool _2690;
                if (_2784)
                {
                    _2690 = true;
                }
                else
                {
                    _2690 = _2430 == 2;
                }
                if (_2690)
                {
                    float _2691;
                    if (_2784)
                    {
                        _2691 = acos(_2689.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2691 = 1.0 - (_2689.z * 0.5);
                    }
                    float _2804 = acos(_2689.x);
                    float _2692;
                    if (_2689.y < 0.0)
                    {
                        _2692 = 6.28318500518798828125 - _2804;
                    }
                    else
                    {
                        _2692 = _2804;
                    }
                    _2688 = vec2(_2692 * 0.15915493667125701904296875, _2691);
                    break;
                }
                if (_2696)
                {
                    _2688 = vec2((_2689.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2689.z * 0.25));
                    break;
                }
                _2688 = _2367;
                break;
            } while(false);
            _2367 = _2688;
        }
        if (_2424)
        {
            float _2509 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2516 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2372;
            if (_2497)
            {
                _2372 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2372 = 0.00999999977648258209228515625;
            }
            vec2 _3992 = _2367;
            _3992.y = _3992.y + (((_2516 * _2369) - (_2509 * _2368)) * _2372);
            _3992.x = _3992.x + (((_2509 * _2369) + (_2516 * _2368)) * _2372);
            _2367 = _3992;
        }
        _2366 = _2367;
        break;
    } while(false);
    vec2 _2830;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _2830 = _2366;
    }
    else
    {
        _2830 = vec2(0.0);
    }
    _3903 = _2830;
    vec2 _2842;
    do
    {
        vec2 _2843 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2842 = _2843;
            break;
        }
        bool _2871 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2873 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2844;
        float _2845;
        if (_2873)
        {
            float _2877 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2844 = sin(_2877);
            _2845 = cos(_2877);
        }
        else
        {
            _2844 = 0.0;
            _2845 = 1.0;
        }
        bool _2882 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2846;
        if (_2882)
        {
            if (_2871)
            {
                _2846 = _2873;
            }
            else
            {
                _2846 = false;
            }
            _2846 = !_2846;
        }
        else
        {
            _2846 = false;
        }
        vec2 _2847;
        if (_2846)
        {
            vec2 _2895 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2847 = _2895 - trunc(_2895);
        }
        else
        {
            _2847 = vec2(0.0);
        }
        bool _2900 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2900)
        {
            float _2902 = SceneFrame_1.gFrameTime.x * 4.5;
            _2844 = sin(_2902);
            _2845 = cos(_2902);
        }
        int _2906 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2871)
        {
            if (_2882)
            {
                _2843 += _2847;
            }
            else
            {
                if (_2873)
                {
                    vec2 _2919 = _2843 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2920 = _2919.y;
                    float _2923 = _2919.x;
                    _2843 = vec2(((_2920 * _2844) + (_2845 * _2923)) + SceneMaterial_1.gUvParams.data[2].x, ((_2920 * _2845) - (_2844 * _2923)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3021;
                        do
                        {
                            vec3 _3022 = inPos;
                            bool _3029 = _2906 == 3;
                            if (_3029)
                            {
                                _3022 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3035 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3040 = _3035.z;
                                _3022 = vec3(-_3035.x, -_3035.y, _3040);
                                if (abs(_3040) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4002 = _3022;
                                    _4002.z = 0.001000000047497451305389404296875;
                                    _3022 = _4002;
                                }
                                else
                                {
                                    if (_3022.z > 1.0)
                                    {
                                        vec3 _4000 = _3022;
                                        _4000.z = 1.0;
                                        _3022 = _4000;
                                    }
                                    else
                                    {
                                        if (_3022.z < (-1.0))
                                        {
                                            vec3 _3998 = _3022;
                                            _3998.z = -1.0;
                                            _3022 = _3998;
                                        }
                                    }
                                }
                                vec3 _3062 = _3022;
                                _3062.x = clamp(_3062.x, -1.0, 1.0);
                                _3022 = _3062;
                            }
                            if (_2906 == 0)
                            {
                                if (_3022.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4006 = _3022;
                                    _4006.z = 9.9999997473787516355514526367188e-06;
                                    _3022 = _4006;
                                }
                                float _3100 = abs(_3022.z);
                                _3021 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3022.x) * 0.5) / _3100) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3022.y) * 0.5) / _3100) + 0.5);
                                break;
                            }
                            bool _3117 = _2906 == 1;
                            bool _3023;
                            if (_3117)
                            {
                                _3023 = true;
                            }
                            else
                            {
                                _3023 = _2906 == 2;
                            }
                            if (_3023)
                            {
                                float _3024;
                                if (_3117)
                                {
                                    _3024 = acos(_3022.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3024 = 1.0 - (_3022.z * 0.5);
                                }
                                float _3137 = acos(_3022.x);
                                float _3025;
                                if (_3022.y < 0.0)
                                {
                                    _3025 = 6.28318500518798828125 - _3137;
                                }
                                else
                                {
                                    _3025 = _3137;
                                }
                                _3021 = vec2(_3025 * 0.15915493667125701904296875, _3024);
                                break;
                            }
                            if (_3029)
                            {
                                _3021 = vec2((_3022.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3022.z * 0.25));
                                break;
                            }
                            _3021 = _2843;
                            break;
                        } while(false);
                        _2843 = _3021;
                    }
                }
            }
            _2842 = _2843;
            break;
        }
        if (_2882)
        {
            _2843 += _2847;
        }
        if (_2873)
        {
            vec2 _2953 = _2843 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2954 = _2953.y;
            float _2957 = _2953.x;
            _2843 = vec2(((_2954 * _2844) + (_2845 * _2957)) + SceneMaterial_1.gUvParams.data[2].x, ((_2954 * _2845) - (_2844 * _2957)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2973 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2973)
        {
            vec2 _3164;
            do
            {
                vec3 _3165 = inPos;
                bool _3172 = _2906 == 3;
                if (_3172)
                {
                    _3165 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3178 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3183 = _3178.z;
                    _3165 = vec3(-_3178.x, -_3178.y, _3183);
                    if (abs(_3183) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4012 = _3165;
                        _4012.z = 9.9999997473787516355514526367188e-06;
                        _3165 = _4012;
                    }
                    else
                    {
                        if (_3165.z > 1.0)
                        {
                            vec3 _4010 = _3165;
                            _4010.z = 1.0;
                            _3165 = _4010;
                        }
                        else
                        {
                            if (_3165.z < (-1.0))
                            {
                                vec3 _4008 = _3165;
                                _4008.z = -1.0;
                                _3165 = _4008;
                            }
                        }
                    }
                    vec3 _3205 = _3165;
                    _3205.x = clamp(_3205.x, -1.0, 1.0);
                    _3165 = _3205;
                }
                if (_2906 == 0)
                {
                    if (_3165.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4016 = _3165;
                        _4016.z = 9.9999997473787516355514526367188e-06;
                        _3165 = _4016;
                    }
                    float _3243 = abs(_3165.z);
                    _3164 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3165.x) * 0.5) / _3243) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3165.y) * 0.5) / _3243) + 0.5);
                    break;
                }
                bool _3260 = _2906 == 1;
                bool _3166;
                if (_3260)
                {
                    _3166 = true;
                }
                else
                {
                    _3166 = _2906 == 2;
                }
                if (_3166)
                {
                    float _3167;
                    if (_3260)
                    {
                        _3167 = acos(_3165.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3167 = 1.0 - (_3165.z * 0.5);
                    }
                    float _3280 = acos(_3165.x);
                    float _3168;
                    if (_3165.y < 0.0)
                    {
                        _3168 = 6.28318500518798828125 - _3280;
                    }
                    else
                    {
                        _3168 = _3280;
                    }
                    _3164 = vec2(_3168 * 0.15915493667125701904296875, _3167);
                    break;
                }
                if (_3172)
                {
                    _3164 = vec2((_3165.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3165.z * 0.25));
                    break;
                }
                _3164 = _2843;
                break;
            } while(false);
            _2843 = _3164;
        }
        if (_2900)
        {
            float _2985 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2992 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2848;
            if (_2973)
            {
                _2848 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2848 = 0.00999999977648258209228515625;
            }
            vec2 _4018 = _2843;
            _4018.y = _4018.y + (((_2992 * _2845) - (_2985 * _2844)) * _2848);
            _4018.x = _4018.x + (((_2985 * _2845) + (_2992 * _2844)) * _2848);
            _2843 = _4018;
        }
        _2842 = _2843;
        break;
    } while(false);
    vec2 _3306;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3306 = _2842;
    }
    else
    {
        _3306 = vec2(0.0);
    }
    _3904 = _3306;
    vec2 _3318;
    do
    {
        vec2 _3319 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3318 = _3319;
            break;
        }
        bool _3347 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3349 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3320;
        float _3321;
        if (_3349)
        {
            float _3353 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3320 = sin(_3353);
            _3321 = cos(_3353);
        }
        else
        {
            _3320 = 0.0;
            _3321 = 1.0;
        }
        bool _3358 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3322;
        if (_3358)
        {
            if (_3347)
            {
                _3322 = _3349;
            }
            else
            {
                _3322 = false;
            }
            _3322 = !_3322;
        }
        else
        {
            _3322 = false;
        }
        vec2 _3323;
        if (_3322)
        {
            vec2 _3371 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3323 = _3371 - trunc(_3371);
        }
        else
        {
            _3323 = vec2(0.0);
        }
        bool _3376 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3376)
        {
            float _3378 = SceneFrame_1.gFrameTime.x * 4.5;
            _3320 = sin(_3378);
            _3321 = cos(_3378);
        }
        int _3382 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3347)
        {
            if (_3358)
            {
                _3319 += _3323;
            }
            else
            {
                if (_3349)
                {
                    vec2 _3395 = _3319 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3396 = _3395.y;
                    float _3399 = _3395.x;
                    _3319 = vec2(((_3396 * _3320) + (_3321 * _3399)) + SceneMaterial_1.gUvParams.data[3].x, ((_3396 * _3321) - (_3320 * _3399)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3497;
                        do
                        {
                            vec3 _3498 = inPos;
                            bool _3505 = _3382 == 3;
                            if (_3505)
                            {
                                _3498 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3511 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3516 = _3511.z;
                                _3498 = vec3(-_3511.x, -_3511.y, _3516);
                                if (abs(_3516) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4028 = _3498;
                                    _4028.z = 0.001000000047497451305389404296875;
                                    _3498 = _4028;
                                }
                                else
                                {
                                    if (_3498.z > 1.0)
                                    {
                                        vec3 _4026 = _3498;
                                        _4026.z = 1.0;
                                        _3498 = _4026;
                                    }
                                    else
                                    {
                                        if (_3498.z < (-1.0))
                                        {
                                            vec3 _4024 = _3498;
                                            _4024.z = -1.0;
                                            _3498 = _4024;
                                        }
                                    }
                                }
                                vec3 _3538 = _3498;
                                _3538.x = clamp(_3538.x, -1.0, 1.0);
                                _3498 = _3538;
                            }
                            if (_3382 == 0)
                            {
                                if (_3498.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4032 = _3498;
                                    _4032.z = 9.9999997473787516355514526367188e-06;
                                    _3498 = _4032;
                                }
                                float _3576 = abs(_3498.z);
                                _3497 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3498.x) * 0.5) / _3576) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3498.y) * 0.5) / _3576) + 0.5);
                                break;
                            }
                            bool _3593 = _3382 == 1;
                            bool _3499;
                            if (_3593)
                            {
                                _3499 = true;
                            }
                            else
                            {
                                _3499 = _3382 == 2;
                            }
                            if (_3499)
                            {
                                float _3500;
                                if (_3593)
                                {
                                    _3500 = acos(_3498.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3500 = 1.0 - (_3498.z * 0.5);
                                }
                                float _3613 = acos(_3498.x);
                                float _3501;
                                if (_3498.y < 0.0)
                                {
                                    _3501 = 6.28318500518798828125 - _3613;
                                }
                                else
                                {
                                    _3501 = _3613;
                                }
                                _3497 = vec2(_3501 * 0.15915493667125701904296875, _3500);
                                break;
                            }
                            if (_3505)
                            {
                                _3497 = vec2((_3498.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3498.z * 0.25));
                                break;
                            }
                            _3497 = _3319;
                            break;
                        } while(false);
                        _3319 = _3497;
                    }
                }
            }
            _3318 = _3319;
            break;
        }
        if (_3358)
        {
            _3319 += _3323;
        }
        if (_3349)
        {
            vec2 _3429 = _3319 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3430 = _3429.y;
            float _3433 = _3429.x;
            _3319 = vec2(((_3430 * _3320) + (_3321 * _3433)) + SceneMaterial_1.gUvParams.data[3].x, ((_3430 * _3321) - (_3320 * _3433)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3449 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3449)
        {
            vec2 _3640;
            do
            {
                vec3 _3641 = inPos;
                bool _3648 = _3382 == 3;
                if (_3648)
                {
                    _3641 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3654 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3659 = _3654.z;
                    _3641 = vec3(-_3654.x, -_3654.y, _3659);
                    if (abs(_3659) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4038 = _3641;
                        _4038.z = 9.9999997473787516355514526367188e-06;
                        _3641 = _4038;
                    }
                    else
                    {
                        if (_3641.z > 1.0)
                        {
                            vec3 _4036 = _3641;
                            _4036.z = 1.0;
                            _3641 = _4036;
                        }
                        else
                        {
                            if (_3641.z < (-1.0))
                            {
                                vec3 _4034 = _3641;
                                _4034.z = -1.0;
                                _3641 = _4034;
                            }
                        }
                    }
                    vec3 _3681 = _3641;
                    _3681.x = clamp(_3681.x, -1.0, 1.0);
                    _3641 = _3681;
                }
                if (_3382 == 0)
                {
                    if (_3641.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4042 = _3641;
                        _4042.z = 9.9999997473787516355514526367188e-06;
                        _3641 = _4042;
                    }
                    float _3719 = abs(_3641.z);
                    _3640 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3641.x) * 0.5) / _3719) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3641.y) * 0.5) / _3719) + 0.5);
                    break;
                }
                bool _3736 = _3382 == 1;
                bool _3642;
                if (_3736)
                {
                    _3642 = true;
                }
                else
                {
                    _3642 = _3382 == 2;
                }
                if (_3642)
                {
                    float _3643;
                    if (_3736)
                    {
                        _3643 = acos(_3641.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3643 = 1.0 - (_3641.z * 0.5);
                    }
                    float _3756 = acos(_3641.x);
                    float _3644;
                    if (_3641.y < 0.0)
                    {
                        _3644 = 6.28318500518798828125 - _3756;
                    }
                    else
                    {
                        _3644 = _3756;
                    }
                    _3640 = vec2(_3644 * 0.15915493667125701904296875, _3643);
                    break;
                }
                if (_3648)
                {
                    _3640 = vec2((_3641.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3641.z * 0.25));
                    break;
                }
                _3640 = _3319;
                break;
            } while(false);
            _3319 = _3640;
        }
        if (_3376)
        {
            float _3461 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3468 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3324;
            if (_3449)
            {
                _3324 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3324 = 0.00999999977648258209228515625;
            }
            vec2 _4044 = _3319;
            _4044.y = _4044.y + (((_3468 * _3321) - (_3461 * _3320)) * _3324);
            _4044.x = _4044.x + (((_3461 * _3321) + (_3468 * _3320)) * _3324);
            _3319 = _4044;
        }
        _3318 = _3319;
        break;
    } while(false);
    vec2 _3782;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3782 = _3318;
    }
    else
    {
        _3782 = vec2(0.0);
    }
    gl_Position = _3899;
    vDiffuse = _3900;
    vSpecular = _3901;
    vUv0 = _3902;
    vUv1 = _3903;
    vUv2 = _3904;
    vUv3 = _3782;
    vFog = _3906;
    gl_PointSize = 1.0;
}

