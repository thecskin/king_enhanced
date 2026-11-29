#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshAnimated SCENE_DISCARD=0 SCENE_MOTION=1), не править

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
out vec4 vMotionCur;
out vec4 vMotionPrev;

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
    vec4 _3807;
    vec4 _3808;
    vec4 _3809;
    vec2 _3810;
    vec2 _3811;
    vec2 _3812;
    float _3814;
    vec4 _3815;
    vec4 _3816;
    do
    {
        vec2 _3851 = vec2(0.0);
        vec2 _3852 = vec2(0.0);
        vec2 _3853 = vec2(0.0);
        float _3855 = 1.0;
        vec4 _1213 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1217 = _1213 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _3848 = vec4(_1217.x, _1217.y * rhi.flipY, (2.0 * _1217.z) - _1217.w, _1217.w);
        vec4 _3856 = vec4(_1217.xy - (SceneView_1.gViewMotion.xy * _1217.w), _1217.zw);
        vec4 _3857 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _3855 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1213.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _3849;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _3849 = vec4(1.0);
            _3807 = _3848;
            _3808 = vec4(1.0);
            _3809 = vec4(0.0);
            _3810 = _3851;
            _3811 = _3852;
            _3812 = _3853;
            _3814 = _3855;
            _3815 = _3856;
            _3816 = _3857;
            break;
        }
        vec3 _1188;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1188 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1188 = vec3(0.0);
        }
        vec4 _1716;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1716 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1716 = vec4(0.0);
                break;
            }
            _1716 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1729;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1729 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1729 = vec4(0.0);
                break;
            }
            _1729 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1742;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1742 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1742 = vec4(0.0);
                break;
            }
            _1742 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1755;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1755 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1755 = vec4(0.0);
                break;
            }
            _1755 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1192 = 0;
        vec3 _1189 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1190 = vec3(0.0);
        vec3 _1191 = vec3(0.0);
        vec3 _1301 = _1213.xyz;
        float _1193;
        bool _1194;
        vec3 _1195;
        float _1196;
        for (;;)
        {
            if (!(_1192 < 8))
            {
                break;
            }
            if (_1192 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1316 = _1192;
            int _1322 = int(SceneEnvironment_1.gLights.data[_1316].attenuation.w);
            if (_1322 == 3)
            {
                _1195 = -normalize((vec4(SceneEnvironment_1.gLights.data[_1316].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
                _1196 = 1.0;
            }
            else
            {
                vec3 _1332 = (vec4(SceneEnvironment_1.gLights.data[_1316].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz - _1301;
                float _1334 = max(length(_1332), 9.9999999747524270787835121154785e-07);
                vec3 _1336 = _1332 / vec3(_1334);
                if (_1334 > SceneEnvironment_1.gLights.data[_1316].position.w)
                {
                    _1193 = 0.0;
                }
                else
                {
                    _1193 = 1.0 / max((SceneEnvironment_1.gLights.data[_1316].attenuation.x + (SceneEnvironment_1.gLights.data[_1316].attenuation.y * _1334)) + ((SceneEnvironment_1.gLights.data[_1316].attenuation.z * _1334) * _1334), 9.9999999747524270787835121154785e-07);
                }
                if (_1322 == 2)
                {
                    float _1365 = dot(-_1336, normalize((vec4(SceneEnvironment_1.gLights.data[_1316].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz));
                    if (_1365 <= SceneEnvironment_1.gLights.data[_1316].spot.y)
                    {
                        _1196 = 0.0;
                    }
                    else
                    {
                        if (_1365 < SceneEnvironment_1.gLights.data[_1316].spot.x)
                        {
                            _1196 = _1193 * pow(max((_1365 - SceneEnvironment_1.gLights.data[_1316].spot.y) / max(SceneEnvironment_1.gLights.data[_1316].spot.x - SceneEnvironment_1.gLights.data[_1316].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1316].direction.w);
                        }
                        else
                        {
                            _1196 = _1193;
                        }
                    }
                }
                else
                {
                    _1196 = _1193;
                }
                _1195 = _1336;
            }
            float _1402 = max(dot(_1188, _1195), 0.0);
            if (_54)
            {
                _1194 = _1402 > 0.0;
            }
            else
            {
                _1194 = false;
            }
            if (_1194)
            {
                _1191 += ((SceneEnvironment_1.gLights.data[_1316].specular.xyz * pow(max(dot(_1188, normalize(_1195 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1196);
            }
            _1192++;
            _1189 += (SceneEnvironment_1.gLights.data[_1316].ambient.xyz * _1196);
            _1190 += ((SceneEnvironment_1.gLights.data[_1316].diffuse.xyz * _1402) * _1196);
            continue;
        }
        vec3 _1864 = clamp((_1742.xyz + (_1729.xyz * _1189)) + (_1716.xyz * _1190), vec3(0.0), vec3(1.0));
        vec4 _3942 = _3849;
        _3942.x = _1864.x;
        _3942.y = _1864.y;
        _3942.z = _1864.z;
        _3942.w = _1716.w;
        _3849 = _3942;
        if (fade >= 0)
        {
            _1194 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1194 = false;
        }
        if (_1194)
        {
            float _1470 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1470 > 0.9900000095367431640625)
            {
                _1193 = 1.0;
            }
            else
            {
                _1193 = _1470;
            }
            vec4 _3950 = _3849;
            _3950.w = _1193;
            _3849 = _3950;
        }
        _3807 = _3848;
        _3808 = _3849;
        _3809 = vec4(clamp(_1755.xyz * _1191, vec3(0.0), vec3(1.0)), 0.0);
        _3810 = _3851;
        _3811 = _3852;
        _3812 = _3853;
        _3814 = _3855;
        _3815 = _3856;
        _3816 = _3857;
        break;
    } while(false);
    vec4 _3911 = _3807;
    vec4 _3912 = _3808;
    vec4 _3913 = _3809;
    vec2 _3914 = _3810;
    vec2 _3915 = _3811;
    vec2 _3916 = _3812;
    float _3918 = _3814;
    vec4 _3919 = _3815;
    vec4 _3920 = _3816;
    vec2 _1882;
    do
    {
        vec2 _1883 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1882 = _1883;
            break;
        }
        bool _1911 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1913 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1884;
        float _1885;
        if (_1913)
        {
            float _1917 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1884 = sin(_1917);
            _1885 = cos(_1917);
        }
        else
        {
            _1884 = 0.0;
            _1885 = 1.0;
        }
        bool _1922 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1886;
        if (_1922)
        {
            if (_1911)
            {
                _1886 = _1913;
            }
            else
            {
                _1886 = false;
            }
            _1886 = !_1886;
        }
        else
        {
            _1886 = false;
        }
        vec2 _1887;
        if (_1886)
        {
            vec2 _1935 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1887 = _1935 - trunc(_1935);
        }
        else
        {
            _1887 = vec2(0.0);
        }
        bool _1940 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_1940)
        {
            float _1942 = SceneFrame_1.gFrameTime.x * 4.5;
            _1884 = sin(_1942);
            _1885 = cos(_1942);
        }
        int _1946 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1911)
        {
            if (_1922)
            {
                _1883 += _1887;
            }
            else
            {
                if (_1913)
                {
                    vec2 _1959 = _1883 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _1960 = _1959.y;
                    float _1963 = _1959.x;
                    _1883 = vec2(((_1960 * _1884) + (_1885 * _1963)) + SceneMaterial_1.gUvParams.data[0].x, ((_1960 * _1885) - (_1884 * _1963)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2061;
                        do
                        {
                            vec3 _2062 = inPos;
                            bool _2069 = _1946 == 3;
                            if (_2069)
                            {
                                _2062 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2075 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2080 = _2075.z;
                                _2062 = vec3(-_2075.x, -_2075.y, _2080);
                                if (abs(_2080) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3956 = _2062;
                                    _3956.z = 0.001000000047497451305389404296875;
                                    _2062 = _3956;
                                }
                                else
                                {
                                    if (_2062.z > 1.0)
                                    {
                                        vec3 _3954 = _2062;
                                        _3954.z = 1.0;
                                        _2062 = _3954;
                                    }
                                    else
                                    {
                                        if (_2062.z < (-1.0))
                                        {
                                            vec3 _3952 = _2062;
                                            _3952.z = -1.0;
                                            _2062 = _3952;
                                        }
                                    }
                                }
                                vec3 _2102 = _2062;
                                _2102.x = clamp(_2102.x, -1.0, 1.0);
                                _2062 = _2102;
                            }
                            if (_1946 == 0)
                            {
                                if (_2062.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3960 = _2062;
                                    _3960.z = 9.9999997473787516355514526367188e-06;
                                    _2062 = _3960;
                                }
                                float _2140 = abs(_2062.z);
                                _2061 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2062.x) * 0.5) / _2140) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2062.y) * 0.5) / _2140) + 0.5);
                                break;
                            }
                            bool _2157 = _1946 == 1;
                            bool _2063;
                            if (_2157)
                            {
                                _2063 = true;
                            }
                            else
                            {
                                _2063 = _1946 == 2;
                            }
                            if (_2063)
                            {
                                float _2064;
                                if (_2157)
                                {
                                    _2064 = acos(_2062.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2064 = 1.0 - (_2062.z * 0.5);
                                }
                                float _2177 = acos(_2062.x);
                                float _2065;
                                if (_2062.y < 0.0)
                                {
                                    _2065 = 6.28318500518798828125 - _2177;
                                }
                                else
                                {
                                    _2065 = _2177;
                                }
                                _2061 = vec2(_2065 * 0.15915493667125701904296875, _2064);
                                break;
                            }
                            if (_2069)
                            {
                                _2061 = vec2((_2062.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2062.z * 0.25));
                                break;
                            }
                            _2061 = _1883;
                            break;
                        } while(false);
                        _1883 = _2061;
                    }
                }
            }
            _1882 = _1883;
            break;
        }
        if (_1922)
        {
            _1883 += _1887;
        }
        if (_1913)
        {
            vec2 _1993 = _1883 - SceneMaterial_1.gUvParams.data[0].xy;
            float _1994 = _1993.y;
            float _1997 = _1993.x;
            _1883 = vec2(((_1994 * _1884) + (_1885 * _1997)) + SceneMaterial_1.gUvParams.data[0].x, ((_1994 * _1885) - (_1884 * _1997)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2013 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2013)
        {
            vec2 _2204;
            do
            {
                vec3 _2205 = inPos;
                bool _2212 = _1946 == 3;
                if (_2212)
                {
                    _2205 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2218 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2223 = _2218.z;
                    _2205 = vec3(-_2218.x, -_2218.y, _2223);
                    if (abs(_2223) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3966 = _2205;
                        _3966.z = 9.9999997473787516355514526367188e-06;
                        _2205 = _3966;
                    }
                    else
                    {
                        if (_2205.z > 1.0)
                        {
                            vec3 _3964 = _2205;
                            _3964.z = 1.0;
                            _2205 = _3964;
                        }
                        else
                        {
                            if (_2205.z < (-1.0))
                            {
                                vec3 _3962 = _2205;
                                _3962.z = -1.0;
                                _2205 = _3962;
                            }
                        }
                    }
                    vec3 _2245 = _2205;
                    _2245.x = clamp(_2245.x, -1.0, 1.0);
                    _2205 = _2245;
                }
                if (_1946 == 0)
                {
                    if (_2205.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3970 = _2205;
                        _3970.z = 9.9999997473787516355514526367188e-06;
                        _2205 = _3970;
                    }
                    float _2283 = abs(_2205.z);
                    _2204 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2205.x) * 0.5) / _2283) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2205.y) * 0.5) / _2283) + 0.5);
                    break;
                }
                bool _2300 = _1946 == 1;
                bool _2206;
                if (_2300)
                {
                    _2206 = true;
                }
                else
                {
                    _2206 = _1946 == 2;
                }
                if (_2206)
                {
                    float _2207;
                    if (_2300)
                    {
                        _2207 = acos(_2205.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2207 = 1.0 - (_2205.z * 0.5);
                    }
                    float _2320 = acos(_2205.x);
                    float _2208;
                    if (_2205.y < 0.0)
                    {
                        _2208 = 6.28318500518798828125 - _2320;
                    }
                    else
                    {
                        _2208 = _2320;
                    }
                    _2204 = vec2(_2208 * 0.15915493667125701904296875, _2207);
                    break;
                }
                if (_2212)
                {
                    _2204 = vec2((_2205.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2205.z * 0.25));
                    break;
                }
                _2204 = _1883;
                break;
            } while(false);
            _1883 = _2204;
        }
        if (_1940)
        {
            float _2025 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2032 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1888;
            if (_2013)
            {
                _1888 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1888 = 0.00999999977648258209228515625;
            }
            vec2 _3972 = _1883;
            _3972.y = _3972.y + (((_2032 * _1885) - (_2025 * _1884)) * _1888);
            _3972.x = _3972.x + (((_2025 * _1885) + (_2032 * _1884)) * _1888);
            _1883 = _3972;
        }
        _1882 = _1883;
        break;
    } while(false);
    vec2 _2346;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2346 = _1882;
    }
    else
    {
        _2346 = vec2(0.0);
    }
    _3914 = _2346;
    vec2 _2358;
    do
    {
        vec2 _2359 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2358 = _2359;
            break;
        }
        bool _2387 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2389 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2360;
        float _2361;
        if (_2389)
        {
            float _2393 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2360 = sin(_2393);
            _2361 = cos(_2393);
        }
        else
        {
            _2360 = 0.0;
            _2361 = 1.0;
        }
        bool _2398 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2362;
        if (_2398)
        {
            if (_2387)
            {
                _2362 = _2389;
            }
            else
            {
                _2362 = false;
            }
            _2362 = !_2362;
        }
        else
        {
            _2362 = false;
        }
        vec2 _2363;
        if (_2362)
        {
            vec2 _2411 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2363 = _2411 - trunc(_2411);
        }
        else
        {
            _2363 = vec2(0.0);
        }
        bool _2416 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2416)
        {
            float _2418 = SceneFrame_1.gFrameTime.x * 4.5;
            _2360 = sin(_2418);
            _2361 = cos(_2418);
        }
        int _2422 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2387)
        {
            if (_2398)
            {
                _2359 += _2363;
            }
            else
            {
                if (_2389)
                {
                    vec2 _2435 = _2359 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2436 = _2435.y;
                    float _2439 = _2435.x;
                    _2359 = vec2(((_2436 * _2360) + (_2361 * _2439)) + SceneMaterial_1.gUvParams.data[1].x, ((_2436 * _2361) - (_2360 * _2439)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2537;
                        do
                        {
                            vec3 _2538 = inPos;
                            bool _2545 = _2422 == 3;
                            if (_2545)
                            {
                                _2538 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2551 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2556 = _2551.z;
                                _2538 = vec3(-_2551.x, -_2551.y, _2556);
                                if (abs(_2556) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _3982 = _2538;
                                    _3982.z = 0.001000000047497451305389404296875;
                                    _2538 = _3982;
                                }
                                else
                                {
                                    if (_2538.z > 1.0)
                                    {
                                        vec3 _3980 = _2538;
                                        _3980.z = 1.0;
                                        _2538 = _3980;
                                    }
                                    else
                                    {
                                        if (_2538.z < (-1.0))
                                        {
                                            vec3 _3978 = _2538;
                                            _3978.z = -1.0;
                                            _2538 = _3978;
                                        }
                                    }
                                }
                                vec3 _2578 = _2538;
                                _2578.x = clamp(_2578.x, -1.0, 1.0);
                                _2538 = _2578;
                            }
                            if (_2422 == 0)
                            {
                                if (_2538.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _3986 = _2538;
                                    _3986.z = 9.9999997473787516355514526367188e-06;
                                    _2538 = _3986;
                                }
                                float _2616 = abs(_2538.z);
                                _2537 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2538.x) * 0.5) / _2616) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2538.y) * 0.5) / _2616) + 0.5);
                                break;
                            }
                            bool _2633 = _2422 == 1;
                            bool _2539;
                            if (_2633)
                            {
                                _2539 = true;
                            }
                            else
                            {
                                _2539 = _2422 == 2;
                            }
                            if (_2539)
                            {
                                float _2540;
                                if (_2633)
                                {
                                    _2540 = acos(_2538.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2540 = 1.0 - (_2538.z * 0.5);
                                }
                                float _2653 = acos(_2538.x);
                                float _2541;
                                if (_2538.y < 0.0)
                                {
                                    _2541 = 6.28318500518798828125 - _2653;
                                }
                                else
                                {
                                    _2541 = _2653;
                                }
                                _2537 = vec2(_2541 * 0.15915493667125701904296875, _2540);
                                break;
                            }
                            if (_2545)
                            {
                                _2537 = vec2((_2538.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2538.z * 0.25));
                                break;
                            }
                            _2537 = _2359;
                            break;
                        } while(false);
                        _2359 = _2537;
                    }
                }
            }
            _2358 = _2359;
            break;
        }
        if (_2398)
        {
            _2359 += _2363;
        }
        if (_2389)
        {
            vec2 _2469 = _2359 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2470 = _2469.y;
            float _2473 = _2469.x;
            _2359 = vec2(((_2470 * _2360) + (_2361 * _2473)) + SceneMaterial_1.gUvParams.data[1].x, ((_2470 * _2361) - (_2360 * _2473)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2489 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2489)
        {
            vec2 _2680;
            do
            {
                vec3 _2681 = inPos;
                bool _2688 = _2422 == 3;
                if (_2688)
                {
                    _2681 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2694 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2699 = _2694.z;
                    _2681 = vec3(-_2694.x, -_2694.y, _2699);
                    if (abs(_2699) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3992 = _2681;
                        _3992.z = 9.9999997473787516355514526367188e-06;
                        _2681 = _3992;
                    }
                    else
                    {
                        if (_2681.z > 1.0)
                        {
                            vec3 _3990 = _2681;
                            _3990.z = 1.0;
                            _2681 = _3990;
                        }
                        else
                        {
                            if (_2681.z < (-1.0))
                            {
                                vec3 _3988 = _2681;
                                _3988.z = -1.0;
                                _2681 = _3988;
                            }
                        }
                    }
                    vec3 _2721 = _2681;
                    _2721.x = clamp(_2721.x, -1.0, 1.0);
                    _2681 = _2721;
                }
                if (_2422 == 0)
                {
                    if (_2681.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _3996 = _2681;
                        _3996.z = 9.9999997473787516355514526367188e-06;
                        _2681 = _3996;
                    }
                    float _2759 = abs(_2681.z);
                    _2680 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2681.x) * 0.5) / _2759) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2681.y) * 0.5) / _2759) + 0.5);
                    break;
                }
                bool _2776 = _2422 == 1;
                bool _2682;
                if (_2776)
                {
                    _2682 = true;
                }
                else
                {
                    _2682 = _2422 == 2;
                }
                if (_2682)
                {
                    float _2683;
                    if (_2776)
                    {
                        _2683 = acos(_2681.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2683 = 1.0 - (_2681.z * 0.5);
                    }
                    float _2796 = acos(_2681.x);
                    float _2684;
                    if (_2681.y < 0.0)
                    {
                        _2684 = 6.28318500518798828125 - _2796;
                    }
                    else
                    {
                        _2684 = _2796;
                    }
                    _2680 = vec2(_2684 * 0.15915493667125701904296875, _2683);
                    break;
                }
                if (_2688)
                {
                    _2680 = vec2((_2681.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2681.z * 0.25));
                    break;
                }
                _2680 = _2359;
                break;
            } while(false);
            _2359 = _2680;
        }
        if (_2416)
        {
            float _2501 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2508 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2364;
            if (_2489)
            {
                _2364 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2364 = 0.00999999977648258209228515625;
            }
            vec2 _3998 = _2359;
            _3998.y = _3998.y + (((_2508 * _2361) - (_2501 * _2360)) * _2364);
            _3998.x = _3998.x + (((_2501 * _2361) + (_2508 * _2360)) * _2364);
            _2359 = _3998;
        }
        _2358 = _2359;
        break;
    } while(false);
    vec2 _2822;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _2822 = _2358;
    }
    else
    {
        _2822 = vec2(0.0);
    }
    _3915 = _2822;
    vec2 _2834;
    do
    {
        vec2 _2835 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2834 = _2835;
            break;
        }
        bool _2863 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2865 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2836;
        float _2837;
        if (_2865)
        {
            float _2869 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2836 = sin(_2869);
            _2837 = cos(_2869);
        }
        else
        {
            _2836 = 0.0;
            _2837 = 1.0;
        }
        bool _2874 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2838;
        if (_2874)
        {
            if (_2863)
            {
                _2838 = _2865;
            }
            else
            {
                _2838 = false;
            }
            _2838 = !_2838;
        }
        else
        {
            _2838 = false;
        }
        vec2 _2839;
        if (_2838)
        {
            vec2 _2887 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2839 = _2887 - trunc(_2887);
        }
        else
        {
            _2839 = vec2(0.0);
        }
        bool _2892 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2892)
        {
            float _2894 = SceneFrame_1.gFrameTime.x * 4.5;
            _2836 = sin(_2894);
            _2837 = cos(_2894);
        }
        int _2898 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2863)
        {
            if (_2874)
            {
                _2835 += _2839;
            }
            else
            {
                if (_2865)
                {
                    vec2 _2911 = _2835 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2912 = _2911.y;
                    float _2915 = _2911.x;
                    _2835 = vec2(((_2912 * _2836) + (_2837 * _2915)) + SceneMaterial_1.gUvParams.data[2].x, ((_2912 * _2837) - (_2836 * _2915)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3013;
                        do
                        {
                            vec3 _3014 = inPos;
                            bool _3021 = _2898 == 3;
                            if (_3021)
                            {
                                _3014 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3027 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3032 = _3027.z;
                                _3014 = vec3(-_3027.x, -_3027.y, _3032);
                                if (abs(_3032) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4008 = _3014;
                                    _4008.z = 0.001000000047497451305389404296875;
                                    _3014 = _4008;
                                }
                                else
                                {
                                    if (_3014.z > 1.0)
                                    {
                                        vec3 _4006 = _3014;
                                        _4006.z = 1.0;
                                        _3014 = _4006;
                                    }
                                    else
                                    {
                                        if (_3014.z < (-1.0))
                                        {
                                            vec3 _4004 = _3014;
                                            _4004.z = -1.0;
                                            _3014 = _4004;
                                        }
                                    }
                                }
                                vec3 _3054 = _3014;
                                _3054.x = clamp(_3054.x, -1.0, 1.0);
                                _3014 = _3054;
                            }
                            if (_2898 == 0)
                            {
                                if (_3014.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4012 = _3014;
                                    _4012.z = 9.9999997473787516355514526367188e-06;
                                    _3014 = _4012;
                                }
                                float _3092 = abs(_3014.z);
                                _3013 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3014.x) * 0.5) / _3092) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3014.y) * 0.5) / _3092) + 0.5);
                                break;
                            }
                            bool _3109 = _2898 == 1;
                            bool _3015;
                            if (_3109)
                            {
                                _3015 = true;
                            }
                            else
                            {
                                _3015 = _2898 == 2;
                            }
                            if (_3015)
                            {
                                float _3016;
                                if (_3109)
                                {
                                    _3016 = acos(_3014.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3016 = 1.0 - (_3014.z * 0.5);
                                }
                                float _3129 = acos(_3014.x);
                                float _3017;
                                if (_3014.y < 0.0)
                                {
                                    _3017 = 6.28318500518798828125 - _3129;
                                }
                                else
                                {
                                    _3017 = _3129;
                                }
                                _3013 = vec2(_3017 * 0.15915493667125701904296875, _3016);
                                break;
                            }
                            if (_3021)
                            {
                                _3013 = vec2((_3014.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3014.z * 0.25));
                                break;
                            }
                            _3013 = _2835;
                            break;
                        } while(false);
                        _2835 = _3013;
                    }
                }
            }
            _2834 = _2835;
            break;
        }
        if (_2874)
        {
            _2835 += _2839;
        }
        if (_2865)
        {
            vec2 _2945 = _2835 - SceneMaterial_1.gUvParams.data[2].xy;
            float _2946 = _2945.y;
            float _2949 = _2945.x;
            _2835 = vec2(((_2946 * _2836) + (_2837 * _2949)) + SceneMaterial_1.gUvParams.data[2].x, ((_2946 * _2837) - (_2836 * _2949)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _2965 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_2965)
        {
            vec2 _3156;
            do
            {
                vec3 _3157 = inPos;
                bool _3164 = _2898 == 3;
                if (_3164)
                {
                    _3157 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3170 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3175 = _3170.z;
                    _3157 = vec3(-_3170.x, -_3170.y, _3175);
                    if (abs(_3175) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4018 = _3157;
                        _4018.z = 9.9999997473787516355514526367188e-06;
                        _3157 = _4018;
                    }
                    else
                    {
                        if (_3157.z > 1.0)
                        {
                            vec3 _4016 = _3157;
                            _4016.z = 1.0;
                            _3157 = _4016;
                        }
                        else
                        {
                            if (_3157.z < (-1.0))
                            {
                                vec3 _4014 = _3157;
                                _4014.z = -1.0;
                                _3157 = _4014;
                            }
                        }
                    }
                    vec3 _3197 = _3157;
                    _3197.x = clamp(_3197.x, -1.0, 1.0);
                    _3157 = _3197;
                }
                if (_2898 == 0)
                {
                    if (_3157.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4022 = _3157;
                        _4022.z = 9.9999997473787516355514526367188e-06;
                        _3157 = _4022;
                    }
                    float _3235 = abs(_3157.z);
                    _3156 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3157.x) * 0.5) / _3235) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3157.y) * 0.5) / _3235) + 0.5);
                    break;
                }
                bool _3252 = _2898 == 1;
                bool _3158;
                if (_3252)
                {
                    _3158 = true;
                }
                else
                {
                    _3158 = _2898 == 2;
                }
                if (_3158)
                {
                    float _3159;
                    if (_3252)
                    {
                        _3159 = acos(_3157.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3159 = 1.0 - (_3157.z * 0.5);
                    }
                    float _3272 = acos(_3157.x);
                    float _3160;
                    if (_3157.y < 0.0)
                    {
                        _3160 = 6.28318500518798828125 - _3272;
                    }
                    else
                    {
                        _3160 = _3272;
                    }
                    _3156 = vec2(_3160 * 0.15915493667125701904296875, _3159);
                    break;
                }
                if (_3164)
                {
                    _3156 = vec2((_3157.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3157.z * 0.25));
                    break;
                }
                _3156 = _2835;
                break;
            } while(false);
            _2835 = _3156;
        }
        if (_2892)
        {
            float _2977 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2984 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2840;
            if (_2965)
            {
                _2840 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2840 = 0.00999999977648258209228515625;
            }
            vec2 _4024 = _2835;
            _4024.y = _4024.y + (((_2984 * _2837) - (_2977 * _2836)) * _2840);
            _4024.x = _4024.x + (((_2977 * _2837) + (_2984 * _2836)) * _2840);
            _2835 = _4024;
        }
        _2834 = _2835;
        break;
    } while(false);
    vec2 _3298;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3298 = _2834;
    }
    else
    {
        _3298 = vec2(0.0);
    }
    _3916 = _3298;
    vec2 _3310;
    do
    {
        vec2 _3311 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3310 = _3311;
            break;
        }
        bool _3339 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3341 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3312;
        float _3313;
        if (_3341)
        {
            float _3345 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3312 = sin(_3345);
            _3313 = cos(_3345);
        }
        else
        {
            _3312 = 0.0;
            _3313 = 1.0;
        }
        bool _3350 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3314;
        if (_3350)
        {
            if (_3339)
            {
                _3314 = _3341;
            }
            else
            {
                _3314 = false;
            }
            _3314 = !_3314;
        }
        else
        {
            _3314 = false;
        }
        vec2 _3315;
        if (_3314)
        {
            vec2 _3363 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3315 = _3363 - trunc(_3363);
        }
        else
        {
            _3315 = vec2(0.0);
        }
        bool _3368 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3368)
        {
            float _3370 = SceneFrame_1.gFrameTime.x * 4.5;
            _3312 = sin(_3370);
            _3313 = cos(_3370);
        }
        int _3374 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3339)
        {
            if (_3350)
            {
                _3311 += _3315;
            }
            else
            {
                if (_3341)
                {
                    vec2 _3387 = _3311 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3388 = _3387.y;
                    float _3391 = _3387.x;
                    _3311 = vec2(((_3388 * _3312) + (_3313 * _3391)) + SceneMaterial_1.gUvParams.data[3].x, ((_3388 * _3313) - (_3312 * _3391)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3489;
                        do
                        {
                            vec3 _3490 = inPos;
                            bool _3497 = _3374 == 3;
                            if (_3497)
                            {
                                _3490 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3503 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3508 = _3503.z;
                                _3490 = vec3(-_3503.x, -_3503.y, _3508);
                                if (abs(_3508) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4034 = _3490;
                                    _4034.z = 0.001000000047497451305389404296875;
                                    _3490 = _4034;
                                }
                                else
                                {
                                    if (_3490.z > 1.0)
                                    {
                                        vec3 _4032 = _3490;
                                        _4032.z = 1.0;
                                        _3490 = _4032;
                                    }
                                    else
                                    {
                                        if (_3490.z < (-1.0))
                                        {
                                            vec3 _4030 = _3490;
                                            _4030.z = -1.0;
                                            _3490 = _4030;
                                        }
                                    }
                                }
                                vec3 _3530 = _3490;
                                _3530.x = clamp(_3530.x, -1.0, 1.0);
                                _3490 = _3530;
                            }
                            if (_3374 == 0)
                            {
                                if (_3490.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4038 = _3490;
                                    _4038.z = 9.9999997473787516355514526367188e-06;
                                    _3490 = _4038;
                                }
                                float _3568 = abs(_3490.z);
                                _3489 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3490.x) * 0.5) / _3568) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3490.y) * 0.5) / _3568) + 0.5);
                                break;
                            }
                            bool _3585 = _3374 == 1;
                            bool _3491;
                            if (_3585)
                            {
                                _3491 = true;
                            }
                            else
                            {
                                _3491 = _3374 == 2;
                            }
                            if (_3491)
                            {
                                float _3492;
                                if (_3585)
                                {
                                    _3492 = acos(_3490.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3492 = 1.0 - (_3490.z * 0.5);
                                }
                                float _3605 = acos(_3490.x);
                                float _3493;
                                if (_3490.y < 0.0)
                                {
                                    _3493 = 6.28318500518798828125 - _3605;
                                }
                                else
                                {
                                    _3493 = _3605;
                                }
                                _3489 = vec2(_3493 * 0.15915493667125701904296875, _3492);
                                break;
                            }
                            if (_3497)
                            {
                                _3489 = vec2((_3490.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3490.z * 0.25));
                                break;
                            }
                            _3489 = _3311;
                            break;
                        } while(false);
                        _3311 = _3489;
                    }
                }
            }
            _3310 = _3311;
            break;
        }
        if (_3350)
        {
            _3311 += _3315;
        }
        if (_3341)
        {
            vec2 _3421 = _3311 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3422 = _3421.y;
            float _3425 = _3421.x;
            _3311 = vec2(((_3422 * _3312) + (_3313 * _3425)) + SceneMaterial_1.gUvParams.data[3].x, ((_3422 * _3313) - (_3312 * _3425)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3441 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3441)
        {
            vec2 _3632;
            do
            {
                vec3 _3633 = inPos;
                bool _3640 = _3374 == 3;
                if (_3640)
                {
                    _3633 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3646 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3651 = _3646.z;
                    _3633 = vec3(-_3646.x, -_3646.y, _3651);
                    if (abs(_3651) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4044 = _3633;
                        _4044.z = 9.9999997473787516355514526367188e-06;
                        _3633 = _4044;
                    }
                    else
                    {
                        if (_3633.z > 1.0)
                        {
                            vec3 _4042 = _3633;
                            _4042.z = 1.0;
                            _3633 = _4042;
                        }
                        else
                        {
                            if (_3633.z < (-1.0))
                            {
                                vec3 _4040 = _3633;
                                _4040.z = -1.0;
                                _3633 = _4040;
                            }
                        }
                    }
                    vec3 _3673 = _3633;
                    _3673.x = clamp(_3673.x, -1.0, 1.0);
                    _3633 = _3673;
                }
                if (_3374 == 0)
                {
                    if (_3633.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4048 = _3633;
                        _4048.z = 9.9999997473787516355514526367188e-06;
                        _3633 = _4048;
                    }
                    float _3711 = abs(_3633.z);
                    _3632 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3633.x) * 0.5) / _3711) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3633.y) * 0.5) / _3711) + 0.5);
                    break;
                }
                bool _3728 = _3374 == 1;
                bool _3634;
                if (_3728)
                {
                    _3634 = true;
                }
                else
                {
                    _3634 = _3374 == 2;
                }
                if (_3634)
                {
                    float _3635;
                    if (_3728)
                    {
                        _3635 = acos(_3633.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3635 = 1.0 - (_3633.z * 0.5);
                    }
                    float _3748 = acos(_3633.x);
                    float _3636;
                    if (_3633.y < 0.0)
                    {
                        _3636 = 6.28318500518798828125 - _3748;
                    }
                    else
                    {
                        _3636 = _3748;
                    }
                    _3632 = vec2(_3636 * 0.15915493667125701904296875, _3635);
                    break;
                }
                if (_3640)
                {
                    _3632 = vec2((_3633.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3633.z * 0.25));
                    break;
                }
                _3632 = _3311;
                break;
            } while(false);
            _3311 = _3632;
        }
        if (_3368)
        {
            float _3453 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3460 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3316;
            if (_3441)
            {
                _3316 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3316 = 0.00999999977648258209228515625;
            }
            vec2 _4050 = _3311;
            _4050.y = _4050.y + (((_3460 * _3313) - (_3453 * _3312)) * _3316);
            _4050.x = _4050.x + (((_3453 * _3313) + (_3460 * _3312)) * _3316);
            _3311 = _4050;
        }
        _3310 = _3311;
        break;
    } while(false);
    vec2 _3774;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3774 = _3310;
    }
    else
    {
        _3774 = vec2(0.0);
    }
    gl_Position = _3911;
    vDiffuse = _3912;
    vSpecular = _3913;
    vUv0 = _3914;
    vUv1 = _3915;
    vUv2 = _3916;
    vUv3 = _3774;
    vFog = _3918;
    vMotionCur = _3919;
    vMotionPrev = _3920;
    gl_PointSize = 1.0;
}

