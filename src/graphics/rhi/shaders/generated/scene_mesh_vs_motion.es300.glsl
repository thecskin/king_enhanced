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
    vec4 _1677;
    vec4 _1678;
    vec4 _1679;
    vec2 _1680;
    vec2 _1681;
    vec2 _1682;
    float _1684;
    vec4 _1685;
    vec4 _1686;
    do
    {
        vec2 _1721 = vec2(0.0);
        vec2 _1722 = vec2(0.0);
        vec2 _1723 = vec2(0.0);
        float _1725 = 1.0;
        vec4 _878 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _882 = _878 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1718 = vec4(_882.x, _882.y * rhi.flipY, (2.0 * _882.z) - _882.w, _882.w);
        vec4 _1726 = vec4(_882.xy - (SceneView_1.gViewMotion.xy * _882.w), _882.zw);
        vec4 _1727 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1725 = clamp((SceneEnvironment_1.gFogRange.y - abs(_878.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1719;
        vec4 _1720;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1719 = vec4(1.0);
            _1720 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _916 = _1719;
                vec3 _921 = _916.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1813 = _916;
                _1813.x = _921.x;
                _1813.y = _921.y;
                _1813.z = _921.z;
                _1719 = _1813;
            }
            _1677 = _1718;
            _1678 = _1719;
            _1679 = _1720;
            _1680 = _1721;
            _1681 = _1722;
            _1682 = _1723;
            _1684 = _1725;
            _1685 = _1726;
            _1686 = _1727;
            break;
        }
        vec3 _852;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _852 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _852 = vec3(0.0);
        }
        vec4 _1475;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1475 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1475 = vec4(0.0);
                break;
            }
            _1475 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1488;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1488 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1488 = vec4(0.0);
                break;
            }
            _1488 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1501;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1501 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1501 = vec4(0.0);
                break;
            }
            _1501 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1514;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1514 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1514 = vec4(0.0);
                break;
            }
            _1514 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _856 = 0;
        vec3 _853 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _854 = vec3(0.0);
        vec3 _855 = vec3(0.0);
        vec3 _984 = _878.xyz;
        vec3 _857;
        float _858;
        bool _859;
        vec3 _860;
        float _861;
        for (;;)
        {
            if (!(_856 < 8))
            {
                break;
            }
            if (_856 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1000 = _856;
            int _1006 = int(SceneEnvironment_1.gLights.data[_1000].attenuation.w);
            bool _1009 = SceneEnvironment_1.gLights.data[_1000].spot.z != 0.0;
            if (_1009)
            {
                _857 = SceneEnvironment_1.gLights.data[_1000].direction.xyz;
            }
            else
            {
                _857 = (vec4(SceneEnvironment_1.gLights.data[_1000].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1006 == 3)
            {
                _860 = -normalize(_857);
                _861 = 1.0;
            }
            else
            {
                if (_1009)
                {
                    _860 = SceneEnvironment_1.gLights.data[_1000].position.xyz;
                }
                else
                {
                    _860 = (vec4(SceneEnvironment_1.gLights.data[_1000].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1037 = _860 - _984;
                float _1039 = max(length(_1037), 9.9999999747524270787835121154785e-07);
                vec3 _1041 = _1037 / vec3(_1039);
                if (_1039 > SceneEnvironment_1.gLights.data[_1000].position.w)
                {
                    _858 = 0.0;
                }
                else
                {
                    _858 = 1.0 / max((SceneEnvironment_1.gLights.data[_1000].attenuation.x + (SceneEnvironment_1.gLights.data[_1000].attenuation.y * _1039)) + ((SceneEnvironment_1.gLights.data[_1000].attenuation.z * _1039) * _1039), 9.9999999747524270787835121154785e-07);
                }
                if (_1006 == 2)
                {
                    float _1065 = dot(-_1041, normalize(_857));
                    if (_1065 <= SceneEnvironment_1.gLights.data[_1000].spot.y)
                    {
                        _861 = 0.0;
                    }
                    else
                    {
                        if (_1065 < SceneEnvironment_1.gLights.data[_1000].spot.x)
                        {
                            _861 = _858 * pow(max((_1065 - SceneEnvironment_1.gLights.data[_1000].spot.y) / max(SceneEnvironment_1.gLights.data[_1000].spot.x - SceneEnvironment_1.gLights.data[_1000].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1000].direction.w);
                        }
                        else
                        {
                            _861 = _858;
                        }
                    }
                }
                else
                {
                    _861 = _858;
                }
                _860 = _1041;
            }
            float _1096 = max(dot(_852, _860), 0.0);
            if (_54)
            {
                _859 = _1096 > 0.0;
            }
            else
            {
                _859 = false;
            }
            if (_859)
            {
                _855 += ((SceneEnvironment_1.gLights.data[_1000].specular.xyz * pow(max(dot(_852, normalize(_860 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _861);
            }
            _856++;
            _853 += (SceneEnvironment_1.gLights.data[_1000].ambient.xyz * _861);
            _854 += ((SceneEnvironment_1.gLights.data[_1000].diffuse.xyz * _1096) * _861);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _859 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _859 = false;
        }
        if (_859)
        {
            vec3 _1598 = clamp((_1501.xyz + (_1488.xyz * _853)) + (_1475.xyz * _854), vec3(0.0), vec3(1.0));
            vec4 _1824 = _1719;
            _1824.x = _1598.x;
            _1824.y = _1598.y;
            _1824.z = _1598.z;
            _1719 = _1824;
        }
        else
        {
            vec3 _1166 = min(clamp(((_1501.xyz + (_1488.xyz * _853)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1475.xyz * _854), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1818 = _1719;
            _1818.x = _1166.x;
            _1818.y = _1166.y;
            _1818.z = _1166.z;
            _1719 = _1818;
        }
        vec4 _1830 = _1719;
        _1830.w = _1475.w;
        _1719 = _1830;
        if (fade >= 0)
        {
            _859 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _859 = false;
        }
        if (_859)
        {
            float _1199 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1199 > 0.9900000095367431640625)
            {
                _858 = 1.0;
            }
            else
            {
                _858 = _1199;
            }
            vec4 _1832 = _1719;
            _1832.w = _858;
            _1719 = _1832;
        }
        vec3 _1601 = clamp(_1514.xyz * _855, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.z != 0.0)
        {
            _859 = true;
        }
        else
        {
            _859 = SceneEnvironment_1.gCabDimming.x != 0.0;
        }
        if (_859)
        {
            _859 = true;
        }
        else
        {
            _859 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_859)
        {
            _857 = min(_1601, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _1719.xyz, vec3(0.0)));
        }
        else
        {
            _857 = _1601;
        }
        vec4 _1239 = vec4(_857, 0.0);
        _1720 = _1239;
        _1677 = _1718;
        _1678 = _1719;
        _1679 = _1239;
        _1680 = _1721;
        _1681 = _1722;
        _1682 = _1723;
        _1684 = _1725;
        _1685 = _1726;
        _1686 = _1727;
        break;
    } while(false);
    vec4 _1781 = _1677;
    vec4 _1782 = _1678;
    vec4 _1783 = _1679;
    vec2 _1784 = _1680;
    vec2 _1785 = _1681;
    vec2 _1786 = _1682;
    float _1788 = _1684;
    vec4 _1789 = _1685;
    vec4 _1790 = _1686;
    vec2 _1611;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1611 = inUv0;
    }
    else
    {
        _1611 = vec2(0.0);
    }
    _1784 = _1611;
    vec2 _1622;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1622 = inUv1;
    }
    else
    {
        _1622 = vec2(0.0);
    }
    _1785 = _1622;
    vec2 _1633;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1633 = inUv2;
    }
    else
    {
        _1633 = vec2(0.0);
    }
    _1786 = _1633;
    vec2 _1644;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1644 = inUv3;
    }
    else
    {
        _1644 = vec2(0.0);
    }
    gl_Position = _1781;
    vDiffuse = _1782;
    vSpecular = _1783;
    vUv0 = _1784;
    vUv1 = _1785;
    vUv2 = _1786;
    vUv3 = _1644;
    vFog = _1788;
    vMotionCur = _1789;
    vMotionPrev = _1790;
    gl_PointSize = 1.0;
}

