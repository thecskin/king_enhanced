#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMesh SCENE_DISCARD=0), не править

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
    vec4 _1477;
    vec4 _1478;
    vec4 _1479;
    vec2 _1480;
    vec2 _1481;
    vec2 _1482;
    float _1484;
    do
    {
        vec2 _1513 = vec2(0.0);
        vec2 _1514 = vec2(0.0);
        vec2 _1515 = vec2(0.0);
        float _1517 = 1.0;
        vec4 _772 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _777 = _772 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1510 = vec4(_777.x, _777.y * rhi.flipY, (2.0 * _777.z) - _777.w, _777.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1517 = clamp((SceneEnvironment_1.gFogRange.y - abs(_772.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1511;
        vec4 _1512;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1511 = vec4(1.0);
            _1512 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _806 = _1511;
                vec3 _811 = _806.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1587 = _806;
                _1587.x = _811.x;
                _1587.y = _811.y;
                _1587.z = _811.z;
                _1511 = _1587;
            }
            _1477 = _1510;
            _1478 = _1511;
            _1479 = _1512;
            _1480 = _1513;
            _1481 = _1514;
            _1482 = _1515;
            _1484 = _1517;
            break;
        }
        vec3 _747;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _747 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _747 = vec3(0.0);
        }
        vec4 _1247;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1247 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1247 = vec4(0.0);
                break;
            }
            _1247 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1260;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1260 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1260 = vec4(0.0);
                break;
            }
            _1260 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1273;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1273 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1273 = vec4(0.0);
                break;
            }
            _1273 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1286;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1286 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1286 = vec4(0.0);
                break;
            }
            _1286 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _751 = 0;
        vec3 _748 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _749 = vec3(0.0);
        vec3 _750 = vec3(0.0);
        vec3 _871 = _772.xyz;
        float _752;
        bool _753;
        vec3 _754;
        float _755;
        for (;;)
        {
            if (!(_751 < 8))
            {
                break;
            }
            if (_751 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _890 = _751;
            int _896 = int(SceneEnvironment_1.gLights.data[_890].attenuation.w);
            if (_896 == 3)
            {
                _754 = -normalize((vec4(SceneEnvironment_1.gLights.data[_890].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
                _755 = 1.0;
            }
            else
            {
                vec3 _906 = (vec4(SceneEnvironment_1.gLights.data[_890].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz - _871;
                float _908 = max(length(_906), 9.9999999747524270787835121154785e-07);
                vec3 _910 = _906 / vec3(_908);
                if (_908 > SceneEnvironment_1.gLights.data[_890].position.w)
                {
                    _752 = 0.0;
                }
                else
                {
                    _752 = 1.0 / max((SceneEnvironment_1.gLights.data[_890].attenuation.x + (SceneEnvironment_1.gLights.data[_890].attenuation.y * _908)) + ((SceneEnvironment_1.gLights.data[_890].attenuation.z * _908) * _908), 9.9999999747524270787835121154785e-07);
                }
                if (_896 == 2)
                {
                    float _939 = dot(-_910, normalize((vec4(SceneEnvironment_1.gLights.data[_890].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz));
                    if (_939 <= SceneEnvironment_1.gLights.data[_890].spot.y)
                    {
                        _755 = 0.0;
                    }
                    else
                    {
                        if (_939 < SceneEnvironment_1.gLights.data[_890].spot.x)
                        {
                            _755 = _752 * pow(max((_939 - SceneEnvironment_1.gLights.data[_890].spot.y) / max(SceneEnvironment_1.gLights.data[_890].spot.x - SceneEnvironment_1.gLights.data[_890].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_890].direction.w);
                        }
                        else
                        {
                            _755 = _752;
                        }
                    }
                }
                else
                {
                    _755 = _752;
                }
                _754 = _910;
            }
            float _976 = max(dot(_747, _754), 0.0);
            if (_54)
            {
                _753 = _976 > 0.0;
            }
            else
            {
                _753 = false;
            }
            if (_753)
            {
                _750 += ((SceneEnvironment_1.gLights.data[_890].specular.xyz * pow(max(dot(_747, normalize(_754 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _755);
            }
            _751++;
            _748 += (SceneEnvironment_1.gLights.data[_890].ambient.xyz * _755);
            _749 += ((SceneEnvironment_1.gLights.data[_890].diffuse.xyz * _976) * _755);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _753 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _753 = false;
        }
        if (_753)
        {
            vec3 _1398 = clamp((_1273.xyz + (_1260.xyz * _748)) + (_1247.xyz * _749), vec3(0.0), vec3(1.0));
            vec4 _1598 = _1511;
            _1598.x = _1398.x;
            _1598.y = _1398.y;
            _1598.z = _1398.z;
            _1511 = _1598;
        }
        else
        {
            vec3 _1046 = min(clamp(((_1273.xyz + (_1260.xyz * _748)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1247.xyz * _749), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1592 = _1511;
            _1592.x = _1046.x;
            _1592.y = _1046.y;
            _1592.z = _1046.z;
            _1511 = _1592;
        }
        vec4 _1604 = _1511;
        _1604.w = _1247.w;
        _1511 = _1604;
        if (fade >= 0)
        {
            _753 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _753 = false;
        }
        if (_753)
        {
            float _1079 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1079 > 0.9900000095367431640625)
            {
                _752 = 1.0;
            }
            else
            {
                _752 = _1079;
            }
            vec4 _1606 = _1511;
            _1606.w = _752;
            _1511 = _1606;
        }
        vec4 _1089 = vec4(clamp(_1286.xyz * _750, vec3(0.0), vec3(1.0)), 0.0);
        _1512 = _1089;
        _1477 = _1510;
        _1478 = _1511;
        _1479 = _1089;
        _1480 = _1513;
        _1481 = _1514;
        _1482 = _1515;
        _1484 = _1517;
        break;
    } while(false);
    vec4 _1561 = _1477;
    vec4 _1562 = _1478;
    vec4 _1563 = _1479;
    vec2 _1564 = _1480;
    vec2 _1565 = _1481;
    vec2 _1566 = _1482;
    float _1568 = _1484;
    vec2 _1411;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1411 = inUv0;
    }
    else
    {
        _1411 = vec2(0.0);
    }
    _1564 = _1411;
    vec2 _1422;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1422 = inUv1;
    }
    else
    {
        _1422 = vec2(0.0);
    }
    _1565 = _1422;
    vec2 _1433;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1433 = inUv2;
    }
    else
    {
        _1433 = vec2(0.0);
    }
    _1566 = _1433;
    vec2 _1444;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1444 = inUv3;
    }
    else
    {
        _1444 = vec2(0.0);
    }
    gl_Position = _1561;
    vDiffuse = _1562;
    vSpecular = _1563;
    vUv0 = _1564;
    vUv1 = _1565;
    vUv2 = _1566;
    vUv3 = _1444;
    vFog = _1568;
    gl_PointSize = 1.0;
}

