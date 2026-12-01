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
    vec4 _1539;
    vec4 _1540;
    vec4 _1541;
    vec2 _1542;
    vec2 _1543;
    vec2 _1544;
    float _1546;
    do
    {
        vec2 _1575 = vec2(0.0);
        vec2 _1576 = vec2(0.0);
        vec2 _1577 = vec2(0.0);
        float _1579 = 1.0;
        vec4 _829 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _833 = _829 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1572 = vec4(_833.x, _833.y * rhi.flipY, (2.0 * _833.z) - _833.w, _833.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1579 = clamp((SceneEnvironment_1.gFogRange.y - abs(_829.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1573;
        vec4 _1574;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1573 = vec4(1.0);
            _1574 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _863 = _1573;
                vec3 _868 = _863.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1649 = _863;
                _1649.x = _868.x;
                _1649.y = _868.y;
                _1649.z = _868.z;
                _1573 = _1649;
            }
            _1539 = _1572;
            _1540 = _1573;
            _1541 = _1574;
            _1542 = _1575;
            _1543 = _1576;
            _1544 = _1577;
            _1546 = _1579;
            break;
        }
        vec3 _803;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _803 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _803 = vec3(0.0);
        }
        vec4 _1337;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1337 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1337 = vec4(0.0);
                break;
            }
            _1337 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1350;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1350 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1350 = vec4(0.0);
                break;
            }
            _1350 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1363;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1363 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1363 = vec4(0.0);
                break;
            }
            _1363 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1376;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1376 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1376 = vec4(0.0);
                break;
            }
            _1376 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _807 = 0;
        vec3 _804 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _805 = vec3(0.0);
        vec3 _806 = vec3(0.0);
        vec3 _931 = _829.xyz;
        vec3 _808;
        float _809;
        bool _810;
        vec3 _811;
        float _812;
        for (;;)
        {
            if (!(_807 < 8))
            {
                break;
            }
            if (_807 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _947 = _807;
            int _953 = int(SceneEnvironment_1.gLights.data[_947].attenuation.w);
            bool _956 = SceneEnvironment_1.gLights.data[_947].spot.z != 0.0;
            if (_956)
            {
                _808 = SceneEnvironment_1.gLights.data[_947].direction.xyz;
            }
            else
            {
                _808 = (vec4(SceneEnvironment_1.gLights.data[_947].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_953 == 3)
            {
                _811 = -normalize(_808);
                _812 = 1.0;
            }
            else
            {
                if (_956)
                {
                    _811 = SceneEnvironment_1.gLights.data[_947].position.xyz;
                }
                else
                {
                    _811 = (vec4(SceneEnvironment_1.gLights.data[_947].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _984 = _811 - _931;
                float _986 = max(length(_984), 9.9999999747524270787835121154785e-07);
                vec3 _988 = _984 / vec3(_986);
                if (_986 > SceneEnvironment_1.gLights.data[_947].position.w)
                {
                    _809 = 0.0;
                }
                else
                {
                    _809 = 1.0 / max((SceneEnvironment_1.gLights.data[_947].attenuation.x + (SceneEnvironment_1.gLights.data[_947].attenuation.y * _986)) + ((SceneEnvironment_1.gLights.data[_947].attenuation.z * _986) * _986), 9.9999999747524270787835121154785e-07);
                }
                if (_953 == 2)
                {
                    float _1012 = dot(-_988, normalize(_808));
                    if (_1012 <= SceneEnvironment_1.gLights.data[_947].spot.y)
                    {
                        _812 = 0.0;
                    }
                    else
                    {
                        if (_1012 < SceneEnvironment_1.gLights.data[_947].spot.x)
                        {
                            _812 = _809 * pow(max((_1012 - SceneEnvironment_1.gLights.data[_947].spot.y) / max(SceneEnvironment_1.gLights.data[_947].spot.x - SceneEnvironment_1.gLights.data[_947].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_947].direction.w);
                        }
                        else
                        {
                            _812 = _809;
                        }
                    }
                }
                else
                {
                    _812 = _809;
                }
                _811 = _988;
            }
            float _1043 = max(dot(_803, _811), 0.0);
            if (_54)
            {
                _810 = _1043 > 0.0;
            }
            else
            {
                _810 = false;
            }
            if (_810)
            {
                _806 += ((SceneEnvironment_1.gLights.data[_947].specular.xyz * pow(max(dot(_803, normalize(_811 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _812);
            }
            _807++;
            _804 += (SceneEnvironment_1.gLights.data[_947].ambient.xyz * _812);
            _805 += ((SceneEnvironment_1.gLights.data[_947].diffuse.xyz * _1043) * _812);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _810 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _810 = false;
        }
        if (_810)
        {
            vec3 _1460 = clamp((_1363.xyz + (_1350.xyz * _804)) + (_1337.xyz * _805), vec3(0.0), vec3(1.0));
            vec4 _1660 = _1573;
            _1660.x = _1460.x;
            _1660.y = _1460.y;
            _1660.z = _1460.z;
            _1573 = _1660;
        }
        else
        {
            vec3 _1113 = min(clamp(((_1363.xyz + (_1350.xyz * _804)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1337.xyz * _805), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1654 = _1573;
            _1654.x = _1113.x;
            _1654.y = _1113.y;
            _1654.z = _1113.z;
            _1573 = _1654;
        }
        vec4 _1666 = _1573;
        _1666.w = _1337.w;
        _1573 = _1666;
        if (fade >= 0)
        {
            _810 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _810 = false;
        }
        if (_810)
        {
            float _1146 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1146 > 0.9900000095367431640625)
            {
                _809 = 1.0;
            }
            else
            {
                _809 = _1146;
            }
            vec4 _1668 = _1573;
            _1668.w = _809;
            _1573 = _1668;
        }
        vec3 _1463 = clamp(_1376.xyz * _806, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _810 = true;
        }
        else
        {
            _810 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_810)
        {
            _808 = min(_1463, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _1573.xyz, vec3(0.0)));
        }
        else
        {
            _808 = _1463;
        }
        vec4 _1179 = vec4(_808, 0.0);
        _1574 = _1179;
        _1539 = _1572;
        _1540 = _1573;
        _1541 = _1179;
        _1542 = _1575;
        _1543 = _1576;
        _1544 = _1577;
        _1546 = _1579;
        break;
    } while(false);
    vec4 _1623 = _1539;
    vec4 _1624 = _1540;
    vec4 _1625 = _1541;
    vec2 _1626 = _1542;
    vec2 _1627 = _1543;
    vec2 _1628 = _1544;
    float _1630 = _1546;
    vec2 _1473;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1473 = inUv0;
    }
    else
    {
        _1473 = vec2(0.0);
    }
    _1626 = _1473;
    vec2 _1484;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1484 = inUv1;
    }
    else
    {
        _1484 = vec2(0.0);
    }
    _1627 = _1484;
    vec2 _1495;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1495 = inUv2;
    }
    else
    {
        _1495 = vec2(0.0);
    }
    _1628 = _1495;
    vec2 _1506;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1506 = inUv3;
    }
    else
    {
        _1506 = vec2(0.0);
    }
    gl_Position = _1623;
    vDiffuse = _1624;
    vSpecular = _1625;
    vUv0 = _1626;
    vUv1 = _1627;
    vUv2 = _1628;
    vUv3 = _1506;
    vFog = _1630;
    gl_PointSize = 1.0;
}

