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
    vec4 _1660;
    vec4 _1661;
    vec4 _1662;
    vec2 _1663;
    vec2 _1664;
    vec2 _1665;
    float _1667;
    vec4 _1668;
    vec4 _1669;
    do
    {
        vec2 _1704 = vec2(0.0);
        vec2 _1705 = vec2(0.0);
        vec2 _1706 = vec2(0.0);
        float _1708 = 1.0;
        vec4 _868 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _872 = _868 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1701 = vec4(_872.x, _872.y * rhi.flipY, (2.0 * _872.z) - _872.w, _872.w);
        vec4 _1709 = vec4(_872.xy - (SceneView_1.gViewMotion.xy * _872.w), _872.zw);
        vec4 _1710 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1708 = clamp((SceneEnvironment_1.gFogRange.y - abs(_868.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1702;
        vec4 _1703;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1702 = vec4(1.0);
            _1703 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _906 = _1702;
                vec3 _911 = _906.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1796 = _906;
                _1796.x = _911.x;
                _1796.y = _911.y;
                _1796.z = _911.z;
                _1702 = _1796;
            }
            _1660 = _1701;
            _1661 = _1702;
            _1662 = _1703;
            _1663 = _1704;
            _1664 = _1705;
            _1665 = _1706;
            _1667 = _1708;
            _1668 = _1709;
            _1669 = _1710;
            break;
        }
        vec3 _842;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _842 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _842 = vec3(0.0);
        }
        vec4 _1458;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1458 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1458 = vec4(0.0);
                break;
            }
            _1458 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1471;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1471 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1471 = vec4(0.0);
                break;
            }
            _1471 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1484;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1484 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1484 = vec4(0.0);
                break;
            }
            _1484 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1497;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1497 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1497 = vec4(0.0);
                break;
            }
            _1497 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _846 = 0;
        vec3 _843 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _844 = vec3(0.0);
        vec3 _845 = vec3(0.0);
        vec3 _974 = _868.xyz;
        vec3 _847;
        float _848;
        bool _849;
        vec3 _850;
        float _851;
        for (;;)
        {
            if (!(_846 < 8))
            {
                break;
            }
            if (_846 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _990 = _846;
            int _996 = int(SceneEnvironment_1.gLights.data[_990].attenuation.w);
            bool _999 = SceneEnvironment_1.gLights.data[_990].spot.z != 0.0;
            if (_999)
            {
                _847 = SceneEnvironment_1.gLights.data[_990].direction.xyz;
            }
            else
            {
                _847 = (vec4(SceneEnvironment_1.gLights.data[_990].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_996 == 3)
            {
                _850 = -normalize(_847);
                _851 = 1.0;
            }
            else
            {
                if (_999)
                {
                    _850 = SceneEnvironment_1.gLights.data[_990].position.xyz;
                }
                else
                {
                    _850 = (vec4(SceneEnvironment_1.gLights.data[_990].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1027 = _850 - _974;
                float _1029 = max(length(_1027), 9.9999999747524270787835121154785e-07);
                vec3 _1031 = _1027 / vec3(_1029);
                if (_1029 > SceneEnvironment_1.gLights.data[_990].position.w)
                {
                    _848 = 0.0;
                }
                else
                {
                    _848 = 1.0 / max((SceneEnvironment_1.gLights.data[_990].attenuation.x + (SceneEnvironment_1.gLights.data[_990].attenuation.y * _1029)) + ((SceneEnvironment_1.gLights.data[_990].attenuation.z * _1029) * _1029), 9.9999999747524270787835121154785e-07);
                }
                if (_996 == 2)
                {
                    float _1055 = dot(-_1031, normalize(_847));
                    if (_1055 <= SceneEnvironment_1.gLights.data[_990].spot.y)
                    {
                        _851 = 0.0;
                    }
                    else
                    {
                        if (_1055 < SceneEnvironment_1.gLights.data[_990].spot.x)
                        {
                            _851 = _848 * pow(max((_1055 - SceneEnvironment_1.gLights.data[_990].spot.y) / max(SceneEnvironment_1.gLights.data[_990].spot.x - SceneEnvironment_1.gLights.data[_990].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_990].direction.w);
                        }
                        else
                        {
                            _851 = _848;
                        }
                    }
                }
                else
                {
                    _851 = _848;
                }
                _850 = _1031;
            }
            float _1086 = max(dot(_842, _850), 0.0);
            if (_54)
            {
                _849 = _1086 > 0.0;
            }
            else
            {
                _849 = false;
            }
            if (_849)
            {
                _845 += ((SceneEnvironment_1.gLights.data[_990].specular.xyz * pow(max(dot(_842, normalize(_850 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _851);
            }
            _846++;
            _843 += (SceneEnvironment_1.gLights.data[_990].ambient.xyz * _851);
            _844 += ((SceneEnvironment_1.gLights.data[_990].diffuse.xyz * _1086) * _851);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _849 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _849 = false;
        }
        if (_849)
        {
            vec3 _1581 = clamp((_1484.xyz + (_1471.xyz * _843)) + (_1458.xyz * _844), vec3(0.0), vec3(1.0));
            vec4 _1807 = _1702;
            _1807.x = _1581.x;
            _1807.y = _1581.y;
            _1807.z = _1581.z;
            _1702 = _1807;
        }
        else
        {
            vec3 _1156 = min(clamp(((_1484.xyz + (_1471.xyz * _843)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1458.xyz * _844), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1801 = _1702;
            _1801.x = _1156.x;
            _1801.y = _1156.y;
            _1801.z = _1156.z;
            _1702 = _1801;
        }
        vec4 _1813 = _1702;
        _1813.w = _1458.w;
        _1702 = _1813;
        if (fade >= 0)
        {
            _849 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _849 = false;
        }
        if (_849)
        {
            float _1189 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1189 > 0.9900000095367431640625)
            {
                _848 = 1.0;
            }
            else
            {
                _848 = _1189;
            }
            vec4 _1815 = _1702;
            _1815.w = _848;
            _1702 = _1815;
        }
        vec3 _1584 = clamp(_1497.xyz * _845, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _849 = true;
        }
        else
        {
            _849 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_849)
        {
            _847 = min(_1584, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _1702.xyz, vec3(0.0)));
        }
        else
        {
            _847 = _1584;
        }
        vec4 _1222 = vec4(_847, 0.0);
        _1703 = _1222;
        _1660 = _1701;
        _1661 = _1702;
        _1662 = _1222;
        _1663 = _1704;
        _1664 = _1705;
        _1665 = _1706;
        _1667 = _1708;
        _1668 = _1709;
        _1669 = _1710;
        break;
    } while(false);
    vec4 _1764 = _1660;
    vec4 _1765 = _1661;
    vec4 _1766 = _1662;
    vec2 _1767 = _1663;
    vec2 _1768 = _1664;
    vec2 _1769 = _1665;
    float _1771 = _1667;
    vec4 _1772 = _1668;
    vec4 _1773 = _1669;
    vec2 _1594;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1594 = inUv0;
    }
    else
    {
        _1594 = vec2(0.0);
    }
    _1767 = _1594;
    vec2 _1605;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1605 = inUv1;
    }
    else
    {
        _1605 = vec2(0.0);
    }
    _1768 = _1605;
    vec2 _1616;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1616 = inUv2;
    }
    else
    {
        _1616 = vec2(0.0);
    }
    _1769 = _1616;
    vec2 _1627;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1627 = inUv3;
    }
    else
    {
        _1627 = vec2(0.0);
    }
    gl_Position = _1764;
    vDiffuse = _1765;
    vSpecular = _1766;
    vUv0 = _1767;
    vUv1 = _1768;
    vUv2 = _1769;
    vUv3 = _1627;
    vFog = _1771;
    vMotionCur = _1772;
    vMotionPrev = _1773;
    gl_PointSize = 1.0;
}

