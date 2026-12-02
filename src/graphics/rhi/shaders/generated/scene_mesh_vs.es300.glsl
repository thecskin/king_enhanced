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
    vec4 gDialTint;
    vec4 gDialParams;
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
    vec4 _1537;
    vec4 _1538;
    vec4 _1539;
    vec2 _1540;
    vec2 _1541;
    vec2 _1542;
    float _1544;
    do
    {
        vec2 _1573 = vec2(0.0);
        vec2 _1574 = vec2(0.0);
        vec2 _1575 = vec2(0.0);
        float _1577 = 1.0;
        vec4 _827 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _831 = _827 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1570 = vec4(_831.x, _831.y * rhi.flipY, (2.0 * _831.z) - _831.w, _831.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1577 = clamp((SceneEnvironment_1.gFogRange.y - abs(_827.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1571;
        vec4 _1572;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1571 = vec4(1.0);
            _1572 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _861 = _1571;
                vec3 _866 = _861.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1647 = _861;
                _1647.x = _866.x;
                _1647.y = _866.y;
                _1647.z = _866.z;
                _1571 = _1647;
            }
            _1537 = _1570;
            _1538 = _1571;
            _1539 = _1572;
            _1540 = _1573;
            _1541 = _1574;
            _1542 = _1575;
            _1544 = _1577;
            break;
        }
        vec3 _801;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _801 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _801 = vec3(0.0);
        }
        vec4 _1335;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1335 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1335 = vec4(0.0);
                break;
            }
            _1335 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1348;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1348 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1348 = vec4(0.0);
                break;
            }
            _1348 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1361;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1361 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1361 = vec4(0.0);
                break;
            }
            _1361 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1374;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1374 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1374 = vec4(0.0);
                break;
            }
            _1374 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _805 = 0;
        vec3 _802 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _803 = vec3(0.0);
        vec3 _804 = vec3(0.0);
        vec3 _929 = _827.xyz;
        vec3 _806;
        float _807;
        bool _808;
        vec3 _809;
        float _810;
        for (;;)
        {
            if (!(_805 < 8))
            {
                break;
            }
            if (_805 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _945 = _805;
            int _951 = int(SceneEnvironment_1.gLights.data[_945].attenuation.w);
            bool _954 = SceneEnvironment_1.gLights.data[_945].spot.z != 0.0;
            if (_954)
            {
                _806 = SceneEnvironment_1.gLights.data[_945].direction.xyz;
            }
            else
            {
                _806 = (vec4(SceneEnvironment_1.gLights.data[_945].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_951 == 3)
            {
                _809 = -normalize(_806);
                _810 = 1.0;
            }
            else
            {
                if (_954)
                {
                    _809 = SceneEnvironment_1.gLights.data[_945].position.xyz;
                }
                else
                {
                    _809 = (vec4(SceneEnvironment_1.gLights.data[_945].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _982 = _809 - _929;
                float _984 = max(length(_982), 9.9999999747524270787835121154785e-07);
                vec3 _986 = _982 / vec3(_984);
                if (_984 > SceneEnvironment_1.gLights.data[_945].position.w)
                {
                    _807 = 0.0;
                }
                else
                {
                    _807 = 1.0 / max((SceneEnvironment_1.gLights.data[_945].attenuation.x + (SceneEnvironment_1.gLights.data[_945].attenuation.y * _984)) + ((SceneEnvironment_1.gLights.data[_945].attenuation.z * _984) * _984), 9.9999999747524270787835121154785e-07);
                }
                if (_951 == 2)
                {
                    float _1010 = dot(-_986, normalize(_806));
                    if (_1010 <= SceneEnvironment_1.gLights.data[_945].spot.y)
                    {
                        _810 = 0.0;
                    }
                    else
                    {
                        if (_1010 < SceneEnvironment_1.gLights.data[_945].spot.x)
                        {
                            _810 = _807 * pow(max((_1010 - SceneEnvironment_1.gLights.data[_945].spot.y) / max(SceneEnvironment_1.gLights.data[_945].spot.x - SceneEnvironment_1.gLights.data[_945].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_945].direction.w);
                        }
                        else
                        {
                            _810 = _807;
                        }
                    }
                }
                else
                {
                    _810 = _807;
                }
                _809 = _986;
            }
            float _1041 = max(dot(_801, _809), 0.0);
            if (_54)
            {
                _808 = _1041 > 0.0;
            }
            else
            {
                _808 = false;
            }
            if (_808)
            {
                _804 += ((SceneEnvironment_1.gLights.data[_945].specular.xyz * pow(max(dot(_801, normalize(_809 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _810);
            }
            _805++;
            _802 += (SceneEnvironment_1.gLights.data[_945].ambient.xyz * _810);
            _803 += ((SceneEnvironment_1.gLights.data[_945].diffuse.xyz * _1041) * _810);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _808 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _808 = false;
        }
        if (_808)
        {
            vec3 _1458 = clamp((_1361.xyz + (_1348.xyz * _802)) + (_1335.xyz * _803), vec3(0.0), vec3(1.0));
            vec4 _1658 = _1571;
            _1658.x = _1458.x;
            _1658.y = _1458.y;
            _1658.z = _1458.z;
            _1571 = _1658;
        }
        else
        {
            vec3 _1111 = min(clamp(((_1361.xyz + (_1348.xyz * _802)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1335.xyz * _803), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1652 = _1571;
            _1652.x = _1111.x;
            _1652.y = _1111.y;
            _1652.z = _1111.z;
            _1571 = _1652;
        }
        vec4 _1664 = _1571;
        _1664.w = _1335.w;
        _1571 = _1664;
        if (fade >= 0)
        {
            _808 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _808 = false;
        }
        if (_808)
        {
            float _1144 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1144 > 0.9900000095367431640625)
            {
                _807 = 1.0;
            }
            else
            {
                _807 = _1144;
            }
            vec4 _1666 = _1571;
            _1666.w = _807;
            _1571 = _1666;
        }
        vec3 _1461 = clamp(_1374.xyz * _804, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _808 = true;
        }
        else
        {
            _808 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_808)
        {
            _806 = min(_1461, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _1571.xyz, vec3(0.0)));
        }
        else
        {
            _806 = _1461;
        }
        vec4 _1177 = vec4(_806, 0.0);
        _1572 = _1177;
        _1537 = _1570;
        _1538 = _1571;
        _1539 = _1177;
        _1540 = _1573;
        _1541 = _1574;
        _1542 = _1575;
        _1544 = _1577;
        break;
    } while(false);
    vec4 _1621 = _1537;
    vec4 _1622 = _1538;
    vec4 _1623 = _1539;
    vec2 _1624 = _1540;
    vec2 _1625 = _1541;
    vec2 _1626 = _1542;
    float _1628 = _1544;
    vec2 _1471;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1471 = inUv0;
    }
    else
    {
        _1471 = vec2(0.0);
    }
    _1624 = _1471;
    vec2 _1482;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1482 = inUv1;
    }
    else
    {
        _1482 = vec2(0.0);
    }
    _1625 = _1482;
    vec2 _1493;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1493 = inUv2;
    }
    else
    {
        _1493 = vec2(0.0);
    }
    _1626 = _1493;
    vec2 _1504;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1504 = inUv3;
    }
    else
    {
        _1504 = vec2(0.0);
    }
    gl_Position = _1621;
    vDiffuse = _1622;
    vSpecular = _1623;
    vUv0 = _1624;
    vUv1 = _1625;
    vUv2 = _1626;
    vUv3 = _1504;
    vFog = _1628;
    gl_PointSize = 1.0;
}

