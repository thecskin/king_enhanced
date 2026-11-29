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

const vec3 _2103[4] = vec3[](vec3(1.0, 0.3499999940395355224609375, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 1.0, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 0.5, 1.0), vec3(1.0, 1.0, 0.300000011920928955078125));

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
    bool _4509 = false;
    bool _2894 = false;
    do
    {
        vec4 sampled = texture(tex1, vUv);
        int encoded = int(sampled.w + 0.5);
        int kind = encoded & 3;
        int _103 = (encoded >> 2) & 255;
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
            vec3 _2436;
            if (sampled.z >= 1.5)
            {
                float _2499 = sampled.x;
                float _2504 = (1.0 - abs(_2499)) - abs(sampled.y);
                vec3 _2494 = vec3(_2499, sampled.y, _2504);
                if (_2504 < 0.0)
                {
                    float _2495;
                    if (_2494.x >= 0.0)
                    {
                        _2495 = 1.0;
                    }
                    else
                    {
                        _2495 = -1.0;
                    }
                    float _2496;
                    if (_2494.y >= 0.0)
                    {
                        _2496 = 1.0;
                    }
                    else
                    {
                        _2496 = -1.0;
                    }
                    vec2 _2528 = (vec2(1.0) - abs(_2494.yx)) * vec2(_2495, _2496);
                    vec3 _5011 = _2494;
                    _5011.x = _2528.x;
                    _5011.y = _2528.y;
                    _2494 = _5011;
                }
                _2436 = normalize(_2494.xzy);
            }
            else
            {
                vec2 _2456 = (sampled.xy * 2.0) - vec2(1.0);
                float _2457 = _2456.x;
                float _2462 = (1.0 - abs(_2457)) - abs(_2456.y);
                vec3 _2449 = vec3(_2457, _2456.y, _2462);
                if (_2462 < 0.0)
                {
                    float _2450;
                    if (_2449.x >= 0.0)
                    {
                        _2450 = 1.0;
                    }
                    else
                    {
                        _2450 = -1.0;
                    }
                    float _2451;
                    if (_2449.y >= 0.0)
                    {
                        _2451 = 1.0;
                    }
                    else
                    {
                        _2451 = -1.0;
                    }
                    vec2 _2486 = (vec2(1.0) - abs(_2449.yx)) * vec2(_2450, _2451);
                    vec3 _5007 = _2449;
                    _5007.x = _2486.x;
                    _5007.y = _2486.y;
                    _2449 = _5007;
                }
                _2436 = normalize(_2449);
            }
            float _300 = sampled.z;
            float _2538;
            do
            {
                if (_300 >= 1.5)
                {
                    _2538 = _300 - 2.0;
                    break;
                }
                float _2539;
                if (_300 < 0.0)
                {
                    _2539 = (-1.0) - _300;
                }
                else
                {
                    _2539 = _300;
                }
                _2538 = _2539;
                break;
            } while(false);
            float power;
            if ((encoded & 1024) != 0)
            {
                vec4 _335 = g0;
                _335.w = (_335.w * DeferredLighting_1.gWet.x) * mix(1.0, DeferredLighting_1.gWet.w, clamp(_2538, 0.0, 1.0) * DeferredLighting_1.gWet.z);
                g0 = _335;
                power = DeferredLighting_1.gWet.y;
            }
            else
            {
                power = exp2(_2538 * 8.0);
            }
            vec4 sampled_2 = texture(tex3, vUv);
            float _2564 = DeferredLighting_1.gDepthParams.y / (sampled_2.x - DeferredLighting_1.gDepthParams.x);
            vec2 _2578 = ((((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw) * 2.0) - vec2(1.0);
            _2578.y = -_2578.y;
            vec3 _2601 = vec3(((_2578.x - DeferredLighting_1.gProjection.z) * _2564) / DeferredLighting_1.gProjection.x, ((_2578.y - DeferredLighting_1.gProjection.w) * _2564) / DeferredLighting_1.gProjection.y, _2564);
            vec3 _424 = normalize(-_2601);
            vec3 diffuse = vec3(0.0);
            vec3 specular = vec3(0.0);
            vec2 _438 = ((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw;
            uvec4 sampled_3 = texelFetch(tex5, ivec2((clamp(int(_438.y * 9.0), 0, 8) * 16) + clamp(int(_438.x * 16.0), 0, 15), clamp(int(floor(log(max(_2601.z, 9.9999999747524270787835121154785e-07) / DeferredLighting_1.gClusters.y) * DeferredLighting_1.gClusters.x)), 0, 23)), 0);
            uint _490 = sampled_3.x;
            int _493 = int(_490 >> 12u);
            int _499 = min(DeferredLighting_1.gLightCount.x, 8);
            int _503 = _499 + int(_490 & 4095u);
            int n;
            if (baked)
            {
                n = _499;
            }
            else
            {
                n = 0;
            }
            int k;
            bool _28;
            bool _29;
            float visibility;
            float _2697;
            bool _2701;
            float _2702;
            float _2852;
            bool _2853;
            float _2882;
            bool _2895;
            bool _2897;
            float _2898;
            float _2990;
            bool _3009;
            int _3010;
            float _3011;
            float _3096;
            bool _3097;
            float _3141;
            bool _3142;
            float _3171;
            bool _3212;
            int _3213;
            float _3214;
            float _3299;
            bool _3300;
            float _3344;
            bool _3345;
            float _3374;
            float _3416;
            float _3433;
            bool _3434;
            float _3534;
            float _3556;
            float _3578;
            float _3600;
            float _3622;
            vec4 _3643;
            vec4 _3644;
            vec4 _3645;
            vec4 _3646;
            float _3845;
            float _3919;
            float _3941;
            float _3963;
            float _3980;
            bool _3981;
            float _4081;
            float _4103;
            float _4125;
            float _4147;
            float _4169;
            vec4 _4190;
            vec4 _4191;
            vec4 _4192;
            vec4 _4193;
            float _4392;
            float _4466;
            float _4488;
            vec3 _4510;
            bool _4511;
            float _4572;
            float _4592;
            float _4593;
            vec3 _4594;
            vec2 _4810;
            float _4811;
            int _4812;
            float _4813;
            float _4814;
            vec2 _4837;
            float _4838;
            int _4839;
            float _4840;
            float _4841;
            vec4 _4956;
            float _4957;
            float _4958;
            vec4 _4977;
            float _4978;
            float _4979;
            for (;;)
            {
                bool _51_ladder_break = false;
                do
                {
                    if (!(n < _503))
                    {
                        _51_ladder_break = true;
                        break;
                    }
                    if (n < _499)
                    {
                        k = DeferredLighting_1.gDirectional.data[n >> 2][n & 3];
                    }
                    else
                    {
                        int index = (_493 + n) - _499;
                        k = int(texelFetch(tex6, ivec2(index & 511, index >> 9), 0).x);
                    }
                    vec4 _2656 = texelFetch(tex4, ivec2(4, k), 0);
                    vec4 _4908 = texelFetch(tex4, ivec2(0, k), 0);
                    vec4 _4909 = texelFetch(tex4, ivec2(1, k), 0);
                    vec4 _4910 = texelFetch(tex4, ivec2(2, k), 0);
                    vec4 _4911 = texelFetch(tex4, ivec2(3, k), 0);
                    vec4 _4912 = _2656;
                    vec4 _4913 = texelFetch(tex4, ivec2(5, k), 0);
                    vec4 _4914 = texelFetch(tex4, ivec2(6, k), 0);
                    vec4 _4915 = texelFetch(tex4, ivec2(7, k), 0);
                    vec4 _4916 = texelFetch(tex4, ivec2(8, k), 0);
                    if (_2656.z != 0.0)
                    {
                        _8 = !(((texelFetch(tex7, ivec2(k >> 5, _103), 0).x >> uint(k & 31)) & 1u) != 0u);
                    }
                    else
                    {
                        _8 = false;
                    }
                    if (_8)
                    {
                        break;
                    }
                    if (baked)
                    {
                        _28 = int(_4909.w) != 4;
                    }
                    else
                    {
                        _28 = false;
                    }
                    if (_28)
                    {
                        _29 = _4908.w > 80.0;
                    }
                    else
                    {
                        _29 = false;
                    }
                    if (_29)
                    {
                        break;
                    }
                    if (_4916.x > 0.5)
                    {
                        do
                        {
                            int _2710 = int(_4916.x + 0.5) - 1;
                            if (_4916.y <= 0.0)
                            {
                                _2697 = 1.0;
                                break;
                            }
                            float _2700 = 0.0;
                            if (_2710 == 16)
                            {
                                _2894 = false;
                                do
                                {
                                    int _2906 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                    _2700 = 0.0;
                                    int _2896 = 0;
                                    for (;;)
                                    {
                                        bool _2914_ladder_break = false;
                                        do
                                        {
                                            if (!(_2896 < 4))
                                            {
                                                _2914_ladder_break = true;
                                                break;
                                            }
                                            if (_2896 >= _2906)
                                            {
                                                _2914_ladder_break = true;
                                                break;
                                            }
                                            if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                            {
                                                _2990 = length(_2601 - DeferredShadows_1.gCascadeCenter.data[_2896].xyz);
                                            }
                                            else
                                            {
                                                _2990 = _2601.z;
                                            }
                                            if (_2990 > DeferredShadows_1.gCascadeSplit[_2896])
                                            {
                                                _2897 = true;
                                            }
                                            else
                                            {
                                                int _3018 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _3097 = true;
                                                    }
                                                    else
                                                    {
                                                        _3097 = DeferredShadows_1.gCascadeTexel[_2896] <= 0.0;
                                                    }
                                                    if (_3097)
                                                    {
                                                        _3096 = 1.0;
                                                        break;
                                                    }
                                                    _3096 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2896]);
                                                    break;
                                                } while(false);
                                                if (_3018 >= 3)
                                                {
                                                    _3009 = _3018 <= 5;
                                                }
                                                else
                                                {
                                                    _3009 = false;
                                                }
                                                if (_3009)
                                                {
                                                    _3010 = clamp(int(floor((((float(3 + (2 * (_3018 - 3))) * _3096) - 1.0) * 0.5) + 0.5)), 1, _3018 + (-2)) + 2;
                                                    _3011 = 1.0;
                                                }
                                                else
                                                {
                                                    _3010 = _3018;
                                                    _3011 = _3096;
                                                }
                                                do
                                                {
                                                    if (_3010 == 1)
                                                    {
                                                        _3141 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_3010 == 2)
                                                    {
                                                        _3142 = true;
                                                    }
                                                    else
                                                    {
                                                        _3142 = _3010 == 6;
                                                    }
                                                    if (_3142)
                                                    {
                                                        _3141 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_3010 >= 3)
                                                    {
                                                        _3142 = _3010 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3142 = false;
                                                    }
                                                    if (_3142)
                                                    {
                                                        _3141 = float(_3010 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _3141 = 0.0;
                                                    break;
                                                } while(false);
                                                float _3034 = _3011;
                                                float _3035 = _3141 * _3034;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _3171 = max(1.0, _3035);
                                                }
                                                else
                                                {
                                                    _3171 = 1.0;
                                                }
                                                vec3 _3043 = _2601 + (_2436 * ((_4916.z * _3171) * DeferredShadows_1.gCascadeTexel[_2896]));
                                                int _3185 = _2896 * 4;
                                                vec3 _3211 = (((DeferredShadows_1.gCascadeMatrix.data[_3185].xyz * _3043.x) + (DeferredShadows_1.gCascadeMatrix.data[_3185 + 1].xyz * _3043.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3185 + 2].xyz * _3043.z)) + DeferredShadows_1.gCascadeMatrix.data[_3185 + 3].xyz;
                                                float _3049 = (_3035 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _3050 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _3052 = 1.0 - _3050;
                                                _4956 = vec4(_3050, _3050, _3052, _3052);
                                                _4957 = float(_2896);
                                                _4958 = _3211.z;
                                                _4810 = _3211.xy;
                                                _4811 = DeferredShadows_1.gCascadeParams.z * _3011;
                                                _4812 = _3010;
                                                _4813 = DeferredShadows_1.gCascadePcf.y;
                                                if (_3211.z >= 1.0)
                                                {
                                                    _3011 = 1.0;
                                                }
                                                else
                                                {
                                                    _3011 = -1.0;
                                                }
                                                _4814 = _3011;
                                                if (_3211.x < _3049)
                                                {
                                                    _3009 = true;
                                                }
                                                else
                                                {
                                                    _3009 = _3211.y < _3049;
                                                }
                                                if (_3009)
                                                {
                                                    _3009 = true;
                                                }
                                                else
                                                {
                                                    _3009 = _3211.x > (1.0 - _3049);
                                                }
                                                if (_3009)
                                                {
                                                    _3009 = true;
                                                }
                                                else
                                                {
                                                    _3009 = _3211.y > (1.0 - _3049);
                                                }
                                                _2897 = !(!_3009);
                                            }
                                            if (_2897)
                                            {
                                                break;
                                            }
                                            _4977 = _4956;
                                            _4978 = _4957;
                                            _4979 = _4958;
                                            _4837 = _4810;
                                            _4838 = _4811;
                                            _4839 = _4812;
                                            _4840 = _4813;
                                            _4841 = _4814;
                                            if (_2896 > 0)
                                            {
                                                _2898 = DeferredShadows_1.gCascadeSplit[_2896 - 1];
                                            }
                                            else
                                            {
                                                _2898 = DeferredShadows_1.gCascadePcf.w;
                                            }
                                            float _2955 = (DeferredShadows_1.gCascadeSplit[_2896] - _2898) * DeferredShadows_1.gCascadeParams.y;
                                            if (_2955 > 0.0)
                                            {
                                                _2898 = clamp((_2990 - (DeferredShadows_1.gCascadeSplit[_2896] - _2955)) / _2955, 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _2898 = 0.0;
                                            }
                                            _2700 = _2898;
                                            if (_2898 > 0.0)
                                            {
                                                if ((_2896 + 1) >= _2906)
                                                {
                                                    _4841 = 1.0;
                                                }
                                                else
                                                {
                                                    int _2972 = _2896 + 1;
                                                    int _3221 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                    do
                                                    {
                                                        if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                        {
                                                            _3300 = true;
                                                        }
                                                        else
                                                        {
                                                            _3300 = DeferredShadows_1.gCascadeTexel[_2972] <= 0.0;
                                                        }
                                                        if (_3300)
                                                        {
                                                            _3299 = 1.0;
                                                            break;
                                                        }
                                                        _3299 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2972]);
                                                        break;
                                                    } while(false);
                                                    if (_3221 >= 3)
                                                    {
                                                        _3212 = _3221 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3212 = false;
                                                    }
                                                    if (_3212)
                                                    {
                                                        _3213 = clamp(int(floor((((float(3 + (2 * (_3221 - 3))) * _3299) - 1.0) * 0.5) + 0.5)), 1, _3221 + (-2)) + 2;
                                                        _3214 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3213 = _3221;
                                                        _3214 = _3299;
                                                    }
                                                    do
                                                    {
                                                        if (_3213 == 1)
                                                        {
                                                            _3344 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                            break;
                                                        }
                                                        if (_3213 == 2)
                                                        {
                                                            _3345 = true;
                                                        }
                                                        else
                                                        {
                                                            _3345 = _3213 == 6;
                                                        }
                                                        if (_3345)
                                                        {
                                                            _3344 = DeferredShadows_1.gCascadePcf.y;
                                                            break;
                                                        }
                                                        if (_3213 >= 3)
                                                        {
                                                            _3345 = _3213 <= 5;
                                                        }
                                                        else
                                                        {
                                                            _3345 = false;
                                                        }
                                                        if (_3345)
                                                        {
                                                            _3344 = float(_3213 - 3) + 1.5;
                                                            break;
                                                        }
                                                        _3344 = 0.0;
                                                        break;
                                                    } while(false);
                                                    float _3237 = _3214;
                                                    float _3238 = _3344 * _3237;
                                                    if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                    {
                                                        _3374 = max(1.0, _3238);
                                                    }
                                                    else
                                                    {
                                                        _3374 = 1.0;
                                                    }
                                                    vec3 _3246 = _2601 + (_2436 * ((_4916.z * _3374) * DeferredShadows_1.gCascadeTexel[_2972]));
                                                    int _3388 = _2972 * 4;
                                                    vec3 _3414 = (((DeferredShadows_1.gCascadeMatrix.data[_3388].xyz * _3246.x) + (DeferredShadows_1.gCascadeMatrix.data[_3388 + 1].xyz * _3246.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3388 + 2].xyz * _3246.z)) + DeferredShadows_1.gCascadeMatrix.data[_3388 + 3].xyz;
                                                    float _3252 = (_3238 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                    float _3253 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                    float _3255 = 1.0 - _3253;
                                                    _4977 = vec4(_3253, _3253, _3255, _3255);
                                                    _4978 = float(_2972);
                                                    _4979 = _3414.z;
                                                    _4837 = _3414.xy;
                                                    _4838 = DeferredShadows_1.gCascadeParams.z * _3214;
                                                    _4839 = _3213;
                                                    _4840 = DeferredShadows_1.gCascadePcf.y;
                                                    if (_3414.z >= 1.0)
                                                    {
                                                        _3214 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3214 = -1.0;
                                                    }
                                                    _4841 = _3214;
                                                    if (_3414.x < _3252)
                                                    {
                                                        _3212 = true;
                                                    }
                                                    else
                                                    {
                                                        _3212 = _3414.y < _3252;
                                                    }
                                                    if (_3212)
                                                    {
                                                        _3212 = true;
                                                    }
                                                    else
                                                    {
                                                        _3212 = _3414.x > (1.0 - _3252);
                                                    }
                                                    if (_3212)
                                                    {
                                                        _3212 = true;
                                                    }
                                                    else
                                                    {
                                                        _3212 = _3414.y > (1.0 - _3252);
                                                    }
                                                    if (!(!_3212))
                                                    {
                                                        _2700 = 0.0;
                                                    }
                                                }
                                            }
                                            _2894 = true;
                                            _2895 = true;
                                            _2914_ladder_break = true;
                                            break;
                                        } while(false);
                                        if (_2914_ladder_break)
                                        {
                                            break;
                                        }
                                        _2896++;
                                        continue;
                                    }
                                    if (_2894)
                                    {
                                        break;
                                    }
                                    _2894 = true;
                                    _2895 = false;
                                    break;
                                } while(false);
                                if (!_2895)
                                {
                                    _2697 = 1.0;
                                    break;
                                }
                            }
                            else
                            {
                                if (_2710 < 0)
                                {
                                    _2701 = true;
                                }
                                else
                                {
                                    _2701 = _2710 >= 16;
                                }
                                if (_2701)
                                {
                                    _2697 = 1.0;
                                    break;
                                }
                                int _2729 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                                do
                                {
                                    if (_2729 == 1)
                                    {
                                        _2852 = DeferredShadows_1.gShadowParams.z * 0.5;
                                        break;
                                    }
                                    if (_2729 == 2)
                                    {
                                        _2853 = true;
                                    }
                                    else
                                    {
                                        _2853 = _2729 == 6;
                                    }
                                    if (_2853)
                                    {
                                        _2852 = DeferredShadows_1.gShadowParams.z;
                                        break;
                                    }
                                    if (_2729 >= 3)
                                    {
                                        _2853 = _2729 <= 5;
                                    }
                                    else
                                    {
                                        _2853 = false;
                                    }
                                    if (_2853)
                                    {
                                        _2852 = float(_2729 - 3) + 1.5;
                                        break;
                                    }
                                    _2852 = 0.0;
                                    break;
                                } while(false);
                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                {
                                    _2882 = max(1.0, _2852);
                                }
                                else
                                {
                                    _2882 = 1.0;
                                }
                                vec3 _2742 = _2601 + (_2436 * ((_4916.z * _2882) * length(_4908.xyz - _2601)));
                                int _2743 = _2710 * 4;
                                vec4 _2765 = (((DeferredShadows_1.gShadowMatrix.data[_2743] * _2742.x) + (DeferredShadows_1.gShadowMatrix.data[_2743 + 1] * _2742.y)) + (DeferredShadows_1.gShadowMatrix.data[_2743 + 2] * _2742.z)) + DeferredShadows_1.gShadowMatrix.data[_2743 + 3];
                                if (_2765.w <= 0.0)
                                {
                                    _2697 = 1.0;
                                    break;
                                }
                                vec3 _2772 = _2765.xyz / vec3(_2765.w);
                                float _2777 = _2772.z;
                                if (_2777 >= 1.0)
                                {
                                    _2701 = true;
                                }
                                else
                                {
                                    _2701 = _2772.x < DeferredShadows_1.gShadowRect.data[_2710].x;
                                }
                                if (_2701)
                                {
                                    _2701 = true;
                                }
                                else
                                {
                                    _2701 = _2772.y < DeferredShadows_1.gShadowRect.data[_2710].y;
                                }
                                if (_2701)
                                {
                                    _2701 = true;
                                }
                                else
                                {
                                    _2701 = _2772.x > DeferredShadows_1.gShadowRect.data[_2710].z;
                                }
                                if (_2701)
                                {
                                    _2701 = true;
                                }
                                else
                                {
                                    _2701 = _2772.y > DeferredShadows_1.gShadowRect.data[_2710].w;
                                }
                                if (_2701)
                                {
                                    _2697 = 1.0;
                                    break;
                                }
                                float _2811 = DeferredShadows_1.gShadowParams.x * 0.5;
                                vec4 _2819 = vec4(DeferredShadows_1.gShadowRect.data[_2710].xy + vec2(_2811), DeferredShadows_1.gShadowRect.data[_2710].zw - vec2(_2811));
                                _4956 = _2819;
                                _4957 = -1.0;
                                _4958 = _2777;
                                vec2 _2822 = _2772.xy;
                                _4810 = _2822;
                                _4811 = DeferredShadows_1.gShadowParams.x;
                                _4812 = _2729;
                                _4813 = DeferredShadows_1.gShadowParams.z;
                                _4814 = -1.0;
                                _4977 = _2819;
                                _4978 = -1.0;
                                _4979 = _2777;
                                _4837 = _2822;
                                _4838 = DeferredShadows_1.gShadowParams.x;
                                _4839 = _2729;
                                _4840 = DeferredShadows_1.gShadowParams.z;
                                _4841 = -1.0;
                            }
                            do
                            {
                                if (_4814 >= 0.0)
                                {
                                    _3416 = _4814;
                                    break;
                                }
                                do
                                {
                                    if (_4812 == 1)
                                    {
                                        float _3443 = _4813 * _4811;
                                        float _3444 = _3443 * 0.5;
                                        float _3445 = _3443 * (-0.5);
                                        do
                                        {
                                            vec2 _3541 = clamp(_4810 + vec2(_3445), _4956.xy, _4956.zw);
                                            if (_4957 < 0.0)
                                            {
                                                _3534 = texture(tex8, vec3(_3541, _4958));
                                                break;
                                            }
                                            _3534 = texture(tex9, vec4(vec3(_3541, _4957), _4958));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3563 = clamp(_4810 + vec2(_3444, _3445), _4956.xy, _4956.zw);
                                            if (_4957 < 0.0)
                                            {
                                                _3556 = texture(tex8, vec3(_3563, _4958));
                                                break;
                                            }
                                            _3556 = texture(tex9, vec4(vec3(_3563, _4957), _4958));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3585 = clamp(_4810 + vec2(_3445, _3444), _4956.xy, _4956.zw);
                                            if (_4957 < 0.0)
                                            {
                                                _3578 = texture(tex8, vec3(_3585, _4958));
                                                break;
                                            }
                                            _3578 = texture(tex9, vec4(vec3(_3585, _4957), _4958));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3607 = clamp(_4810 + vec2(_3444), _4956.xy, _4956.zw);
                                            if (_4957 < 0.0)
                                            {
                                                _3600 = texture(tex8, vec3(_3607, _4958));
                                                break;
                                            }
                                            _3600 = texture(tex9, vec4(vec3(_3607, _4957), _4958));
                                            break;
                                        } while(false);
                                        _3433 = (((_3534 + _3556) + _3578) + _3600) * 0.25;
                                        break;
                                    }
                                    if (_4812 == 2)
                                    {
                                        int _3435 = -1;
                                        float _3436 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3435 <= 1))
                                            {
                                                break;
                                            }
                                            int _3437 = -1;
                                            for (;;)
                                            {
                                                if (!(_3437 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _3629 = clamp(_4810 + (vec2(float(_3437), float(_3435)) * (_4813 * _4811)), _4956.xy, _4956.zw);
                                                    if (_4957 < 0.0)
                                                    {
                                                        _3622 = texture(tex8, vec3(_3629, _4958));
                                                        break;
                                                    }
                                                    _3622 = texture(tex9, vec4(vec3(_3629, _4957), _4958));
                                                    break;
                                                } while(false);
                                                _3437++;
                                                _3436 += _3622;
                                                continue;
                                            }
                                            _3435++;
                                            continue;
                                        }
                                        _3433 = _3436 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_4812 >= 3)
                                    {
                                        _3434 = _4812 <= 5;
                                    }
                                    else
                                    {
                                        _3434 = false;
                                    }
                                    if (_3434)
                                    {
                                        int _3516 = 3 + (2 * (_4812 - 3));
                                        vec2 _3655 = (_4810 / vec2(_4811)) + vec2(0.5);
                                        vec2 _3656 = floor(_3655);
                                        vec2 _3657 = _3655 - _3656;
                                        vec2 _3660 = (_3656 - vec2(0.5)) * _4811;
                                        float _3661 = _3657.x;
                                        if (_3516 == 3)
                                        {
                                            float _3776 = 2.0 * _3661;
                                            float _3777 = 3.0 - _3776;
                                            float _3778 = 1.0 + _3776;
                                            _3643 = vec4(_3777, _3778, 0.0, 0.0);
                                            _3644 = vec4(((2.0 - _3661) / _3777) - 1.0, (_3661 / _3778) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3516 == 5)
                                            {
                                                float _3761 = 3.0 * _3661;
                                                float _3762 = 4.0 - _3761;
                                                float _3763 = 1.0 + _3761;
                                                _3643 = vec4(_3762, 7.0, _3763, 0.0);
                                                _3644 = vec4(((3.0 - (2.0 * _3661)) / _3762) - 2.0, (3.0 + _3661) * 0.14285714924335479736328125, (_3661 / _3763) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3735 = 5.0 * _3661;
                                                float _3736 = _3735 - 6.0;
                                                float _3737 = 11.0 * _3661;
                                                float _3738 = _3737 - 28.0;
                                                float _3740 = (-17.0) - _3737;
                                                float _3742 = (-1.0) - _3735;
                                                _3643 = vec4(_3736, _3738, _3740, _3742);
                                                float _3744 = 4.0 * _3661;
                                                _3644 = vec4(((_3744 - 5.0) / _3736) - 3.0, ((_3744 - 16.0) / _3738) - 1.0, (((-5.0) - (7.0 * _3661)) / _3740) + 1.0, ((-_3661) / _3742) + 3.0);
                                            }
                                        }
                                        float _3663 = _3657.y;
                                        if (_3516 == 3)
                                        {
                                            float _3833 = 2.0 * _3663;
                                            float _3834 = 3.0 - _3833;
                                            float _3835 = 1.0 + _3833;
                                            _3645 = vec4(_3834, _3835, 0.0, 0.0);
                                            _3646 = vec4(((2.0 - _3663) / _3834) - 1.0, (_3663 / _3835) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3516 == 5)
                                            {
                                                float _3818 = 3.0 * _3663;
                                                float _3819 = 4.0 - _3818;
                                                float _3820 = 1.0 + _3818;
                                                _3645 = vec4(_3819, 7.0, _3820, 0.0);
                                                _3646 = vec4(((3.0 - (2.0 * _3663)) / _3819) - 2.0, (3.0 + _3663) * 0.14285714924335479736328125, (_3663 / _3820) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3792 = 5.0 * _3663;
                                                float _3793 = _3792 - 6.0;
                                                float _3794 = 11.0 * _3663;
                                                float _3795 = _3794 - 28.0;
                                                float _3797 = (-17.0) - _3794;
                                                float _3799 = (-1.0) - _3792;
                                                _3645 = vec4(_3793, _3795, _3797, _3799);
                                                float _3801 = 4.0 * _3663;
                                                _3646 = vec4(((_3801 - 5.0) / _3793) - 3.0, ((_3801 - 16.0) / _3795) - 1.0, (((-5.0) - (7.0 * _3663)) / _3797) + 1.0, ((-_3663) / _3799) + 3.0);
                                            }
                                        }
                                        int _3666 = (_3516 / 2) + 1;
                                        int _3647 = 0;
                                        float _3648 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3647 < 4))
                                            {
                                                break;
                                            }
                                            if (_3647 >= _3666)
                                            {
                                                break;
                                            }
                                            int _3649 = 0;
                                            for (;;)
                                            {
                                                if (!(_3649 < 4))
                                                {
                                                    break;
                                                }
                                                if (_3649 >= _3666)
                                                {
                                                    break;
                                                }
                                                int _3691 = _3649;
                                                do
                                                {
                                                    vec2 _3852 = clamp(_3660 + (vec2(_3644[_3691], _3646[_3647]) * _4811), _4956.xy, _4956.zw);
                                                    if (_4957 < 0.0)
                                                    {
                                                        _3845 = texture(tex8, vec3(_3852, _4958));
                                                        break;
                                                    }
                                                    _3845 = texture(tex9, vec4(vec3(_3852, _4957), _4958));
                                                    break;
                                                } while(false);
                                                _3649++;
                                                _3648 += ((_3643[_3691] * _3645[_3647]) * _3845);
                                                continue;
                                            }
                                            _3647++;
                                            continue;
                                        }
                                        _3433 = _3648 / (dot(_3643, vec4(1.0)) * dot(_3645, vec4(1.0)));
                                        break;
                                    }
                                    if (_4812 == 6)
                                    {
                                        int _3526 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _3527 = _4813 * _4811;
                                        float _3871 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _3866 = 0;
                                        float _3867 = 0.0;
                                        float _3872 = float(_3526);
                                        for (;;)
                                        {
                                            if (!(_3866 < 32))
                                            {
                                                break;
                                            }
                                            if (_3866 >= _3526)
                                            {
                                                break;
                                            }
                                            float _3893 = (float(_3866) * 2.3999631404876708984375) + _3871;
                                            do
                                            {
                                                vec2 _3926 = clamp(_4810 + (vec2(cos(_3893), sin(_3893)) * (sqrt((float(_3866) + 0.5) / _3872) * _3527)), _4956.xy, _4956.zw);
                                                if (_4957 < 0.0)
                                                {
                                                    _3919 = texture(tex8, vec3(_3926, _4958));
                                                    break;
                                                }
                                                _3919 = texture(tex9, vec4(vec3(_3926, _4957), _4958));
                                                break;
                                            } while(false);
                                            _3866++;
                                            _3867 += _3919;
                                            continue;
                                        }
                                        _3433 = _3867 / _3872;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _3948 = clamp(_4810, _4956.xy, _4956.zw);
                                        if (_4957 < 0.0)
                                        {
                                            _3941 = texture(tex8, vec3(_3948, _4958));
                                            break;
                                        }
                                        _3941 = texture(tex9, vec4(vec3(_3948, _4957), _4958));
                                        break;
                                    } while(false);
                                    _3433 = _3941;
                                    break;
                                } while(false);
                                _3416 = _3433;
                                break;
                            } while(false);
                            if (_2700 > 0.0)
                            {
                                do
                                {
                                    if (_4841 >= 0.0)
                                    {
                                        _3963 = _4841;
                                        break;
                                    }
                                    do
                                    {
                                        if (_4839 == 1)
                                        {
                                            float _3990 = _4840 * _4838;
                                            float _3991 = _3990 * 0.5;
                                            float _3992 = _3990 * (-0.5);
                                            do
                                            {
                                                vec2 _4088 = clamp(_4837 + vec2(_3992), _4977.xy, _4977.zw);
                                                if (_4978 < 0.0)
                                                {
                                                    _4081 = texture(tex8, vec3(_4088, _4979));
                                                    break;
                                                }
                                                _4081 = texture(tex9, vec4(vec3(_4088, _4978), _4979));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4110 = clamp(_4837 + vec2(_3991, _3992), _4977.xy, _4977.zw);
                                                if (_4978 < 0.0)
                                                {
                                                    _4103 = texture(tex8, vec3(_4110, _4979));
                                                    break;
                                                }
                                                _4103 = texture(tex9, vec4(vec3(_4110, _4978), _4979));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4132 = clamp(_4837 + vec2(_3992, _3991), _4977.xy, _4977.zw);
                                                if (_4978 < 0.0)
                                                {
                                                    _4125 = texture(tex8, vec3(_4132, _4979));
                                                    break;
                                                }
                                                _4125 = texture(tex9, vec4(vec3(_4132, _4978), _4979));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4154 = clamp(_4837 + vec2(_3991), _4977.xy, _4977.zw);
                                                if (_4978 < 0.0)
                                                {
                                                    _4147 = texture(tex8, vec3(_4154, _4979));
                                                    break;
                                                }
                                                _4147 = texture(tex9, vec4(vec3(_4154, _4978), _4979));
                                                break;
                                            } while(false);
                                            _3980 = (((_4081 + _4103) + _4125) + _4147) * 0.25;
                                            break;
                                        }
                                        if (_4839 == 2)
                                        {
                                            int _3982 = -1;
                                            float _3983 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_3982 <= 1))
                                                {
                                                    break;
                                                }
                                                int _3984 = -1;
                                                for (;;)
                                                {
                                                    if (!(_3984 <= 1))
                                                    {
                                                        break;
                                                    }
                                                    do
                                                    {
                                                        vec2 _4176 = clamp(_4837 + (vec2(float(_3984), float(_3982)) * (_4840 * _4838)), _4977.xy, _4977.zw);
                                                        if (_4978 < 0.0)
                                                        {
                                                            _4169 = texture(tex8, vec3(_4176, _4979));
                                                            break;
                                                        }
                                                        _4169 = texture(tex9, vec4(vec3(_4176, _4978), _4979));
                                                        break;
                                                    } while(false);
                                                    _3984++;
                                                    _3983 += _4169;
                                                    continue;
                                                }
                                                _3982++;
                                                continue;
                                            }
                                            _3980 = _3983 * 0.111111111938953399658203125;
                                            break;
                                        }
                                        if (_4839 >= 3)
                                        {
                                            _3981 = _4839 <= 5;
                                        }
                                        else
                                        {
                                            _3981 = false;
                                        }
                                        if (_3981)
                                        {
                                            int _4063 = 3 + (2 * (_4839 - 3));
                                            vec2 _4202 = (_4837 / vec2(_4838)) + vec2(0.5);
                                            vec2 _4203 = floor(_4202);
                                            vec2 _4204 = _4202 - _4203;
                                            vec2 _4207 = (_4203 - vec2(0.5)) * _4838;
                                            float _4208 = _4204.x;
                                            if (_4063 == 3)
                                            {
                                                float _4323 = 2.0 * _4208;
                                                float _4324 = 3.0 - _4323;
                                                float _4325 = 1.0 + _4323;
                                                _4190 = vec4(_4324, _4325, 0.0, 0.0);
                                                _4191 = vec4(((2.0 - _4208) / _4324) - 1.0, (_4208 / _4325) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4063 == 5)
                                                {
                                                    float _4308 = 3.0 * _4208;
                                                    float _4309 = 4.0 - _4308;
                                                    float _4310 = 1.0 + _4308;
                                                    _4190 = vec4(_4309, 7.0, _4310, 0.0);
                                                    _4191 = vec4(((3.0 - (2.0 * _4208)) / _4309) - 2.0, (3.0 + _4208) * 0.14285714924335479736328125, (_4208 / _4310) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4282 = 5.0 * _4208;
                                                    float _4283 = _4282 - 6.0;
                                                    float _4284 = 11.0 * _4208;
                                                    float _4285 = _4284 - 28.0;
                                                    float _4287 = (-17.0) - _4284;
                                                    float _4289 = (-1.0) - _4282;
                                                    _4190 = vec4(_4283, _4285, _4287, _4289);
                                                    float _4291 = 4.0 * _4208;
                                                    _4191 = vec4(((_4291 - 5.0) / _4283) - 3.0, ((_4291 - 16.0) / _4285) - 1.0, (((-5.0) - (7.0 * _4208)) / _4287) + 1.0, ((-_4208) / _4289) + 3.0);
                                                }
                                            }
                                            float _4210 = _4204.y;
                                            if (_4063 == 3)
                                            {
                                                float _4380 = 2.0 * _4210;
                                                float _4381 = 3.0 - _4380;
                                                float _4382 = 1.0 + _4380;
                                                _4192 = vec4(_4381, _4382, 0.0, 0.0);
                                                _4193 = vec4(((2.0 - _4210) / _4381) - 1.0, (_4210 / _4382) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4063 == 5)
                                                {
                                                    float _4365 = 3.0 * _4210;
                                                    float _4366 = 4.0 - _4365;
                                                    float _4367 = 1.0 + _4365;
                                                    _4192 = vec4(_4366, 7.0, _4367, 0.0);
                                                    _4193 = vec4(((3.0 - (2.0 * _4210)) / _4366) - 2.0, (3.0 + _4210) * 0.14285714924335479736328125, (_4210 / _4367) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4339 = 5.0 * _4210;
                                                    float _4340 = _4339 - 6.0;
                                                    float _4341 = 11.0 * _4210;
                                                    float _4342 = _4341 - 28.0;
                                                    float _4344 = (-17.0) - _4341;
                                                    float _4346 = (-1.0) - _4339;
                                                    _4192 = vec4(_4340, _4342, _4344, _4346);
                                                    float _4348 = 4.0 * _4210;
                                                    _4193 = vec4(((_4348 - 5.0) / _4340) - 3.0, ((_4348 - 16.0) / _4342) - 1.0, (((-5.0) - (7.0 * _4210)) / _4344) + 1.0, ((-_4210) / _4346) + 3.0);
                                                }
                                            }
                                            int _4213 = (_4063 / 2) + 1;
                                            int _4194 = 0;
                                            float _4195 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4194 < 4))
                                                {
                                                    break;
                                                }
                                                if (_4194 >= _4213)
                                                {
                                                    break;
                                                }
                                                int _4196 = 0;
                                                for (;;)
                                                {
                                                    if (!(_4196 < 4))
                                                    {
                                                        break;
                                                    }
                                                    if (_4196 >= _4213)
                                                    {
                                                        break;
                                                    }
                                                    int _4238 = _4196;
                                                    do
                                                    {
                                                        vec2 _4399 = clamp(_4207 + (vec2(_4191[_4238], _4193[_4194]) * _4838), _4977.xy, _4977.zw);
                                                        if (_4978 < 0.0)
                                                        {
                                                            _4392 = texture(tex8, vec3(_4399, _4979));
                                                            break;
                                                        }
                                                        _4392 = texture(tex9, vec4(vec3(_4399, _4978), _4979));
                                                        break;
                                                    } while(false);
                                                    _4196++;
                                                    _4195 += ((_4190[_4238] * _4192[_4194]) * _4392);
                                                    continue;
                                                }
                                                _4194++;
                                                continue;
                                            }
                                            _3980 = _4195 / (dot(_4190, vec4(1.0)) * dot(_4192, vec4(1.0)));
                                            break;
                                        }
                                        if (_4839 == 6)
                                        {
                                            int _4073 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                            float _4074 = _4840 * _4838;
                                            float _4418 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                            int _4413 = 0;
                                            float _4414 = 0.0;
                                            float _4419 = float(_4073);
                                            for (;;)
                                            {
                                                if (!(_4413 < 32))
                                                {
                                                    break;
                                                }
                                                if (_4413 >= _4073)
                                                {
                                                    break;
                                                }
                                                float _4440 = (float(_4413) * 2.3999631404876708984375) + _4418;
                                                do
                                                {
                                                    vec2 _4473 = clamp(_4837 + (vec2(cos(_4440), sin(_4440)) * (sqrt((float(_4413) + 0.5) / _4419) * _4074)), _4977.xy, _4977.zw);
                                                    if (_4978 < 0.0)
                                                    {
                                                        _4466 = texture(tex8, vec3(_4473, _4979));
                                                        break;
                                                    }
                                                    _4466 = texture(tex9, vec4(vec3(_4473, _4978), _4979));
                                                    break;
                                                } while(false);
                                                _4413++;
                                                _4414 += _4466;
                                                continue;
                                            }
                                            _3980 = _4414 / _4419;
                                            break;
                                        }
                                        do
                                        {
                                            vec2 _4495 = clamp(_4837, _4977.xy, _4977.zw);
                                            if (_4978 < 0.0)
                                            {
                                                _4488 = texture(tex8, vec3(_4495, _4979));
                                                break;
                                            }
                                            _4488 = texture(tex9, vec4(vec3(_4495, _4978), _4979));
                                            break;
                                        } while(false);
                                        _3980 = _4488;
                                        break;
                                    } while(false);
                                    _3963 = _3980;
                                    break;
                                } while(false);
                                _2702 = mix(_3416, _3963, _2700);
                            }
                            else
                            {
                                _2702 = _3416;
                            }
                            _2697 = mix(1.0, _2702, _4916.y);
                            break;
                        } while(false);
                        if (n < _499)
                        {
                            _4509 = false;
                            do
                            {
                                if (DeferredShadows_1.gCascadePcf.z < 0.5)
                                {
                                    _4511 = true;
                                }
                                else
                                {
                                    _4511 = (int(_4916.x + 0.5) - 1) != 16;
                                }
                                if (_4511)
                                {
                                    _4509 = true;
                                    _4510 = vec3(1.0);
                                    break;
                                }
                                int _4537 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                int _4512 = 0;
                                for (;;)
                                {
                                    if (!(_4512 < 4))
                                    {
                                        break;
                                    }
                                    if (_4512 >= _4537)
                                    {
                                        break;
                                    }
                                    if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                    {
                                        _4572 = length(_2601 - DeferredShadows_1.gCascadeCenter.data[_4512].xyz);
                                    }
                                    else
                                    {
                                        _4572 = _2601.z;
                                    }
                                    if (_4572 <= DeferredShadows_1.gCascadeSplit[_4512])
                                    {
                                        _4509 = true;
                                        _4510 = _2103[_4512];
                                        break;
                                    }
                                    _4512++;
                                    continue;
                                }
                                if (_4509)
                                {
                                    break;
                                }
                                _4509 = true;
                                _4510 = vec3(1.0);
                                break;
                            } while(false);
                            vec3 _2119 = _4909.xyz * _4510;
                            vec4 _5019 = _4909;
                            _5019.x = _2119.x;
                            _5019.y = _2119.y;
                            _5019.z = _2119.z;
                            _4909 = _5019;
                        }
                        visibility = _2697;
                    }
                    else
                    {
                        visibility = 1.0;
                    }
                    do
                    {
                        int _4599 = int(_4909.w);
                        if (_4599 == 3)
                        {
                            _4594 = -_4910.xyz;
                            _4592 = _14;
                            _4593 = 1.0;
                        }
                        else
                        {
                            vec3 _4604 = _4908.xyz - _2601;
                            float _4606 = max(length(_4604), 9.9999999747524270787835121154785e-07);
                            if (_4606 >= _4908.w)
                            {
                                break;
                            }
                            vec3 _4612 = _4604 / vec3(_4606);
                            float _4613 = _4606 / _4908.w;
                            float _4618 = clamp(1.0 - (((_4613 * _4613) * _4613) * _4613), 0.0, 1.0);
                            float _4630 = (_4618 * _4618) / max((_4911.x + (_4911.y * _4606)) + ((_4911.z * _4606) * _4606), 9.9999999747524270787835121154785e-07);
                            if (_4599 == 2)
                            {
                                float _4672 = dot(-_4612, _4910.xyz);
                                if (_4672 <= _4912.y)
                                {
                                    break;
                                }
                                if (_4672 < _4912.x)
                                {
                                    _4593 = _4630 * pow(max((_4672 - _4912.y) / max(_4912.x - _4912.y, 9.9999999747524270787835121154785e-07), 0.0), _4910.w);
                                }
                                else
                                {
                                    _4593 = _4630;
                                }
                                _4592 = _14;
                            }
                            else
                            {
                                if (_4599 == 4)
                                {
                                    vec3 _4637 = -_4604;
                                    float _4640 = dot(_4637, _4910.xyz);
                                    if (_4640 <= _4911.w)
                                    {
                                        break;
                                    }
                                    float _4652 = sqrt(_4911.w * 0.5);
                                    if (_4652 > 0.0)
                                    {
                                        _4592 = smoothstep(_4911.w, _4911.w + _4652, _4640);
                                    }
                                    else
                                    {
                                        _4592 = 1.0;
                                    }
                                    float _4660 = dot(_4637, cross(_4910.xyz, _4913.xyz) * _4913.w) / _4640;
                                    float _4662 = dot(_4637, _4913.xyz) / _4640;
                                    float _4743 = _4914.y + (_4914.w * clamp(_4660 / _4915.z, 0.0, 1.0));
                                    float _4760 = _4912.y / max(abs(_4662 - _4912.x), _4912.y);
                                    float _4664 = _4592;
                                    _4592 = max(_14, _4910.w);
                                    _4593 = _4630 * (((((1.0 - smoothstep(_4915.x, _4914.x, abs(_4660))) * (1.0 - smoothstep(_4743 - _4912.w, _4743 + _4912.w, _4662))) * (1.0 - smoothstep(_4915.y, _4914.z, -_4662))) * mix(_4915.w, 1.0, _4760 * _4760)) * _4664);
                                }
                                else
                                {
                                    _4592 = _14;
                                    _4593 = _4630;
                                }
                            }
                            _4594 = _4612;
                        }
                        float _4698 = _4593 * visibility;
                        float _4700 = dot(_2436, _4594);
                        float _4705 = (_4700 + _4592) / (1.0 + _4592);
                        if (_4705 <= 0.0)
                        {
                            break;
                        }
                        diffuse += ((_4909.xyz * _4705) * _4698);
                        if (_4700 <= 0.0)
                        {
                            break;
                        }
                        specular += ((_4909.xyz * pow(max(dot(_2436, normalize(_4594 + _424)), 0.0), power)) * _4698);
                        break;
                    } while(false);
                    break;
                } while(false);
                if (_51_ladder_break)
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
        vec3 _545 = sampled_1.xyz;
        vec3 _4772 = abs(_545);
        vec3 _4774 = _4772 * vec3(0.077399380505084991455078125);
        vec3 _4779 = pow((_4772 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4767;
        if (_4772.x <= 0.040449999272823333740234375)
        {
            _4767 = _4774.x;
        }
        else
        {
            _4767 = _4779.x;
        }
        float _4768;
        if (_4772.y <= 0.040449999272823333740234375)
        {
            _4768 = _4774.y;
        }
        else
        {
            _4768 = _4779.y;
        }
        float _4769;
        if (_4772.z <= 0.040449999272823333740234375)
        {
            _4769 = _4774.z;
        }
        else
        {
            _4769 = _4779.z;
        }
        rhi_FragColor = vec4((lit * fog) + ((vec3(ivec3(sign(_545))) * vec3(_4767, _4768, _4769)) * (1.0 - fog)), fog);
        break;
    } while(false);
}

