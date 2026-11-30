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

const vec3 _2110[4] = vec3[](vec3(1.0, 0.3499999940395355224609375, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 1.0, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 0.5, 1.0), vec3(1.0, 1.0, 0.300000011920928955078125));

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
    bool _4534 = false;
    bool _2919 = false;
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
            vec3 _2455;
            if (sampled.z >= 1.5)
            {
                float _2518 = sampled.x;
                float _2523 = (1.0 - abs(_2518)) - abs(sampled.y);
                vec3 _2513 = vec3(_2518, sampled.y, _2523);
                if (_2523 < 0.0)
                {
                    float _2514;
                    if (_2513.x >= 0.0)
                    {
                        _2514 = 1.0;
                    }
                    else
                    {
                        _2514 = -1.0;
                    }
                    float _2515;
                    if (_2513.y >= 0.0)
                    {
                        _2515 = 1.0;
                    }
                    else
                    {
                        _2515 = -1.0;
                    }
                    vec2 _2547 = (vec2(1.0) - abs(_2513.yx)) * vec2(_2514, _2515);
                    vec3 _5058 = _2513;
                    _5058.x = _2547.x;
                    _5058.y = _2547.y;
                    _2513 = _5058;
                }
                _2455 = normalize(_2513.xzy);
            }
            else
            {
                vec2 _2475 = (sampled.xy * 2.0) - vec2(1.0);
                float _2476 = _2475.x;
                float _2481 = (1.0 - abs(_2476)) - abs(_2475.y);
                vec3 _2468 = vec3(_2476, _2475.y, _2481);
                if (_2481 < 0.0)
                {
                    float _2469;
                    if (_2468.x >= 0.0)
                    {
                        _2469 = 1.0;
                    }
                    else
                    {
                        _2469 = -1.0;
                    }
                    float _2470;
                    if (_2468.y >= 0.0)
                    {
                        _2470 = 1.0;
                    }
                    else
                    {
                        _2470 = -1.0;
                    }
                    vec2 _2505 = (vec2(1.0) - abs(_2468.yx)) * vec2(_2469, _2470);
                    vec3 _5054 = _2468;
                    _5054.x = _2505.x;
                    _5054.y = _2505.y;
                    _2468 = _5054;
                }
                _2455 = normalize(_2468);
            }
            float _300 = sampled.z;
            float _2557;
            do
            {
                if (_300 >= 1.5)
                {
                    _2557 = _300 - 2.0;
                    break;
                }
                float _2558;
                if (_300 < 0.0)
                {
                    _2558 = (-1.0) - _300;
                }
                else
                {
                    _2558 = _300;
                }
                _2557 = _2558;
                break;
            } while(false);
            float power;
            if ((encoded & 1024) != 0)
            {
                vec4 _335 = g0;
                _335.w = (_335.w * DeferredLighting_1.gWet.x) * mix(1.0, DeferredLighting_1.gWet.w, clamp(_2557, 0.0, 1.0) * DeferredLighting_1.gWet.z);
                g0 = _335;
                power = DeferredLighting_1.gWet.y;
            }
            else
            {
                power = exp2(_2557 * 8.0);
            }
            vec4 sampled_2 = texture(tex3, vUv);
            float _2583 = DeferredLighting_1.gDepthParams.y / (sampled_2.x - DeferredLighting_1.gDepthParams.x);
            vec2 _2597 = ((((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw) * 2.0) - vec2(1.0);
            _2597.y = -_2597.y;
            vec3 _2620 = vec3(((_2597.x - DeferredLighting_1.gProjection.z) * _2583) / DeferredLighting_1.gProjection.x, ((_2597.y - DeferredLighting_1.gProjection.w) * _2583) / DeferredLighting_1.gProjection.y, _2583);
            vec3 _424 = normalize(-_2620);
            vec3 diffuse = vec3(0.0);
            vec3 specular = vec3(0.0);
            vec2 _438 = ((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw;
            uvec4 sampled_3 = texelFetch(tex5, ivec2((clamp(int(_438.y * 9.0), 0, 8) * 16) + clamp(int(_438.x * 16.0), 0, 15), clamp(int(floor(log(max(_2620.z, 9.9999999747524270787835121154785e-07) / DeferredLighting_1.gClusters.y) * DeferredLighting_1.gClusters.x)), 0, 23)), 0);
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
            float _2722;
            bool _2726;
            float _2727;
            float _2877;
            bool _2878;
            float _2907;
            bool _2920;
            bool _2922;
            float _2923;
            float _3015;
            bool _3034;
            int _3035;
            float _3036;
            float _3121;
            bool _3122;
            float _3166;
            bool _3167;
            float _3196;
            bool _3237;
            int _3238;
            float _3239;
            float _3324;
            bool _3325;
            float _3369;
            bool _3370;
            float _3399;
            float _3441;
            float _3458;
            bool _3459;
            float _3559;
            float _3581;
            float _3603;
            float _3625;
            float _3647;
            vec4 _3668;
            vec4 _3669;
            vec4 _3670;
            vec4 _3671;
            float _3870;
            float _3944;
            float _3966;
            float _3988;
            float _4005;
            bool _4006;
            float _4106;
            float _4128;
            float _4150;
            float _4172;
            float _4194;
            vec4 _4215;
            vec4 _4216;
            vec4 _4217;
            vec4 _4218;
            float _4417;
            float _4491;
            float _4513;
            vec3 _4535;
            bool _4536;
            float _4597;
            float _4617;
            float _4618;
            vec3 _4619;
            vec2 _4847;
            float _4848;
            int _4849;
            float _4850;
            float _4851;
            vec2 _4874;
            float _4875;
            int _4876;
            float _4877;
            float _4878;
            vec4 _5003;
            float _5004;
            float _5005;
            vec4 _5024;
            float _5025;
            float _5026;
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
                    vec4 _2675 = texelFetch(tex4, ivec2(4, k), 0);
                    vec4 _4950 = texelFetch(tex4, ivec2(0, k), 0);
                    vec4 _4951 = texelFetch(tex4, ivec2(1, k), 0);
                    vec4 _4952 = texelFetch(tex4, ivec2(2, k), 0);
                    vec4 _4953 = texelFetch(tex4, ivec2(3, k), 0);
                    vec4 _4954 = _2675;
                    vec4 _4955 = texelFetch(tex4, ivec2(5, k), 0);
                    vec4 _4956 = texelFetch(tex4, ivec2(6, k), 0);
                    vec4 _4957 = texelFetch(tex4, ivec2(7, k), 0);
                    vec4 _4958 = texelFetch(tex4, ivec2(8, k), 0);
                    vec4 _4959 = texelFetch(tex4, ivec2(9, k), 0);
                    if (_2675.z != 0.0)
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
                        _28 = int(_4951.w) != 4;
                    }
                    else
                    {
                        _28 = false;
                    }
                    if (_28)
                    {
                        _29 = _4950.w > 80.0;
                    }
                    else
                    {
                        _29 = false;
                    }
                    if (_29)
                    {
                        break;
                    }
                    if (_4959.x > 0.5)
                    {
                        do
                        {
                            int _2735 = int(_4959.x + 0.5) - 1;
                            if (_4959.y <= 0.0)
                            {
                                _2722 = 1.0;
                                break;
                            }
                            float _2725 = 0.0;
                            if (_2735 == 16)
                            {
                                _2919 = false;
                                do
                                {
                                    int _2931 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                    _2725 = 0.0;
                                    int _2921 = 0;
                                    for (;;)
                                    {
                                        bool _2939_ladder_break = false;
                                        do
                                        {
                                            if (!(_2921 < 4))
                                            {
                                                _2939_ladder_break = true;
                                                break;
                                            }
                                            if (_2921 >= _2931)
                                            {
                                                _2939_ladder_break = true;
                                                break;
                                            }
                                            if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                            {
                                                _3015 = length(_2620 - DeferredShadows_1.gCascadeCenter.data[_2921].xyz);
                                            }
                                            else
                                            {
                                                _3015 = _2620.z;
                                            }
                                            if (_3015 > DeferredShadows_1.gCascadeSplit[_2921])
                                            {
                                                _2922 = true;
                                            }
                                            else
                                            {
                                                int _3043 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _3122 = true;
                                                    }
                                                    else
                                                    {
                                                        _3122 = DeferredShadows_1.gCascadeTexel[_2921] <= 0.0;
                                                    }
                                                    if (_3122)
                                                    {
                                                        _3121 = 1.0;
                                                        break;
                                                    }
                                                    _3121 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2921]);
                                                    break;
                                                } while(false);
                                                if (_3043 >= 3)
                                                {
                                                    _3034 = _3043 <= 5;
                                                }
                                                else
                                                {
                                                    _3034 = false;
                                                }
                                                if (_3034)
                                                {
                                                    _3035 = clamp(int(floor((((float(3 + (2 * (_3043 - 3))) * _3121) - 1.0) * 0.5) + 0.5)), 1, _3043 + (-2)) + 2;
                                                    _3036 = 1.0;
                                                }
                                                else
                                                {
                                                    _3035 = _3043;
                                                    _3036 = _3121;
                                                }
                                                do
                                                {
                                                    if (_3035 == 1)
                                                    {
                                                        _3166 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_3035 == 2)
                                                    {
                                                        _3167 = true;
                                                    }
                                                    else
                                                    {
                                                        _3167 = _3035 == 6;
                                                    }
                                                    if (_3167)
                                                    {
                                                        _3166 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_3035 >= 3)
                                                    {
                                                        _3167 = _3035 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3167 = false;
                                                    }
                                                    if (_3167)
                                                    {
                                                        _3166 = float(_3035 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _3166 = 0.0;
                                                    break;
                                                } while(false);
                                                float _3059 = _3036;
                                                float _3060 = _3166 * _3059;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _3196 = max(1.0, _3060);
                                                }
                                                else
                                                {
                                                    _3196 = 1.0;
                                                }
                                                vec3 _3068 = _2620 + (_2455 * ((_4959.z * _3196) * DeferredShadows_1.gCascadeTexel[_2921]));
                                                int _3210 = _2921 * 4;
                                                vec3 _3236 = (((DeferredShadows_1.gCascadeMatrix.data[_3210].xyz * _3068.x) + (DeferredShadows_1.gCascadeMatrix.data[_3210 + 1].xyz * _3068.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3210 + 2].xyz * _3068.z)) + DeferredShadows_1.gCascadeMatrix.data[_3210 + 3].xyz;
                                                float _3074 = (_3060 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _3075 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _3077 = 1.0 - _3075;
                                                _5003 = vec4(_3075, _3075, _3077, _3077);
                                                _5004 = float(_2921);
                                                _5005 = _3236.z;
                                                _4847 = _3236.xy;
                                                _4848 = DeferredShadows_1.gCascadeParams.z * _3036;
                                                _4849 = _3035;
                                                _4850 = DeferredShadows_1.gCascadePcf.y;
                                                if (_3236.z >= 1.0)
                                                {
                                                    _3036 = 1.0;
                                                }
                                                else
                                                {
                                                    _3036 = -1.0;
                                                }
                                                _4851 = _3036;
                                                if (_3236.x < _3074)
                                                {
                                                    _3034 = true;
                                                }
                                                else
                                                {
                                                    _3034 = _3236.y < _3074;
                                                }
                                                if (_3034)
                                                {
                                                    _3034 = true;
                                                }
                                                else
                                                {
                                                    _3034 = _3236.x > (1.0 - _3074);
                                                }
                                                if (_3034)
                                                {
                                                    _3034 = true;
                                                }
                                                else
                                                {
                                                    _3034 = _3236.y > (1.0 - _3074);
                                                }
                                                _2922 = !(!_3034);
                                            }
                                            if (_2922)
                                            {
                                                break;
                                            }
                                            _5024 = _5003;
                                            _5025 = _5004;
                                            _5026 = _5005;
                                            _4874 = _4847;
                                            _4875 = _4848;
                                            _4876 = _4849;
                                            _4877 = _4850;
                                            _4878 = _4851;
                                            if (_2921 > 0)
                                            {
                                                _2923 = DeferredShadows_1.gCascadeSplit[_2921 - 1];
                                            }
                                            else
                                            {
                                                _2923 = DeferredShadows_1.gCascadePcf.w;
                                            }
                                            float _2980 = (DeferredShadows_1.gCascadeSplit[_2921] - _2923) * DeferredShadows_1.gCascadeParams.y;
                                            if (_2980 > 0.0)
                                            {
                                                _2923 = clamp((_3015 - (DeferredShadows_1.gCascadeSplit[_2921] - _2980)) / _2980, 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _2923 = 0.0;
                                            }
                                            _2725 = _2923;
                                            if (_2923 > 0.0)
                                            {
                                                if ((_2921 + 1) >= _2931)
                                                {
                                                    _4878 = 1.0;
                                                }
                                                else
                                                {
                                                    int _2997 = _2921 + 1;
                                                    int _3246 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                    do
                                                    {
                                                        if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                        {
                                                            _3325 = true;
                                                        }
                                                        else
                                                        {
                                                            _3325 = DeferredShadows_1.gCascadeTexel[_2997] <= 0.0;
                                                        }
                                                        if (_3325)
                                                        {
                                                            _3324 = 1.0;
                                                            break;
                                                        }
                                                        _3324 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2997]);
                                                        break;
                                                    } while(false);
                                                    if (_3246 >= 3)
                                                    {
                                                        _3237 = _3246 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3237 = false;
                                                    }
                                                    if (_3237)
                                                    {
                                                        _3238 = clamp(int(floor((((float(3 + (2 * (_3246 - 3))) * _3324) - 1.0) * 0.5) + 0.5)), 1, _3246 + (-2)) + 2;
                                                        _3239 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3238 = _3246;
                                                        _3239 = _3324;
                                                    }
                                                    do
                                                    {
                                                        if (_3238 == 1)
                                                        {
                                                            _3369 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                            break;
                                                        }
                                                        if (_3238 == 2)
                                                        {
                                                            _3370 = true;
                                                        }
                                                        else
                                                        {
                                                            _3370 = _3238 == 6;
                                                        }
                                                        if (_3370)
                                                        {
                                                            _3369 = DeferredShadows_1.gCascadePcf.y;
                                                            break;
                                                        }
                                                        if (_3238 >= 3)
                                                        {
                                                            _3370 = _3238 <= 5;
                                                        }
                                                        else
                                                        {
                                                            _3370 = false;
                                                        }
                                                        if (_3370)
                                                        {
                                                            _3369 = float(_3238 - 3) + 1.5;
                                                            break;
                                                        }
                                                        _3369 = 0.0;
                                                        break;
                                                    } while(false);
                                                    float _3262 = _3239;
                                                    float _3263 = _3369 * _3262;
                                                    if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                    {
                                                        _3399 = max(1.0, _3263);
                                                    }
                                                    else
                                                    {
                                                        _3399 = 1.0;
                                                    }
                                                    vec3 _3271 = _2620 + (_2455 * ((_4959.z * _3399) * DeferredShadows_1.gCascadeTexel[_2997]));
                                                    int _3413 = _2997 * 4;
                                                    vec3 _3439 = (((DeferredShadows_1.gCascadeMatrix.data[_3413].xyz * _3271.x) + (DeferredShadows_1.gCascadeMatrix.data[_3413 + 1].xyz * _3271.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3413 + 2].xyz * _3271.z)) + DeferredShadows_1.gCascadeMatrix.data[_3413 + 3].xyz;
                                                    float _3277 = (_3263 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                    float _3278 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                    float _3280 = 1.0 - _3278;
                                                    _5024 = vec4(_3278, _3278, _3280, _3280);
                                                    _5025 = float(_2997);
                                                    _5026 = _3439.z;
                                                    _4874 = _3439.xy;
                                                    _4875 = DeferredShadows_1.gCascadeParams.z * _3239;
                                                    _4876 = _3238;
                                                    _4877 = DeferredShadows_1.gCascadePcf.y;
                                                    if (_3439.z >= 1.0)
                                                    {
                                                        _3239 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3239 = -1.0;
                                                    }
                                                    _4878 = _3239;
                                                    if (_3439.x < _3277)
                                                    {
                                                        _3237 = true;
                                                    }
                                                    else
                                                    {
                                                        _3237 = _3439.y < _3277;
                                                    }
                                                    if (_3237)
                                                    {
                                                        _3237 = true;
                                                    }
                                                    else
                                                    {
                                                        _3237 = _3439.x > (1.0 - _3277);
                                                    }
                                                    if (_3237)
                                                    {
                                                        _3237 = true;
                                                    }
                                                    else
                                                    {
                                                        _3237 = _3439.y > (1.0 - _3277);
                                                    }
                                                    if (!(!_3237))
                                                    {
                                                        _2725 = 0.0;
                                                    }
                                                }
                                            }
                                            _2919 = true;
                                            _2920 = true;
                                            _2939_ladder_break = true;
                                            break;
                                        } while(false);
                                        if (_2939_ladder_break)
                                        {
                                            break;
                                        }
                                        _2921++;
                                        continue;
                                    }
                                    if (_2919)
                                    {
                                        break;
                                    }
                                    _2919 = true;
                                    _2920 = false;
                                    break;
                                } while(false);
                                if (!_2920)
                                {
                                    _2722 = 1.0;
                                    break;
                                }
                            }
                            else
                            {
                                if (_2735 < 0)
                                {
                                    _2726 = true;
                                }
                                else
                                {
                                    _2726 = _2735 >= 16;
                                }
                                if (_2726)
                                {
                                    _2722 = 1.0;
                                    break;
                                }
                                int _2754 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                                do
                                {
                                    if (_2754 == 1)
                                    {
                                        _2877 = DeferredShadows_1.gShadowParams.z * 0.5;
                                        break;
                                    }
                                    if (_2754 == 2)
                                    {
                                        _2878 = true;
                                    }
                                    else
                                    {
                                        _2878 = _2754 == 6;
                                    }
                                    if (_2878)
                                    {
                                        _2877 = DeferredShadows_1.gShadowParams.z;
                                        break;
                                    }
                                    if (_2754 >= 3)
                                    {
                                        _2878 = _2754 <= 5;
                                    }
                                    else
                                    {
                                        _2878 = false;
                                    }
                                    if (_2878)
                                    {
                                        _2877 = float(_2754 - 3) + 1.5;
                                        break;
                                    }
                                    _2877 = 0.0;
                                    break;
                                } while(false);
                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                {
                                    _2907 = max(1.0, _2877);
                                }
                                else
                                {
                                    _2907 = 1.0;
                                }
                                vec3 _2767 = _2620 + (_2455 * ((_4959.z * _2907) * length(_4950.xyz - _2620)));
                                int _2768 = _2735 * 4;
                                vec4 _2790 = (((DeferredShadows_1.gShadowMatrix.data[_2768] * _2767.x) + (DeferredShadows_1.gShadowMatrix.data[_2768 + 1] * _2767.y)) + (DeferredShadows_1.gShadowMatrix.data[_2768 + 2] * _2767.z)) + DeferredShadows_1.gShadowMatrix.data[_2768 + 3];
                                if (_2790.w <= 0.0)
                                {
                                    _2722 = 1.0;
                                    break;
                                }
                                vec3 _2797 = _2790.xyz / vec3(_2790.w);
                                float _2802 = _2797.z;
                                if (_2802 >= 1.0)
                                {
                                    _2726 = true;
                                }
                                else
                                {
                                    _2726 = _2797.x < DeferredShadows_1.gShadowRect.data[_2735].x;
                                }
                                if (_2726)
                                {
                                    _2726 = true;
                                }
                                else
                                {
                                    _2726 = _2797.y < DeferredShadows_1.gShadowRect.data[_2735].y;
                                }
                                if (_2726)
                                {
                                    _2726 = true;
                                }
                                else
                                {
                                    _2726 = _2797.x > DeferredShadows_1.gShadowRect.data[_2735].z;
                                }
                                if (_2726)
                                {
                                    _2726 = true;
                                }
                                else
                                {
                                    _2726 = _2797.y > DeferredShadows_1.gShadowRect.data[_2735].w;
                                }
                                if (_2726)
                                {
                                    _2722 = 1.0;
                                    break;
                                }
                                float _2836 = DeferredShadows_1.gShadowParams.x * 0.5;
                                vec4 _2844 = vec4(DeferredShadows_1.gShadowRect.data[_2735].xy + vec2(_2836), DeferredShadows_1.gShadowRect.data[_2735].zw - vec2(_2836));
                                _5003 = _2844;
                                _5004 = -1.0;
                                _5005 = _2802;
                                vec2 _2847 = _2797.xy;
                                _4847 = _2847;
                                _4848 = DeferredShadows_1.gShadowParams.x;
                                _4849 = _2754;
                                _4850 = DeferredShadows_1.gShadowParams.z;
                                _4851 = -1.0;
                                _5024 = _2844;
                                _5025 = -1.0;
                                _5026 = _2802;
                                _4874 = _2847;
                                _4875 = DeferredShadows_1.gShadowParams.x;
                                _4876 = _2754;
                                _4877 = DeferredShadows_1.gShadowParams.z;
                                _4878 = -1.0;
                            }
                            do
                            {
                                if (_4851 >= 0.0)
                                {
                                    _3441 = _4851;
                                    break;
                                }
                                do
                                {
                                    if (_4849 == 1)
                                    {
                                        float _3468 = _4850 * _4848;
                                        float _3469 = _3468 * 0.5;
                                        float _3470 = _3468 * (-0.5);
                                        do
                                        {
                                            vec2 _3566 = clamp(_4847 + vec2(_3470), _5003.xy, _5003.zw);
                                            if (_5004 < 0.0)
                                            {
                                                _3559 = texture(tex8, vec3(_3566, _5005));
                                                break;
                                            }
                                            _3559 = texture(tex9, vec4(vec3(_3566, _5004), _5005));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3588 = clamp(_4847 + vec2(_3469, _3470), _5003.xy, _5003.zw);
                                            if (_5004 < 0.0)
                                            {
                                                _3581 = texture(tex8, vec3(_3588, _5005));
                                                break;
                                            }
                                            _3581 = texture(tex9, vec4(vec3(_3588, _5004), _5005));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3610 = clamp(_4847 + vec2(_3470, _3469), _5003.xy, _5003.zw);
                                            if (_5004 < 0.0)
                                            {
                                                _3603 = texture(tex8, vec3(_3610, _5005));
                                                break;
                                            }
                                            _3603 = texture(tex9, vec4(vec3(_3610, _5004), _5005));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3632 = clamp(_4847 + vec2(_3469), _5003.xy, _5003.zw);
                                            if (_5004 < 0.0)
                                            {
                                                _3625 = texture(tex8, vec3(_3632, _5005));
                                                break;
                                            }
                                            _3625 = texture(tex9, vec4(vec3(_3632, _5004), _5005));
                                            break;
                                        } while(false);
                                        _3458 = (((_3559 + _3581) + _3603) + _3625) * 0.25;
                                        break;
                                    }
                                    if (_4849 == 2)
                                    {
                                        int _3460 = -1;
                                        float _3461 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3460 <= 1))
                                            {
                                                break;
                                            }
                                            int _3462 = -1;
                                            for (;;)
                                            {
                                                if (!(_3462 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _3654 = clamp(_4847 + (vec2(float(_3462), float(_3460)) * (_4850 * _4848)), _5003.xy, _5003.zw);
                                                    if (_5004 < 0.0)
                                                    {
                                                        _3647 = texture(tex8, vec3(_3654, _5005));
                                                        break;
                                                    }
                                                    _3647 = texture(tex9, vec4(vec3(_3654, _5004), _5005));
                                                    break;
                                                } while(false);
                                                _3462++;
                                                _3461 += _3647;
                                                continue;
                                            }
                                            _3460++;
                                            continue;
                                        }
                                        _3458 = _3461 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_4849 >= 3)
                                    {
                                        _3459 = _4849 <= 5;
                                    }
                                    else
                                    {
                                        _3459 = false;
                                    }
                                    if (_3459)
                                    {
                                        int _3541 = 3 + (2 * (_4849 - 3));
                                        vec2 _3680 = (_4847 / vec2(_4848)) + vec2(0.5);
                                        vec2 _3681 = floor(_3680);
                                        vec2 _3682 = _3680 - _3681;
                                        vec2 _3685 = (_3681 - vec2(0.5)) * _4848;
                                        float _3686 = _3682.x;
                                        if (_3541 == 3)
                                        {
                                            float _3801 = 2.0 * _3686;
                                            float _3802 = 3.0 - _3801;
                                            float _3803 = 1.0 + _3801;
                                            _3668 = vec4(_3802, _3803, 0.0, 0.0);
                                            _3669 = vec4(((2.0 - _3686) / _3802) - 1.0, (_3686 / _3803) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3541 == 5)
                                            {
                                                float _3786 = 3.0 * _3686;
                                                float _3787 = 4.0 - _3786;
                                                float _3788 = 1.0 + _3786;
                                                _3668 = vec4(_3787, 7.0, _3788, 0.0);
                                                _3669 = vec4(((3.0 - (2.0 * _3686)) / _3787) - 2.0, (3.0 + _3686) * 0.14285714924335479736328125, (_3686 / _3788) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3760 = 5.0 * _3686;
                                                float _3761 = _3760 - 6.0;
                                                float _3762 = 11.0 * _3686;
                                                float _3763 = _3762 - 28.0;
                                                float _3765 = (-17.0) - _3762;
                                                float _3767 = (-1.0) - _3760;
                                                _3668 = vec4(_3761, _3763, _3765, _3767);
                                                float _3769 = 4.0 * _3686;
                                                _3669 = vec4(((_3769 - 5.0) / _3761) - 3.0, ((_3769 - 16.0) / _3763) - 1.0, (((-5.0) - (7.0 * _3686)) / _3765) + 1.0, ((-_3686) / _3767) + 3.0);
                                            }
                                        }
                                        float _3688 = _3682.y;
                                        if (_3541 == 3)
                                        {
                                            float _3858 = 2.0 * _3688;
                                            float _3859 = 3.0 - _3858;
                                            float _3860 = 1.0 + _3858;
                                            _3670 = vec4(_3859, _3860, 0.0, 0.0);
                                            _3671 = vec4(((2.0 - _3688) / _3859) - 1.0, (_3688 / _3860) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3541 == 5)
                                            {
                                                float _3843 = 3.0 * _3688;
                                                float _3844 = 4.0 - _3843;
                                                float _3845 = 1.0 + _3843;
                                                _3670 = vec4(_3844, 7.0, _3845, 0.0);
                                                _3671 = vec4(((3.0 - (2.0 * _3688)) / _3844) - 2.0, (3.0 + _3688) * 0.14285714924335479736328125, (_3688 / _3845) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3817 = 5.0 * _3688;
                                                float _3818 = _3817 - 6.0;
                                                float _3819 = 11.0 * _3688;
                                                float _3820 = _3819 - 28.0;
                                                float _3822 = (-17.0) - _3819;
                                                float _3824 = (-1.0) - _3817;
                                                _3670 = vec4(_3818, _3820, _3822, _3824);
                                                float _3826 = 4.0 * _3688;
                                                _3671 = vec4(((_3826 - 5.0) / _3818) - 3.0, ((_3826 - 16.0) / _3820) - 1.0, (((-5.0) - (7.0 * _3688)) / _3822) + 1.0, ((-_3688) / _3824) + 3.0);
                                            }
                                        }
                                        int _3691 = (_3541 / 2) + 1;
                                        int _3672 = 0;
                                        float _3673 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3672 < 4))
                                            {
                                                break;
                                            }
                                            if (_3672 >= _3691)
                                            {
                                                break;
                                            }
                                            int _3674 = 0;
                                            for (;;)
                                            {
                                                if (!(_3674 < 4))
                                                {
                                                    break;
                                                }
                                                if (_3674 >= _3691)
                                                {
                                                    break;
                                                }
                                                int _3716 = _3674;
                                                do
                                                {
                                                    vec2 _3877 = clamp(_3685 + (vec2(_3669[_3716], _3671[_3672]) * _4848), _5003.xy, _5003.zw);
                                                    if (_5004 < 0.0)
                                                    {
                                                        _3870 = texture(tex8, vec3(_3877, _5005));
                                                        break;
                                                    }
                                                    _3870 = texture(tex9, vec4(vec3(_3877, _5004), _5005));
                                                    break;
                                                } while(false);
                                                _3674++;
                                                _3673 += ((_3668[_3716] * _3670[_3672]) * _3870);
                                                continue;
                                            }
                                            _3672++;
                                            continue;
                                        }
                                        _3458 = _3673 / (dot(_3668, vec4(1.0)) * dot(_3670, vec4(1.0)));
                                        break;
                                    }
                                    if (_4849 == 6)
                                    {
                                        int _3551 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _3552 = _4850 * _4848;
                                        float _3896 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _3891 = 0;
                                        float _3892 = 0.0;
                                        float _3897 = float(_3551);
                                        for (;;)
                                        {
                                            if (!(_3891 < 32))
                                            {
                                                break;
                                            }
                                            if (_3891 >= _3551)
                                            {
                                                break;
                                            }
                                            float _3918 = (float(_3891) * 2.3999631404876708984375) + _3896;
                                            do
                                            {
                                                vec2 _3951 = clamp(_4847 + (vec2(cos(_3918), sin(_3918)) * (sqrt((float(_3891) + 0.5) / _3897) * _3552)), _5003.xy, _5003.zw);
                                                if (_5004 < 0.0)
                                                {
                                                    _3944 = texture(tex8, vec3(_3951, _5005));
                                                    break;
                                                }
                                                _3944 = texture(tex9, vec4(vec3(_3951, _5004), _5005));
                                                break;
                                            } while(false);
                                            _3891++;
                                            _3892 += _3944;
                                            continue;
                                        }
                                        _3458 = _3892 / _3897;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _3973 = clamp(_4847, _5003.xy, _5003.zw);
                                        if (_5004 < 0.0)
                                        {
                                            _3966 = texture(tex8, vec3(_3973, _5005));
                                            break;
                                        }
                                        _3966 = texture(tex9, vec4(vec3(_3973, _5004), _5005));
                                        break;
                                    } while(false);
                                    _3458 = _3966;
                                    break;
                                } while(false);
                                _3441 = _3458;
                                break;
                            } while(false);
                            if (_2725 > 0.0)
                            {
                                do
                                {
                                    if (_4878 >= 0.0)
                                    {
                                        _3988 = _4878;
                                        break;
                                    }
                                    do
                                    {
                                        if (_4876 == 1)
                                        {
                                            float _4015 = _4877 * _4875;
                                            float _4016 = _4015 * 0.5;
                                            float _4017 = _4015 * (-0.5);
                                            do
                                            {
                                                vec2 _4113 = clamp(_4874 + vec2(_4017), _5024.xy, _5024.zw);
                                                if (_5025 < 0.0)
                                                {
                                                    _4106 = texture(tex8, vec3(_4113, _5026));
                                                    break;
                                                }
                                                _4106 = texture(tex9, vec4(vec3(_4113, _5025), _5026));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4135 = clamp(_4874 + vec2(_4016, _4017), _5024.xy, _5024.zw);
                                                if (_5025 < 0.0)
                                                {
                                                    _4128 = texture(tex8, vec3(_4135, _5026));
                                                    break;
                                                }
                                                _4128 = texture(tex9, vec4(vec3(_4135, _5025), _5026));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4157 = clamp(_4874 + vec2(_4017, _4016), _5024.xy, _5024.zw);
                                                if (_5025 < 0.0)
                                                {
                                                    _4150 = texture(tex8, vec3(_4157, _5026));
                                                    break;
                                                }
                                                _4150 = texture(tex9, vec4(vec3(_4157, _5025), _5026));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4179 = clamp(_4874 + vec2(_4016), _5024.xy, _5024.zw);
                                                if (_5025 < 0.0)
                                                {
                                                    _4172 = texture(tex8, vec3(_4179, _5026));
                                                    break;
                                                }
                                                _4172 = texture(tex9, vec4(vec3(_4179, _5025), _5026));
                                                break;
                                            } while(false);
                                            _4005 = (((_4106 + _4128) + _4150) + _4172) * 0.25;
                                            break;
                                        }
                                        if (_4876 == 2)
                                        {
                                            int _4007 = -1;
                                            float _4008 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4007 <= 1))
                                                {
                                                    break;
                                                }
                                                int _4009 = -1;
                                                for (;;)
                                                {
                                                    if (!(_4009 <= 1))
                                                    {
                                                        break;
                                                    }
                                                    do
                                                    {
                                                        vec2 _4201 = clamp(_4874 + (vec2(float(_4009), float(_4007)) * (_4877 * _4875)), _5024.xy, _5024.zw);
                                                        if (_5025 < 0.0)
                                                        {
                                                            _4194 = texture(tex8, vec3(_4201, _5026));
                                                            break;
                                                        }
                                                        _4194 = texture(tex9, vec4(vec3(_4201, _5025), _5026));
                                                        break;
                                                    } while(false);
                                                    _4009++;
                                                    _4008 += _4194;
                                                    continue;
                                                }
                                                _4007++;
                                                continue;
                                            }
                                            _4005 = _4008 * 0.111111111938953399658203125;
                                            break;
                                        }
                                        if (_4876 >= 3)
                                        {
                                            _4006 = _4876 <= 5;
                                        }
                                        else
                                        {
                                            _4006 = false;
                                        }
                                        if (_4006)
                                        {
                                            int _4088 = 3 + (2 * (_4876 - 3));
                                            vec2 _4227 = (_4874 / vec2(_4875)) + vec2(0.5);
                                            vec2 _4228 = floor(_4227);
                                            vec2 _4229 = _4227 - _4228;
                                            vec2 _4232 = (_4228 - vec2(0.5)) * _4875;
                                            float _4233 = _4229.x;
                                            if (_4088 == 3)
                                            {
                                                float _4348 = 2.0 * _4233;
                                                float _4349 = 3.0 - _4348;
                                                float _4350 = 1.0 + _4348;
                                                _4215 = vec4(_4349, _4350, 0.0, 0.0);
                                                _4216 = vec4(((2.0 - _4233) / _4349) - 1.0, (_4233 / _4350) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4088 == 5)
                                                {
                                                    float _4333 = 3.0 * _4233;
                                                    float _4334 = 4.0 - _4333;
                                                    float _4335 = 1.0 + _4333;
                                                    _4215 = vec4(_4334, 7.0, _4335, 0.0);
                                                    _4216 = vec4(((3.0 - (2.0 * _4233)) / _4334) - 2.0, (3.0 + _4233) * 0.14285714924335479736328125, (_4233 / _4335) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4307 = 5.0 * _4233;
                                                    float _4308 = _4307 - 6.0;
                                                    float _4309 = 11.0 * _4233;
                                                    float _4310 = _4309 - 28.0;
                                                    float _4312 = (-17.0) - _4309;
                                                    float _4314 = (-1.0) - _4307;
                                                    _4215 = vec4(_4308, _4310, _4312, _4314);
                                                    float _4316 = 4.0 * _4233;
                                                    _4216 = vec4(((_4316 - 5.0) / _4308) - 3.0, ((_4316 - 16.0) / _4310) - 1.0, (((-5.0) - (7.0 * _4233)) / _4312) + 1.0, ((-_4233) / _4314) + 3.0);
                                                }
                                            }
                                            float _4235 = _4229.y;
                                            if (_4088 == 3)
                                            {
                                                float _4405 = 2.0 * _4235;
                                                float _4406 = 3.0 - _4405;
                                                float _4407 = 1.0 + _4405;
                                                _4217 = vec4(_4406, _4407, 0.0, 0.0);
                                                _4218 = vec4(((2.0 - _4235) / _4406) - 1.0, (_4235 / _4407) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4088 == 5)
                                                {
                                                    float _4390 = 3.0 * _4235;
                                                    float _4391 = 4.0 - _4390;
                                                    float _4392 = 1.0 + _4390;
                                                    _4217 = vec4(_4391, 7.0, _4392, 0.0);
                                                    _4218 = vec4(((3.0 - (2.0 * _4235)) / _4391) - 2.0, (3.0 + _4235) * 0.14285714924335479736328125, (_4235 / _4392) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4364 = 5.0 * _4235;
                                                    float _4365 = _4364 - 6.0;
                                                    float _4366 = 11.0 * _4235;
                                                    float _4367 = _4366 - 28.0;
                                                    float _4369 = (-17.0) - _4366;
                                                    float _4371 = (-1.0) - _4364;
                                                    _4217 = vec4(_4365, _4367, _4369, _4371);
                                                    float _4373 = 4.0 * _4235;
                                                    _4218 = vec4(((_4373 - 5.0) / _4365) - 3.0, ((_4373 - 16.0) / _4367) - 1.0, (((-5.0) - (7.0 * _4235)) / _4369) + 1.0, ((-_4235) / _4371) + 3.0);
                                                }
                                            }
                                            int _4238 = (_4088 / 2) + 1;
                                            int _4219 = 0;
                                            float _4220 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4219 < 4))
                                                {
                                                    break;
                                                }
                                                if (_4219 >= _4238)
                                                {
                                                    break;
                                                }
                                                int _4221 = 0;
                                                for (;;)
                                                {
                                                    if (!(_4221 < 4))
                                                    {
                                                        break;
                                                    }
                                                    if (_4221 >= _4238)
                                                    {
                                                        break;
                                                    }
                                                    int _4263 = _4221;
                                                    do
                                                    {
                                                        vec2 _4424 = clamp(_4232 + (vec2(_4216[_4263], _4218[_4219]) * _4875), _5024.xy, _5024.zw);
                                                        if (_5025 < 0.0)
                                                        {
                                                            _4417 = texture(tex8, vec3(_4424, _5026));
                                                            break;
                                                        }
                                                        _4417 = texture(tex9, vec4(vec3(_4424, _5025), _5026));
                                                        break;
                                                    } while(false);
                                                    _4221++;
                                                    _4220 += ((_4215[_4263] * _4217[_4219]) * _4417);
                                                    continue;
                                                }
                                                _4219++;
                                                continue;
                                            }
                                            _4005 = _4220 / (dot(_4215, vec4(1.0)) * dot(_4217, vec4(1.0)));
                                            break;
                                        }
                                        if (_4876 == 6)
                                        {
                                            int _4098 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                            float _4099 = _4877 * _4875;
                                            float _4443 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                            int _4438 = 0;
                                            float _4439 = 0.0;
                                            float _4444 = float(_4098);
                                            for (;;)
                                            {
                                                if (!(_4438 < 32))
                                                {
                                                    break;
                                                }
                                                if (_4438 >= _4098)
                                                {
                                                    break;
                                                }
                                                float _4465 = (float(_4438) * 2.3999631404876708984375) + _4443;
                                                do
                                                {
                                                    vec2 _4498 = clamp(_4874 + (vec2(cos(_4465), sin(_4465)) * (sqrt((float(_4438) + 0.5) / _4444) * _4099)), _5024.xy, _5024.zw);
                                                    if (_5025 < 0.0)
                                                    {
                                                        _4491 = texture(tex8, vec3(_4498, _5026));
                                                        break;
                                                    }
                                                    _4491 = texture(tex9, vec4(vec3(_4498, _5025), _5026));
                                                    break;
                                                } while(false);
                                                _4438++;
                                                _4439 += _4491;
                                                continue;
                                            }
                                            _4005 = _4439 / _4444;
                                            break;
                                        }
                                        do
                                        {
                                            vec2 _4520 = clamp(_4874, _5024.xy, _5024.zw);
                                            if (_5025 < 0.0)
                                            {
                                                _4513 = texture(tex8, vec3(_4520, _5026));
                                                break;
                                            }
                                            _4513 = texture(tex9, vec4(vec3(_4520, _5025), _5026));
                                            break;
                                        } while(false);
                                        _4005 = _4513;
                                        break;
                                    } while(false);
                                    _3988 = _4005;
                                    break;
                                } while(false);
                                _2727 = mix(_3441, _3988, _2725);
                            }
                            else
                            {
                                _2727 = _3441;
                            }
                            _2722 = mix(1.0, _2727, _4959.y);
                            break;
                        } while(false);
                        if (n < _499)
                        {
                            _4534 = false;
                            do
                            {
                                if (DeferredShadows_1.gCascadePcf.z < 0.5)
                                {
                                    _4536 = true;
                                }
                                else
                                {
                                    _4536 = (int(_4959.x + 0.5) - 1) != 16;
                                }
                                if (_4536)
                                {
                                    _4534 = true;
                                    _4535 = vec3(1.0);
                                    break;
                                }
                                int _4562 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                int _4537 = 0;
                                for (;;)
                                {
                                    if (!(_4537 < 4))
                                    {
                                        break;
                                    }
                                    if (_4537 >= _4562)
                                    {
                                        break;
                                    }
                                    if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                    {
                                        _4597 = length(_2620 - DeferredShadows_1.gCascadeCenter.data[_4537].xyz);
                                    }
                                    else
                                    {
                                        _4597 = _2620.z;
                                    }
                                    if (_4597 <= DeferredShadows_1.gCascadeSplit[_4537])
                                    {
                                        _4534 = true;
                                        _4535 = _2110[_4537];
                                        break;
                                    }
                                    _4537++;
                                    continue;
                                }
                                if (_4534)
                                {
                                    break;
                                }
                                _4534 = true;
                                _4535 = vec3(1.0);
                                break;
                            } while(false);
                            vec3 _2126 = _4951.xyz * _4535;
                            vec4 _5066 = _4951;
                            _5066.x = _2126.x;
                            _5066.y = _2126.y;
                            _5066.z = _2126.z;
                            _4951 = _5066;
                        }
                        visibility = _2722;
                    }
                    else
                    {
                        visibility = 1.0;
                    }
                    do
                    {
                        int _4624 = int(_4951.w);
                        if (_4624 == 3)
                        {
                            _4619 = -_4952.xyz;
                            _4617 = _14;
                            _4618 = 1.0;
                        }
                        else
                        {
                            vec3 _4629 = _4950.xyz - _2620;
                            float _4631 = max(length(_4629), 9.9999999747524270787835121154785e-07);
                            if (_4631 >= _4950.w)
                            {
                                break;
                            }
                            vec3 _4637 = _4629 / vec3(_4631);
                            float _4638 = _4631 / _4950.w;
                            float _4643 = clamp(1.0 - (((_4638 * _4638) * _4638) * _4638), 0.0, 1.0);
                            float _4655 = (_4643 * _4643) / max((_4953.x + (_4953.y * _4631)) + ((_4953.z * _4631) * _4631), 9.9999999747524270787835121154785e-07);
                            if (_4624 == 2)
                            {
                                float _4697 = dot(-_4637, _4952.xyz);
                                if (_4697 <= _4954.y)
                                {
                                    break;
                                }
                                if (_4697 < _4954.x)
                                {
                                    _4618 = _4655 * pow(max((_4697 - _4954.y) / max(_4954.x - _4954.y, 9.9999999747524270787835121154785e-07), 0.0), _4952.w);
                                }
                                else
                                {
                                    _4618 = _4655;
                                }
                                _4617 = _14;
                            }
                            else
                            {
                                if (_4624 == 4)
                                {
                                    vec3 _4662 = -_4629;
                                    float _4665 = dot(_4662, _4952.xyz);
                                    if (_4665 <= _4953.w)
                                    {
                                        break;
                                    }
                                    float _4677 = sqrt(_4953.w * 0.5);
                                    if (_4677 > 0.0)
                                    {
                                        _4617 = smoothstep(_4953.w, _4953.w + _4677, _4665);
                                    }
                                    else
                                    {
                                        _4617 = 1.0;
                                    }
                                    float _4685 = dot(_4662, cross(_4952.xyz, _4955.xyz) * _4955.w) / _4665;
                                    float _4687 = dot(_4662, _4955.xyz) / _4665;
                                    float _4768 = _4956.y + (_4956.w * clamp(_4685 / _4957.z, 0.0, 1.0));
                                    float _4774 = 1.0 - smoothstep(_4768 - _4954.w, _4768 + _4954.w, _4687);
                                    float _4777 = -_4687;
                                    float _4785 = _4954.y / max(abs(_4687 - _4954.x), _4954.y);
                                    float _4689 = _4617;
                                    _4617 = max(_14, _4952.w);
                                    _4618 = _4655 * (max((((1.0 - smoothstep(_4957.x, _4956.x, abs(_4685))) * _4774) * (1.0 - smoothstep(_4957.y, _4956.z, _4777))) * mix(_4957.w, 1.0, _4785 * _4785), _4958.x * (((1.0 - smoothstep(0.0, _4958.y, abs(_4685))) * (1.0 - smoothstep(0.0, _4958.y, _4777))) * _4774)) * _4689);
                                }
                                else
                                {
                                    _4617 = _14;
                                    _4618 = _4655;
                                }
                            }
                            _4619 = _4637;
                        }
                        float _4723 = _4618 * visibility;
                        float _4725 = dot(_2455, _4619);
                        float _4730 = (_4725 + _4617) / (1.0 + _4617);
                        if (_4730 <= 0.0)
                        {
                            break;
                        }
                        diffuse += ((_4951.xyz * _4730) * _4723);
                        if (_4725 <= 0.0)
                        {
                            break;
                        }
                        specular += ((_4951.xyz * pow(max(dot(_2455, normalize(_4619 + _424)), 0.0), power)) * _4723);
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
        vec3 _4809 = abs(_545);
        vec3 _4811 = _4809 * vec3(0.077399380505084991455078125);
        vec3 _4816 = pow((_4809 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4804;
        if (_4809.x <= 0.040449999272823333740234375)
        {
            _4804 = _4811.x;
        }
        else
        {
            _4804 = _4816.x;
        }
        float _4805;
        if (_4809.y <= 0.040449999272823333740234375)
        {
            _4805 = _4811.y;
        }
        else
        {
            _4805 = _4816.y;
        }
        float _4806;
        if (_4809.z <= 0.040449999272823333740234375)
        {
            _4806 = _4811.z;
        }
        else
        {
            _4806 = _4816.z;
        }
        rhi_FragColor = vec4((lit * fog) + ((vec3(ivec3(sign(_545))) * vec3(_4804, _4805, _4806)) * (1.0 - fog)), fog);
        break;
    } while(false);
}

