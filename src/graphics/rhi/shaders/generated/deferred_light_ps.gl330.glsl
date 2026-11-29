#version 330
// Сгенерировано tools/shaders/build_shaders.py из DeferredLight.slang (PSLight), не править

struct _Array_std140_vector_int_4_2
{
    ivec4 data[2];
};

struct _Array_std140_vector_float_4_64
{
    vec4 data[64];
};

struct _Array_std140_vector_float_4_16
{
    vec4 data[16];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

const vec3 _2114[4] = vec3[](vec3(1.0, 0.3499999940395355224609375, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 1.0, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 0.5, 1.0), vec3(1.0, 1.0, 0.300000011920928955078125));

layout(std140) uniform DeferredLighting
{
    vec4 gProjection;
    vec4 gDepthParams;
    vec4 gViewport;
    vec4 gTargetSize;
    vec4 gTonemap;
    ivec4 gLightCount;
    vec4 gClusters;
    _Array_std140_vector_int_4_2 gDirectional;
    vec4 gWet;
} DeferredLighting_1;

layout(std140) uniform DeferredShadows
{
    _Array_std140_vector_float_4_64 gShadowMatrix;
    _Array_std140_vector_float_4_16 gShadowRect;
    vec4 gShadowParams;
    _Array_std140_vector_float_4_16 gCascadeMatrix;
    vec4 gCascadeSplit;
    vec4 gCascadeTexel;
    vec4 gCascadeParams;
    vec4 gCascadePcf;
    _Array_std140_vector_float_4_4 gCascadeCenter;
    vec4 gShadowFilter;
} DeferredShadows_1;

uniform sampler2D tex1;
uniform sampler2D tex2;
uniform sampler2D tex0;
uniform sampler2D tex3;
uniform usampler2D tex5;
uniform usampler2D tex6;
uniform sampler2D tex4;
uniform usampler2D tex7;
uniform sampler2DArrayShadow tex9;
uniform sampler2DShadow tex8;

in vec2 vUv;
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _4571 = false;
    bool _2956 = false;
    do
    {
        vec4 sampled = texture(tex1, vUv);
        int encoded = int(sampled.w + 0.5);
        int kind = encoded & 3;
        int _107 = (encoded >> 2) & 255;
        if (kind == 2)
        {
            rhi_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
            break;
        }
        vec4 sampled_1 = texture(tex2, vUv);
        float fog = sampled_1.w;
        bool baked;
        if (kind == 0)
        {
            baked = (encoded & 2048) != 0;
        }
        else
        {
            baked = false;
        }
        bool _8;
        if ((kind & 1) != 0)
        {
            _8 = true;
        }
        else
        {
            _8 = baked;
        }
        vec3 lit;
        if (_8)
        {
            float _14;
            if (kind == 3)
            {
                _14 = 0.5;
            }
            else
            {
                _14 = 0.0;
            }
            vec4 g0 = texture(tex0, vUv);
            vec3 _2498;
            if (sampled.z >= 1.5)
            {
                float _2561 = sampled.x;
                float _2566 = (1.0 - abs(_2561)) - abs(sampled.y);
                vec3 _2556 = vec3(_2561, sampled.y, _2566);
                if (_2566 < 0.0)
                {
                    float _2557;
                    if (_2556.x >= 0.0)
                    {
                        _2557 = 1.0;
                    }
                    else
                    {
                        _2557 = -1.0;
                    }
                    float _2558;
                    if (_2556.y >= 0.0)
                    {
                        _2558 = 1.0;
                    }
                    else
                    {
                        _2558 = -1.0;
                    }
                    vec2 _2590 = (vec2(1.0) - abs(_2556.yx)) * vec2(_2557, _2558);
                    vec3 _5107 = _2556;
                    _5107.x = _2590.x;
                    _5107.y = _2590.y;
                    _2556 = _5107;
                }
                _2498 = normalize(_2556.xzy);
            }
            else
            {
                vec2 _2518 = (sampled.xy * 2.0) - vec2(1.0);
                float _2519 = _2518.x;
                float _2524 = (1.0 - abs(_2519)) - abs(_2518.y);
                vec3 _2511 = vec3(_2519, _2518.y, _2524);
                if (_2524 < 0.0)
                {
                    float _2512;
                    if (_2511.x >= 0.0)
                    {
                        _2512 = 1.0;
                    }
                    else
                    {
                        _2512 = -1.0;
                    }
                    float _2513;
                    if (_2511.y >= 0.0)
                    {
                        _2513 = 1.0;
                    }
                    else
                    {
                        _2513 = -1.0;
                    }
                    vec2 _2548 = (vec2(1.0) - abs(_2511.yx)) * vec2(_2512, _2513);
                    vec3 _5103 = _2511;
                    _5103.x = _2548.x;
                    _5103.y = _2548.y;
                    _2511 = _5103;
                }
                _2498 = normalize(_2511);
            }
            float _304 = sampled.z;
            float _2600;
            do
            {
                if (_304 >= 1.5)
                {
                    _2600 = _304 - 2.0;
                    break;
                }
                float _2601;
                if (_304 < 0.0)
                {
                    _2601 = (-1.0) - _304;
                }
                else
                {
                    _2601 = _304;
                }
                _2600 = _2601;
                break;
            } while(false);
            float power;
            if ((encoded & 1024) != 0)
            {
                vec4 _339 = g0;
                _339.w = (_339.w * DeferredLighting_1.gWet.x) * mix(1.0, DeferredLighting_1.gWet.w, clamp(_2600, 0.0, 1.0) * DeferredLighting_1.gWet.z);
                g0 = _339;
                power = DeferredLighting_1.gWet.y;
            }
            else
            {
                power = exp2(_2600 * 8.0);
            }
            vec4 sampled_2 = texture(tex3, vUv);
            float _2626 = DeferredLighting_1.gDepthParams.y / (sampled_2.x - DeferredLighting_1.gDepthParams.x);
            vec2 _2640 = ((((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw) * 2.0) - vec2(1.0);
            _2640.y = -_2640.y;
            vec3 _2663 = vec3(((_2640.x - DeferredLighting_1.gProjection.z) * _2626) / DeferredLighting_1.gProjection.x, ((_2640.y - DeferredLighting_1.gProjection.w) * _2626) / DeferredLighting_1.gProjection.y, _2626);
            vec3 _428 = normalize(-_2663);
            vec3 diffuse = vec3(0.0);
            vec3 specular = vec3(0.0);
            vec2 _442 = ((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw;
            uvec4 sampled_3 = texelFetch(tex5, ivec2((clamp(int(_442.y * 9.0), 0, 8) * 16) + clamp(int(_442.x * 16.0), 0, 15), clamp(int(floor(log(max(_2663.z, 9.9999999747524270787835121154785e-07) / DeferredLighting_1.gClusters.y) * DeferredLighting_1.gClusters.x)), 0, 23)), 0);
            uint _494 = sampled_3.x;
            int _497 = int(_494 >> 12u);
            int _503 = min(DeferredLighting_1.gLightCount.x, 8);
            int _507 = _503 + int(_494 & 4095u);
            int n;
            if (baked)
            {
                n = _503;
            }
            else
            {
                n = 0;
            }
            int k;
            bool _28;
            bool _29;
            bool _30;
            float visibility;
            float _2759;
            bool _2763;
            float _2764;
            float _2914;
            bool _2915;
            float _2944;
            bool _2957;
            bool _2959;
            float _2960;
            float _3052;
            bool _3071;
            int _3072;
            float _3073;
            float _3158;
            bool _3159;
            float _3203;
            bool _3204;
            float _3233;
            bool _3274;
            int _3275;
            float _3276;
            float _3361;
            bool _3362;
            float _3406;
            bool _3407;
            float _3436;
            float _3478;
            float _3495;
            bool _3496;
            float _3596;
            float _3618;
            float _3640;
            float _3662;
            float _3684;
            vec4 _3705;
            vec4 _3706;
            vec4 _3707;
            vec4 _3708;
            float _3907;
            float _3981;
            float _4003;
            float _4025;
            float _4042;
            bool _4043;
            float _4143;
            float _4165;
            float _4187;
            float _4209;
            float _4231;
            vec4 _4252;
            vec4 _4253;
            vec4 _4254;
            vec4 _4255;
            float _4454;
            float _4528;
            float _4550;
            vec3 _4572;
            bool _4573;
            float _4634;
            float _4654;
            float _4655;
            float _4656;
            vec3 _4657;
            vec2 _4906;
            float _4907;
            int _4908;
            float _4909;
            float _4910;
            vec2 _4933;
            float _4934;
            int _4935;
            float _4936;
            float _4937;
            vec4 _5052;
            float _5053;
            float _5054;
            vec4 _5073;
            float _5074;
            float _5075;
            for (;;)
            {
                bool _52_ladder_break = false;
                do
                {
                    if (!(n < _507))
                    {
                        _52_ladder_break = true;
                        break;
                    }
                    if (n < _503)
                    {
                        k = DeferredLighting_1.gDirectional.data[n >> 2][n & 3];
                    }
                    else
                    {
                        int index = (_497 + n) - _503;
                        k = int(texelFetch(tex6, ivec2(index & 511, index >> 9), 0).x);
                    }
                    vec4 _2718 = texelFetch(tex4, ivec2(4, k), 0);
                    vec4 _5004 = texelFetch(tex4, ivec2(0, k), 0);
                    vec4 _5005 = texelFetch(tex4, ivec2(1, k), 0);
                    vec4 _5006 = texelFetch(tex4, ivec2(2, k), 0);
                    vec4 _5007 = texelFetch(tex4, ivec2(3, k), 0);
                    vec4 _5008 = _2718;
                    vec4 _5009 = texelFetch(tex4, ivec2(5, k), 0);
                    vec4 _5010 = texelFetch(tex4, ivec2(6, k), 0);
                    vec4 _5011 = texelFetch(tex4, ivec2(7, k), 0);
                    vec4 _5012 = texelFetch(tex4, ivec2(8, k), 0);
                    if (_2718.z != 0.0)
                    {
                        _8 = !(((texelFetch(tex7, ivec2(k >> 5, _107), 0).x >> uint(k & 31)) & 1u) != 0u);
                    }
                    else
                    {
                        _8 = false;
                    }
                    if (_8)
                    {
                        break;
                    }
                    int type = int(_5005.w);
                    if (baked)
                    {
                        _28 = type != 4;
                    }
                    else
                    {
                        _28 = false;
                    }
                    if (_28)
                    {
                        _29 = type != 5;
                    }
                    else
                    {
                        _29 = false;
                    }
                    if (_29)
                    {
                        _30 = _5004.w > 80.0;
                    }
                    else
                    {
                        _30 = false;
                    }
                    if (_30)
                    {
                        break;
                    }
                    if (_5012.x > 0.5)
                    {
                        do
                        {
                            int _2772 = int(_5012.x + 0.5) - 1;
                            if (_5012.y <= 0.0)
                            {
                                _2759 = 1.0;
                                break;
                            }
                            float _2762 = 0.0;
                            if (_2772 == 16)
                            {
                                _2956 = false;
                                do
                                {
                                    int _2968 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                    _2762 = 0.0;
                                    int _2958 = 0;
                                    for (;;)
                                    {
                                        bool _2976_ladder_break = false;
                                        do
                                        {
                                            if (!(_2958 < 4))
                                            {
                                                _2976_ladder_break = true;
                                                break;
                                            }
                                            if (_2958 >= _2968)
                                            {
                                                _2976_ladder_break = true;
                                                break;
                                            }
                                            if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                            {
                                                _3052 = length(_2663 - DeferredShadows_1.gCascadeCenter.data[_2958].xyz);
                                            }
                                            else
                                            {
                                                _3052 = _2663.z;
                                            }
                                            if (_3052 > DeferredShadows_1.gCascadeSplit[_2958])
                                            {
                                                _2959 = true;
                                            }
                                            else
                                            {
                                                int _3080 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _3159 = true;
                                                    }
                                                    else
                                                    {
                                                        _3159 = DeferredShadows_1.gCascadeTexel[_2958] <= 0.0;
                                                    }
                                                    if (_3159)
                                                    {
                                                        _3158 = 1.0;
                                                        break;
                                                    }
                                                    _3158 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2958]);
                                                    break;
                                                } while(false);
                                                if (_3080 >= 3)
                                                {
                                                    _3071 = _3080 <= 5;
                                                }
                                                else
                                                {
                                                    _3071 = false;
                                                }
                                                if (_3071)
                                                {
                                                    _3072 = clamp(int(floor((((float(3 + (2 * (_3080 - 3))) * _3158) - 1.0) * 0.5) + 0.5)), 1, _3080 + (-2)) + 2;
                                                    _3073 = 1.0;
                                                }
                                                else
                                                {
                                                    _3072 = _3080;
                                                    _3073 = _3158;
                                                }
                                                do
                                                {
                                                    if (_3072 == 1)
                                                    {
                                                        _3203 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_3072 == 2)
                                                    {
                                                        _3204 = true;
                                                    }
                                                    else
                                                    {
                                                        _3204 = _3072 == 6;
                                                    }
                                                    if (_3204)
                                                    {
                                                        _3203 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_3072 >= 3)
                                                    {
                                                        _3204 = _3072 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3204 = false;
                                                    }
                                                    if (_3204)
                                                    {
                                                        _3203 = float(_3072 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _3203 = 0.0;
                                                    break;
                                                } while(false);
                                                float _3096 = _3073;
                                                float _3097 = _3203 * _3096;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _3233 = max(1.0, _3097);
                                                }
                                                else
                                                {
                                                    _3233 = 1.0;
                                                }
                                                vec3 _3105 = _2663 + (_2498 * ((_5012.z * _3233) * DeferredShadows_1.gCascadeTexel[_2958]));
                                                int _3247 = _2958 * 4;
                                                vec3 _3273 = (((DeferredShadows_1.gCascadeMatrix.data[_3247].xyz * _3105.x) + (DeferredShadows_1.gCascadeMatrix.data[_3247 + 1].xyz * _3105.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3247 + 2].xyz * _3105.z)) + DeferredShadows_1.gCascadeMatrix.data[_3247 + 3].xyz;
                                                float _3111 = (_3097 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _3112 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _3114 = 1.0 - _3112;
                                                _5052 = vec4(_3112, _3112, _3114, _3114);
                                                _5053 = float(_2958);
                                                _5054 = _3273.z;
                                                _4906 = _3273.xy;
                                                _4907 = DeferredShadows_1.gCascadeParams.z * _3073;
                                                _4908 = _3072;
                                                _4909 = DeferredShadows_1.gCascadePcf.y;
                                                if (_3273.z >= 1.0)
                                                {
                                                    _3073 = 1.0;
                                                }
                                                else
                                                {
                                                    _3073 = -1.0;
                                                }
                                                _4910 = _3073;
                                                if (_3273.x < _3111)
                                                {
                                                    _3071 = true;
                                                }
                                                else
                                                {
                                                    _3071 = _3273.y < _3111;
                                                }
                                                if (_3071)
                                                {
                                                    _3071 = true;
                                                }
                                                else
                                                {
                                                    _3071 = _3273.x > (1.0 - _3111);
                                                }
                                                if (_3071)
                                                {
                                                    _3071 = true;
                                                }
                                                else
                                                {
                                                    _3071 = _3273.y > (1.0 - _3111);
                                                }
                                                _2959 = !(!_3071);
                                            }
                                            if (_2959)
                                            {
                                                break;
                                            }
                                            _5073 = _5052;
                                            _5074 = _5053;
                                            _5075 = _5054;
                                            _4933 = _4906;
                                            _4934 = _4907;
                                            _4935 = _4908;
                                            _4936 = _4909;
                                            _4937 = _4910;
                                            if (_2958 > 0)
                                            {
                                                _2960 = DeferredShadows_1.gCascadeSplit[_2958 - 1];
                                            }
                                            else
                                            {
                                                _2960 = DeferredShadows_1.gCascadePcf.w;
                                            }
                                            float _3017 = (DeferredShadows_1.gCascadeSplit[_2958] - _2960) * DeferredShadows_1.gCascadeParams.y;
                                            if (_3017 > 0.0)
                                            {
                                                _2960 = clamp((_3052 - (DeferredShadows_1.gCascadeSplit[_2958] - _3017)) / _3017, 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _2960 = 0.0;
                                            }
                                            _2762 = _2960;
                                            if (_2960 > 0.0)
                                            {
                                                if ((_2958 + 1) >= _2968)
                                                {
                                                    _4937 = 1.0;
                                                }
                                                else
                                                {
                                                    int _3034 = _2958 + 1;
                                                    int _3283 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                    do
                                                    {
                                                        if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                        {
                                                            _3362 = true;
                                                        }
                                                        else
                                                        {
                                                            _3362 = DeferredShadows_1.gCascadeTexel[_3034] <= 0.0;
                                                        }
                                                        if (_3362)
                                                        {
                                                            _3361 = 1.0;
                                                            break;
                                                        }
                                                        _3361 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_3034]);
                                                        break;
                                                    } while(false);
                                                    if (_3283 >= 3)
                                                    {
                                                        _3274 = _3283 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3274 = false;
                                                    }
                                                    if (_3274)
                                                    {
                                                        _3275 = clamp(int(floor((((float(3 + (2 * (_3283 - 3))) * _3361) - 1.0) * 0.5) + 0.5)), 1, _3283 + (-2)) + 2;
                                                        _3276 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3275 = _3283;
                                                        _3276 = _3361;
                                                    }
                                                    do
                                                    {
                                                        if (_3275 == 1)
                                                        {
                                                            _3406 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                            break;
                                                        }
                                                        if (_3275 == 2)
                                                        {
                                                            _3407 = true;
                                                        }
                                                        else
                                                        {
                                                            _3407 = _3275 == 6;
                                                        }
                                                        if (_3407)
                                                        {
                                                            _3406 = DeferredShadows_1.gCascadePcf.y;
                                                            break;
                                                        }
                                                        if (_3275 >= 3)
                                                        {
                                                            _3407 = _3275 <= 5;
                                                        }
                                                        else
                                                        {
                                                            _3407 = false;
                                                        }
                                                        if (_3407)
                                                        {
                                                            _3406 = float(_3275 - 3) + 1.5;
                                                            break;
                                                        }
                                                        _3406 = 0.0;
                                                        break;
                                                    } while(false);
                                                    float _3299 = _3276;
                                                    float _3300 = _3406 * _3299;
                                                    if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                    {
                                                        _3436 = max(1.0, _3300);
                                                    }
                                                    else
                                                    {
                                                        _3436 = 1.0;
                                                    }
                                                    vec3 _3308 = _2663 + (_2498 * ((_5012.z * _3436) * DeferredShadows_1.gCascadeTexel[_3034]));
                                                    int _3450 = _3034 * 4;
                                                    vec3 _3476 = (((DeferredShadows_1.gCascadeMatrix.data[_3450].xyz * _3308.x) + (DeferredShadows_1.gCascadeMatrix.data[_3450 + 1].xyz * _3308.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3450 + 2].xyz * _3308.z)) + DeferredShadows_1.gCascadeMatrix.data[_3450 + 3].xyz;
                                                    float _3314 = (_3300 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                    float _3315 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                    float _3317 = 1.0 - _3315;
                                                    _5073 = vec4(_3315, _3315, _3317, _3317);
                                                    _5074 = float(_3034);
                                                    _5075 = _3476.z;
                                                    _4933 = _3476.xy;
                                                    _4934 = DeferredShadows_1.gCascadeParams.z * _3276;
                                                    _4935 = _3275;
                                                    _4936 = DeferredShadows_1.gCascadePcf.y;
                                                    if (_3476.z >= 1.0)
                                                    {
                                                        _3276 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3276 = -1.0;
                                                    }
                                                    _4937 = _3276;
                                                    if (_3476.x < _3314)
                                                    {
                                                        _3274 = true;
                                                    }
                                                    else
                                                    {
                                                        _3274 = _3476.y < _3314;
                                                    }
                                                    if (_3274)
                                                    {
                                                        _3274 = true;
                                                    }
                                                    else
                                                    {
                                                        _3274 = _3476.x > (1.0 - _3314);
                                                    }
                                                    if (_3274)
                                                    {
                                                        _3274 = true;
                                                    }
                                                    else
                                                    {
                                                        _3274 = _3476.y > (1.0 - _3314);
                                                    }
                                                    if (!(!_3274))
                                                    {
                                                        _2762 = 0.0;
                                                    }
                                                }
                                            }
                                            _2956 = true;
                                            _2957 = true;
                                            _2976_ladder_break = true;
                                            break;
                                        } while(false);
                                        if (_2976_ladder_break)
                                        {
                                            break;
                                        }
                                        _2958++;
                                        continue;
                                    }
                                    if (_2956)
                                    {
                                        break;
                                    }
                                    _2956 = true;
                                    _2957 = false;
                                    break;
                                } while(false);
                                if (!_2957)
                                {
                                    _2759 = 1.0;
                                    break;
                                }
                            }
                            else
                            {
                                if (_2772 < 0)
                                {
                                    _2763 = true;
                                }
                                else
                                {
                                    _2763 = _2772 >= 16;
                                }
                                if (_2763)
                                {
                                    _2759 = 1.0;
                                    break;
                                }
                                int _2791 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                                do
                                {
                                    if (_2791 == 1)
                                    {
                                        _2914 = DeferredShadows_1.gShadowParams.z * 0.5;
                                        break;
                                    }
                                    if (_2791 == 2)
                                    {
                                        _2915 = true;
                                    }
                                    else
                                    {
                                        _2915 = _2791 == 6;
                                    }
                                    if (_2915)
                                    {
                                        _2914 = DeferredShadows_1.gShadowParams.z;
                                        break;
                                    }
                                    if (_2791 >= 3)
                                    {
                                        _2915 = _2791 <= 5;
                                    }
                                    else
                                    {
                                        _2915 = false;
                                    }
                                    if (_2915)
                                    {
                                        _2914 = float(_2791 - 3) + 1.5;
                                        break;
                                    }
                                    _2914 = 0.0;
                                    break;
                                } while(false);
                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                {
                                    _2944 = max(1.0, _2914);
                                }
                                else
                                {
                                    _2944 = 1.0;
                                }
                                vec3 _2804 = _2663 + (_2498 * ((_5012.z * _2944) * length(_5004.xyz - _2663)));
                                int _2805 = _2772 * 4;
                                vec4 _2827 = (((DeferredShadows_1.gShadowMatrix.data[_2805] * _2804.x) + (DeferredShadows_1.gShadowMatrix.data[_2805 + 1] * _2804.y)) + (DeferredShadows_1.gShadowMatrix.data[_2805 + 2] * _2804.z)) + DeferredShadows_1.gShadowMatrix.data[_2805 + 3];
                                if (_2827.w <= 0.0)
                                {
                                    _2759 = 1.0;
                                    break;
                                }
                                vec3 _2834 = _2827.xyz / vec3(_2827.w);
                                float _2839 = _2834.z;
                                if (_2839 >= 1.0)
                                {
                                    _2763 = true;
                                }
                                else
                                {
                                    _2763 = _2834.x < DeferredShadows_1.gShadowRect.data[_2772].x;
                                }
                                if (_2763)
                                {
                                    _2763 = true;
                                }
                                else
                                {
                                    _2763 = _2834.y < DeferredShadows_1.gShadowRect.data[_2772].y;
                                }
                                if (_2763)
                                {
                                    _2763 = true;
                                }
                                else
                                {
                                    _2763 = _2834.x > DeferredShadows_1.gShadowRect.data[_2772].z;
                                }
                                if (_2763)
                                {
                                    _2763 = true;
                                }
                                else
                                {
                                    _2763 = _2834.y > DeferredShadows_1.gShadowRect.data[_2772].w;
                                }
                                if (_2763)
                                {
                                    _2759 = 1.0;
                                    break;
                                }
                                float _2873 = DeferredShadows_1.gShadowParams.x * 0.5;
                                vec4 _2881 = vec4(DeferredShadows_1.gShadowRect.data[_2772].xy + vec2(_2873), DeferredShadows_1.gShadowRect.data[_2772].zw - vec2(_2873));
                                _5052 = _2881;
                                _5053 = -1.0;
                                _5054 = _2839;
                                vec2 _2884 = _2834.xy;
                                _4906 = _2884;
                                _4907 = DeferredShadows_1.gShadowParams.x;
                                _4908 = _2791;
                                _4909 = DeferredShadows_1.gShadowParams.z;
                                _4910 = -1.0;
                                _5073 = _2881;
                                _5074 = -1.0;
                                _5075 = _2839;
                                _4933 = _2884;
                                _4934 = DeferredShadows_1.gShadowParams.x;
                                _4935 = _2791;
                                _4936 = DeferredShadows_1.gShadowParams.z;
                                _4937 = -1.0;
                            }
                            do
                            {
                                if (_4910 >= 0.0)
                                {
                                    _3478 = _4910;
                                    break;
                                }
                                do
                                {
                                    if (_4908 == 1)
                                    {
                                        float _3505 = _4909 * _4907;
                                        float _3506 = _3505 * 0.5;
                                        float _3507 = _3505 * (-0.5);
                                        do
                                        {
                                            vec2 _3603 = clamp(_4906 + vec2(_3507), _5052.xy, _5052.zw);
                                            if (_5053 < 0.0)
                                            {
                                                _3596 = texture(tex8, vec3(_3603, _5054));
                                                break;
                                            }
                                            _3596 = texture(tex9, vec4(vec3(_3603, _5053), _5054));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3625 = clamp(_4906 + vec2(_3506, _3507), _5052.xy, _5052.zw);
                                            if (_5053 < 0.0)
                                            {
                                                _3618 = texture(tex8, vec3(_3625, _5054));
                                                break;
                                            }
                                            _3618 = texture(tex9, vec4(vec3(_3625, _5053), _5054));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3647 = clamp(_4906 + vec2(_3507, _3506), _5052.xy, _5052.zw);
                                            if (_5053 < 0.0)
                                            {
                                                _3640 = texture(tex8, vec3(_3647, _5054));
                                                break;
                                            }
                                            _3640 = texture(tex9, vec4(vec3(_3647, _5053), _5054));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3669 = clamp(_4906 + vec2(_3506), _5052.xy, _5052.zw);
                                            if (_5053 < 0.0)
                                            {
                                                _3662 = texture(tex8, vec3(_3669, _5054));
                                                break;
                                            }
                                            _3662 = texture(tex9, vec4(vec3(_3669, _5053), _5054));
                                            break;
                                        } while(false);
                                        _3495 = (((_3596 + _3618) + _3640) + _3662) * 0.25;
                                        break;
                                    }
                                    if (_4908 == 2)
                                    {
                                        int _3497 = -1;
                                        float _3498 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3497 <= 1))
                                            {
                                                break;
                                            }
                                            int _3499 = -1;
                                            for (;;)
                                            {
                                                if (!(_3499 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _3691 = clamp(_4906 + (vec2(float(_3499), float(_3497)) * (_4909 * _4907)), _5052.xy, _5052.zw);
                                                    if (_5053 < 0.0)
                                                    {
                                                        _3684 = texture(tex8, vec3(_3691, _5054));
                                                        break;
                                                    }
                                                    _3684 = texture(tex9, vec4(vec3(_3691, _5053), _5054));
                                                    break;
                                                } while(false);
                                                _3499++;
                                                _3498 += _3684;
                                                continue;
                                            }
                                            _3497++;
                                            continue;
                                        }
                                        _3495 = _3498 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_4908 >= 3)
                                    {
                                        _3496 = _4908 <= 5;
                                    }
                                    else
                                    {
                                        _3496 = false;
                                    }
                                    if (_3496)
                                    {
                                        int _3578 = 3 + (2 * (_4908 - 3));
                                        vec2 _3717 = (_4906 / vec2(_4907)) + vec2(0.5);
                                        vec2 _3718 = floor(_3717);
                                        vec2 _3719 = _3717 - _3718;
                                        vec2 _3722 = (_3718 - vec2(0.5)) * _4907;
                                        float _3723 = _3719.x;
                                        if (_3578 == 3)
                                        {
                                            float _3838 = 2.0 * _3723;
                                            float _3839 = 3.0 - _3838;
                                            float _3840 = 1.0 + _3838;
                                            _3705 = vec4(_3839, _3840, 0.0, 0.0);
                                            _3706 = vec4(((2.0 - _3723) / _3839) - 1.0, (_3723 / _3840) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3578 == 5)
                                            {
                                                float _3823 = 3.0 * _3723;
                                                float _3824 = 4.0 - _3823;
                                                float _3825 = 1.0 + _3823;
                                                _3705 = vec4(_3824, 7.0, _3825, 0.0);
                                                _3706 = vec4(((3.0 - (2.0 * _3723)) / _3824) - 2.0, (3.0 + _3723) * 0.14285714924335479736328125, (_3723 / _3825) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3797 = 5.0 * _3723;
                                                float _3798 = _3797 - 6.0;
                                                float _3799 = 11.0 * _3723;
                                                float _3800 = _3799 - 28.0;
                                                float _3802 = (-17.0) - _3799;
                                                float _3804 = (-1.0) - _3797;
                                                _3705 = vec4(_3798, _3800, _3802, _3804);
                                                float _3806 = 4.0 * _3723;
                                                _3706 = vec4(((_3806 - 5.0) / _3798) - 3.0, ((_3806 - 16.0) / _3800) - 1.0, (((-5.0) - (7.0 * _3723)) / _3802) + 1.0, ((-_3723) / _3804) + 3.0);
                                            }
                                        }
                                        float _3725 = _3719.y;
                                        if (_3578 == 3)
                                        {
                                            float _3895 = 2.0 * _3725;
                                            float _3896 = 3.0 - _3895;
                                            float _3897 = 1.0 + _3895;
                                            _3707 = vec4(_3896, _3897, 0.0, 0.0);
                                            _3708 = vec4(((2.0 - _3725) / _3896) - 1.0, (_3725 / _3897) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3578 == 5)
                                            {
                                                float _3880 = 3.0 * _3725;
                                                float _3881 = 4.0 - _3880;
                                                float _3882 = 1.0 + _3880;
                                                _3707 = vec4(_3881, 7.0, _3882, 0.0);
                                                _3708 = vec4(((3.0 - (2.0 * _3725)) / _3881) - 2.0, (3.0 + _3725) * 0.14285714924335479736328125, (_3725 / _3882) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3854 = 5.0 * _3725;
                                                float _3855 = _3854 - 6.0;
                                                float _3856 = 11.0 * _3725;
                                                float _3857 = _3856 - 28.0;
                                                float _3859 = (-17.0) - _3856;
                                                float _3861 = (-1.0) - _3854;
                                                _3707 = vec4(_3855, _3857, _3859, _3861);
                                                float _3863 = 4.0 * _3725;
                                                _3708 = vec4(((_3863 - 5.0) / _3855) - 3.0, ((_3863 - 16.0) / _3857) - 1.0, (((-5.0) - (7.0 * _3725)) / _3859) + 1.0, ((-_3725) / _3861) + 3.0);
                                            }
                                        }
                                        int _3728 = (_3578 / 2) + 1;
                                        int _3709 = 0;
                                        float _3710 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3709 < 4))
                                            {
                                                break;
                                            }
                                            if (_3709 >= _3728)
                                            {
                                                break;
                                            }
                                            int _3711 = 0;
                                            for (;;)
                                            {
                                                if (!(_3711 < 4))
                                                {
                                                    break;
                                                }
                                                if (_3711 >= _3728)
                                                {
                                                    break;
                                                }
                                                int _3753 = _3711;
                                                do
                                                {
                                                    vec2 _3914 = clamp(_3722 + (vec2(_3706[_3753], _3708[_3709]) * _4907), _5052.xy, _5052.zw);
                                                    if (_5053 < 0.0)
                                                    {
                                                        _3907 = texture(tex8, vec3(_3914, _5054));
                                                        break;
                                                    }
                                                    _3907 = texture(tex9, vec4(vec3(_3914, _5053), _5054));
                                                    break;
                                                } while(false);
                                                _3711++;
                                                _3710 += ((_3705[_3753] * _3707[_3709]) * _3907);
                                                continue;
                                            }
                                            _3709++;
                                            continue;
                                        }
                                        _3495 = _3710 / (dot(_3705, vec4(1.0)) * dot(_3707, vec4(1.0)));
                                        break;
                                    }
                                    if (_4908 == 6)
                                    {
                                        int _3588 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _3589 = _4909 * _4907;
                                        float _3933 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _3928 = 0;
                                        float _3929 = 0.0;
                                        float _3934 = float(_3588);
                                        for (;;)
                                        {
                                            if (!(_3928 < 32))
                                            {
                                                break;
                                            }
                                            if (_3928 >= _3588)
                                            {
                                                break;
                                            }
                                            float _3955 = (float(_3928) * 2.3999631404876708984375) + _3933;
                                            do
                                            {
                                                vec2 _3988 = clamp(_4906 + (vec2(cos(_3955), sin(_3955)) * (sqrt((float(_3928) + 0.5) / _3934) * _3589)), _5052.xy, _5052.zw);
                                                if (_5053 < 0.0)
                                                {
                                                    _3981 = texture(tex8, vec3(_3988, _5054));
                                                    break;
                                                }
                                                _3981 = texture(tex9, vec4(vec3(_3988, _5053), _5054));
                                                break;
                                            } while(false);
                                            _3928++;
                                            _3929 += _3981;
                                            continue;
                                        }
                                        _3495 = _3929 / _3934;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _4010 = clamp(_4906, _5052.xy, _5052.zw);
                                        if (_5053 < 0.0)
                                        {
                                            _4003 = texture(tex8, vec3(_4010, _5054));
                                            break;
                                        }
                                        _4003 = texture(tex9, vec4(vec3(_4010, _5053), _5054));
                                        break;
                                    } while(false);
                                    _3495 = _4003;
                                    break;
                                } while(false);
                                _3478 = _3495;
                                break;
                            } while(false);
                            if (_2762 > 0.0)
                            {
                                do
                                {
                                    if (_4937 >= 0.0)
                                    {
                                        _4025 = _4937;
                                        break;
                                    }
                                    do
                                    {
                                        if (_4935 == 1)
                                        {
                                            float _4052 = _4936 * _4934;
                                            float _4053 = _4052 * 0.5;
                                            float _4054 = _4052 * (-0.5);
                                            do
                                            {
                                                vec2 _4150 = clamp(_4933 + vec2(_4054), _5073.xy, _5073.zw);
                                                if (_5074 < 0.0)
                                                {
                                                    _4143 = texture(tex8, vec3(_4150, _5075));
                                                    break;
                                                }
                                                _4143 = texture(tex9, vec4(vec3(_4150, _5074), _5075));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4172 = clamp(_4933 + vec2(_4053, _4054), _5073.xy, _5073.zw);
                                                if (_5074 < 0.0)
                                                {
                                                    _4165 = texture(tex8, vec3(_4172, _5075));
                                                    break;
                                                }
                                                _4165 = texture(tex9, vec4(vec3(_4172, _5074), _5075));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4194 = clamp(_4933 + vec2(_4054, _4053), _5073.xy, _5073.zw);
                                                if (_5074 < 0.0)
                                                {
                                                    _4187 = texture(tex8, vec3(_4194, _5075));
                                                    break;
                                                }
                                                _4187 = texture(tex9, vec4(vec3(_4194, _5074), _5075));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4216 = clamp(_4933 + vec2(_4053), _5073.xy, _5073.zw);
                                                if (_5074 < 0.0)
                                                {
                                                    _4209 = texture(tex8, vec3(_4216, _5075));
                                                    break;
                                                }
                                                _4209 = texture(tex9, vec4(vec3(_4216, _5074), _5075));
                                                break;
                                            } while(false);
                                            _4042 = (((_4143 + _4165) + _4187) + _4209) * 0.25;
                                            break;
                                        }
                                        if (_4935 == 2)
                                        {
                                            int _4044 = -1;
                                            float _4045 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4044 <= 1))
                                                {
                                                    break;
                                                }
                                                int _4046 = -1;
                                                for (;;)
                                                {
                                                    if (!(_4046 <= 1))
                                                    {
                                                        break;
                                                    }
                                                    do
                                                    {
                                                        vec2 _4238 = clamp(_4933 + (vec2(float(_4046), float(_4044)) * (_4936 * _4934)), _5073.xy, _5073.zw);
                                                        if (_5074 < 0.0)
                                                        {
                                                            _4231 = texture(tex8, vec3(_4238, _5075));
                                                            break;
                                                        }
                                                        _4231 = texture(tex9, vec4(vec3(_4238, _5074), _5075));
                                                        break;
                                                    } while(false);
                                                    _4046++;
                                                    _4045 += _4231;
                                                    continue;
                                                }
                                                _4044++;
                                                continue;
                                            }
                                            _4042 = _4045 * 0.111111111938953399658203125;
                                            break;
                                        }
                                        if (_4935 >= 3)
                                        {
                                            _4043 = _4935 <= 5;
                                        }
                                        else
                                        {
                                            _4043 = false;
                                        }
                                        if (_4043)
                                        {
                                            int _4125 = 3 + (2 * (_4935 - 3));
                                            vec2 _4264 = (_4933 / vec2(_4934)) + vec2(0.5);
                                            vec2 _4265 = floor(_4264);
                                            vec2 _4266 = _4264 - _4265;
                                            vec2 _4269 = (_4265 - vec2(0.5)) * _4934;
                                            float _4270 = _4266.x;
                                            if (_4125 == 3)
                                            {
                                                float _4385 = 2.0 * _4270;
                                                float _4386 = 3.0 - _4385;
                                                float _4387 = 1.0 + _4385;
                                                _4252 = vec4(_4386, _4387, 0.0, 0.0);
                                                _4253 = vec4(((2.0 - _4270) / _4386) - 1.0, (_4270 / _4387) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4125 == 5)
                                                {
                                                    float _4370 = 3.0 * _4270;
                                                    float _4371 = 4.0 - _4370;
                                                    float _4372 = 1.0 + _4370;
                                                    _4252 = vec4(_4371, 7.0, _4372, 0.0);
                                                    _4253 = vec4(((3.0 - (2.0 * _4270)) / _4371) - 2.0, (3.0 + _4270) * 0.14285714924335479736328125, (_4270 / _4372) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4344 = 5.0 * _4270;
                                                    float _4345 = _4344 - 6.0;
                                                    float _4346 = 11.0 * _4270;
                                                    float _4347 = _4346 - 28.0;
                                                    float _4349 = (-17.0) - _4346;
                                                    float _4351 = (-1.0) - _4344;
                                                    _4252 = vec4(_4345, _4347, _4349, _4351);
                                                    float _4353 = 4.0 * _4270;
                                                    _4253 = vec4(((_4353 - 5.0) / _4345) - 3.0, ((_4353 - 16.0) / _4347) - 1.0, (((-5.0) - (7.0 * _4270)) / _4349) + 1.0, ((-_4270) / _4351) + 3.0);
                                                }
                                            }
                                            float _4272 = _4266.y;
                                            if (_4125 == 3)
                                            {
                                                float _4442 = 2.0 * _4272;
                                                float _4443 = 3.0 - _4442;
                                                float _4444 = 1.0 + _4442;
                                                _4254 = vec4(_4443, _4444, 0.0, 0.0);
                                                _4255 = vec4(((2.0 - _4272) / _4443) - 1.0, (_4272 / _4444) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4125 == 5)
                                                {
                                                    float _4427 = 3.0 * _4272;
                                                    float _4428 = 4.0 - _4427;
                                                    float _4429 = 1.0 + _4427;
                                                    _4254 = vec4(_4428, 7.0, _4429, 0.0);
                                                    _4255 = vec4(((3.0 - (2.0 * _4272)) / _4428) - 2.0, (3.0 + _4272) * 0.14285714924335479736328125, (_4272 / _4429) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4401 = 5.0 * _4272;
                                                    float _4402 = _4401 - 6.0;
                                                    float _4403 = 11.0 * _4272;
                                                    float _4404 = _4403 - 28.0;
                                                    float _4406 = (-17.0) - _4403;
                                                    float _4408 = (-1.0) - _4401;
                                                    _4254 = vec4(_4402, _4404, _4406, _4408);
                                                    float _4410 = 4.0 * _4272;
                                                    _4255 = vec4(((_4410 - 5.0) / _4402) - 3.0, ((_4410 - 16.0) / _4404) - 1.0, (((-5.0) - (7.0 * _4272)) / _4406) + 1.0, ((-_4272) / _4408) + 3.0);
                                                }
                                            }
                                            int _4275 = (_4125 / 2) + 1;
                                            int _4256 = 0;
                                            float _4257 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4256 < 4))
                                                {
                                                    break;
                                                }
                                                if (_4256 >= _4275)
                                                {
                                                    break;
                                                }
                                                int _4258 = 0;
                                                for (;;)
                                                {
                                                    if (!(_4258 < 4))
                                                    {
                                                        break;
                                                    }
                                                    if (_4258 >= _4275)
                                                    {
                                                        break;
                                                    }
                                                    int _4300 = _4258;
                                                    do
                                                    {
                                                        vec2 _4461 = clamp(_4269 + (vec2(_4253[_4300], _4255[_4256]) * _4934), _5073.xy, _5073.zw);
                                                        if (_5074 < 0.0)
                                                        {
                                                            _4454 = texture(tex8, vec3(_4461, _5075));
                                                            break;
                                                        }
                                                        _4454 = texture(tex9, vec4(vec3(_4461, _5074), _5075));
                                                        break;
                                                    } while(false);
                                                    _4258++;
                                                    _4257 += ((_4252[_4300] * _4254[_4256]) * _4454);
                                                    continue;
                                                }
                                                _4256++;
                                                continue;
                                            }
                                            _4042 = _4257 / (dot(_4252, vec4(1.0)) * dot(_4254, vec4(1.0)));
                                            break;
                                        }
                                        if (_4935 == 6)
                                        {
                                            int _4135 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                            float _4136 = _4936 * _4934;
                                            float _4480 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                            int _4475 = 0;
                                            float _4476 = 0.0;
                                            float _4481 = float(_4135);
                                            for (;;)
                                            {
                                                if (!(_4475 < 32))
                                                {
                                                    break;
                                                }
                                                if (_4475 >= _4135)
                                                {
                                                    break;
                                                }
                                                float _4502 = (float(_4475) * 2.3999631404876708984375) + _4480;
                                                do
                                                {
                                                    vec2 _4535 = clamp(_4933 + (vec2(cos(_4502), sin(_4502)) * (sqrt((float(_4475) + 0.5) / _4481) * _4136)), _5073.xy, _5073.zw);
                                                    if (_5074 < 0.0)
                                                    {
                                                        _4528 = texture(tex8, vec3(_4535, _5075));
                                                        break;
                                                    }
                                                    _4528 = texture(tex9, vec4(vec3(_4535, _5074), _5075));
                                                    break;
                                                } while(false);
                                                _4475++;
                                                _4476 += _4528;
                                                continue;
                                            }
                                            _4042 = _4476 / _4481;
                                            break;
                                        }
                                        do
                                        {
                                            vec2 _4557 = clamp(_4933, _5073.xy, _5073.zw);
                                            if (_5074 < 0.0)
                                            {
                                                _4550 = texture(tex8, vec3(_4557, _5075));
                                                break;
                                            }
                                            _4550 = texture(tex9, vec4(vec3(_4557, _5074), _5075));
                                            break;
                                        } while(false);
                                        _4042 = _4550;
                                        break;
                                    } while(false);
                                    _4025 = _4042;
                                    break;
                                } while(false);
                                _2764 = mix(_3478, _4025, _2762);
                            }
                            else
                            {
                                _2764 = _3478;
                            }
                            _2759 = mix(1.0, _2764, _5012.y);
                            break;
                        } while(false);
                        if (n < _503)
                        {
                            _4571 = false;
                            do
                            {
                                if (DeferredShadows_1.gCascadePcf.z < 0.5)
                                {
                                    _4573 = true;
                                }
                                else
                                {
                                    _4573 = (int(_5012.x + 0.5) - 1) != 16;
                                }
                                if (_4573)
                                {
                                    _4571 = true;
                                    _4572 = vec3(1.0);
                                    break;
                                }
                                int _4599 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                int _4574 = 0;
                                for (;;)
                                {
                                    if (!(_4574 < 4))
                                    {
                                        break;
                                    }
                                    if (_4574 >= _4599)
                                    {
                                        break;
                                    }
                                    if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                    {
                                        _4634 = length(_2663 - DeferredShadows_1.gCascadeCenter.data[_4574].xyz);
                                    }
                                    else
                                    {
                                        _4634 = _2663.z;
                                    }
                                    if (_4634 <= DeferredShadows_1.gCascadeSplit[_4574])
                                    {
                                        _4571 = true;
                                        _4572 = _2114[_4574];
                                        break;
                                    }
                                    _4574++;
                                    continue;
                                }
                                if (_4571)
                                {
                                    break;
                                }
                                _4571 = true;
                                _4572 = vec3(1.0);
                                break;
                            } while(false);
                            vec3 _2130 = _5005.xyz * _4572;
                            vec4 _5115 = _5005;
                            _5115.x = _2130.x;
                            _5115.y = _2130.y;
                            _5115.z = _2130.z;
                            _5005 = _5115;
                        }
                        visibility = _2759;
                    }
                    else
                    {
                        visibility = 1.0;
                    }
                    do
                    {
                        int _4662 = int(_5005.w);
                        if (_4662 == 3)
                        {
                            _4657 = -_5006.xyz;
                            _4654 = _14;
                            _4655 = 1.0;
                            _4656 = 1.0;
                        }
                        else
                        {
                            vec3 _4667 = _5004.xyz - _2663;
                            float _4669 = max(length(_4667), 9.9999999747524270787835121154785e-07);
                            if (_4669 >= _5004.w)
                            {
                                break;
                            }
                            vec3 _4675 = _4667 / vec3(_4669);
                            float _4676 = _4669 / _5004.w;
                            float _4681 = clamp(1.0 - (((_4676 * _4676) * _4676) * _4676), 0.0, 1.0);
                            float _4693 = (_4681 * _4681) / max((_5007.x + (_5007.y * _4669)) + ((_5007.z * _4669) * _4669), 9.9999999747524270787835121154785e-07);
                            if (_4662 == 2)
                            {
                                float _4766 = dot(-_4675, _5006.xyz);
                                if (_4766 <= _5008.y)
                                {
                                    break;
                                }
                                if (_4766 < _5008.x)
                                {
                                    _4656 = _4693 * pow(max((_4766 - _5008.y) / max(_5008.x - _5008.y, 9.9999999747524270787835121154785e-07), 0.0), _5006.w);
                                }
                                else
                                {
                                    _4656 = _4693;
                                }
                                _4654 = _14;
                                _4655 = 1.0;
                            }
                            else
                            {
                                if (_4662 == 4)
                                {
                                    vec3 _4731 = -_4667;
                                    float _4734 = dot(_4731, _5006.xyz);
                                    if (_4734 <= _5007.w)
                                    {
                                        break;
                                    }
                                    float _4746 = sqrt(_5007.w * 0.5);
                                    if (_4746 > 0.0)
                                    {
                                        _4654 = smoothstep(_5007.w, _5007.w + _4746, _4734);
                                    }
                                    else
                                    {
                                        _4654 = 1.0;
                                    }
                                    float _4754 = dot(_4731, cross(_5006.xyz, _5009.xyz) * _5009.w) / _4734;
                                    float _4756 = dot(_4731, _5009.xyz) / _4734;
                                    float _4839 = _5010.y + (_5010.w * clamp(_4754 / _5011.z, 0.0, 1.0));
                                    float _4856 = _5008.y / max(abs(_4756 - _5008.x), _5008.y);
                                    float _4758 = _4654;
                                    _4654 = max(_14, _5006.w);
                                    _4655 = 1.0;
                                    _4656 = _4693 * (((((1.0 - smoothstep(_5011.x, _5010.x, abs(_4754))) * (1.0 - smoothstep(_4839 - _5008.w, _4839 + _5008.w, _4756))) * (1.0 - smoothstep(_5011.y, _5010.z, -_4756))) * mix(_5011.w, 1.0, _4856 * _4856)) * _4758);
                                }
                                else
                                {
                                    if (_4662 == 5)
                                    {
                                        float _4705 = dot(-_4667, _5006.xyz);
                                        if (_4705 <= _5007.w)
                                        {
                                            break;
                                        }
                                        float _4714 = sqrt(_5007.w * 0.5);
                                        if (_4714 > 0.0)
                                        {
                                            _4654 = smoothstep(_5007.w, _5007.w + _4714, _4705);
                                        }
                                        else
                                        {
                                            _4654 = 1.0;
                                        }
                                        float _4725 = _4654;
                                        _4654 = max(_14, _5006.w);
                                        _4655 = _5008.w;
                                        _4656 = _4693 * (smoothstep(_5008.y, _5008.x, _4705 / _4669) * _4725);
                                    }
                                    else
                                    {
                                        _4654 = _14;
                                        _4655 = 1.0;
                                        _4656 = _4693;
                                    }
                                }
                            }
                            _4657 = _4675;
                        }
                        float _4792 = _4656 * visibility;
                        float _4794 = dot(_2498, _4657);
                        float _4799 = (_4794 + _4654) / (1.0 + _4654);
                        if (_4799 <= 0.0)
                        {
                            break;
                        }
                        diffuse += ((_5005.xyz * _4799) * _4792);
                        if (_4794 <= 0.0)
                        {
                            break;
                        }
                        specular += (((_5005.xyz * pow(max(dot(_2498, normalize(_4657 + _428)), 0.0), power)) * _4792) * _4655);
                        break;
                    } while(false);
                    break;
                } while(false);
                if (_52_ladder_break)
                {
                    break;
                }
                n++;
                continue;
            }
            if (baked)
            {
                diffuse *= DeferredLighting_1.gTonemap.y;
            }
            lit = (g0.xyz * min(diffuse, vec3(1.0))) + min(specular * g0.w, vec3(1.0));
        }
        else
        {
            lit = vec3(0.0);
        }
        vec3 _549 = sampled_1.xyz;
        vec3 _4868 = abs(_549);
        vec3 _4870 = _4868 * vec3(0.077399380505084991455078125);
        vec3 _4875 = pow((_4868 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4863;
        if (_4868.x <= 0.040449999272823333740234375)
        {
            _4863 = _4870.x;
        }
        else
        {
            _4863 = _4875.x;
        }
        float _4864;
        if (_4868.y <= 0.040449999272823333740234375)
        {
            _4864 = _4870.y;
        }
        else
        {
            _4864 = _4875.y;
        }
        float _4865;
        if (_4868.z <= 0.040449999272823333740234375)
        {
            _4865 = _4870.z;
        }
        else
        {
            _4865 = _4875.z;
        }
        rhi_FragColor = vec4((lit * fog) + ((vec3(ivec3(sign(_549))) * vec3(_4863, _4864, _4865)) * (1.0 - fog)), fog);
        break;
    } while(false);
}

