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
    vec4 _1473;
    vec4 _1474;
    vec4 _1475;
    vec2 _1476;
    vec2 _1477;
    vec2 _1478;
    float _1480;
    vec4 _1481;
    vec4 _1482;
    do
    {
        vec2 _1517 = vec2(0.0);
        vec2 _1518 = vec2(0.0);
        vec2 _1519 = vec2(0.0);
        float _1521 = 1.0;
        vec4 _743 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _747 = _743 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1514 = vec4(_747.x, _747.y * rhi.flipY, (2.0 * _747.z) - _747.w, _747.w);
        vec4 _1522 = vec4(_747.xy - (SceneView_1.gViewMotion.xy * _747.w), _747.zw);
        vec4 _1523 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1521 = clamp((SceneEnvironment_1.gFogRange.y - abs(_743.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1515;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1515 = vec4(1.0);
            _1473 = _1514;
            _1474 = vec4(1.0);
            _1475 = vec4(0.0);
            _1476 = _1517;
            _1477 = _1518;
            _1478 = _1519;
            _1480 = _1521;
            _1481 = _1522;
            _1482 = _1523;
            break;
        }
        vec3 _718;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _718 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _718 = vec3(0.0);
        }
        vec4 _1246;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1246 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1246 = vec4(0.0);
                break;
            }
            _1246 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1259;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1259 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1259 = vec4(0.0);
                break;
            }
            _1259 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1272;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1272 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1272 = vec4(0.0);
                break;
            }
            _1272 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1285;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1285 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1285 = vec4(0.0);
                break;
            }
            _1285 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _722 = 0;
        vec3 _719 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _720 = vec3(0.0);
        vec3 _721 = vec3(0.0);
        vec3 _831 = _743.xyz;
        float _723;
        bool _724;
        vec3 _725;
        float _726;
        for (;;)
        {
            if (!(_722 < 8))
            {
                break;
            }
            if (_722 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _846 = _722;
            int _852 = int(SceneEnvironment_1.gLights.data[_846].attenuation.w);
            if (_852 == 3)
            {
                _725 = -normalize((vec4(SceneEnvironment_1.gLights.data[_846].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
                _726 = 1.0;
            }
            else
            {
                vec3 _862 = (vec4(SceneEnvironment_1.gLights.data[_846].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz - _831;
                float _864 = max(length(_862), 9.9999999747524270787835121154785e-07);
                vec3 _866 = _862 / vec3(_864);
                if (_864 > SceneEnvironment_1.gLights.data[_846].position.w)
                {
                    _723 = 0.0;
                }
                else
                {
                    _723 = 1.0 / max((SceneEnvironment_1.gLights.data[_846].attenuation.x + (SceneEnvironment_1.gLights.data[_846].attenuation.y * _864)) + ((SceneEnvironment_1.gLights.data[_846].attenuation.z * _864) * _864), 9.9999999747524270787835121154785e-07);
                }
                if (_852 == 2)
                {
                    float _895 = dot(-_866, normalize((vec4(SceneEnvironment_1.gLights.data[_846].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz));
                    if (_895 <= SceneEnvironment_1.gLights.data[_846].spot.y)
                    {
                        _726 = 0.0;
                    }
                    else
                    {
                        if (_895 < SceneEnvironment_1.gLights.data[_846].spot.x)
                        {
                            _726 = _723 * pow(max((_895 - SceneEnvironment_1.gLights.data[_846].spot.y) / max(SceneEnvironment_1.gLights.data[_846].spot.x - SceneEnvironment_1.gLights.data[_846].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_846].direction.w);
                        }
                        else
                        {
                            _726 = _723;
                        }
                    }
                }
                else
                {
                    _726 = _723;
                }
                _725 = _866;
            }
            float _932 = max(dot(_718, _725), 0.0);
            if (_54)
            {
                _724 = _932 > 0.0;
            }
            else
            {
                _724 = false;
            }
            if (_724)
            {
                _721 += ((SceneEnvironment_1.gLights.data[_846].specular.xyz * pow(max(dot(_718, normalize(_725 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _726);
            }
            _722++;
            _719 += (SceneEnvironment_1.gLights.data[_846].ambient.xyz * _726);
            _720 += ((SceneEnvironment_1.gLights.data[_846].diffuse.xyz * _932) * _726);
            continue;
        }
        vec3 _1394 = clamp((_1272.xyz + (_1259.xyz * _719)) + (_1246.xyz * _720), vec3(0.0), vec3(1.0));
        vec4 _1608 = _1515;
        _1608.x = _1394.x;
        _1608.y = _1394.y;
        _1608.z = _1394.z;
        _1608.w = _1246.w;
        _1515 = _1608;
        if (fade >= 0)
        {
            _724 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _724 = false;
        }
        if (_724)
        {
            float _1000 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1000 > 0.9900000095367431640625)
            {
                _723 = 1.0;
            }
            else
            {
                _723 = _1000;
            }
            vec4 _1616 = _1515;
            _1616.w = _723;
            _1515 = _1616;
        }
        _1473 = _1514;
        _1474 = _1515;
        _1475 = vec4(clamp(_1285.xyz * _721, vec3(0.0), vec3(1.0)), 0.0);
        _1476 = _1517;
        _1477 = _1518;
        _1478 = _1519;
        _1480 = _1521;
        _1481 = _1522;
        _1482 = _1523;
        break;
    } while(false);
    vec4 _1577 = _1473;
    vec4 _1578 = _1474;
    vec4 _1579 = _1475;
    vec2 _1580 = _1476;
    vec2 _1581 = _1477;
    vec2 _1582 = _1478;
    float _1584 = _1480;
    vec4 _1585 = _1481;
    vec4 _1586 = _1482;
    vec2 _1407;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1407 = inUv0;
    }
    else
    {
        _1407 = vec2(0.0);
    }
    _1580 = _1407;
    vec2 _1418;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1418 = inUv1;
    }
    else
    {
        _1418 = vec2(0.0);
    }
    _1581 = _1418;
    vec2 _1429;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1429 = inUv2;
    }
    else
    {
        _1429 = vec2(0.0);
    }
    _1582 = _1429;
    vec2 _1440;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1440 = inUv3;
    }
    else
    {
        _1440 = vec2(0.0);
    }
    gl_Position = _1577;
    vDiffuse = _1578;
    vSpecular = _1579;
    vUv0 = _1580;
    vUv1 = _1581;
    vUv2 = _1582;
    vUv3 = _1440;
    vFog = _1584;
    vMotionCur = _1585;
    vMotionPrev = _1586;
    gl_PointSize = 1.0;
}

