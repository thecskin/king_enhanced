#version 330
// Сгенерировано tools/shaders/build_shaders.py из DeferredDebug.slang (PSDebugView), не править

struct _Array_std140_vector_int_4_21
{
    ivec4 data[21];
};

struct _Array_std140_vector_float_4_16
{
    vec4 data[16];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

struct _Array_std140_vector_float_4_3
{
    vec4 data[3];
};

struct SsrSource_std140
{
    _Array_std140_vector_float_4_3 worldToView;
    vec4 projection;
    vec4 viewport;
    vec4 target;
    vec4 params;
    vec4 fade;
};

layout(std140) uniform DeferredDebug
{
    vec4 gGrid;
    ivec4 gGridSize;
    vec4 gDepth;
    vec4 gViewport;
    vec4 gClusters;
    _Array_std140_vector_int_4_21 gTiles;
    vec4 gShadow;
    _Array_std140_vector_float_4_16 gShadowRect;
    _Array_std140_vector_float_4_16 gShadowRange;
    vec4 gProjection;
    vec4 gEnv;
    _Array_std140_vector_float_4_4 gViewToWorld;
    vec4 gPaint;
    vec4 gWet;
    vec4 gPuddle;
    vec4 gStretch;
    SsrSource_std140 gSsr;
    vec4 gSsrBlur;
} DeferredDebug_1;

uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex4;
uniform samplerCube tex10;
uniform samplerCube tex14;
uniform sampler2D tex3;
uniform sampler2D tex11;
uniform sampler2D tex12;
uniform sampler2D tex13;
uniform sampler2DArray tex7;
uniform sampler2D tex6;
uniform usampler2D tex5;
uniform sampler2D tex2;

in vec2 vUv;
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _8425 = false;
    bool _8218 = false;
    bool _6805 = false;
    bool _6598 = false;
    bool _4304 = false;
    do
    {
        vec2 cell = (vUv - DeferredDebug_1.gGrid.xy) / vec2(DeferredDebug_1.gGrid.z);
        float _53 = cell.x;
        int column = int(floor(_53));
        float _57 = cell.y;
        int row = int(floor(_57));
        int index = (row * DeferredDebug_1.gGridSize.x) + column;
        bool _7;
        if (_53 < 0.0)
        {
            _7 = true;
        }
        else
        {
            _7 = _57 < 0.0;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = column >= DeferredDebug_1.gGridSize.x;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = index >= DeferredDebug_1.gGridSize.y;
        }
        if (_7)
        {
            rhi_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
            break;
        }
        vec2 uv = cell - vec2(float(column), float(row));
        vec3 _3793;
        do
        {
            vec4 _3799 = texture(tex0, uv);
            vec4 _3802 = texture(tex1, uv);
            int _3806 = int(_3802.w + 0.5);
            int _3807 = _3806 & 3;
            bool _3809 = (_3807 & 1) != 0;
            bool _3810 = _3807 == 2;
            if (DeferredDebug_1.gTiles.data[index].x == 0)
            {
                vec3 _4038 = clamp(_3799.xyz, vec3(0.0), vec3(1.0));
                vec3 _4006 = _4038 * 12.9200000762939453125;
                vec3 _4010 = (pow(_4038, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                float _4000;
                if (_4038.x <= 0.003130800090730190277099609375)
                {
                    _4000 = _4006.x;
                }
                else
                {
                    _4000 = _4010.x;
                }
                float _4001;
                if (_4038.y <= 0.003130800090730190277099609375)
                {
                    _4001 = _4006.y;
                }
                else
                {
                    _4001 = _4010.y;
                }
                float _4002;
                if (_4038.z <= 0.003130800090730190277099609375)
                {
                    _4002 = _4006.z;
                }
                else
                {
                    _4002 = _4010.z;
                }
                _3793 = vec3(_4000, _4001, _4002);
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 1)
            {
                _3793 = vec3(_3799.w);
                break;
            }
            vec3 _3794;
            if (DeferredDebug_1.gTiles.data[index].x == 2)
            {
                if (_3810)
                {
                    _3794 = vec3(0.0);
                }
                else
                {
                    vec3 _4042;
                    if (_3802.z >= 1.5)
                    {
                        float _4105 = _3802.x;
                        float _4110 = (1.0 - abs(_4105)) - abs(_3802.y);
                        vec3 _4100 = vec3(_4105, _3802.y, _4110);
                        if (_4110 < 0.0)
                        {
                            float _4101;
                            if (_4100.x >= 0.0)
                            {
                                _4101 = 1.0;
                            }
                            else
                            {
                                _4101 = -1.0;
                            }
                            float _4102;
                            if (_4100.y >= 0.0)
                            {
                                _4102 = 1.0;
                            }
                            else
                            {
                                _4102 = -1.0;
                            }
                            vec2 _4134 = (vec2(1.0) - abs(_4100.yx)) * vec2(_4101, _4102);
                            vec3 _10013 = _4100;
                            _10013.x = _4134.x;
                            _10013.y = _4134.y;
                            _4100 = _10013;
                        }
                        _4042 = normalize(_4100.xzy);
                    }
                    else
                    {
                        vec2 _4062 = (_3802.xy * 2.0) - vec2(1.0);
                        float _4063 = _4062.x;
                        float _4068 = (1.0 - abs(_4063)) - abs(_4062.y);
                        vec3 _4055 = vec3(_4063, _4062.y, _4068);
                        if (_4068 < 0.0)
                        {
                            float _4056;
                            if (_4055.x >= 0.0)
                            {
                                _4056 = 1.0;
                            }
                            else
                            {
                                _4056 = -1.0;
                            }
                            float _4057;
                            if (_4055.y >= 0.0)
                            {
                                _4057 = 1.0;
                            }
                            else
                            {
                                _4057 = -1.0;
                            }
                            vec2 _4092 = (vec2(1.0) - abs(_4055.yx)) * vec2(_4056, _4057);
                            vec3 _10009 = _4055;
                            _10009.x = _4092.x;
                            _10009.y = _4092.y;
                            _4055 = _10009;
                        }
                        _4042 = normalize(_4055);
                    }
                    _3794 = (_4042 * 0.5) + vec3(0.5);
                }
                _3793 = _3794;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 3)
            {
                if (_3810)
                {
                    _3794 = vec3(0.0);
                }
                else
                {
                    float _3836 = _3802.z;
                    float _4147;
                    do
                    {
                        if (_3836 >= 1.5)
                        {
                            _4147 = _3836 - 2.0;
                            break;
                        }
                        float _4148;
                        if (_3836 < 0.0)
                        {
                            _4148 = (-1.0) - _3836;
                        }
                        else
                        {
                            _4148 = _3836;
                        }
                        _4147 = _4148;
                        break;
                    } while(false);
                    _3794 = vec3(_4147);
                }
                _3793 = _3794;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 4)
            {
                if (_3810)
                {
                    _3793 = vec3(0.25, 0.5, 1.0);
                    break;
                }
                if (!_3809)
                {
                    if ((_3806 & 2048) != 0)
                    {
                        _3794 = vec3(0.85000002384185791015625, 0.449999988079071044921875, 0.20000000298023223876953125);
                    }
                    else
                    {
                        _3794 = vec3(0.5);
                    }
                    _3793 = _3794;
                    break;
                }
                if (_3807 == 3)
                {
                    _3793 = vec3(0.100000001490116119384765625, 0.60000002384185791015625, 0.550000011920928955078125);
                    break;
                }
                if ((_3806 & 1024) != 0)
                {
                    _3793 = vec3(0.20000000298023223876953125, 0.4000000059604644775390625, 1.0);
                    break;
                }
                if (_3799.w > 0.0)
                {
                    _3794 = vec3(1.0, 0.85000002384185791015625, 0.100000001490116119384765625);
                }
                else
                {
                    _3794 = vec3(0.20000000298023223876953125, 0.800000011920928955078125, 0.20000000298023223876953125);
                }
                _3793 = _3794;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 5)
            {
                _3793 = texture(tex2, uv).xyz;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 6)
            {
                _3793 = vec3(texture(tex2, uv).w);
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 7)
            {
                _3793 = vec3(sqrt(clamp((DeferredDebug_1.gDepth.y / (texture(tex3, uv).x - DeferredDebug_1.gDepth.x)) / DeferredDebug_1.gDepth.z, 0.0, 1.0)));
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 8)
            {
                if (!_3809)
                {
                    _3793 = vec3(0.0);
                    break;
                }
                int _3913 = (_3806 >> 2) & 255;
                if (_3913 == 0)
                {
                    _3794 = vec3(0.300000011920928955078125);
                }
                else
                {
                    float _4182;
                    if ((_3913 & 1) != 0)
                    {
                        _4182 = 1.0;
                    }
                    else
                    {
                        _4182 = 0.60000002384185791015625;
                    }
                    _3794 = clamp(abs((fract(vec3(fract(float(_3913) * 0.61803400516510009765625)) + vec3(0.0, 0.666666686534881591796875, 0.3333333432674407958984375)) * 6.0) - vec3(3.0)) - vec3(1.0), vec3(0.0), vec3(1.0)) * _4182;
                }
                _3793 = _3794;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 11)
            {
                vec3 _4212;
                do
                {
                    if (_3810)
                    {
                        _4212 = vec3(0.0);
                        break;
                    }
                    vec4 _4224 = texture(tex3, uv);
                    vec2 _4240 = ((uv * DeferredDebug_1.gClusters.zw) - DeferredDebug_1.gViewport.xy) * DeferredDebug_1.gViewport.zw;
                    uint _4250 = texelFetch(tex5, ivec2((clamp(int(_4240.y * 9.0), 0, 8) * 16) + clamp(int(_4240.x * 16.0), 0, 15), clamp(int(floor(log(max(DeferredDebug_1.gDepth.y / (_4224.x - DeferredDebug_1.gDepth.x), 9.9999999747524270787835121154785e-07) / DeferredDebug_1.gClusters.y) * DeferredDebug_1.gClusters.x)), 0, 23)), 0).x & 4095u;
                    if (_4250 == 0u)
                    {
                        _4212 = vec3(0.0);
                        break;
                    }
                    if (_4250 >= 256u)
                    {
                        _4212 = vec3(1.0, 0.0, 1.0);
                        break;
                    }
                    float _4260 = clamp(float(_4250) * 0.03125, 0.0, 1.0);
                    vec3 _4213;
                    if (_4260 < 0.5)
                    {
                        _4213 = mix(vec3(0.0, 0.20000000298023223876953125, 1.0), vec3(0.0, 1.0, 0.20000000298023223876953125), vec3(_4260 * 2.0));
                    }
                    else
                    {
                        _4213 = mix(vec3(0.0, 1.0, 0.20000000298023223876953125), vec3(1.0, 0.0, 0.0), vec3((_4260 * 2.0) - 1.0));
                    }
                    _4212 = _4213;
                    break;
                } while(false);
                _3793 = _4212;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 12)
            {
                _4304 = false;
                vec3 _4305;
                do
                {
                    if (DeferredDebug_1.gShadow.x <= 0.0)
                    {
                        _4304 = true;
                        _4305 = vec3(0.100000001490116119384765625);
                        break;
                    }
                    float _4328 = DeferredDebug_1.gClusters.z / max(DeferredDebug_1.gClusters.w, 1.0);
                    vec2 _4306 = uv;
                    if (_4328 > 1.0)
                    {
                        vec2 _10019 = _4306;
                        _10019.x = ((uv.x - 0.5) * _4328) + 0.5;
                        _4306 = _10019;
                    }
                    else
                    {
                        vec2 _10017 = _4306;
                        _10017.y = ((uv.y - 0.5) / _4328) + 0.5;
                        _4306 = _10017;
                    }
                    bool _4307;
                    if (_4306.x < 0.0)
                    {
                        _4307 = true;
                    }
                    else
                    {
                        _4307 = _4306.y < 0.0;
                    }
                    if (_4307)
                    {
                        _4307 = true;
                    }
                    else
                    {
                        _4307 = _4306.x > 1.0;
                    }
                    if (_4307)
                    {
                        _4307 = true;
                    }
                    else
                    {
                        _4307 = _4306.y > 1.0;
                    }
                    if (_4307)
                    {
                        _4304 = true;
                        _4305 = vec3(0.0);
                        break;
                    }
                    vec2 _4372 = fract(_4306 * 4.0);
                    float _4383 = 6.0 / max(DeferredDebug_1.gGrid.z * min(DeferredDebug_1.gClusters.z, DeferredDebug_1.gClusters.w), 1.0);
                    if (_4372.x < _4383)
                    {
                        _4307 = true;
                    }
                    else
                    {
                        _4307 = _4372.y < _4383;
                    }
                    if (_4307)
                    {
                        _4304 = true;
                        _4305 = vec3(0.5);
                        break;
                    }
                    vec4 _4396 = texture(tex6, _4306);
                    float _4397 = _4396.x;
                    int _4308 = 0;
                    bool _4401 = _4397 >= 1.0;
                    bool _4309;
                    bool _4310;
                    for (;;)
                    {
                        if (!(_4308 < 16))
                        {
                            break;
                        }
                        if (_4308 >= int(DeferredDebug_1.gShadow.y))
                        {
                            break;
                        }
                        if (_4306.x >= DeferredDebug_1.gShadowRect.data[_4308].x)
                        {
                            _4307 = _4306.y >= DeferredDebug_1.gShadowRect.data[_4308].y;
                        }
                        else
                        {
                            _4307 = false;
                        }
                        if (_4307)
                        {
                            _4309 = _4306.x <= DeferredDebug_1.gShadowRect.data[_4308].z;
                        }
                        else
                        {
                            _4309 = false;
                        }
                        if (_4309)
                        {
                            _4310 = _4306.y <= DeferredDebug_1.gShadowRect.data[_4308].w;
                        }
                        else
                        {
                            _4310 = false;
                        }
                        if (_4310)
                        {
                            if (_4401)
                            {
                                _4304 = true;
                                _4305 = vec3(0.3499999940395355224609375, 0.0, 0.0);
                                break;
                            }
                            float _4462 = DeferredDebug_1.gShadowRange.data[_4308].y - DeferredDebug_1.gShadowRange.data[_4308].x;
                            _4304 = true;
                            _4305 = vec3(sqrt(clamp((((DeferredDebug_1.gShadowRange.data[_4308].x * DeferredDebug_1.gShadowRange.data[_4308].y) / (DeferredDebug_1.gShadowRange.data[_4308].y - (_4397 * _4462))) - DeferredDebug_1.gShadowRange.data[_4308].x) / max(_4462, 9.9999997473787516355514526367188e-05), 0.0, 1.0)));
                            break;
                        }
                        _4308++;
                        continue;
                    }
                    if (_4304)
                    {
                        break;
                    }
                    float _4311;
                    if (_4397 < 1.0)
                    {
                        _4311 = 0.20000000298023223876953125;
                    }
                    else
                    {
                        _4311 = 0.0;
                    }
                    _4304 = true;
                    _4305 = vec3(0.0, 0.0, 0.25) + vec3(_4311);
                    break;
                } while(false);
                _3793 = _4305;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 13)
            {
                vec3 _4502;
                do
                {
                    int _4513 = int(DeferredDebug_1.gShadow.w + 0.5);
                    vec2 _4582;
                    do
                    {
                        float _4594 = DeferredDebug_1.gClusters.z / max(DeferredDebug_1.gClusters.w, 1.0);
                        vec2 _4583 = uv;
                        if (_4594 > 1.0)
                        {
                            vec2 _10023 = _4583;
                            _10023.x = ((uv.x - 0.5) * _4594) + 0.5;
                            _4583 = _10023;
                        }
                        else
                        {
                            vec2 _10021 = _4583;
                            _10021.y = ((uv.y - 0.5) / _4594) + 0.5;
                            _4583 = _10021;
                        }
                        bool _4584;
                        if (_4583.x < 0.0)
                        {
                            _4584 = true;
                        }
                        else
                        {
                            _4584 = _4583.y < 0.0;
                        }
                        if (_4584)
                        {
                            _4584 = true;
                        }
                        else
                        {
                            _4584 = _4583.x > 1.0;
                        }
                        if (_4584)
                        {
                            _4584 = true;
                        }
                        else
                        {
                            _4584 = _4583.y > 1.0;
                        }
                        if (_4584)
                        {
                            _4582 = vec2(-1.0);
                            break;
                        }
                        _4582 = _4583;
                        break;
                    } while(false);
                    bool _4515 = _4513 <= 0;
                    bool _4503;
                    if (_4515)
                    {
                        _4503 = true;
                    }
                    else
                    {
                        _4503 = _4582.x < 0.0;
                    }
                    if (_4503)
                    {
                        float _4505;
                        if (_4515)
                        {
                            _4505 = 0.100000001490116119384765625;
                        }
                        else
                        {
                            _4505 = 0.0;
                        }
                        _4502 = vec3(_4505);
                        break;
                    }
                    vec2 _4529 = _4582 * 2.0;
                    int _4537 = (int(floor(_4529.y)) * 2) + int(floor(_4529.x));
                    vec2 _4538 = fract(_4529);
                    float _4550 = 4.0 / max(DeferredDebug_1.gGrid.z * min(DeferredDebug_1.gClusters.z, DeferredDebug_1.gClusters.w), 1.0);
                    if (_4538.x < _4550)
                    {
                        _4503 = true;
                    }
                    else
                    {
                        _4503 = _4538.y < _4550;
                    }
                    if (_4503)
                    {
                        _4502 = vec3(0.5);
                        break;
                    }
                    if (_4537 >= _4513)
                    {
                        _4502 = vec3(0.1500000059604644775390625);
                        break;
                    }
                    vec4 _4568 = texture(tex7, vec3(_4538, float(_4537)));
                    float _4570 = _4568.x;
                    vec3 _4504;
                    if (_4570 >= 1.0)
                    {
                        _4504 = vec3(0.3499999940395355224609375, 0.0, 0.0);
                    }
                    else
                    {
                        _4504 = vec3(sqrt(clamp(_4570, 0.0, 1.0)));
                    }
                    _4502 = _4504;
                    break;
                } while(false);
                _3793 = _4502;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 14)
            {
                vec3 _4648;
                do
                {
                    vec2 _4757;
                    do
                    {
                        float _4769 = DeferredDebug_1.gClusters.z / max(DeferredDebug_1.gClusters.w, 1.0);
                        vec2 _4758 = uv;
                        if (_4769 > 1.0)
                        {
                            vec2 _10027 = _4758;
                            _10027.x = ((uv.x - 0.5) * _4769) + 0.5;
                            _4758 = _10027;
                        }
                        else
                        {
                            vec2 _10025 = _4758;
                            _10025.y = ((uv.y - 0.5) / _4769) + 0.5;
                            _4758 = _10025;
                        }
                        bool _4759;
                        if (_4758.x < 0.0)
                        {
                            _4759 = true;
                        }
                        else
                        {
                            _4759 = _4758.y < 0.0;
                        }
                        if (_4759)
                        {
                            _4759 = true;
                        }
                        else
                        {
                            _4759 = _4758.x > 1.0;
                        }
                        if (_4759)
                        {
                            _4759 = true;
                        }
                        else
                        {
                            _4759 = _4758.y > 1.0;
                        }
                        if (_4759)
                        {
                            _4757 = vec2(-1.0);
                            break;
                        }
                        _4757 = _4758;
                        break;
                    } while(false);
                    bool _4649;
                    if (DeferredDebug_1.gEnv.x > 0.0)
                    {
                        if (true)
                        {
                            _4649 = true;
                        }
                        else
                        {
                            _4649 = DeferredDebug_1.gEnv.w > 0.0;
                        }
                    }
                    else
                    {
                        _4649 = false;
                    }
                    bool _4650;
                    if (!_4649)
                    {
                        _4650 = true;
                    }
                    else
                    {
                        _4650 = _4757.x < 0.0;
                    }
                    if (_4650)
                    {
                        float _4652;
                        if (!_4649)
                        {
                            _4652 = 0.100000001490116119384765625;
                        }
                        else
                        {
                            _4652 = 0.0;
                        }
                        _4648 = vec3(_4652);
                        break;
                    }
                    float _4689 = _4757.x * 4.0;
                    float _4692 = (_4757.y * 4.0) - 0.5;
                    int _4695 = int(floor(_4689));
                    int _4697 = int(floor(_4692));
                    int _4651;
                    if (_4697 == 1)
                    {
                        if (_4695 == 0)
                        {
                            _4651 = 1;
                        }
                        else
                        {
                            if (_4695 == 1)
                            {
                                _4651 = 4;
                            }
                            else
                            {
                                if (_4695 == 2)
                                {
                                    _4651 = 0;
                                }
                                else
                                {
                                    _4651 = 5;
                                }
                            }
                        }
                    }
                    else
                    {
                        bool _4700 = _4695 == 1;
                        if (_4700)
                        {
                            _4649 = _4697 == 0;
                        }
                        else
                        {
                            _4649 = false;
                        }
                        if (_4649)
                        {
                            _4651 = 2;
                        }
                        else
                        {
                            if (_4700)
                            {
                                _4649 = _4697 == 2;
                            }
                            else
                            {
                                _4649 = false;
                            }
                            if (_4649)
                            {
                                _4651 = 3;
                            }
                            else
                            {
                                _4651 = -1;
                            }
                        }
                    }
                    if (_4651 < 0)
                    {
                        _4649 = true;
                    }
                    else
                    {
                        _4649 = _4692 < 0.0;
                    }
                    if (_4649)
                    {
                        _4648 = vec3(0.0500000007450580596923828125);
                        break;
                    }
                    vec2 _4741 = fract(vec2(_4689, _4692));
                    vec3 _4819;
                    vec3 _4820;
                    vec3 _4821;
                    if (_4651 == 0)
                    {
                        _4819 = vec3(1.0, 0.0, 0.0);
                        _4820 = vec3(0.0, 0.0, -1.0);
                        _4821 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        if (_4651 == 1)
                        {
                            _4819 = vec3(-1.0, 0.0, 0.0);
                            _4820 = vec3(0.0, 0.0, 1.0);
                            _4821 = vec3(0.0, 1.0, 0.0);
                        }
                        else
                        {
                            if (_4651 == 2)
                            {
                                _4819 = vec3(0.0, 1.0, 0.0);
                                _4820 = vec3(1.0, 0.0, 0.0);
                                _4821 = vec3(0.0, 0.0, -1.0);
                            }
                            else
                            {
                                if (_4651 == 3)
                                {
                                    _4819 = vec3(0.0, -1.0, 0.0);
                                    _4820 = vec3(1.0, 0.0, 0.0);
                                    _4821 = vec3(0.0, 0.0, 1.0);
                                }
                                else
                                {
                                    if (_4651 == 5)
                                    {
                                        _4819 = vec3(0.0, 0.0, -1.0);
                                        _4820 = vec3(-1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        _4819 = vec3(0.0, 0.0, 1.0);
                                        _4820 = vec3(1.0, 0.0, 0.0);
                                    }
                                    _4821 = vec3(0.0, 1.0, 0.0);
                                }
                            }
                        }
                    }
                    vec3 _4852 = (_4819 + (_4820 * ((_4741.x * 2.0) - 1.0))) + (_4821 * (1.0 - (_4741.y * 2.0)));
                    vec4 _4862;
                    do
                    {
                        if (false)
                        {
                            _4862 = textureLod(tex14, _4852, DeferredDebug_1.gEnv.y);
                            break;
                        }
                        _4862 = textureLod(tex10, _4852, DeferredDebug_1.gEnv.y);
                        break;
                    } while(false);
                    vec3 _4879 = max(_4862.xyz, vec3(0.0)) * DeferredDebug_1.gGrid.w;
                    vec3 _4883;
                    do
                    {
                        float _4891 = max(_4879.x, max(_4879.y, _4879.z));
                        if (_4891 <= 1.0)
                        {
                            _4883 = _4879;
                            break;
                        }
                        _4883 = mix(_4879 / vec3(_4891), vec3(1.0), vec3(1.0 - (1.0 / ((0.5 * (_4891 - 1.0)) + 1.0))));
                        break;
                    } while(false);
                    vec3 _4944 = clamp(_4883, vec3(0.0), vec3(1.0));
                    vec3 _4912 = _4944 * 12.9200000762939453125;
                    vec3 _4916 = (pow(_4944, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _4906;
                    if (_4944.x <= 0.003130800090730190277099609375)
                    {
                        _4906 = _4912.x;
                    }
                    else
                    {
                        _4906 = _4916.x;
                    }
                    float _4907;
                    if (_4944.y <= 0.003130800090730190277099609375)
                    {
                        _4907 = _4912.y;
                    }
                    else
                    {
                        _4907 = _4916.y;
                    }
                    float _4908;
                    if (_4944.z <= 0.003130800090730190277099609375)
                    {
                        _4908 = _4912.z;
                    }
                    else
                    {
                        _4908 = _4916.z;
                    }
                    _4648 = vec3(_4906, _4907, _4908);
                    break;
                } while(false);
                _3793 = _4648;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 15)
            {
                vec3 _4946;
                do
                {
                    vec2 _5017;
                    do
                    {
                        float _5029 = DeferredDebug_1.gClusters.z / max(DeferredDebug_1.gClusters.w, 1.0);
                        vec2 _5018 = uv;
                        if (_5029 > 1.0)
                        {
                            vec2 _10031 = _5018;
                            _10031.x = ((uv.x - 0.5) * _5029) + 0.5;
                            _5018 = _10031;
                        }
                        else
                        {
                            vec2 _10029 = _5018;
                            _10029.y = ((uv.y - 0.5) / _5029) + 0.5;
                            _5018 = _10029;
                        }
                        bool _5019;
                        if (_5018.x < 0.0)
                        {
                            _5019 = true;
                        }
                        else
                        {
                            _5019 = _5018.y < 0.0;
                        }
                        if (_5019)
                        {
                            _5019 = true;
                        }
                        else
                        {
                            _5019 = _5018.x > 1.0;
                        }
                        if (_5019)
                        {
                            _5019 = true;
                        }
                        else
                        {
                            _5019 = _5018.y > 1.0;
                        }
                        if (_5019)
                        {
                            _5017 = vec2(-1.0);
                            break;
                        }
                        _5017 = _5018;
                        break;
                    } while(false);
                    bool _4947;
                    if (DeferredDebug_1.gEnv.x <= 0.0)
                    {
                        _4947 = true;
                    }
                    else
                    {
                        _4947 = _5017.x < 0.0;
                    }
                    if (_4947)
                    {
                        float _4948;
                        if (DeferredDebug_1.gEnv.x <= 0.0)
                        {
                            _4948 = 0.100000001490116119384765625;
                        }
                        else
                        {
                            _4948 = 0.0;
                        }
                        _4946 = vec3(_4948);
                        break;
                    }
                    vec2 _4979 = vec2((_5017.x * 2.0) - 1.0, 1.0 - (_5017.y * 2.0));
                    float _4980 = dot(_4979, _4979);
                    if (_4980 > 1.0)
                    {
                        _4946 = vec3(0.1500000059604644775390625);
                        break;
                    }
                    vec3 _4989 = reflect(vec3(0.0, 0.0, 1.0), vec3(_4979, -sqrt(1.0 - _4980)));
                    vec3 _5084 = vec3(normalize(((DeferredDebug_1.gViewToWorld.data[0].xyz * _4989.x) + (DeferredDebug_1.gViewToWorld.data[1].xyz * _4989.y)) + (DeferredDebug_1.gViewToWorld.data[2].xyz * _4989.z)).xzy);
                    vec4 _5094;
                    do
                    {
                        if (false)
                        {
                            _5094 = textureLod(tex14, _5084, DeferredDebug_1.gEnv.y);
                            break;
                        }
                        _5094 = textureLod(tex10, _5084, DeferredDebug_1.gEnv.y);
                        break;
                    } while(false);
                    vec3 _5111 = max(_5094.xyz, vec3(0.0)) * DeferredDebug_1.gGrid.w;
                    vec3 _5115;
                    do
                    {
                        float _5123 = max(_5111.x, max(_5111.y, _5111.z));
                        if (_5123 <= 1.0)
                        {
                            _5115 = _5111;
                            break;
                        }
                        _5115 = mix(_5111 / vec3(_5123), vec3(1.0), vec3(1.0 - (1.0 / ((0.5 * (_5123 - 1.0)) + 1.0))));
                        break;
                    } while(false);
                    vec3 _5176 = clamp(_5115, vec3(0.0), vec3(1.0));
                    vec3 _5144 = _5176 * 12.9200000762939453125;
                    vec3 _5148 = (pow(_5176, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _5138;
                    if (_5176.x <= 0.003130800090730190277099609375)
                    {
                        _5138 = _5144.x;
                    }
                    else
                    {
                        _5138 = _5148.x;
                    }
                    float _5139;
                    if (_5176.y <= 0.003130800090730190277099609375)
                    {
                        _5139 = _5144.y;
                    }
                    else
                    {
                        _5139 = _5148.y;
                    }
                    float _5140;
                    if (_5176.z <= 0.003130800090730190277099609375)
                    {
                        _5140 = _5144.z;
                    }
                    else
                    {
                        _5140 = _5148.z;
                    }
                    _4946 = vec3(_5138, _5139, _5140);
                    break;
                } while(false);
                _3793 = _4946;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 16)
            {
                vec3 _5178;
                do
                {
                    float _9923;
                    float _9924;
                    float _9925;
                    do
                    {
                        float _9954 = 0.0;
                        float _9955 = 0.0;
                        float _9956 = 1.0;
                        if ((_3806 & 3) != 1)
                        {
                            _9923 = _9954;
                            _9924 = _9955;
                            _9925 = _9956;
                            break;
                        }
                        if ((_3806 & 1024) != 0)
                        {
                            if (DeferredDebug_1.gWet.z <= 0.0)
                            {
                                _9923 = _9954;
                                _9924 = _9955;
                                _9925 = _9956;
                                break;
                            }
                            bool _5261 = DeferredDebug_1.gPuddle.x > 0.5;
                            float _5222;
                            if (_5261)
                            {
                                float _5264 = _3802.z;
                                float _5295;
                                do
                                {
                                    if (_5264 >= 1.5)
                                    {
                                        _5295 = _5264 - 2.0;
                                        break;
                                    }
                                    float _5296;
                                    if (_5264 < 0.0)
                                    {
                                        _5296 = (-1.0) - _5264;
                                    }
                                    else
                                    {
                                        _5296 = _5264;
                                    }
                                    _5295 = _5296;
                                    break;
                                } while(false);
                                _5222 = clamp(_5295, 0.0, 1.0);
                            }
                            else
                            {
                                _5222 = 0.0;
                            }
                            _9954 = mix(clamp(_3799.w * DeferredDebug_1.gWet.x, 0.0, 1.0), DeferredDebug_1.gPuddle.w, _5222) * DeferredDebug_1.gWet.w;
                            _9955 = DeferredDebug_1.gWet.y;
                            if (_5261)
                            {
                                _5222 = mix(DeferredDebug_1.gPuddle.y, DeferredDebug_1.gPuddle.z, _5222);
                            }
                            else
                            {
                                _5222 = sqrt(2.0 / (max(DeferredDebug_1.gWet.z, 0.0) + 2.0));
                            }
                            _9956 = _5222;
                        }
                        else
                        {
                            bool _5221;
                            if (DeferredDebug_1.gPaint.x > 0.0)
                            {
                                _5221 = _3802.z >= 0.0;
                            }
                            else
                            {
                                _5221 = false;
                            }
                            if (_5221)
                            {
                                _9954 = _3799.w;
                                _9955 = DeferredDebug_1.gPaint.x;
                                _9956 = DeferredDebug_1.gPaint.z;
                            }
                        }
                        _9923 = _9954;
                        _9924 = _9955;
                        _9925 = _9956;
                        break;
                    } while(false);
                    if (_9923 <= 0.0)
                    {
                        _5178 = vec3(0.0);
                        break;
                    }
                    vec3 _5321;
                    if (_3802.z >= 1.5)
                    {
                        float _5384 = _3802.x;
                        float _5389 = (1.0 - abs(_5384)) - abs(_3802.y);
                        vec3 _5379 = vec3(_5384, _3802.y, _5389);
                        if (_5389 < 0.0)
                        {
                            float _5380;
                            if (_5379.x >= 0.0)
                            {
                                _5380 = 1.0;
                            }
                            else
                            {
                                _5380 = -1.0;
                            }
                            float _5381;
                            if (_5379.y >= 0.0)
                            {
                                _5381 = 1.0;
                            }
                            else
                            {
                                _5381 = -1.0;
                            }
                            vec2 _5413 = (vec2(1.0) - abs(_5379.yx)) * vec2(_5380, _5381);
                            vec3 _10037 = _5379;
                            _10037.x = _5413.x;
                            _10037.y = _5413.y;
                            _5379 = _10037;
                        }
                        _5321 = normalize(_5379.xzy);
                    }
                    else
                    {
                        vec2 _5341 = (_3802.xy * 2.0) - vec2(1.0);
                        float _5342 = _5341.x;
                        float _5347 = (1.0 - abs(_5342)) - abs(_5341.y);
                        vec3 _5334 = vec3(_5342, _5341.y, _5347);
                        if (_5347 < 0.0)
                        {
                            float _5335;
                            if (_5334.x >= 0.0)
                            {
                                _5335 = 1.0;
                            }
                            else
                            {
                                _5335 = -1.0;
                            }
                            float _5336;
                            if (_5334.y >= 0.0)
                            {
                                _5336 = 1.0;
                            }
                            else
                            {
                                _5336 = -1.0;
                            }
                            vec2 _5371 = (vec2(1.0) - abs(_5334.yx)) * vec2(_5335, _5336);
                            vec3 _10033 = _5334;
                            _10033.x = _5371.x;
                            _10033.y = _5371.y;
                            _5334 = _10033;
                        }
                        _5321 = normalize(_5334);
                    }
                    float _5433 = DeferredDebug_1.gDepth.y / (texture(tex3, uv).x - DeferredDebug_1.gDepth.x);
                    vec2 _5447 = ((((uv * DeferredDebug_1.gClusters.zw) - DeferredDebug_1.gViewport.xy) * DeferredDebug_1.gViewport.zw) * 2.0) - vec2(1.0);
                    vec4 _5472 = (vec4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * sqrt(clamp(_9925, 0.0, 1.0))) + vec4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                    float _5473 = _5472.x;
                    vec2 _5484 = (vec2(-1.03999996185302734375, 1.03999996185302734375) * ((min(_5473 * _5473, exp2((-9.27999973297119140625) * clamp(dot(_5321, normalize(-vec3(((_5447.x - DeferredDebug_1.gProjection.z) * _5433) / DeferredDebug_1.gProjection.x, (((-_5447.y) - DeferredDebug_1.gProjection.w) * _5433) / DeferredDebug_1.gProjection.y, _5433))), 0.0, 1.0))) * _5473) + _5472.y)) + _5472.zw;
                    float _5207 = sqrt(clamp(_9923 * ((_9924 * _5484.x) + _5484.y), 0.0, 1.0));
                    vec3 _5179;
                    if ((_3806 & 1024) != 0)
                    {
                        _5179 = vec3(0.20000000298023223876953125, 0.60000002384185791015625, 1.0) * _5207;
                    }
                    else
                    {
                        _5179 = vec3(1.0, 0.60000002384185791015625, 0.20000000298023223876953125) * _5207;
                    }
                    _5178 = _5179;
                    break;
                } while(false);
                _3793 = _5178;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 17)
            {
                vec3 _5490;
                do
                {
                    float _9855;
                    float _9857;
                    bool _9859;
                    do
                    {
                        float _9886 = 0.0;
                        float _9888 = 1.0;
                        bool _9890 = false;
                        if ((_3806 & 3) != 1)
                        {
                            _9855 = _9886;
                            _9857 = _9888;
                            _9859 = _9890;
                            break;
                        }
                        if ((_3806 & 1024) != 0)
                        {
                            if (DeferredDebug_1.gWet.z <= 0.0)
                            {
                                _9855 = _9886;
                                _9857 = _9888;
                                _9859 = _9890;
                                break;
                            }
                            bool _5590 = DeferredDebug_1.gPuddle.x > 0.5;
                            float _5551;
                            if (_5590)
                            {
                                float _5593 = _3802.z;
                                float _5624;
                                do
                                {
                                    if (_5593 >= 1.5)
                                    {
                                        _5624 = _5593 - 2.0;
                                        break;
                                    }
                                    float _5625;
                                    if (_5593 < 0.0)
                                    {
                                        _5625 = (-1.0) - _5593;
                                    }
                                    else
                                    {
                                        _5625 = _5593;
                                    }
                                    _5624 = _5625;
                                    break;
                                } while(false);
                                _5551 = clamp(_5624, 0.0, 1.0);
                            }
                            else
                            {
                                _5551 = 0.0;
                            }
                            _9886 = mix(clamp(_3799.w * DeferredDebug_1.gWet.x, 0.0, 1.0), DeferredDebug_1.gPuddle.w, _5551) * DeferredDebug_1.gWet.w;
                            if (_5590)
                            {
                                _5551 = mix(DeferredDebug_1.gPuddle.y, DeferredDebug_1.gPuddle.z, _5551);
                            }
                            else
                            {
                                _5551 = sqrt(2.0 / (max(DeferredDebug_1.gWet.z, 0.0) + 2.0));
                            }
                            _9888 = _5551;
                            _9890 = true;
                        }
                        else
                        {
                            bool _5550;
                            if (DeferredDebug_1.gPaint.x > 0.0)
                            {
                                _5550 = _3802.z >= 0.0;
                            }
                            else
                            {
                                _5550 = false;
                            }
                            if (_5550)
                            {
                                _9886 = _3799.w;
                                _9888 = DeferredDebug_1.gPaint.z;
                                _9890 = DeferredDebug_1.gPaint.y > 0.5;
                            }
                        }
                        _9855 = _9886;
                        _9857 = _9888;
                        _9859 = _9890;
                        break;
                    } while(false);
                    bool _5491;
                    if (_9855 <= 0.0)
                    {
                        _5491 = true;
                    }
                    else
                    {
                        _5491 = !_9859;
                    }
                    if (_5491)
                    {
                        _5490 = vec3(0.0);
                        break;
                    }
                    if (DeferredDebug_1.gSsr.target.w <= 0.0)
                    {
                        _5490 = vec3(0.300000011920928955078125);
                        break;
                    }
                    vec4 _5659 = texture(tex3, uv);
                    float _5664 = DeferredDebug_1.gDepth.y / (_5659.x - DeferredDebug_1.gDepth.x);
                    vec2 _5678 = ((((uv * DeferredDebug_1.gClusters.zw) - DeferredDebug_1.gViewport.xy) * DeferredDebug_1.gViewport.zw) * 2.0) - vec2(1.0);
                    vec3 _5697 = vec3(((_5678.x - DeferredDebug_1.gProjection.z) * _5664) / DeferredDebug_1.gProjection.x, (((-_5678.y) - DeferredDebug_1.gProjection.w) * _5664) / DeferredDebug_1.gProjection.y, _5664);
                    vec3 _5698;
                    if (_3802.z >= 1.5)
                    {
                        float _5761 = _3802.x;
                        float _5766 = (1.0 - abs(_5761)) - abs(_3802.y);
                        vec3 _5756 = vec3(_5761, _3802.y, _5766);
                        if (_5766 < 0.0)
                        {
                            float _5757;
                            if (_5756.x >= 0.0)
                            {
                                _5757 = 1.0;
                            }
                            else
                            {
                                _5757 = -1.0;
                            }
                            float _5758;
                            if (_5756.y >= 0.0)
                            {
                                _5758 = 1.0;
                            }
                            else
                            {
                                _5758 = -1.0;
                            }
                            vec2 _5790 = (vec2(1.0) - abs(_5756.yx)) * vec2(_5757, _5758);
                            vec3 _10045 = _5756;
                            _10045.x = _5790.x;
                            _10045.y = _5790.y;
                            _5756 = _10045;
                        }
                        _5698 = normalize(_5756.xzy);
                    }
                    else
                    {
                        vec2 _5718 = (_3802.xy * 2.0) - vec2(1.0);
                        float _5719 = _5718.x;
                        float _5724 = (1.0 - abs(_5719)) - abs(_5718.y);
                        vec3 _5711 = vec3(_5719, _5718.y, _5724);
                        if (_5724 < 0.0)
                        {
                            float _5712;
                            if (_5711.x >= 0.0)
                            {
                                _5712 = 1.0;
                            }
                            else
                            {
                                _5712 = -1.0;
                            }
                            float _5713;
                            if (_5711.y >= 0.0)
                            {
                                _5713 = 1.0;
                            }
                            else
                            {
                                _5713 = -1.0;
                            }
                            vec2 _5748 = (vec2(1.0) - abs(_5711.yx)) * vec2(_5712, _5713);
                            vec3 _10041 = _5711;
                            _10041.x = _5748.x;
                            _10041.y = _5748.y;
                            _5711 = _10041;
                        }
                        _5698 = normalize(_5711);
                    }
                    vec3 _5528 = reflect(-normalize(-_5697), _5698);
                    vec3 _5806 = _5697 + (_5698 * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_5697.z))));
                    float _5813 = fract(52.98291778564453125 * fract(dot(floor(uv * DeferredDebug_1.gClusters.zw), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _9740;
                    float _9741;
                    float _9742;
                    float _9743;
                    do
                    {
                        vec2 _9776 = vec2(0.0);
                        float _9777 = 0.0;
                        float _9778 = 0.0;
                        float _9779 = 0.0;
                        bool _5843;
                        if (DeferredDebug_1.gSsr.target.w <= 0.0)
                        {
                            _5843 = true;
                        }
                        else
                        {
                            _5843 = _9857 >= DeferredDebug_1.gSsr.params.w;
                        }
                        if (_5843)
                        {
                            _5843 = true;
                        }
                        else
                        {
                            _5843 = _5806.z <= 0.0500000007450580596923828125;
                        }
                        if (_5843)
                        {
                            _9740 = _9776;
                            _9741 = _9777;
                            _9742 = _9778;
                            _9743 = _9779;
                            break;
                        }
                        float _5844;
                        if (_5528.z < 0.0)
                        {
                            _5844 = min(DeferredDebug_1.gSsr.params.z, (_5806.z - 0.0500000007450580596923828125) / (-_5528.z));
                        }
                        else
                        {
                            _5844 = DeferredDebug_1.gSsr.params.z;
                        }
                        if (_5844 <= 0.0)
                        {
                            _9740 = _9776;
                            _9741 = _9777;
                            _9742 = _9778;
                            _9743 = _9779;
                            break;
                        }
                        vec3 _5915 = _5806 + (_5528 * _5844);
                        float _6204 = _5806.z;
                        vec3 _6225 = vec3((((vec2(((_5806.x * DeferredDebug_1.gSsr.projection.x) / _6204) + DeferredDebug_1.gSsr.projection.z, -(((_5806.y * DeferredDebug_1.gSsr.projection.y) / _6204) + DeferredDebug_1.gSsr.projection.w)) * 0.5) + vec2(0.5)) / DeferredDebug_1.gSsr.viewport.zw) + DeferredDebug_1.gSsr.viewport.xy, 1.0 / _6204);
                        float _6232 = _5915.z;
                        vec3 _6253 = vec3((((vec2(((_5915.x * DeferredDebug_1.gSsr.projection.x) / _6232) + DeferredDebug_1.gSsr.projection.z, -(((_5915.y * DeferredDebug_1.gSsr.projection.y) / _6232) + DeferredDebug_1.gSsr.projection.w)) * 0.5) + vec2(0.5)) / DeferredDebug_1.gSsr.viewport.zw) + DeferredDebug_1.gSsr.viewport.xy, 1.0 / _6232);
                        vec2 _5925 = (DeferredDebug_1.gSsr.viewport.xy + (vec2(1.0) / DeferredDebug_1.gSsr.viewport.zw)) - vec2(1.0);
                        vec2 _5926 = _6253.xy;
                        vec2 _5927 = _6225.xy;
                        vec2 _5928 = _5926 - _5927;
                        float _5929 = length(_5928);
                        float _6257 = _5928.x;
                        float _6254;
                        if (_6257 > 0.0)
                        {
                            _6254 = min(1.0, (_5925.x - _6225.x) / _6257);
                        }
                        else
                        {
                            if (_6257 < 0.0)
                            {
                                _6254 = min(1.0, (DeferredDebug_1.gSsr.viewport.x - _6225.x) / _6257);
                            }
                            else
                            {
                                _6254 = 1.0;
                            }
                        }
                        float _6276 = _5928.y;
                        if (_6276 > 0.0)
                        {
                            _6254 = min(_6254, (_5925.y - _6225.y) / _6276);
                        }
                        else
                        {
                            if (_6276 < 0.0)
                            {
                                _6254 = min(_6254, (DeferredDebug_1.gSsr.viewport.y - _6225.y) / _6276);
                            }
                        }
                        float _6297 = max(_6254, 0.0);
                        if ((_5929 * _6297) < 1.5)
                        {
                            _9740 = _9776;
                            _9741 = _9777;
                            _9742 = _9778;
                            _9743 = _9779;
                            break;
                        }
                        int _5938 = clamp(int(DeferredDebug_1.gSsr.params.x), 1, 64);
                        float _5847 = -1.0;
                        _5843 = true;
                        bool _5845 = false;
                        float _5848 = _5806.z;
                        float _5849 = 0.0;
                        int _5851 = 0;
                        int _5852 = 0;
                        float _5940 = _6225.z;
                        float _5941 = _6253.z;
                        float _5945 = float(_5938);
                        float _5949 = _5941 - _5940;
                        float _5853;
                        float _5854;
                        bool _5855;
                        bool _5856;
                        bool _5857;
                        bool _5858;
                        bool _5859;
                        bool _5860;
                        bool _5861;
                        float _5866;
                        float _5867;
                        for (;;)
                        {
                            if (!(_5851 < 128))
                            {
                                _5853 = -1.0;
                                break;
                            }
                            if (_5852 >= _5938)
                            {
                                _5853 = -1.0;
                                break;
                            }
                            float _5968 = (((float(_5852) + 1.0) - _5813) / _5945) * _6297;
                            float _5970 = 1.0 / mix(_5940, _5941, _5968);
                            float _5973 = (_5847 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_5843)
                            {
                                _5855 = !_5845;
                            }
                            else
                            {
                                _5855 = false;
                            }
                            if (_5855)
                            {
                                _5856 = _5847 > 0.0;
                            }
                            else
                            {
                                _5856 = false;
                            }
                            if (_5856)
                            {
                                _5857 = _5848 < _5973;
                            }
                            else
                            {
                                _5857 = false;
                            }
                            if (_5857)
                            {
                                _5858 = _5973 < _5970;
                            }
                            else
                            {
                                _5858 = false;
                            }
                            if (_5858)
                            {
                                float _6003 = ((1.0 / _5973) - _5940) / _5949;
                                if (_6003 > _5849)
                                {
                                    _5859 = _6003 < _5968;
                                }
                                else
                                {
                                    _5859 = false;
                                }
                                if (_5859)
                                {
                                    _5853 = _6003;
                                    _5854 = _5973;
                                }
                                else
                                {
                                    _5853 = _5968;
                                    _5854 = _5970;
                                }
                            }
                            else
                            {
                                _5859 = _5858;
                                _5853 = _5968;
                                _5854 = _5970;
                            }
                            if (!_5859)
                            {
                                _5852++;
                            }
                            if ((_5853 * _5929) >= 1.5)
                            {
                                float _6025 = _5853;
                                vec2 _6027 = mix(_5927, _5926, vec2(_6025));
                                vec4 _6307 = texelFetch(tex11, ivec2(int(_6027.x), int(_6027.y)), 0);
                                float _6309 = _6307.w;
                                float _6030 = _5854 - _6309;
                                if (_6030 > 0.0)
                                {
                                    _5860 = _5843;
                                }
                                else
                                {
                                    _5860 = false;
                                }
                                if (_5860)
                                {
                                    _5861 = _6030 < (DeferredDebug_1.gSsr.params.y + abs(_5854 - _5848));
                                }
                                else
                                {
                                    _5861 = false;
                                }
                                if (_5861)
                                {
                                    float _5862 = _5849;
                                    float _5863 = _5853;
                                    int _5864 = 0;
                                    for (;;)
                                    {
                                        if (!(_5864 < 5))
                                        {
                                            break;
                                        }
                                        float _6061 = (_5862 + _5863) * 0.5;
                                        vec2 _6065 = mix(_5927, _5926, vec2(_6061));
                                        if ((1.0 / mix(_5940, _5941, _6061)) > texelFetch(tex11, ivec2(int(_6065.x), int(_6065.y)), 0).w)
                                        {
                                            _5866 = _5862;
                                            _5867 = _6061;
                                        }
                                        else
                                        {
                                            _5866 = _6061;
                                            _5867 = _5863;
                                        }
                                        _5862 = _5866;
                                        _5863 = _5867;
                                        _5864++;
                                        continue;
                                    }
                                    float _6083 = 1.0 / mix(_5940, _5941, _5862);
                                    float _6086 = 1.0 / mix(_5940, _5941, _5863);
                                    vec2 _6091 = mix(_5927, _5926, vec2(_5863));
                                    if ((_6086 - texelFetch(tex11, ivec2(int(_6091.x), int(_6091.y)), 0).w) <= (DeferredDebug_1.gSsr.params.y + abs(_6086 - _6083)))
                                    {
                                        vec2 _6337 = mix(_5927, _5926, vec2(_5862)) - vec2(0.5);
                                        vec2 _6338 = floor(_6337);
                                        vec2 _6339 = _6337 - _6338;
                                        vec2 _6341 = _6338 + vec2(0.5);
                                        vec2 _6343 = _6338 + vec2(1.5, 0.5);
                                        float _6345 = _6339.x;
                                        vec2 _6347 = _6338 + vec2(0.5, 1.5);
                                        vec2 _6349 = _6338 + vec2(1.5);
                                        float _6101 = _6083 - mix(mix(texelFetch(tex11, ivec2(int(_6341.x), int(_6341.y)), 0).w, texelFetch(tex11, ivec2(int(_6343.x), int(_6343.y)), 0).w, _6345), mix(texelFetch(tex11, ivec2(int(_6347.x), int(_6347.y)), 0).w, texelFetch(tex11, ivec2(int(_6349.x), int(_6349.y)), 0).w, _6345), _6339.y);
                                        vec2 _6405 = mix(_5927, _5926, vec2(_5863)) - vec2(0.5);
                                        vec2 _6406 = floor(_6405);
                                        vec2 _6407 = _6405 - _6406;
                                        vec2 _6409 = _6406 + vec2(0.5);
                                        vec2 _6411 = _6406 + vec2(1.5, 0.5);
                                        float _6413 = _6407.x;
                                        vec2 _6415 = _6406 + vec2(0.5, 1.5);
                                        vec2 _6417 = _6406 + vec2(1.5);
                                        float _6106 = _6086 - mix(mix(texelFetch(tex11, ivec2(int(_6409.x), int(_6409.y)), 0).w, texelFetch(tex11, ivec2(int(_6411.x), int(_6411.y)), 0).w, _6413), mix(texelFetch(tex11, ivec2(int(_6415.x), int(_6415.y)), 0).w, texelFetch(tex11, ivec2(int(_6417.x), int(_6417.y)), 0).w, _6413), _6407.y);
                                        if (_6106 > _6101)
                                        {
                                            _5847 = max(_5862 + ((_5863 - _5862) * clamp((-_6101) / (_6106 - _6101), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _5847 = _5863;
                                        }
                                        _5853 = _5847;
                                        break;
                                    }
                                }
                                _5847 = _6309;
                                _5843 = _6030 <= 0.0;
                            }
                            _5845 = _5859;
                            _5848 = _5854;
                            _5849 = _5853;
                            _5851++;
                            continue;
                        }
                        if (_5853 < 0.0)
                        {
                            _9740 = _9776;
                            _9741 = _9777;
                            _9742 = _9778;
                            _9743 = _9779;
                            break;
                        }
                        vec2 _9805 = mix(_5927, _5926, vec2(_5853));
                        float _9806 = 1.0 / mix(_5940, _5941, _5853);
                        float _6494 = _5806.z;
                        float _6495 = _5915.z - _6494;
                        float _6488;
                        if (abs(_6495) > 9.9999997473787516355514526367188e-05)
                        {
                            _6488 = clamp(((1.0 / mix(_5940, _5941, _5853)) - _6494) / _6495, 0.0, 1.0);
                        }
                        else
                        {
                            _6488 = _5853;
                        }
                        float _9807 = _6488 * _5844;
                        vec2 _6172 = min(_9805 - DeferredDebug_1.gSsr.viewport.xy, _5925 - _9805) * DeferredDebug_1.gSsr.viewport.zw;
                        if (DeferredDebug_1.gSsr.fade.x > 0.0)
                        {
                            _5854 = clamp(min(_6172.x, _6172.y) / DeferredDebug_1.gSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _5854 = 1.0;
                        }
                        _9740 = _9805;
                        _9741 = _9806;
                        _9742 = _9807;
                        _9743 = ((_5854 * clamp((_5528.z + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_9807 / DeferredDebug_1.gSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(DeferredDebug_1.gSsr.params.w * 0.60000002384185791015625, DeferredDebug_1.gSsr.params.w, _9857));
                        break;
                    } while(false);
                    vec4 _6507;
                    do
                    {
                        if (_9743 <= 0.0)
                        {
                            _6507 = vec4(0.0);
                            break;
                        }
                        float _6524 = ((_9857 * DeferredDebug_1.gSsr.fade.y) * _9742) * ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9741, 0.0500000007450580596923828125)));
                        vec3 _6508;
                        if (false)
                        {
                            float _6540 = (DeferredDebug_1.gSsr.viewport.y + (1.0 / DeferredDebug_1.gSsr.viewport.w)) - 1.0;
                            float _6549 = clamp(log2(max(max(_6524, _6524 * 0.5), 1.0)), 0.0, DeferredDebug_1.gSsr.target.z);
                            int _6509 = 0;
                            _6508 = vec3(0.0);
                            vec3 _6806;
                            float _6961;
                            float _6978;
                            float _6995;
                            for (;;)
                            {
                                if (!(_6509 < 4))
                                {
                                    break;
                                }
                                vec2 _6570 = vec2(_9740.x, clamp(_9740.y + ((((float(_6509) + _5813) * 0.5) - 1.0) * _6524), DeferredDebug_1.gSsr.viewport.y, _6540));
                                _6805 = false;
                                do
                                {
                                    float _6819 = 1.0 / ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9741, 0.0500000007450580596923828125)));
                                    vec2 _6822 = _6570 / DeferredDebug_1.gSsr.target.xy;
                                    int _6807 = 0;
                                    float _6808 = _6549;
                                    float _6809 = 1.0;
                                    vec3 _6810 = vec3(0.0);
                                    vec2 _6824 = _6570 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_6807 < 8))
                                        {
                                            break;
                                        }
                                        if (_6808 <= 0.0)
                                        {
                                            break;
                                        }
                                        vec4 _6839 = textureLod(tex11, _6822, _6808);
                                        float _6966 = (0.25 + (0.0500000007450580596923828125 * _9741)) + (exp2(_6808) * _6819);
                                        float _6968 = abs(_6839.w - _9741);
                                        if (_6968 < (2.0 * _6966))
                                        {
                                            _6961 = clamp(2.0 - (_6968 / _6966), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6961 = 0.0;
                                        }
                                        float _6846 = _6809;
                                        float _6847 = _6961 * _6846;
                                        vec3 _6851 = _6810 + (_6839.xyz * _6847);
                                        float _6853 = _6846 - _6847;
                                        if (_6853 <= 0.001000000047497451305389404296875)
                                        {
                                            _6805 = true;
                                            _6806 = _6851;
                                            break;
                                        }
                                        _6807++;
                                        _6808 -= 1.0;
                                        _6809 = _6853;
                                        _6810 = _6851;
                                        continue;
                                    }
                                    if (_6805)
                                    {
                                        break;
                                    }
                                    vec4 _6868 = textureLod(tex11, _6822, 0.0);
                                    vec4 _6811 = _6868;
                                    float _6983 = (0.25 + (0.0500000007450580596923828125 * _9741)) + _6819;
                                    float _6985 = abs(_6868.w - _9741);
                                    if (_6985 < (2.0 * _6983))
                                    {
                                        _6978 = clamp(2.0 - (_6985 / _6983), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6978 = 0.0;
                                    }
                                    if (_6978 < 1.0)
                                    {
                                        vec2 _6874 = floor(_6824);
                                        vec2 _6875 = _6824 - _6874;
                                        int _6812 = 0;
                                        vec3 _6814 = vec3(0.0);
                                        float _6813 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_6812 < 4))
                                            {
                                                break;
                                            }
                                            int _6884 = _6812;
                                            vec2 _6890 = vec2(float(_6884 & 1), float(_6884 >> 1));
                                            vec2 _6893 = (_6874 + _6890) + vec2(0.5);
                                            vec4 _6901 = texelFetch(tex11, ivec2(int(_6893.x), int(_6893.y)), 0);
                                            vec2 _6905 = mix(vec2(1.0) - _6875, _6875, _6890);
                                            float _7000 = (0.25 + (0.0500000007450580596923828125 * _9741)) + _6819;
                                            float _7002 = abs(_6901.w - _9741);
                                            if (_7002 < (2.0 * _7000))
                                            {
                                                _6995 = clamp(2.0 - (_7002 / _7000), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _6995 = 0.0;
                                            }
                                            float _6911 = (_6905.x * _6905.y) * _6995;
                                            _6812++;
                                            _6814 += (_6901.xyz * _6911);
                                            _6813 += _6911;
                                            continue;
                                        }
                                        if (_6813 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _6931 = _6811;
                                            vec3 _6934 = mix(_6814 / vec3(_6813), _6931.xyz, vec3(_6978));
                                            vec4 _10056 = _6931;
                                            _10056.x = _6934.x;
                                            _10056.y = _6934.y;
                                            _10056.z = _6934.z;
                                            _6811 = _10056;
                                        }
                                    }
                                    _6805 = true;
                                    _6806 = _6810 + (_6811.xyz * _6809);
                                    break;
                                } while(false);
                                _6509++;
                                _6508 += _6806;
                                continue;
                            }
                            _6508 *= vec3(0.25);
                        }
                        else
                        {
                            _6598 = false;
                            vec3 _6599;
                            do
                            {
                                float _6612 = 1.0 / ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9741, 0.0500000007450580596923828125)));
                                vec2 _6615 = _9740 / DeferredDebug_1.gSsr.target.xy;
                                int _6600 = 0;
                                float _6601 = clamp(log2(max(_6524, 1.0)), 0.0, DeferredDebug_1.gSsr.target.z);
                                float _6602 = 1.0;
                                vec3 _6603 = vec3(0.0);
                                vec2 _6617 = _9740 - vec2(0.5);
                                float _6754;
                                for (;;)
                                {
                                    if (!(_6600 < 8))
                                    {
                                        break;
                                    }
                                    if (_6601 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _6631 = _6601;
                                    vec4 _6632 = textureLod(tex11, _6615, _6631);
                                    float _6759 = (0.25 + (0.0500000007450580596923828125 * _9741)) + (exp2(_6631) * _6612);
                                    float _6761 = abs(_6632.w - _9741);
                                    if (_6761 < (2.0 * _6759))
                                    {
                                        _6754 = clamp(2.0 - (_6761 / _6759), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _6754 = 0.0;
                                    }
                                    float _6639 = _6602;
                                    float _6640 = _6754 * _6639;
                                    vec3 _6644 = _6603 + (_6632.xyz * _6640);
                                    float _6646 = _6639 - _6640;
                                    if (_6646 <= 0.001000000047497451305389404296875)
                                    {
                                        _6598 = true;
                                        _6599 = _6644;
                                        break;
                                    }
                                    _6600++;
                                    _6601 -= 1.0;
                                    _6602 = _6646;
                                    _6603 = _6644;
                                    continue;
                                }
                                if (_6598)
                                {
                                    break;
                                }
                                vec4 _6661 = textureLod(tex11, _6615, 0.0);
                                vec4 _6604 = _6661;
                                float _6776 = (0.25 + (0.0500000007450580596923828125 * _9741)) + _6612;
                                float _6778 = abs(_6661.w - _9741);
                                float _6771;
                                if (_6778 < (2.0 * _6776))
                                {
                                    _6771 = clamp(2.0 - (_6778 / _6776), 0.0, 1.0);
                                }
                                else
                                {
                                    _6771 = 0.0;
                                }
                                if (_6771 < 1.0)
                                {
                                    vec2 _6667 = floor(_6617);
                                    vec2 _6668 = _6617 - _6667;
                                    int _6605 = 0;
                                    vec3 _6607 = vec3(0.0);
                                    float _6606 = 0.0;
                                    float _6788;
                                    for (;;)
                                    {
                                        if (!(_6605 < 4))
                                        {
                                            break;
                                        }
                                        int _6677 = _6605;
                                        vec2 _6683 = vec2(float(_6677 & 1), float(_6677 >> 1));
                                        vec2 _6686 = (_6667 + _6683) + vec2(0.5);
                                        vec4 _6694 = texelFetch(tex11, ivec2(int(_6686.x), int(_6686.y)), 0);
                                        vec2 _6698 = mix(vec2(1.0) - _6668, _6668, _6683);
                                        float _6793 = (0.25 + (0.0500000007450580596923828125 * _9741)) + _6612;
                                        float _6795 = abs(_6694.w - _9741);
                                        if (_6795 < (2.0 * _6793))
                                        {
                                            _6788 = clamp(2.0 - (_6795 / _6793), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6788 = 0.0;
                                        }
                                        float _6704 = (_6698.x * _6698.y) * _6788;
                                        _6605++;
                                        _6607 += (_6694.xyz * _6704);
                                        _6606 += _6704;
                                        continue;
                                    }
                                    if (_6606 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _6724 = _6604;
                                        vec3 _6727 = mix(_6607 / vec3(_6606), _6724.xyz, vec3(_6771));
                                        vec4 _10050 = _6724;
                                        _10050.x = _6727.x;
                                        _10050.y = _6727.y;
                                        _10050.z = _6727.z;
                                        _6604 = _10050;
                                    }
                                }
                                _6598 = true;
                                _6599 = _6603 + (_6604.xyz * _6602);
                                break;
                            } while(false);
                            _6508 = _6599;
                        }
                        _6507 = vec4(_6508, _9743);
                        break;
                    } while(false);
                    if (_6507.w <= 0.0)
                    {
                        _5490 = vec3(0.300000011920928955078125, 0.0, 0.0);
                        break;
                    }
                    _5490 = mix(vec3(1.0, 0.449999988079071044921875, 0.0), vec3(0.100000001490116119384765625, 1.0, 0.20000000298023223876953125), vec3(_6507.w));
                    break;
                } while(false);
                _3793 = _5490;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 18)
            {
                vec3 _7013;
                do
                {
                    bool _7014;
                    if ((_3806 & 3) != 1)
                    {
                        _7014 = true;
                    }
                    else
                    {
                        _7014 = (_3806 & 1024) == 0;
                    }
                    if (_7014)
                    {
                        _7013 = vec3(0.0);
                        break;
                    }
                    if (DeferredDebug_1.gPuddle.x <= 0.5)
                    {
                        _7013 = vec3(0.300000011920928955078125);
                        break;
                    }
                    float _7036 = _3802.z;
                    float _7050;
                    do
                    {
                        if (_7036 >= 1.5)
                        {
                            _7050 = _7036 - 2.0;
                            break;
                        }
                        float _7051;
                        if (_7036 < 0.0)
                        {
                            _7051 = (-1.0) - _7036;
                        }
                        else
                        {
                            _7051 = _7036;
                        }
                        _7050 = _7051;
                        break;
                    } while(false);
                    _7013 = mix(vec3(0.119999997317790985107421875, 0.100000001490116119384765625, 0.07999999821186065673828125), vec3(0.20000000298023223876953125, 0.75, 1.0), vec3(clamp(_7050, 0.0, 1.0)));
                    break;
                } while(false);
                _3793 = _7013;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 19)
            {
                vec3 _7068;
                do
                {
                    float _9668;
                    float _9670;
                    float _9671;
                    bool _9672;
                    do
                    {
                        float _9699 = 0.0;
                        float _9701 = 1.0;
                        float _9702 = 1.0;
                        bool _9703 = false;
                        if ((_3806 & 3) != 1)
                        {
                            _9668 = _9699;
                            _9670 = _9701;
                            _9671 = _9702;
                            _9672 = _9703;
                            break;
                        }
                        if ((_3806 & 1024) != 0)
                        {
                            if (DeferredDebug_1.gWet.z <= 0.0)
                            {
                                _9668 = _9699;
                                _9670 = _9701;
                                _9671 = _9702;
                                _9672 = _9703;
                                break;
                            }
                            bool _7204 = DeferredDebug_1.gPuddle.x > 0.5;
                            float _7165;
                            if (_7204)
                            {
                                float _7207 = _3802.z;
                                float _7238;
                                do
                                {
                                    if (_7207 >= 1.5)
                                    {
                                        _7238 = _7207 - 2.0;
                                        break;
                                    }
                                    float _7239;
                                    if (_7207 < 0.0)
                                    {
                                        _7239 = (-1.0) - _7207;
                                    }
                                    else
                                    {
                                        _7239 = _7207;
                                    }
                                    _7238 = _7239;
                                    break;
                                } while(false);
                                _7165 = clamp(_7238, 0.0, 1.0);
                            }
                            else
                            {
                                _7165 = 0.0;
                            }
                            _9699 = mix(clamp(_3799.w * DeferredDebug_1.gWet.x, 0.0, 1.0), DeferredDebug_1.gPuddle.w, _7165) * DeferredDebug_1.gWet.w;
                            if (_7204)
                            {
                                _7165 = mix(DeferredDebug_1.gPuddle.y, DeferredDebug_1.gPuddle.z, _7165);
                            }
                            else
                            {
                                _7165 = sqrt(2.0 / (max(DeferredDebug_1.gWet.z, 0.0) + 2.0));
                            }
                            _9701 = _7165;
                            _9702 = mix(DeferredDebug_1.gStretch.x, 1.0, _7165);
                            _9703 = true;
                        }
                        else
                        {
                            bool _7164;
                            if (DeferredDebug_1.gPaint.x > 0.0)
                            {
                                _7164 = _3802.z >= 0.0;
                            }
                            else
                            {
                                _7164 = false;
                            }
                            if (_7164)
                            {
                                _9699 = _3799.w;
                                _9701 = DeferredDebug_1.gPaint.z;
                                _9703 = DeferredDebug_1.gPaint.y > 0.5;
                            }
                        }
                        _9668 = _9699;
                        _9670 = _9701;
                        _9671 = _9702;
                        _9672 = _9703;
                        break;
                    } while(false);
                    bool _7069;
                    if (_9668 <= 0.0)
                    {
                        _7069 = true;
                    }
                    else
                    {
                        _7069 = !_9672;
                    }
                    if (_7069)
                    {
                        _7068 = vec3(0.0);
                        break;
                    }
                    if (DeferredDebug_1.gSsr.target.w <= 0.0)
                    {
                        _7068 = vec3(0.300000011920928955078125);
                        break;
                    }
                    vec2 _7105 = uv * DeferredDebug_1.gClusters.zw;
                    vec4 _7273 = texture(tex3, uv);
                    float _7278 = DeferredDebug_1.gDepth.y / (_7273.x - DeferredDebug_1.gDepth.x);
                    vec2 _7292 = ((((uv * DeferredDebug_1.gClusters.zw) - DeferredDebug_1.gViewport.xy) * DeferredDebug_1.gViewport.zw) * 2.0) - vec2(1.0);
                    vec3 _7311 = vec3(((_7292.x - DeferredDebug_1.gProjection.z) * _7278) / DeferredDebug_1.gProjection.x, (((-_7292.y) - DeferredDebug_1.gProjection.w) * _7278) / DeferredDebug_1.gProjection.y, _7278);
                    vec3 _7312;
                    if (_3802.z >= 1.5)
                    {
                        float _7375 = _3802.x;
                        float _7380 = (1.0 - abs(_7375)) - abs(_3802.y);
                        vec3 _7370 = vec3(_7375, _3802.y, _7380);
                        if (_7380 < 0.0)
                        {
                            float _7371;
                            if (_7370.x >= 0.0)
                            {
                                _7371 = 1.0;
                            }
                            else
                            {
                                _7371 = -1.0;
                            }
                            float _7372;
                            if (_7370.y >= 0.0)
                            {
                                _7372 = 1.0;
                            }
                            else
                            {
                                _7372 = -1.0;
                            }
                            vec2 _7404 = (vec2(1.0) - abs(_7370.yx)) * vec2(_7371, _7372);
                            vec3 _10065 = _7370;
                            _10065.x = _7404.x;
                            _10065.y = _7404.y;
                            _7370 = _10065;
                        }
                        _7312 = normalize(_7370.xzy);
                    }
                    else
                    {
                        vec2 _7332 = (_3802.xy * 2.0) - vec2(1.0);
                        float _7333 = _7332.x;
                        float _7338 = (1.0 - abs(_7333)) - abs(_7332.y);
                        vec3 _7325 = vec3(_7333, _7332.y, _7338);
                        if (_7338 < 0.0)
                        {
                            float _7326;
                            if (_7325.x >= 0.0)
                            {
                                _7326 = 1.0;
                            }
                            else
                            {
                                _7326 = -1.0;
                            }
                            float _7327;
                            if (_7325.y >= 0.0)
                            {
                                _7327 = 1.0;
                            }
                            else
                            {
                                _7327 = -1.0;
                            }
                            vec2 _7362 = (vec2(1.0) - abs(_7325.yx)) * vec2(_7326, _7327);
                            vec3 _10061 = _7325;
                            _10061.x = _7362.x;
                            _10061.y = _7362.y;
                            _7325 = _10061;
                        }
                        _7312 = normalize(_7325);
                    }
                    float _7419 = fract(52.98291778564453125 * fract(dot(floor(_7105), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    float _7420;
                    if (DeferredDebug_1.gSsrBlur.w > 0.0)
                    {
                        _7420 = smoothstep(0.0599999986588954925537109375, 0.100000001490116119384765625, _9670);
                    }
                    else
                    {
                        _7420 = 0.0;
                    }
                    vec4 _7070;
                    if (_7420 < 1.0)
                    {
                        vec3 _7437 = _7311 + (_7312 * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7311.z))));
                        vec3 _7120 = reflect(-normalize(-_7311), _7312);
                        vec2 _9552;
                        float _9553;
                        float _9554;
                        float _9555;
                        do
                        {
                            vec2 _9588 = vec2(0.0);
                            float _9589 = 0.0;
                            float _9590 = 0.0;
                            float _9591 = 0.0;
                            bool _7463;
                            if (DeferredDebug_1.gSsr.target.w <= 0.0)
                            {
                                _7463 = true;
                            }
                            else
                            {
                                _7463 = _9670 >= DeferredDebug_1.gSsr.params.w;
                            }
                            if (_7463)
                            {
                                _7463 = true;
                            }
                            else
                            {
                                _7463 = _7437.z <= 0.0500000007450580596923828125;
                            }
                            if (_7463)
                            {
                                _9552 = _9588;
                                _9553 = _9589;
                                _9554 = _9590;
                                _9555 = _9591;
                                break;
                            }
                            float _7464;
                            if (_7120.z < 0.0)
                            {
                                _7464 = min(DeferredDebug_1.gSsr.params.z, (_7437.z - 0.0500000007450580596923828125) / (-_7120.z));
                            }
                            else
                            {
                                _7464 = DeferredDebug_1.gSsr.params.z;
                            }
                            if (_7464 <= 0.0)
                            {
                                _9552 = _9588;
                                _9553 = _9589;
                                _9554 = _9590;
                                _9555 = _9591;
                                break;
                            }
                            vec3 _7535 = _7437 + (_7120 * _7464);
                            float _7824 = _7437.z;
                            vec3 _7845 = vec3((((vec2(((_7437.x * DeferredDebug_1.gSsr.projection.x) / _7824) + DeferredDebug_1.gSsr.projection.z, -(((_7437.y * DeferredDebug_1.gSsr.projection.y) / _7824) + DeferredDebug_1.gSsr.projection.w)) * 0.5) + vec2(0.5)) / DeferredDebug_1.gSsr.viewport.zw) + DeferredDebug_1.gSsr.viewport.xy, 1.0 / _7824);
                            float _7852 = _7535.z;
                            vec3 _7873 = vec3((((vec2(((_7535.x * DeferredDebug_1.gSsr.projection.x) / _7852) + DeferredDebug_1.gSsr.projection.z, -(((_7535.y * DeferredDebug_1.gSsr.projection.y) / _7852) + DeferredDebug_1.gSsr.projection.w)) * 0.5) + vec2(0.5)) / DeferredDebug_1.gSsr.viewport.zw) + DeferredDebug_1.gSsr.viewport.xy, 1.0 / _7852);
                            vec2 _7545 = (DeferredDebug_1.gSsr.viewport.xy + (vec2(1.0) / DeferredDebug_1.gSsr.viewport.zw)) - vec2(1.0);
                            vec2 _7546 = _7873.xy;
                            vec2 _7547 = _7845.xy;
                            vec2 _7548 = _7546 - _7547;
                            float _7549 = length(_7548);
                            float _7877 = _7548.x;
                            float _7874;
                            if (_7877 > 0.0)
                            {
                                _7874 = min(1.0, (_7545.x - _7845.x) / _7877);
                            }
                            else
                            {
                                if (_7877 < 0.0)
                                {
                                    _7874 = min(1.0, (DeferredDebug_1.gSsr.viewport.x - _7845.x) / _7877);
                                }
                                else
                                {
                                    _7874 = 1.0;
                                }
                            }
                            float _7896 = _7548.y;
                            if (_7896 > 0.0)
                            {
                                _7874 = min(_7874, (_7545.y - _7845.y) / _7896);
                            }
                            else
                            {
                                if (_7896 < 0.0)
                                {
                                    _7874 = min(_7874, (DeferredDebug_1.gSsr.viewport.y - _7845.y) / _7896);
                                }
                            }
                            float _7917 = max(_7874, 0.0);
                            if ((_7549 * _7917) < 1.5)
                            {
                                _9552 = _9588;
                                _9553 = _9589;
                                _9554 = _9590;
                                _9555 = _9591;
                                break;
                            }
                            int _7558 = clamp(int(DeferredDebug_1.gSsr.params.x), 1, 64);
                            float _7467 = -1.0;
                            _7463 = true;
                            bool _7465 = false;
                            float _7468 = _7437.z;
                            float _7469 = 0.0;
                            int _7471 = 0;
                            int _7472 = 0;
                            float _7560 = _7845.z;
                            float _7561 = _7873.z;
                            float _7565 = float(_7558);
                            float _7569 = _7561 - _7560;
                            float _7473;
                            float _7474;
                            bool _7475;
                            bool _7476;
                            bool _7477;
                            bool _7478;
                            bool _7479;
                            bool _7480;
                            bool _7481;
                            float _7486;
                            float _7487;
                            for (;;)
                            {
                                if (!(_7471 < 128))
                                {
                                    _7473 = -1.0;
                                    break;
                                }
                                if (_7472 >= _7558)
                                {
                                    _7473 = -1.0;
                                    break;
                                }
                                float _7588 = (((float(_7472) + 1.0) - _7419) / _7565) * _7917;
                                float _7590 = 1.0 / mix(_7560, _7561, _7588);
                                float _7593 = (_7467 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                                if (_7463)
                                {
                                    _7475 = !_7465;
                                }
                                else
                                {
                                    _7475 = false;
                                }
                                if (_7475)
                                {
                                    _7476 = _7467 > 0.0;
                                }
                                else
                                {
                                    _7476 = false;
                                }
                                if (_7476)
                                {
                                    _7477 = _7468 < _7593;
                                }
                                else
                                {
                                    _7477 = false;
                                }
                                if (_7477)
                                {
                                    _7478 = _7593 < _7590;
                                }
                                else
                                {
                                    _7478 = false;
                                }
                                if (_7478)
                                {
                                    float _7623 = ((1.0 / _7593) - _7560) / _7569;
                                    if (_7623 > _7469)
                                    {
                                        _7479 = _7623 < _7588;
                                    }
                                    else
                                    {
                                        _7479 = false;
                                    }
                                    if (_7479)
                                    {
                                        _7473 = _7623;
                                        _7474 = _7593;
                                    }
                                    else
                                    {
                                        _7473 = _7588;
                                        _7474 = _7590;
                                    }
                                }
                                else
                                {
                                    _7479 = _7478;
                                    _7473 = _7588;
                                    _7474 = _7590;
                                }
                                if (!_7479)
                                {
                                    _7472++;
                                }
                                if ((_7473 * _7549) >= 1.5)
                                {
                                    float _7645 = _7473;
                                    vec2 _7647 = mix(_7547, _7546, vec2(_7645));
                                    vec4 _7927 = texelFetch(tex11, ivec2(int(_7647.x), int(_7647.y)), 0);
                                    float _7929 = _7927.w;
                                    float _7650 = _7474 - _7929;
                                    if (_7650 > 0.0)
                                    {
                                        _7480 = _7463;
                                    }
                                    else
                                    {
                                        _7480 = false;
                                    }
                                    if (_7480)
                                    {
                                        _7481 = _7650 < (DeferredDebug_1.gSsr.params.y + abs(_7474 - _7468));
                                    }
                                    else
                                    {
                                        _7481 = false;
                                    }
                                    if (_7481)
                                    {
                                        float _7482 = _7469;
                                        float _7483 = _7473;
                                        int _7484 = 0;
                                        for (;;)
                                        {
                                            if (!(_7484 < 5))
                                            {
                                                break;
                                            }
                                            float _7681 = (_7482 + _7483) * 0.5;
                                            vec2 _7685 = mix(_7547, _7546, vec2(_7681));
                                            if ((1.0 / mix(_7560, _7561, _7681)) > texelFetch(tex11, ivec2(int(_7685.x), int(_7685.y)), 0).w)
                                            {
                                                _7486 = _7482;
                                                _7487 = _7681;
                                            }
                                            else
                                            {
                                                _7486 = _7681;
                                                _7487 = _7483;
                                            }
                                            _7482 = _7486;
                                            _7483 = _7487;
                                            _7484++;
                                            continue;
                                        }
                                        float _7703 = 1.0 / mix(_7560, _7561, _7482);
                                        float _7706 = 1.0 / mix(_7560, _7561, _7483);
                                        vec2 _7711 = mix(_7547, _7546, vec2(_7483));
                                        if ((_7706 - texelFetch(tex11, ivec2(int(_7711.x), int(_7711.y)), 0).w) <= (DeferredDebug_1.gSsr.params.y + abs(_7706 - _7703)))
                                        {
                                            vec2 _7957 = mix(_7547, _7546, vec2(_7482)) - vec2(0.5);
                                            vec2 _7958 = floor(_7957);
                                            vec2 _7959 = _7957 - _7958;
                                            vec2 _7961 = _7958 + vec2(0.5);
                                            vec2 _7963 = _7958 + vec2(1.5, 0.5);
                                            float _7965 = _7959.x;
                                            vec2 _7967 = _7958 + vec2(0.5, 1.5);
                                            vec2 _7969 = _7958 + vec2(1.5);
                                            float _7721 = _7703 - mix(mix(texelFetch(tex11, ivec2(int(_7961.x), int(_7961.y)), 0).w, texelFetch(tex11, ivec2(int(_7963.x), int(_7963.y)), 0).w, _7965), mix(texelFetch(tex11, ivec2(int(_7967.x), int(_7967.y)), 0).w, texelFetch(tex11, ivec2(int(_7969.x), int(_7969.y)), 0).w, _7965), _7959.y);
                                            vec2 _8025 = mix(_7547, _7546, vec2(_7483)) - vec2(0.5);
                                            vec2 _8026 = floor(_8025);
                                            vec2 _8027 = _8025 - _8026;
                                            vec2 _8029 = _8026 + vec2(0.5);
                                            vec2 _8031 = _8026 + vec2(1.5, 0.5);
                                            float _8033 = _8027.x;
                                            vec2 _8035 = _8026 + vec2(0.5, 1.5);
                                            vec2 _8037 = _8026 + vec2(1.5);
                                            float _7726 = _7706 - mix(mix(texelFetch(tex11, ivec2(int(_8029.x), int(_8029.y)), 0).w, texelFetch(tex11, ivec2(int(_8031.x), int(_8031.y)), 0).w, _8033), mix(texelFetch(tex11, ivec2(int(_8035.x), int(_8035.y)), 0).w, texelFetch(tex11, ivec2(int(_8037.x), int(_8037.y)), 0).w, _8033), _8027.y);
                                            if (_7726 > _7721)
                                            {
                                                _7467 = max(_7482 + ((_7483 - _7482) * clamp((-_7721) / (_7726 - _7721), -1.0, 2.0)), 0.0);
                                            }
                                            else
                                            {
                                                _7467 = _7483;
                                            }
                                            _7473 = _7467;
                                            break;
                                        }
                                    }
                                    _7467 = _7929;
                                    _7463 = _7650 <= 0.0;
                                }
                                _7465 = _7479;
                                _7468 = _7474;
                                _7469 = _7473;
                                _7471++;
                                continue;
                            }
                            if (_7473 < 0.0)
                            {
                                _9552 = _9588;
                                _9553 = _9589;
                                _9554 = _9590;
                                _9555 = _9591;
                                break;
                            }
                            vec2 _9617 = mix(_7547, _7546, vec2(_7473));
                            float _9618 = 1.0 / mix(_7560, _7561, _7473);
                            float _8114 = _7437.z;
                            float _8115 = _7535.z - _8114;
                            float _8108;
                            if (abs(_8115) > 9.9999997473787516355514526367188e-05)
                            {
                                _8108 = clamp(((1.0 / mix(_7560, _7561, _7473)) - _8114) / _8115, 0.0, 1.0);
                            }
                            else
                            {
                                _8108 = _7473;
                            }
                            float _9619 = _8108 * _7464;
                            vec2 _7792 = min(_9617 - DeferredDebug_1.gSsr.viewport.xy, _7545 - _9617) * DeferredDebug_1.gSsr.viewport.zw;
                            if (DeferredDebug_1.gSsr.fade.x > 0.0)
                            {
                                _7474 = clamp(min(_7792.x, _7792.y) / DeferredDebug_1.gSsr.fade.x, 0.0, 1.0);
                            }
                            else
                            {
                                _7474 = 1.0;
                            }
                            _9552 = _9617;
                            _9553 = _9618;
                            _9554 = _9619;
                            _9555 = ((_7474 * clamp((_7120.z + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_9619 / DeferredDebug_1.gSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(DeferredDebug_1.gSsr.params.w * 0.60000002384185791015625, DeferredDebug_1.gSsr.params.w, _9670));
                            break;
                        } while(false);
                        vec4 _8127;
                        do
                        {
                            if (_9555 <= 0.0)
                            {
                                _8127 = vec4(0.0);
                                break;
                            }
                            float _8144 = ((_9670 * DeferredDebug_1.gSsr.fade.y) * _9554) * ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9553, 0.0500000007450580596923828125)));
                            vec3 _8128;
                            if (_9671 > 1.0)
                            {
                                float _8160 = (DeferredDebug_1.gSsr.viewport.y + (1.0 / DeferredDebug_1.gSsr.viewport.w)) - 1.0;
                                float _8161 = _8144 * _9671;
                                float _8169 = clamp(log2(max(max(_8144, _8161 * 0.5), 1.0)), 0.0, DeferredDebug_1.gSsr.target.z);
                                int _8129 = 0;
                                _8128 = vec3(0.0);
                                vec3 _8426;
                                float _8581;
                                float _8598;
                                float _8615;
                                for (;;)
                                {
                                    if (!(_8129 < 4))
                                    {
                                        break;
                                    }
                                    vec2 _8190 = vec2(_9552.x, clamp(_9552.y + ((((float(_8129) + _7419) * 0.5) - 1.0) * _8161), DeferredDebug_1.gSsr.viewport.y, _8160));
                                    _8425 = false;
                                    do
                                    {
                                        float _8439 = 1.0 / ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9553, 0.0500000007450580596923828125)));
                                        vec2 _8442 = _8190 / DeferredDebug_1.gSsr.target.xy;
                                        int _8427 = 0;
                                        float _8428 = _8169;
                                        float _8429 = 1.0;
                                        vec3 _8430 = vec3(0.0);
                                        vec2 _8444 = _8190 - vec2(0.5);
                                        for (;;)
                                        {
                                            if (!(_8427 < 8))
                                            {
                                                break;
                                            }
                                            if (_8428 <= 0.0)
                                            {
                                                break;
                                            }
                                            float _8458 = _8428;
                                            vec4 _8459 = textureLod(tex11, _8442, _8458);
                                            float _8586 = (0.25 + (0.0500000007450580596923828125 * _9553)) + (exp2(_8458) * _8439);
                                            float _8588 = abs(_8459.w - _9553);
                                            if (_8588 < (2.0 * _8586))
                                            {
                                                _8581 = clamp(2.0 - (_8588 / _8586), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _8581 = 0.0;
                                            }
                                            float _8466 = _8429;
                                            float _8467 = _8581 * _8466;
                                            vec3 _8471 = _8430 + (_8459.xyz * _8467);
                                            float _8473 = _8466 - _8467;
                                            if (_8473 <= 0.001000000047497451305389404296875)
                                            {
                                                _8425 = true;
                                                _8426 = _8471;
                                                break;
                                            }
                                            _8427++;
                                            _8428 -= 1.0;
                                            _8429 = _8473;
                                            _8430 = _8471;
                                            continue;
                                        }
                                        if (_8425)
                                        {
                                            break;
                                        }
                                        vec4 _8488 = textureLod(tex11, _8442, 0.0);
                                        vec4 _8431 = _8488;
                                        float _8603 = (0.25 + (0.0500000007450580596923828125 * _9553)) + _8439;
                                        float _8605 = abs(_8488.w - _9553);
                                        if (_8605 < (2.0 * _8603))
                                        {
                                            _8598 = clamp(2.0 - (_8605 / _8603), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8598 = 0.0;
                                        }
                                        if (_8598 < 1.0)
                                        {
                                            vec2 _8494 = floor(_8444);
                                            vec2 _8495 = _8444 - _8494;
                                            int _8432 = 0;
                                            vec3 _8434 = vec3(0.0);
                                            float _8433 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_8432 < 4))
                                                {
                                                    break;
                                                }
                                                int _8504 = _8432;
                                                vec2 _8510 = vec2(float(_8504 & 1), float(_8504 >> 1));
                                                vec2 _8513 = (_8494 + _8510) + vec2(0.5);
                                                vec4 _8521 = texelFetch(tex11, ivec2(int(_8513.x), int(_8513.y)), 0);
                                                vec2 _8525 = mix(vec2(1.0) - _8495, _8495, _8510);
                                                float _8620 = (0.25 + (0.0500000007450580596923828125 * _9553)) + _8439;
                                                float _8622 = abs(_8521.w - _9553);
                                                if (_8622 < (2.0 * _8620))
                                                {
                                                    _8615 = clamp(2.0 - (_8622 / _8620), 0.0, 1.0);
                                                }
                                                else
                                                {
                                                    _8615 = 0.0;
                                                }
                                                float _8531 = (_8525.x * _8525.y) * _8615;
                                                _8432++;
                                                _8434 += (_8521.xyz * _8531);
                                                _8433 += _8531;
                                                continue;
                                            }
                                            if (_8433 > 0.001000000047497451305389404296875)
                                            {
                                                vec4 _8551 = _8431;
                                                vec3 _8554 = mix(_8434 / vec3(_8433), _8551.xyz, vec3(_8598));
                                                vec4 _10076 = _8551;
                                                _10076.x = _8554.x;
                                                _10076.y = _8554.y;
                                                _10076.z = _8554.z;
                                                _8431 = _10076;
                                            }
                                        }
                                        _8425 = true;
                                        _8426 = _8430 + (_8431.xyz * _8429);
                                        break;
                                    } while(false);
                                    _8129++;
                                    _8128 += _8426;
                                    continue;
                                }
                                _8128 *= vec3(0.25);
                            }
                            else
                            {
                                _8218 = false;
                                vec3 _8219;
                                do
                                {
                                    float _8232 = 1.0 / ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max(_9553, 0.0500000007450580596923828125)));
                                    vec2 _8235 = _9552 / DeferredDebug_1.gSsr.target.xy;
                                    int _8220 = 0;
                                    float _8221 = clamp(log2(max(_8144, 1.0)), 0.0, DeferredDebug_1.gSsr.target.z);
                                    float _8222 = 1.0;
                                    vec3 _8223 = vec3(0.0);
                                    vec2 _8237 = _9552 - vec2(0.5);
                                    float _8374;
                                    for (;;)
                                    {
                                        if (!(_8220 < 8))
                                        {
                                            break;
                                        }
                                        if (_8221 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8251 = _8221;
                                        vec4 _8252 = textureLod(tex11, _8235, _8251);
                                        float _8379 = (0.25 + (0.0500000007450580596923828125 * _9553)) + (exp2(_8251) * _8232);
                                        float _8381 = abs(_8252.w - _9553);
                                        if (_8381 < (2.0 * _8379))
                                        {
                                            _8374 = clamp(2.0 - (_8381 / _8379), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8374 = 0.0;
                                        }
                                        float _8259 = _8222;
                                        float _8260 = _8374 * _8259;
                                        vec3 _8264 = _8223 + (_8252.xyz * _8260);
                                        float _8266 = _8259 - _8260;
                                        if (_8266 <= 0.001000000047497451305389404296875)
                                        {
                                            _8218 = true;
                                            _8219 = _8264;
                                            break;
                                        }
                                        _8220++;
                                        _8221 -= 1.0;
                                        _8222 = _8266;
                                        _8223 = _8264;
                                        continue;
                                    }
                                    if (_8218)
                                    {
                                        break;
                                    }
                                    vec4 _8281 = textureLod(tex11, _8235, 0.0);
                                    vec4 _8224 = _8281;
                                    float _8396 = (0.25 + (0.0500000007450580596923828125 * _9553)) + _8232;
                                    float _8398 = abs(_8281.w - _9553);
                                    float _8391;
                                    if (_8398 < (2.0 * _8396))
                                    {
                                        _8391 = clamp(2.0 - (_8398 / _8396), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8391 = 0.0;
                                    }
                                    if (_8391 < 1.0)
                                    {
                                        vec2 _8287 = floor(_8237);
                                        vec2 _8288 = _8237 - _8287;
                                        int _8225 = 0;
                                        vec3 _8227 = vec3(0.0);
                                        float _8226 = 0.0;
                                        float _8408;
                                        for (;;)
                                        {
                                            if (!(_8225 < 4))
                                            {
                                                break;
                                            }
                                            int _8297 = _8225;
                                            vec2 _8303 = vec2(float(_8297 & 1), float(_8297 >> 1));
                                            vec2 _8306 = (_8287 + _8303) + vec2(0.5);
                                            vec4 _8314 = texelFetch(tex11, ivec2(int(_8306.x), int(_8306.y)), 0);
                                            vec2 _8318 = mix(vec2(1.0) - _8288, _8288, _8303);
                                            float _8413 = (0.25 + (0.0500000007450580596923828125 * _9553)) + _8232;
                                            float _8415 = abs(_8314.w - _9553);
                                            if (_8415 < (2.0 * _8413))
                                            {
                                                _8408 = clamp(2.0 - (_8415 / _8413), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _8408 = 0.0;
                                            }
                                            float _8324 = (_8318.x * _8318.y) * _8408;
                                            _8225++;
                                            _8227 += (_8314.xyz * _8324);
                                            _8226 += _8324;
                                            continue;
                                        }
                                        if (_8226 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _8344 = _8224;
                                            vec3 _8347 = mix(_8227 / vec3(_8226), _8344.xyz, vec3(_8391));
                                            vec4 _10070 = _8344;
                                            _10070.x = _8347.x;
                                            _10070.y = _8347.y;
                                            _10070.z = _8347.z;
                                            _8224 = _10070;
                                        }
                                    }
                                    _8218 = true;
                                    _8219 = _8223 + (_8224.xyz * _8222);
                                    break;
                                } while(false);
                                _8128 = _8219;
                            }
                            _8127 = vec4(_8128, _9555);
                            break;
                        } while(false);
                        _7070 = vec4(_8127.xyz * _8127.w, _8127.w) * (1.0 - _7420);
                    }
                    else
                    {
                        _7070 = vec4(0.0);
                    }
                    if (_7420 > 0.0)
                    {
                        vec2 _7136 = floor(_7105) + vec2(0.5);
                        bool _7138 = (_3806 & 1024) != 0;
                        vec4 _8651;
                        do
                        {
                            vec2 _8669 = _7136 / DeferredDebug_1.gSsr.target.xy;
                            int _8652 = 0;
                            float _8653 = 1.0;
                            float _8654 = 0.0;
                            float _8655 = 0.0;
                            for (;;)
                            {
                                if (!(_8652 < 3))
                                {
                                    break;
                                }
                                int _8678 = _8652;
                                float _8683 = min(3.0 + (float(_8678) * 2.0), DeferredDebug_1.gSsrBlur.y);
                                float _8688 = _8653;
                                _8652++;
                                _8653 = _8688 * 0.0625;
                                _8654 += (textureLod(tex12, _8669, _8683).w * _8688);
                                _8655 += (textureLod(tex13, _8669, _8683).y * _8688);
                                continue;
                            }
                            if (_8654 <= 9.9999999747524270787835121154785e-07)
                            {
                                _8651 = vec4(0.0);
                                break;
                            }
                            float _8717 = (_8655 / _8654) * DeferredDebug_1.gSsr.params.z;
                            float _8719 = max(length(_7311), 0.0500000007450580596923828125);
                            float _8723 = _7311.z;
                            float _8900 = sqrt(max(_9671, 1.0));
                            vec2 _8730 = vec2(_9670 / _8900, _9670 * _8900) * ((_8717 * DeferredDebug_1.gSsr.fade.y) * ((DeferredDebug_1.gSsr.projection.y * 0.5) / (DeferredDebug_1.gSsr.viewport.w * max((_8723 * (_8719 + _8717)) / _8719, 0.0500000007450580596923828125))));
                            float _8733 = max(_8730.x, _8730.y);
                            float _8735 = DeferredDebug_1.gSsrBlur.x * 2.0;
                            float _8656;
                            if (_8733 > _8735)
                            {
                                _8656 = _8735 / _8733;
                            }
                            else
                            {
                                _8656 = 1.0;
                            }
                            vec2 _8743 = min(_8730, vec2(DeferredDebug_1.gSsrBlur.x)) * 2.0;
                            float _8754 = clamp(log2(max((0.4431134760379791259765625 * max(_8743.x, _8743.y)) / DeferredDebug_1.gSsrBlur.z, 1.0)), 0.0, DeferredDebug_1.gSsrBlur.y);
                            vec2 _8760 = DeferredDebug_1.gSsr.viewport.xy + (vec2(1.0) / DeferredDebug_1.gSsr.viewport.zw);
                            float _8762 = 0.100000001490116119384765625 + (0.0199999995529651641845703125 * _8723);
                            float _8764 = _7419 * 6.283185482025146484375;
                            int _8657 = 0;
                            vec4 _8659 = vec4(0.0);
                            float _8658 = 0.0;
                            bool _8660;
                            bool _8661;
                            bool _8662;
                            bool _8663;
                            vec3 _8946;
                            float _8960;
                            float _8961;
                            float _9005;
                            float _9006;
                            for (;;)
                            {
                                bool _8771_ladder_break = false;
                                do
                                {
                                    if (!(_8657 < 16))
                                    {
                                        _8771_ladder_break = true;
                                        break;
                                    }
                                    float _8779 = float(_8657) + 0.5;
                                    float _8784 = (float(_8657) * 2.3999631404876708984375) + _8764;
                                    vec2 _8791 = _7136 + (vec2(cos(_8784), sin(_8784)) * (_8743 * sqrt(_8779 * 0.0625)));
                                    float _8792 = _8791.x;
                                    if (_8792 < DeferredDebug_1.gSsr.viewport.x)
                                    {
                                        _8660 = true;
                                    }
                                    else
                                    {
                                        _8660 = _8791.y < DeferredDebug_1.gSsr.viewport.y;
                                    }
                                    if (_8660)
                                    {
                                        _8661 = true;
                                    }
                                    else
                                    {
                                        _8661 = _8792 >= _8760.x;
                                    }
                                    if (_8661)
                                    {
                                        _8662 = true;
                                    }
                                    else
                                    {
                                        _8662 = _8791.y >= _8760.y;
                                    }
                                    if (_8662)
                                    {
                                        break;
                                    }
                                    vec2 _8815 = floor(_8791) + vec2(0.5);
                                    vec4 _8823 = texelFetch(tex1, ivec2(int(_8815.x), int(_8815.y)), 0);
                                    int _8827 = int(_8823.w + 0.5);
                                    if ((_8827 & 3) != 1)
                                    {
                                        _8663 = true;
                                    }
                                    else
                                    {
                                        _8663 = ((_8827 & 1024) != 0) != _7138;
                                    }
                                    if (_8663)
                                    {
                                        break;
                                    }
                                    vec4 _8913 = texelFetch(tex11, ivec2(int(_8815.x), int(_8815.y)), 0);
                                    float _8915 = _8913.w;
                                    vec2 _8926 = (((_8815 - DeferredDebug_1.gSsr.viewport.xy) * DeferredDebug_1.gSsr.viewport.zw) * 2.0) - vec2(1.0);
                                    _8926.y = -_8926.y;
                                    if (_8823.z >= 1.5)
                                    {
                                        float _9009 = _8823.x;
                                        float _9014 = (1.0 - abs(_9009)) - abs(_8823.y);
                                        vec3 _9004 = vec3(_9009, _8823.y, _9014);
                                        if (_9014 < 0.0)
                                        {
                                            if (_9004.x >= 0.0)
                                            {
                                                _9005 = 1.0;
                                            }
                                            else
                                            {
                                                _9005 = -1.0;
                                            }
                                            if (_9004.y >= 0.0)
                                            {
                                                _9006 = 1.0;
                                            }
                                            else
                                            {
                                                _9006 = -1.0;
                                            }
                                            vec2 _9038 = (vec2(1.0) - abs(_9004.yx)) * vec2(_9005, _9006);
                                            vec3 _10087 = _9004;
                                            _10087.x = _9038.x;
                                            _10087.y = _9038.y;
                                            _9004 = _10087;
                                        }
                                        _8946 = normalize(_9004.xzy);
                                    }
                                    else
                                    {
                                        vec2 _8966 = (_8823.xy * 2.0) - vec2(1.0);
                                        float _8967 = _8966.x;
                                        float _8972 = (1.0 - abs(_8967)) - abs(_8966.y);
                                        vec3 _8959 = vec3(_8967, _8966.y, _8972);
                                        if (_8972 < 0.0)
                                        {
                                            if (_8959.x >= 0.0)
                                            {
                                                _8960 = 1.0;
                                            }
                                            else
                                            {
                                                _8960 = -1.0;
                                            }
                                            if (_8959.y >= 0.0)
                                            {
                                                _8961 = 1.0;
                                            }
                                            else
                                            {
                                                _8961 = -1.0;
                                            }
                                            vec2 _8996 = (vec2(1.0) - abs(_8959.yx)) * vec2(_8960, _8961);
                                            vec3 _10083 = _8959;
                                            _10083.x = _8996.x;
                                            _10083.y = _8996.y;
                                            _8959 = _10083;
                                        }
                                        _8946 = normalize(_8959);
                                    }
                                    float _8855 = (exp(_8779 * (-0.125)) * clamp(1.0 - (abs(dot(_7312, vec3(((_8926.x - DeferredDebug_1.gSsr.projection.z) * _8915) / DeferredDebug_1.gSsr.projection.x, ((_8926.y - DeferredDebug_1.gSsr.projection.w) * _8915) / DeferredDebug_1.gSsr.projection.y, _8915) - _7311)) / _8762), 0.0, 1.0)) * clamp((dot(_7312, _8946) - 0.800000011920928955078125) * 5.000000476837158203125, 0.0, 1.0);
                                    vec2 _8856 = _8791 / DeferredDebug_1.gSsr.target.xy;
                                    _8659 += (textureLod(tex12, _8856, _8754) * _8855);
                                    _8658 += (textureLod(tex13, _8856, _8754).x * _8855);
                                    break;
                                } while(false);
                                if (_8771_ladder_break)
                                {
                                    break;
                                }
                                _8657++;
                                continue;
                            }
                            if (_8658 <= 9.9999997473787516355514526367188e-05)
                            {
                                _8651 = vec4(0.0);
                                break;
                            }
                            _8651 = _8659 * (_8656 / _8658);
                            break;
                        } while(false);
                        _7070 += (_8651 * _7420);
                    }
                    vec3 _9050 = max(_7070.xyz, vec3(0.0)) * DeferredDebug_1.gGrid.w;
                    vec3 _9054;
                    do
                    {
                        float _9062 = max(_9050.x, max(_9050.y, _9050.z));
                        if (_9062 <= 1.0)
                        {
                            _9054 = _9050;
                            break;
                        }
                        _9054 = mix(_9050 / vec3(_9062), vec3(1.0), vec3(1.0 - (1.0 / ((0.5 * (_9062 - 1.0)) + 1.0))));
                        break;
                    } while(false);
                    vec3 _9115 = clamp(_9054, vec3(0.0), vec3(1.0));
                    vec3 _9083 = _9115 * 12.9200000762939453125;
                    vec3 _9087 = (pow(_9115, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9077;
                    if (_9115.x <= 0.003130800090730190277099609375)
                    {
                        _9077 = _9083.x;
                    }
                    else
                    {
                        _9077 = _9087.x;
                    }
                    float _9078;
                    if (_9115.y <= 0.003130800090730190277099609375)
                    {
                        _9078 = _9083.y;
                    }
                    else
                    {
                        _9078 = _9087.y;
                    }
                    float _9079;
                    if (_9115.z <= 0.003130800090730190277099609375)
                    {
                        _9079 = _9083.z;
                    }
                    else
                    {
                        _9079 = _9087.z;
                    }
                    _7068 = (vec3(0.300000011920928955078125, 0.0, 0.0) * (1.0 - _7070.w)) + vec3(_9077, _9078, _9079);
                    break;
                } while(false);
                _3793 = _7068;
                break;
            }
            if (DeferredDebug_1.gTiles.data[index].x == 20)
            {
                vec3 _9117;
                do
                {
                    vec2 _9226;
                    do
                    {
                        float _9238 = DeferredDebug_1.gClusters.z / max(DeferredDebug_1.gClusters.w, 1.0);
                        vec2 _9227 = uv;
                        if (_9238 > 1.0)
                        {
                            vec2 _10093 = _9227;
                            _10093.x = ((uv.x - 0.5) * _9238) + 0.5;
                            _9227 = _10093;
                        }
                        else
                        {
                            vec2 _10091 = _9227;
                            _10091.y = ((uv.y - 0.5) / _9238) + 0.5;
                            _9227 = _10091;
                        }
                        bool _9228;
                        if (_9227.x < 0.0)
                        {
                            _9228 = true;
                        }
                        else
                        {
                            _9228 = _9227.y < 0.0;
                        }
                        if (_9228)
                        {
                            _9228 = true;
                        }
                        else
                        {
                            _9228 = _9227.x > 1.0;
                        }
                        if (_9228)
                        {
                            _9228 = true;
                        }
                        else
                        {
                            _9228 = _9227.y > 1.0;
                        }
                        if (_9228)
                        {
                            _9226 = vec2(-1.0);
                            break;
                        }
                        _9226 = _9227;
                        break;
                    } while(false);
                    bool _9118;
                    if (DeferredDebug_1.gEnv.x > 0.0)
                    {
                        if (false)
                        {
                            _9118 = true;
                        }
                        else
                        {
                            _9118 = DeferredDebug_1.gEnv.w > 0.0;
                        }
                    }
                    else
                    {
                        _9118 = false;
                    }
                    bool _9119;
                    if (!_9118)
                    {
                        _9119 = true;
                    }
                    else
                    {
                        _9119 = _9226.x < 0.0;
                    }
                    if (_9119)
                    {
                        float _9121;
                        if (!_9118)
                        {
                            _9121 = 0.100000001490116119384765625;
                        }
                        else
                        {
                            _9121 = 0.0;
                        }
                        _9117 = vec3(_9121);
                        break;
                    }
                    float _9158 = _9226.x * 4.0;
                    float _9161 = (_9226.y * 4.0) - 0.5;
                    int _9164 = int(floor(_9158));
                    int _9166 = int(floor(_9161));
                    int _9120;
                    if (_9166 == 1)
                    {
                        if (_9164 == 0)
                        {
                            _9120 = 1;
                        }
                        else
                        {
                            if (_9164 == 1)
                            {
                                _9120 = 4;
                            }
                            else
                            {
                                if (_9164 == 2)
                                {
                                    _9120 = 0;
                                }
                                else
                                {
                                    _9120 = 5;
                                }
                            }
                        }
                    }
                    else
                    {
                        bool _9169 = _9164 == 1;
                        if (_9169)
                        {
                            _9118 = _9166 == 0;
                        }
                        else
                        {
                            _9118 = false;
                        }
                        if (_9118)
                        {
                            _9120 = 2;
                        }
                        else
                        {
                            if (_9169)
                            {
                                _9118 = _9166 == 2;
                            }
                            else
                            {
                                _9118 = false;
                            }
                            if (_9118)
                            {
                                _9120 = 3;
                            }
                            else
                            {
                                _9120 = -1;
                            }
                        }
                    }
                    if (_9120 < 0)
                    {
                        _9118 = true;
                    }
                    else
                    {
                        _9118 = _9161 < 0.0;
                    }
                    if (_9118)
                    {
                        _9117 = vec3(0.0500000007450580596923828125);
                        break;
                    }
                    vec2 _9210 = fract(vec2(_9158, _9161));
                    vec3 _9288;
                    vec3 _9289;
                    vec3 _9290;
                    if (_9120 == 0)
                    {
                        _9288 = vec3(1.0, 0.0, 0.0);
                        _9289 = vec3(0.0, 0.0, -1.0);
                        _9290 = vec3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        if (_9120 == 1)
                        {
                            _9288 = vec3(-1.0, 0.0, 0.0);
                            _9289 = vec3(0.0, 0.0, 1.0);
                            _9290 = vec3(0.0, 1.0, 0.0);
                        }
                        else
                        {
                            if (_9120 == 2)
                            {
                                _9288 = vec3(0.0, 1.0, 0.0);
                                _9289 = vec3(1.0, 0.0, 0.0);
                                _9290 = vec3(0.0, 0.0, -1.0);
                            }
                            else
                            {
                                if (_9120 == 3)
                                {
                                    _9288 = vec3(0.0, -1.0, 0.0);
                                    _9289 = vec3(1.0, 0.0, 0.0);
                                    _9290 = vec3(0.0, 0.0, 1.0);
                                }
                                else
                                {
                                    if (_9120 == 5)
                                    {
                                        _9288 = vec3(0.0, 0.0, -1.0);
                                        _9289 = vec3(-1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        _9288 = vec3(0.0, 0.0, 1.0);
                                        _9289 = vec3(1.0, 0.0, 0.0);
                                    }
                                    _9290 = vec3(0.0, 1.0, 0.0);
                                }
                            }
                        }
                    }
                    vec3 _9321 = (_9288 + (_9289 * ((_9210.x * 2.0) - 1.0))) + (_9290 * (1.0 - (_9210.y * 2.0)));
                    vec4 _9331;
                    do
                    {
                        if (true)
                        {
                            _9331 = textureLod(tex14, _9321, DeferredDebug_1.gEnv.y);
                            break;
                        }
                        _9331 = textureLod(tex10, _9321, DeferredDebug_1.gEnv.y);
                        break;
                    } while(false);
                    vec3 _9348 = max(_9331.xyz, vec3(0.0)) * DeferredDebug_1.gGrid.w;
                    vec3 _9352;
                    do
                    {
                        float _9360 = max(_9348.x, max(_9348.y, _9348.z));
                        if (_9360 <= 1.0)
                        {
                            _9352 = _9348;
                            break;
                        }
                        _9352 = mix(_9348 / vec3(_9360), vec3(1.0), vec3(1.0 - (1.0 / ((0.5 * (_9360 - 1.0)) + 1.0))));
                        break;
                    } while(false);
                    vec3 _9413 = clamp(_9352, vec3(0.0), vec3(1.0));
                    vec3 _9381 = _9413 * 12.9200000762939453125;
                    vec3 _9385 = (pow(_9413, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9375;
                    if (_9413.x <= 0.003130800090730190277099609375)
                    {
                        _9375 = _9381.x;
                    }
                    else
                    {
                        _9375 = _9385.x;
                    }
                    float _9376;
                    if (_9413.y <= 0.003130800090730190277099609375)
                    {
                        _9376 = _9381.y;
                    }
                    else
                    {
                        _9376 = _9385.y;
                    }
                    float _9377;
                    if (_9413.z <= 0.003130800090730190277099609375)
                    {
                        _9377 = _9381.z;
                    }
                    else
                    {
                        _9377 = _9385.z;
                    }
                    _9117 = vec3(_9375, _9376, _9377);
                    break;
                } while(false);
                _3793 = _9117;
                break;
            }
            vec4 _3963 = texture(tex4, uv);
            vec3 _3970 = max(_3963.xyz, vec3(0.0)) * DeferredDebug_1.gGrid.w;
            if (DeferredDebug_1.gTiles.data[index].x == 9)
            {
                vec3 _9417 = max(_3970, vec3(0.0)) * 1.0;
                vec3 _9421;
                do
                {
                    float _9429 = max(_9417.x, max(_9417.y, _9417.z));
                    if (_9429 <= 1.0)
                    {
                        _9421 = _9417;
                        break;
                    }
                    _9421 = mix(_9417 / vec3(_9429), vec3(1.0), vec3(1.0 - (1.0 / ((0.5 * (_9429 - 1.0)) + 1.0))));
                    break;
                } while(false);
                vec3 _9482 = clamp(_9421, vec3(0.0), vec3(1.0));
                vec3 _9450 = _9482 * 12.9200000762939453125;
                vec3 _9454 = (pow(_9482, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                float _9444;
                if (_9482.x <= 0.003130800090730190277099609375)
                {
                    _9444 = _9450.x;
                }
                else
                {
                    _9444 = _9454.x;
                }
                float _9445;
                if (_9482.y <= 0.003130800090730190277099609375)
                {
                    _9445 = _9450.y;
                }
                else
                {
                    _9445 = _9454.y;
                }
                float _9446;
                if (_9482.z <= 0.003130800090730190277099609375)
                {
                    _9446 = _9450.z;
                }
                else
                {
                    _9446 = _9454.z;
                }
                _3793 = vec3(_9444, _9445, _9446);
                break;
            }
            float _3979 = max(_3970.x, max(_3970.y, _3970.z));
            if (_3979 <= 1.0)
            {
                vec3 _9521 = clamp(_3970, vec3(0.0), vec3(1.0));
                vec3 _9489 = _9521 * 12.9200000762939453125;
                vec3 _9493 = (pow(_9521, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                float _9483;
                if (_9521.x <= 0.003130800090730190277099609375)
                {
                    _9483 = _9489.x;
                }
                else
                {
                    _9483 = _9493.x;
                }
                float _9484;
                if (_9521.y <= 0.003130800090730190277099609375)
                {
                    _9484 = _9489.y;
                }
                else
                {
                    _9484 = _9493.y;
                }
                float _9485;
                if (_9521.z <= 0.003130800090730190277099609375)
                {
                    _9485 = _9489.z;
                }
                else
                {
                    _9485 = _9493.z;
                }
                _3793 = vec3(0.4000000059604644775390625 * dot(vec3(_9483, _9484, _9485), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)));
                break;
            }
            if (_3979 <= 2.0)
            {
                _3793 = vec3(1.0, 1.0, 0.0);
                break;
            }
            if (_3979 <= 4.0)
            {
                _3793 = vec3(1.0, 0.5, 0.0);
                break;
            }
            if (_3979 <= 8.0)
            {
                _3794 = vec3(1.0, 0.0, 0.0);
            }
            else
            {
                _3794 = vec3(1.0, 0.0, 1.0);
            }
            _3793 = _3794;
            break;
        } while(false);
        rhi_FragColor = vec4(_3793, 1.0);
        break;
    } while(false);
}

