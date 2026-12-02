#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMesh SCENE_DISCARD=0 SCENE_MOTION=1), не править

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
    vec4 _1658;
    vec4 _1659;
    vec4 _1660;
    vec2 _1661;
    vec2 _1662;
    vec2 _1663;
    float _1665;
    vec4 _1666;
    vec4 _1667;
    do
    {
        vec2 _1702 = vec2(0.0);
        vec2 _1703 = vec2(0.0);
        vec2 _1704 = vec2(0.0);
        float _1706 = 1.0;
        vec4 _866 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _870 = _866 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1699 = vec4(_870.x, _870.y * rhi.flipY, (2.0 * _870.z) - _870.w, _870.w);
        vec4 _1707 = vec4(_870.xy - (SceneView_1.gViewMotion.xy * _870.w), _870.zw);
        vec4 _1708 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1706 = clamp((SceneEnvironment_1.gFogRange.y - abs(_866.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1700;
        vec4 _1701;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1700 = vec4(1.0);
            _1701 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _904 = _1700;
                vec3 _909 = _904.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1794 = _904;
                _1794.x = _909.x;
                _1794.y = _909.y;
                _1794.z = _909.z;
                _1700 = _1794;
            }
            _1658 = _1699;
            _1659 = _1700;
            _1660 = _1701;
            _1661 = _1702;
            _1662 = _1703;
            _1663 = _1704;
            _1665 = _1706;
            _1666 = _1707;
            _1667 = _1708;
            break;
        }
        vec3 _840;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _840 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _840 = vec3(0.0);
        }
        vec4 _1456;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1456 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1456 = vec4(0.0);
                break;
            }
            _1456 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1469;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1469 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1469 = vec4(0.0);
                break;
            }
            _1469 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1482;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1482 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1482 = vec4(0.0);
                break;
            }
            _1482 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1495;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1495 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1495 = vec4(0.0);
                break;
            }
            _1495 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _844 = 0;
        vec3 _841 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _842 = vec3(0.0);
        vec3 _843 = vec3(0.0);
        vec3 _972 = _866.xyz;
        vec3 _845;
        float _846;
        bool _847;
        vec3 _848;
        float _849;
        for (;;)
        {
            if (!(_844 < 8))
            {
                break;
            }
            if (_844 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _988 = _844;
            int _994 = int(SceneEnvironment_1.gLights.data[_988].attenuation.w);
            bool _997 = SceneEnvironment_1.gLights.data[_988].spot.z != 0.0;
            if (_997)
            {
                _845 = SceneEnvironment_1.gLights.data[_988].direction.xyz;
            }
            else
            {
                _845 = (vec4(SceneEnvironment_1.gLights.data[_988].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_994 == 3)
            {
                _848 = -normalize(_845);
                _849 = 1.0;
            }
            else
            {
                if (_997)
                {
                    _848 = SceneEnvironment_1.gLights.data[_988].position.xyz;
                }
                else
                {
                    _848 = (vec4(SceneEnvironment_1.gLights.data[_988].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1025 = _848 - _972;
                float _1027 = max(length(_1025), 9.9999999747524270787835121154785e-07);
                vec3 _1029 = _1025 / vec3(_1027);
                if (_1027 > SceneEnvironment_1.gLights.data[_988].position.w)
                {
                    _846 = 0.0;
                }
                else
                {
                    _846 = 1.0 / max((SceneEnvironment_1.gLights.data[_988].attenuation.x + (SceneEnvironment_1.gLights.data[_988].attenuation.y * _1027)) + ((SceneEnvironment_1.gLights.data[_988].attenuation.z * _1027) * _1027), 9.9999999747524270787835121154785e-07);
                }
                if (_994 == 2)
                {
                    float _1053 = dot(-_1029, normalize(_845));
                    if (_1053 <= SceneEnvironment_1.gLights.data[_988].spot.y)
                    {
                        _849 = 0.0;
                    }
                    else
                    {
                        if (_1053 < SceneEnvironment_1.gLights.data[_988].spot.x)
                        {
                            _849 = _846 * pow(max((_1053 - SceneEnvironment_1.gLights.data[_988].spot.y) / max(SceneEnvironment_1.gLights.data[_988].spot.x - SceneEnvironment_1.gLights.data[_988].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_988].direction.w);
                        }
                        else
                        {
                            _849 = _846;
                        }
                    }
                }
                else
                {
                    _849 = _846;
                }
                _848 = _1029;
            }
            float _1084 = max(dot(_840, _848), 0.0);
            if (_54)
            {
                _847 = _1084 > 0.0;
            }
            else
            {
                _847 = false;
            }
            if (_847)
            {
                _843 += ((SceneEnvironment_1.gLights.data[_988].specular.xyz * pow(max(dot(_840, normalize(_848 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _849);
            }
            _844++;
            _841 += (SceneEnvironment_1.gLights.data[_988].ambient.xyz * _849);
            _842 += ((SceneEnvironment_1.gLights.data[_988].diffuse.xyz * _1084) * _849);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _847 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _847 = false;
        }
        if (_847)
        {
            vec3 _1579 = clamp((_1482.xyz + (_1469.xyz * _841)) + (_1456.xyz * _842), vec3(0.0), vec3(1.0));
            vec4 _1805 = _1700;
            _1805.x = _1579.x;
            _1805.y = _1579.y;
            _1805.z = _1579.z;
            _1700 = _1805;
        }
        else
        {
            vec3 _1154 = min(clamp(((_1482.xyz + (_1469.xyz * _841)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1456.xyz * _842), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1799 = _1700;
            _1799.x = _1154.x;
            _1799.y = _1154.y;
            _1799.z = _1154.z;
            _1700 = _1799;
        }
        vec4 _1811 = _1700;
        _1811.w = _1456.w;
        _1700 = _1811;
        if (fade >= 0)
        {
            _847 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _847 = false;
        }
        if (_847)
        {
            float _1187 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1187 > 0.9900000095367431640625)
            {
                _846 = 1.0;
            }
            else
            {
                _846 = _1187;
            }
            vec4 _1813 = _1700;
            _1813.w = _846;
            _1700 = _1813;
        }
        vec3 _1582 = clamp(_1495.xyz * _843, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _847 = true;
        }
        else
        {
            _847 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_847)
        {
            _845 = min(_1582, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _1700.xyz, vec3(0.0)));
        }
        else
        {
            _845 = _1582;
        }
        vec4 _1220 = vec4(_845, 0.0);
        _1701 = _1220;
        _1658 = _1699;
        _1659 = _1700;
        _1660 = _1220;
        _1661 = _1702;
        _1662 = _1703;
        _1663 = _1704;
        _1665 = _1706;
        _1666 = _1707;
        _1667 = _1708;
        break;
    } while(false);
    vec4 _1762 = _1658;
    vec4 _1763 = _1659;
    vec4 _1764 = _1660;
    vec2 _1765 = _1661;
    vec2 _1766 = _1662;
    vec2 _1767 = _1663;
    float _1769 = _1665;
    vec4 _1770 = _1666;
    vec4 _1771 = _1667;
    vec2 _1592;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1592 = inUv0;
    }
    else
    {
        _1592 = vec2(0.0);
    }
    _1765 = _1592;
    vec2 _1603;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1603 = inUv1;
    }
    else
    {
        _1603 = vec2(0.0);
    }
    _1766 = _1603;
    vec2 _1614;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1614 = inUv2;
    }
    else
    {
        _1614 = vec2(0.0);
    }
    _1767 = _1614;
    vec2 _1625;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1625 = inUv3;
    }
    else
    {
        _1625 = vec2(0.0);
    }
    gl_Position = _1762;
    vDiffuse = _1763;
    vSpecular = _1764;
    vUv0 = _1765;
    vUv1 = _1766;
    vUv2 = _1767;
    vUv3 = _1625;
    vFog = _1769;
    vMotionCur = _1770;
    vMotionPrev = _1771;
    gl_PointSize = 1.0;
}

