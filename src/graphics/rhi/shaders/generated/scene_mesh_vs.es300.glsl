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
    vec4 _1481;
    vec4 _1482;
    vec4 _1483;
    vec2 _1484;
    vec2 _1485;
    vec2 _1486;
    float _1488;
    do
    {
        vec2 _1517 = vec2(0.0);
        vec2 _1518 = vec2(0.0);
        vec2 _1519 = vec2(0.0);
        float _1521 = 1.0;
        vec4 _794 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _799 = _794 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _1514 = vec4(_799.x, _799.y * rhi.flipY, (2.0 * _799.z) - _799.w, _799.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _1521 = clamp((SceneEnvironment_1.gFogRange.y - abs(_794.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _1515;
        vec4 _1516;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _1515 = vec4(1.0);
            _1516 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _828 = _1515;
                vec3 _833 = _828.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _1591 = _828;
                _1591.x = _833.x;
                _1591.y = _833.y;
                _1591.z = _833.z;
                _1515 = _1591;
            }
            _1481 = _1514;
            _1482 = _1515;
            _1483 = _1516;
            _1484 = _1517;
            _1485 = _1518;
            _1486 = _1519;
            _1488 = _1521;
            break;
        }
        vec3 _768;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _768 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _768 = vec3(0.0);
        }
        vec4 _1279;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1279 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1279 = vec4(0.0);
                break;
            }
            _1279 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1292;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1292 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1292 = vec4(0.0);
                break;
            }
            _1292 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1305;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1305 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1305 = vec4(0.0);
                break;
            }
            _1305 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1318;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1318 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1318 = vec4(0.0);
                break;
            }
            _1318 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _772 = 0;
        vec3 _769 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _770 = vec3(0.0);
        vec3 _771 = vec3(0.0);
        vec3 _897 = _794.xyz;
        float _773;
        bool _774;
        vec3 _775;
        vec3 _776;
        float _777;
        for (;;)
        {
            if (!(_772 < 8))
            {
                break;
            }
            if (_772 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _912 = _772;
            int _918 = int(SceneEnvironment_1.gLights.data[_912].attenuation.w);
            bool _921 = SceneEnvironment_1.gLights.data[_912].spot.z != 0.0;
            if (_921)
            {
                _775 = SceneEnvironment_1.gLights.data[_912].direction.xyz;
            }
            else
            {
                _775 = (vec4(SceneEnvironment_1.gLights.data[_912].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_918 == 3)
            {
                _776 = -normalize(_775);
                _777 = 1.0;
            }
            else
            {
                if (_921)
                {
                    _776 = SceneEnvironment_1.gLights.data[_912].position.xyz;
                }
                else
                {
                    _776 = (vec4(SceneEnvironment_1.gLights.data[_912].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _949 = _776 - _897;
                float _951 = max(length(_949), 9.9999999747524270787835121154785e-07);
                vec3 _953 = _949 / vec3(_951);
                if (_951 > SceneEnvironment_1.gLights.data[_912].position.w)
                {
                    _773 = 0.0;
                }
                else
                {
                    _773 = 1.0 / max((SceneEnvironment_1.gLights.data[_912].attenuation.x + (SceneEnvironment_1.gLights.data[_912].attenuation.y * _951)) + ((SceneEnvironment_1.gLights.data[_912].attenuation.z * _951) * _951), 9.9999999747524270787835121154785e-07);
                }
                if (_918 == 2)
                {
                    float _977 = dot(-_953, normalize(_775));
                    if (_977 <= SceneEnvironment_1.gLights.data[_912].spot.y)
                    {
                        _777 = 0.0;
                    }
                    else
                    {
                        if (_977 < SceneEnvironment_1.gLights.data[_912].spot.x)
                        {
                            _777 = _773 * pow(max((_977 - SceneEnvironment_1.gLights.data[_912].spot.y) / max(SceneEnvironment_1.gLights.data[_912].spot.x - SceneEnvironment_1.gLights.data[_912].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_912].direction.w);
                        }
                        else
                        {
                            _777 = _773;
                        }
                    }
                }
                else
                {
                    _777 = _773;
                }
                _776 = _953;
            }
            float _1008 = max(dot(_768, _776), 0.0);
            if (_54)
            {
                _774 = _1008 > 0.0;
            }
            else
            {
                _774 = false;
            }
            if (_774)
            {
                _771 += ((SceneEnvironment_1.gLights.data[_912].specular.xyz * pow(max(dot(_768, normalize(_776 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _777);
            }
            _772++;
            _769 += (SceneEnvironment_1.gLights.data[_912].ambient.xyz * _777);
            _770 += ((SceneEnvironment_1.gLights.data[_912].diffuse.xyz * _1008) * _777);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _774 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _774 = false;
        }
        if (_774)
        {
            vec3 _1402 = clamp((_1305.xyz + (_1292.xyz * _769)) + (_1279.xyz * _770), vec3(0.0), vec3(1.0));
            vec4 _1602 = _1515;
            _1602.x = _1402.x;
            _1602.y = _1402.y;
            _1602.z = _1402.z;
            _1515 = _1602;
        }
        else
        {
            vec3 _1078 = min(clamp(((_1305.xyz + (_1292.xyz * _769)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1279.xyz * _770), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _1596 = _1515;
            _1596.x = _1078.x;
            _1596.y = _1078.y;
            _1596.z = _1078.z;
            _1515 = _1596;
        }
        vec4 _1608 = _1515;
        _1608.w = _1279.w;
        _1515 = _1608;
        if (fade >= 0)
        {
            _774 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _774 = false;
        }
        if (_774)
        {
            float _1111 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1111 > 0.9900000095367431640625)
            {
                _773 = 1.0;
            }
            else
            {
                _773 = _1111;
            }
            vec4 _1610 = _1515;
            _1610.w = _773;
            _1515 = _1610;
        }
        vec4 _1121 = vec4(clamp(_1318.xyz * _771, vec3(0.0), vec3(1.0)), 0.0);
        _1516 = _1121;
        _1481 = _1514;
        _1482 = _1515;
        _1483 = _1121;
        _1484 = _1517;
        _1485 = _1518;
        _1486 = _1519;
        _1488 = _1521;
        break;
    } while(false);
    vec4 _1565 = _1481;
    vec4 _1566 = _1482;
    vec4 _1567 = _1483;
    vec2 _1568 = _1484;
    vec2 _1569 = _1485;
    vec2 _1570 = _1486;
    float _1572 = _1488;
    vec2 _1415;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _1415 = inUv0;
    }
    else
    {
        _1415 = vec2(0.0);
    }
    _1568 = _1415;
    vec2 _1426;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _1426 = inUv1;
    }
    else
    {
        _1426 = vec2(0.0);
    }
    _1569 = _1426;
    vec2 _1437;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _1437 = inUv2;
    }
    else
    {
        _1437 = vec2(0.0);
    }
    _1570 = _1437;
    vec2 _1448;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _1448 = inUv3;
    }
    else
    {
        _1448 = vec2(0.0);
    }
    gl_Position = _1565;
    vDiffuse = _1566;
    vSpecular = _1567;
    vUv0 = _1568;
    vUv1 = _1569;
    vUv2 = _1570;
    vUv3 = _1448;
    vFog = _1572;
    gl_PointSize = 1.0;
}

