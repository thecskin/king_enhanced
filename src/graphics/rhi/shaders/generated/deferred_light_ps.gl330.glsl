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

const vec3 _2028[4] = vec3[](vec3(1.0, 0.3499999940395355224609375, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 1.0, 0.3499999940395355224609375), vec3(0.3499999940395355224609375, 0.5, 1.0), vec3(1.0, 1.0, 0.300000011920928955078125));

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
    bool _4484 = false;
    bool _2869 = false;
    do
    {
        vec4 sampled = texture(tex1, vUv);
        int encoded = int(sampled.w + 0.5);
        int kind = encoded & 3;
        int _81 = (encoded >> 2) & 255;
        if (kind == 2)
        {
            rhi_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
            break;
        }
        vec4 sampled_1 = texture(tex2, vUv);
        float fog = sampled_1.w;
        vec3 lit;
        if ((kind & 1) != 0)
        {
            float _10;
            if (kind == 3)
            {
                _10 = 0.5;
            }
            else
            {
                _10 = 0.0;
            }
            vec4 g0 = texture(tex0, vUv);
            vec3 _2411;
            if (sampled.z >= 1.5)
            {
                float _2474 = sampled.x;
                float _2479 = (1.0 - abs(_2474)) - abs(sampled.y);
                vec3 _2469 = vec3(_2474, sampled.y, _2479);
                if (_2479 < 0.0)
                {
                    float _2470;
                    if (_2469.x >= 0.0)
                    {
                        _2470 = 1.0;
                    }
                    else
                    {
                        _2470 = -1.0;
                    }
                    float _2471;
                    if (_2469.y >= 0.0)
                    {
                        _2471 = 1.0;
                    }
                    else
                    {
                        _2471 = -1.0;
                    }
                    vec2 _2503 = (vec2(1.0) - abs(_2469.yx)) * vec2(_2470, _2471);
                    vec3 _5020 = _2469;
                    _5020.x = _2503.x;
                    _5020.y = _2503.y;
                    _2469 = _5020;
                }
                _2411 = normalize(_2469.xzy);
            }
            else
            {
                vec2 _2431 = (sampled.xy * 2.0) - vec2(1.0);
                float _2432 = _2431.x;
                float _2437 = (1.0 - abs(_2432)) - abs(_2431.y);
                vec3 _2424 = vec3(_2432, _2431.y, _2437);
                if (_2437 < 0.0)
                {
                    float _2425;
                    if (_2424.x >= 0.0)
                    {
                        _2425 = 1.0;
                    }
                    else
                    {
                        _2425 = -1.0;
                    }
                    float _2426;
                    if (_2424.y >= 0.0)
                    {
                        _2426 = 1.0;
                    }
                    else
                    {
                        _2426 = -1.0;
                    }
                    vec2 _2461 = (vec2(1.0) - abs(_2424.yx)) * vec2(_2425, _2426);
                    vec3 _5016 = _2424;
                    _5016.x = _2461.x;
                    _5016.y = _2461.y;
                    _2424 = _5016;
                }
                _2411 = normalize(_2424);
            }
            float _260 = sampled.z;
            float _2513;
            do
            {
                if (_260 >= 1.5)
                {
                    _2513 = _260 - 2.0;
                    break;
                }
                float _2514;
                if (_260 < 0.0)
                {
                    _2514 = (-1.0) - _260;
                }
                else
                {
                    _2514 = _260;
                }
                _2513 = _2514;
                break;
            } while(false);
            float power;
            if ((encoded & 1024) != 0)
            {
                vec4 _295 = g0;
                _295.w = (_295.w * DeferredLighting_1.gWet.x) * mix(1.0, DeferredLighting_1.gWet.w, clamp(_2513, 0.0, 1.0) * DeferredLighting_1.gWet.z);
                g0 = _295;
                power = DeferredLighting_1.gWet.y;
            }
            else
            {
                power = exp2(_2513 * 8.0);
            }
            vec4 sampled_2 = texture(tex3, vUv);
            float _2539 = DeferredLighting_1.gDepthParams.y / (sampled_2.x - DeferredLighting_1.gDepthParams.x);
            vec2 _2553 = ((((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw) * 2.0) - vec2(1.0);
            _2553.y = -_2553.y;
            vec3 _2576 = vec3(((_2553.x - DeferredLighting_1.gProjection.z) * _2539) / DeferredLighting_1.gProjection.x, ((_2553.y - DeferredLighting_1.gProjection.w) * _2539) / DeferredLighting_1.gProjection.y, _2539);
            vec3 _384 = normalize(-_2576);
            vec3 diffuse = vec3(0.0);
            vec3 specular = vec3(0.0);
            vec2 _398 = ((vUv * DeferredLighting_1.gTargetSize.xy) - DeferredLighting_1.gViewport.xy) * DeferredLighting_1.gViewport.zw;
            uvec4 sampled_3 = texelFetch(tex5, ivec2((clamp(int(_398.y * 9.0), 0, 8) * 16) + clamp(int(_398.x * 16.0), 0, 15), clamp(int(floor(log(max(_2576.z, 9.9999999747524270787835121154785e-07) / DeferredLighting_1.gClusters.y) * DeferredLighting_1.gClusters.x)), 0, 23)), 0);
            uint _450 = sampled_3.x;
            int _453 = int(_450 >> 12u);
            int _459 = min(DeferredLighting_1.gLightCount.x, 8);
            int _463 = _459 + int(_450 & 4095u);
            int n = 0;
            int k;
            bool _26;
            float visibility;
            float _2672;
            bool _2676;
            float _2677;
            float _2827;
            bool _2828;
            float _2857;
            bool _2870;
            bool _2872;
            float _2873;
            float _2965;
            bool _2984;
            int _2985;
            float _2986;
            float _3071;
            bool _3072;
            float _3116;
            bool _3117;
            float _3146;
            bool _3187;
            int _3188;
            float _3189;
            float _3274;
            bool _3275;
            float _3319;
            bool _3320;
            float _3349;
            float _3391;
            float _3408;
            bool _3409;
            float _3509;
            float _3531;
            float _3553;
            float _3575;
            float _3597;
            vec4 _3618;
            vec4 _3619;
            vec4 _3620;
            vec4 _3621;
            float _3820;
            float _3894;
            float _3916;
            float _3938;
            float _3955;
            bool _3956;
            float _4056;
            float _4078;
            float _4100;
            float _4122;
            float _4144;
            vec4 _4165;
            vec4 _4166;
            vec4 _4167;
            vec4 _4168;
            float _4367;
            float _4441;
            float _4463;
            vec3 _4485;
            bool _4486;
            float _4547;
            float _4567;
            float _4568;
            float _4569;
            vec3 _4570;
            vec2 _4819;
            float _4820;
            int _4821;
            float _4822;
            float _4823;
            vec2 _4846;
            float _4847;
            int _4848;
            float _4849;
            float _4850;
            vec4 _4965;
            float _4966;
            float _4967;
            vec4 _4986;
            float _4987;
            float _4988;
            for (;;)
            {
                bool _39_ladder_break = false;
                do
                {
                    if (!(n < _463))
                    {
                        _39_ladder_break = true;
                        break;
                    }
                    if (n < _459)
                    {
                        k = DeferredLighting_1.gDirectional.data[n >> 2][n & 3];
                    }
                    else
                    {
                        int index = (_453 + n) - _459;
                        k = int(texelFetch(tex6, ivec2(index & 511, index >> 9), 0).x);
                    }
                    vec4 _2631 = texelFetch(tex4, ivec2(4, k), 0);
                    vec4 _4917 = texelFetch(tex4, ivec2(0, k), 0);
                    vec4 _4918 = texelFetch(tex4, ivec2(1, k), 0);
                    vec4 _4919 = texelFetch(tex4, ivec2(2, k), 0);
                    vec4 _4920 = texelFetch(tex4, ivec2(3, k), 0);
                    vec4 _4921 = _2631;
                    vec4 _4922 = texelFetch(tex4, ivec2(5, k), 0);
                    vec4 _4923 = texelFetch(tex4, ivec2(6, k), 0);
                    vec4 _4924 = texelFetch(tex4, ivec2(7, k), 0);
                    vec4 _4925 = texelFetch(tex4, ivec2(8, k), 0);
                    if (_2631.z != 0.0)
                    {
                        _26 = !(((texelFetch(tex7, ivec2(k >> 5, _81), 0).x >> uint(k & 31)) & 1u) != 0u);
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        break;
                    }
                    if (_4925.x > 0.5)
                    {
                        do
                        {
                            int _2685 = int(_4925.x + 0.5) - 1;
                            if (_4925.y <= 0.0)
                            {
                                _2672 = 1.0;
                                break;
                            }
                            float _2675 = 0.0;
                            if (_2685 == 16)
                            {
                                _2869 = false;
                                do
                                {
                                    int _2881 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                    _2675 = 0.0;
                                    int _2871 = 0;
                                    for (;;)
                                    {
                                        bool _2889_ladder_break = false;
                                        do
                                        {
                                            if (!(_2871 < 4))
                                            {
                                                _2889_ladder_break = true;
                                                break;
                                            }
                                            if (_2871 >= _2881)
                                            {
                                                _2889_ladder_break = true;
                                                break;
                                            }
                                            if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                            {
                                                _2965 = length(_2576 - DeferredShadows_1.gCascadeCenter.data[_2871].xyz);
                                            }
                                            else
                                            {
                                                _2965 = _2576.z;
                                            }
                                            if (_2965 > DeferredShadows_1.gCascadeSplit[_2871])
                                            {
                                                _2872 = true;
                                            }
                                            else
                                            {
                                                int _2993 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _3072 = true;
                                                    }
                                                    else
                                                    {
                                                        _3072 = DeferredShadows_1.gCascadeTexel[_2871] <= 0.0;
                                                    }
                                                    if (_3072)
                                                    {
                                                        _3071 = 1.0;
                                                        break;
                                                    }
                                                    _3071 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2871]);
                                                    break;
                                                } while(false);
                                                if (_2993 >= 3)
                                                {
                                                    _2984 = _2993 <= 5;
                                                }
                                                else
                                                {
                                                    _2984 = false;
                                                }
                                                if (_2984)
                                                {
                                                    _2985 = clamp(int(floor((((float(3 + (2 * (_2993 - 3))) * _3071) - 1.0) * 0.5) + 0.5)), 1, _2993 + (-2)) + 2;
                                                    _2986 = 1.0;
                                                }
                                                else
                                                {
                                                    _2985 = _2993;
                                                    _2986 = _3071;
                                                }
                                                do
                                                {
                                                    if (_2985 == 1)
                                                    {
                                                        _3116 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_2985 == 2)
                                                    {
                                                        _3117 = true;
                                                    }
                                                    else
                                                    {
                                                        _3117 = _2985 == 6;
                                                    }
                                                    if (_3117)
                                                    {
                                                        _3116 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_2985 >= 3)
                                                    {
                                                        _3117 = _2985 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3117 = false;
                                                    }
                                                    if (_3117)
                                                    {
                                                        _3116 = float(_2985 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _3116 = 0.0;
                                                    break;
                                                } while(false);
                                                float _3009 = _2986;
                                                float _3010 = _3116 * _3009;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _3146 = max(1.0, _3010);
                                                }
                                                else
                                                {
                                                    _3146 = 1.0;
                                                }
                                                vec3 _3018 = _2576 + (_2411 * ((_4925.z * _3146) * DeferredShadows_1.gCascadeTexel[_2871]));
                                                int _3160 = _2871 * 4;
                                                vec3 _3186 = (((DeferredShadows_1.gCascadeMatrix.data[_3160].xyz * _3018.x) + (DeferredShadows_1.gCascadeMatrix.data[_3160 + 1].xyz * _3018.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3160 + 2].xyz * _3018.z)) + DeferredShadows_1.gCascadeMatrix.data[_3160 + 3].xyz;
                                                float _3024 = (_3010 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _3025 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _3027 = 1.0 - _3025;
                                                _4965 = vec4(_3025, _3025, _3027, _3027);
                                                _4966 = float(_2871);
                                                _4967 = _3186.z;
                                                _4819 = _3186.xy;
                                                _4820 = DeferredShadows_1.gCascadeParams.z * _2986;
                                                _4821 = _2985;
                                                _4822 = DeferredShadows_1.gCascadePcf.y;
                                                if (_3186.z >= 1.0)
                                                {
                                                    _2986 = 1.0;
                                                }
                                                else
                                                {
                                                    _2986 = -1.0;
                                                }
                                                _4823 = _2986;
                                                if (_3186.x < _3024)
                                                {
                                                    _2984 = true;
                                                }
                                                else
                                                {
                                                    _2984 = _3186.y < _3024;
                                                }
                                                if (_2984)
                                                {
                                                    _2984 = true;
                                                }
                                                else
                                                {
                                                    _2984 = _3186.x > (1.0 - _3024);
                                                }
                                                if (_2984)
                                                {
                                                    _2984 = true;
                                                }
                                                else
                                                {
                                                    _2984 = _3186.y > (1.0 - _3024);
                                                }
                                                _2872 = !(!_2984);
                                            }
                                            if (_2872)
                                            {
                                                break;
                                            }
                                            _4986 = _4965;
                                            _4987 = _4966;
                                            _4988 = _4967;
                                            _4846 = _4819;
                                            _4847 = _4820;
                                            _4848 = _4821;
                                            _4849 = _4822;
                                            _4850 = _4823;
                                            if (_2871 > 0)
                                            {
                                                _2873 = DeferredShadows_1.gCascadeSplit[_2871 - 1];
                                            }
                                            else
                                            {
                                                _2873 = DeferredShadows_1.gCascadePcf.w;
                                            }
                                            float _2930 = (DeferredShadows_1.gCascadeSplit[_2871] - _2873) * DeferredShadows_1.gCascadeParams.y;
                                            if (_2930 > 0.0)
                                            {
                                                _2873 = clamp((_2965 - (DeferredShadows_1.gCascadeSplit[_2871] - _2930)) / _2930, 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _2873 = 0.0;
                                            }
                                            _2675 = _2873;
                                            if (_2873 > 0.0)
                                            {
                                                if ((_2871 + 1) >= _2881)
                                                {
                                                    _4850 = 1.0;
                                                }
                                                else
                                                {
                                                    int _2947 = _2871 + 1;
                                                    int _3196 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                    do
                                                    {
                                                        if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                        {
                                                            _3275 = true;
                                                        }
                                                        else
                                                        {
                                                            _3275 = DeferredShadows_1.gCascadeTexel[_2947] <= 0.0;
                                                        }
                                                        if (_3275)
                                                        {
                                                            _3274 = 1.0;
                                                            break;
                                                        }
                                                        _3274 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_2947]);
                                                        break;
                                                    } while(false);
                                                    if (_3196 >= 3)
                                                    {
                                                        _3187 = _3196 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _3187 = false;
                                                    }
                                                    if (_3187)
                                                    {
                                                        _3188 = clamp(int(floor((((float(3 + (2 * (_3196 - 3))) * _3274) - 1.0) * 0.5) + 0.5)), 1, _3196 + (-2)) + 2;
                                                        _3189 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3188 = _3196;
                                                        _3189 = _3274;
                                                    }
                                                    do
                                                    {
                                                        if (_3188 == 1)
                                                        {
                                                            _3319 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                            break;
                                                        }
                                                        if (_3188 == 2)
                                                        {
                                                            _3320 = true;
                                                        }
                                                        else
                                                        {
                                                            _3320 = _3188 == 6;
                                                        }
                                                        if (_3320)
                                                        {
                                                            _3319 = DeferredShadows_1.gCascadePcf.y;
                                                            break;
                                                        }
                                                        if (_3188 >= 3)
                                                        {
                                                            _3320 = _3188 <= 5;
                                                        }
                                                        else
                                                        {
                                                            _3320 = false;
                                                        }
                                                        if (_3320)
                                                        {
                                                            _3319 = float(_3188 - 3) + 1.5;
                                                            break;
                                                        }
                                                        _3319 = 0.0;
                                                        break;
                                                    } while(false);
                                                    float _3212 = _3189;
                                                    float _3213 = _3319 * _3212;
                                                    if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                    {
                                                        _3349 = max(1.0, _3213);
                                                    }
                                                    else
                                                    {
                                                        _3349 = 1.0;
                                                    }
                                                    vec3 _3221 = _2576 + (_2411 * ((_4925.z * _3349) * DeferredShadows_1.gCascadeTexel[_2947]));
                                                    int _3363 = _2947 * 4;
                                                    vec3 _3389 = (((DeferredShadows_1.gCascadeMatrix.data[_3363].xyz * _3221.x) + (DeferredShadows_1.gCascadeMatrix.data[_3363 + 1].xyz * _3221.y)) + (DeferredShadows_1.gCascadeMatrix.data[_3363 + 2].xyz * _3221.z)) + DeferredShadows_1.gCascadeMatrix.data[_3363 + 3].xyz;
                                                    float _3227 = (_3213 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                    float _3228 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                    float _3230 = 1.0 - _3228;
                                                    _4986 = vec4(_3228, _3228, _3230, _3230);
                                                    _4987 = float(_2947);
                                                    _4988 = _3389.z;
                                                    _4846 = _3389.xy;
                                                    _4847 = DeferredShadows_1.gCascadeParams.z * _3189;
                                                    _4848 = _3188;
                                                    _4849 = DeferredShadows_1.gCascadePcf.y;
                                                    if (_3389.z >= 1.0)
                                                    {
                                                        _3189 = 1.0;
                                                    }
                                                    else
                                                    {
                                                        _3189 = -1.0;
                                                    }
                                                    _4850 = _3189;
                                                    if (_3389.x < _3227)
                                                    {
                                                        _3187 = true;
                                                    }
                                                    else
                                                    {
                                                        _3187 = _3389.y < _3227;
                                                    }
                                                    if (_3187)
                                                    {
                                                        _3187 = true;
                                                    }
                                                    else
                                                    {
                                                        _3187 = _3389.x > (1.0 - _3227);
                                                    }
                                                    if (_3187)
                                                    {
                                                        _3187 = true;
                                                    }
                                                    else
                                                    {
                                                        _3187 = _3389.y > (1.0 - _3227);
                                                    }
                                                    if (!(!_3187))
                                                    {
                                                        _2675 = 0.0;
                                                    }
                                                }
                                            }
                                            _2869 = true;
                                            _2870 = true;
                                            _2889_ladder_break = true;
                                            break;
                                        } while(false);
                                        if (_2889_ladder_break)
                                        {
                                            break;
                                        }
                                        _2871++;
                                        continue;
                                    }
                                    if (_2869)
                                    {
                                        break;
                                    }
                                    _2869 = true;
                                    _2870 = false;
                                    break;
                                } while(false);
                                if (!_2870)
                                {
                                    _2672 = 1.0;
                                    break;
                                }
                            }
                            else
                            {
                                if (_2685 < 0)
                                {
                                    _2676 = true;
                                }
                                else
                                {
                                    _2676 = _2685 >= 16;
                                }
                                if (_2676)
                                {
                                    _2672 = 1.0;
                                    break;
                                }
                                int _2704 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                                do
                                {
                                    if (_2704 == 1)
                                    {
                                        _2827 = DeferredShadows_1.gShadowParams.z * 0.5;
                                        break;
                                    }
                                    if (_2704 == 2)
                                    {
                                        _2828 = true;
                                    }
                                    else
                                    {
                                        _2828 = _2704 == 6;
                                    }
                                    if (_2828)
                                    {
                                        _2827 = DeferredShadows_1.gShadowParams.z;
                                        break;
                                    }
                                    if (_2704 >= 3)
                                    {
                                        _2828 = _2704 <= 5;
                                    }
                                    else
                                    {
                                        _2828 = false;
                                    }
                                    if (_2828)
                                    {
                                        _2827 = float(_2704 - 3) + 1.5;
                                        break;
                                    }
                                    _2827 = 0.0;
                                    break;
                                } while(false);
                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                {
                                    _2857 = max(1.0, _2827);
                                }
                                else
                                {
                                    _2857 = 1.0;
                                }
                                vec3 _2717 = _2576 + (_2411 * ((_4925.z * _2857) * length(_4917.xyz - _2576)));
                                int _2718 = _2685 * 4;
                                vec4 _2740 = (((DeferredShadows_1.gShadowMatrix.data[_2718] * _2717.x) + (DeferredShadows_1.gShadowMatrix.data[_2718 + 1] * _2717.y)) + (DeferredShadows_1.gShadowMatrix.data[_2718 + 2] * _2717.z)) + DeferredShadows_1.gShadowMatrix.data[_2718 + 3];
                                if (_2740.w <= 0.0)
                                {
                                    _2672 = 1.0;
                                    break;
                                }
                                vec3 _2747 = _2740.xyz / vec3(_2740.w);
                                float _2752 = _2747.z;
                                if (_2752 >= 1.0)
                                {
                                    _2676 = true;
                                }
                                else
                                {
                                    _2676 = _2747.x < DeferredShadows_1.gShadowRect.data[_2685].x;
                                }
                                if (_2676)
                                {
                                    _2676 = true;
                                }
                                else
                                {
                                    _2676 = _2747.y < DeferredShadows_1.gShadowRect.data[_2685].y;
                                }
                                if (_2676)
                                {
                                    _2676 = true;
                                }
                                else
                                {
                                    _2676 = _2747.x > DeferredShadows_1.gShadowRect.data[_2685].z;
                                }
                                if (_2676)
                                {
                                    _2676 = true;
                                }
                                else
                                {
                                    _2676 = _2747.y > DeferredShadows_1.gShadowRect.data[_2685].w;
                                }
                                if (_2676)
                                {
                                    _2672 = 1.0;
                                    break;
                                }
                                float _2786 = DeferredShadows_1.gShadowParams.x * 0.5;
                                vec4 _2794 = vec4(DeferredShadows_1.gShadowRect.data[_2685].xy + vec2(_2786), DeferredShadows_1.gShadowRect.data[_2685].zw - vec2(_2786));
                                _4965 = _2794;
                                _4966 = -1.0;
                                _4967 = _2752;
                                vec2 _2797 = _2747.xy;
                                _4819 = _2797;
                                _4820 = DeferredShadows_1.gShadowParams.x;
                                _4821 = _2704;
                                _4822 = DeferredShadows_1.gShadowParams.z;
                                _4823 = -1.0;
                                _4986 = _2794;
                                _4987 = -1.0;
                                _4988 = _2752;
                                _4846 = _2797;
                                _4847 = DeferredShadows_1.gShadowParams.x;
                                _4848 = _2704;
                                _4849 = DeferredShadows_1.gShadowParams.z;
                                _4850 = -1.0;
                            }
                            do
                            {
                                if (_4823 >= 0.0)
                                {
                                    _3391 = _4823;
                                    break;
                                }
                                do
                                {
                                    if (_4821 == 1)
                                    {
                                        float _3418 = _4822 * _4820;
                                        float _3419 = _3418 * 0.5;
                                        float _3420 = _3418 * (-0.5);
                                        do
                                        {
                                            vec2 _3516 = clamp(_4819 + vec2(_3420), _4965.xy, _4965.zw);
                                            if (_4966 < 0.0)
                                            {
                                                _3509 = texture(tex8, vec3(_3516, _4967));
                                                break;
                                            }
                                            _3509 = texture(tex9, vec4(vec3(_3516, _4966), _4967));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3538 = clamp(_4819 + vec2(_3419, _3420), _4965.xy, _4965.zw);
                                            if (_4966 < 0.0)
                                            {
                                                _3531 = texture(tex8, vec3(_3538, _4967));
                                                break;
                                            }
                                            _3531 = texture(tex9, vec4(vec3(_3538, _4966), _4967));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3560 = clamp(_4819 + vec2(_3420, _3419), _4965.xy, _4965.zw);
                                            if (_4966 < 0.0)
                                            {
                                                _3553 = texture(tex8, vec3(_3560, _4967));
                                                break;
                                            }
                                            _3553 = texture(tex9, vec4(vec3(_3560, _4966), _4967));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _3582 = clamp(_4819 + vec2(_3419), _4965.xy, _4965.zw);
                                            if (_4966 < 0.0)
                                            {
                                                _3575 = texture(tex8, vec3(_3582, _4967));
                                                break;
                                            }
                                            _3575 = texture(tex9, vec4(vec3(_3582, _4966), _4967));
                                            break;
                                        } while(false);
                                        _3408 = (((_3509 + _3531) + _3553) + _3575) * 0.25;
                                        break;
                                    }
                                    if (_4821 == 2)
                                    {
                                        int _3410 = -1;
                                        float _3411 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3410 <= 1))
                                            {
                                                break;
                                            }
                                            int _3412 = -1;
                                            for (;;)
                                            {
                                                if (!(_3412 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _3604 = clamp(_4819 + (vec2(float(_3412), float(_3410)) * (_4822 * _4820)), _4965.xy, _4965.zw);
                                                    if (_4966 < 0.0)
                                                    {
                                                        _3597 = texture(tex8, vec3(_3604, _4967));
                                                        break;
                                                    }
                                                    _3597 = texture(tex9, vec4(vec3(_3604, _4966), _4967));
                                                    break;
                                                } while(false);
                                                _3412++;
                                                _3411 += _3597;
                                                continue;
                                            }
                                            _3410++;
                                            continue;
                                        }
                                        _3408 = _3411 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_4821 >= 3)
                                    {
                                        _3409 = _4821 <= 5;
                                    }
                                    else
                                    {
                                        _3409 = false;
                                    }
                                    if (_3409)
                                    {
                                        int _3491 = 3 + (2 * (_4821 - 3));
                                        vec2 _3630 = (_4819 / vec2(_4820)) + vec2(0.5);
                                        vec2 _3631 = floor(_3630);
                                        vec2 _3632 = _3630 - _3631;
                                        vec2 _3635 = (_3631 - vec2(0.5)) * _4820;
                                        float _3636 = _3632.x;
                                        if (_3491 == 3)
                                        {
                                            float _3751 = 2.0 * _3636;
                                            float _3752 = 3.0 - _3751;
                                            float _3753 = 1.0 + _3751;
                                            _3618 = vec4(_3752, _3753, 0.0, 0.0);
                                            _3619 = vec4(((2.0 - _3636) / _3752) - 1.0, (_3636 / _3753) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3491 == 5)
                                            {
                                                float _3736 = 3.0 * _3636;
                                                float _3737 = 4.0 - _3736;
                                                float _3738 = 1.0 + _3736;
                                                _3618 = vec4(_3737, 7.0, _3738, 0.0);
                                                _3619 = vec4(((3.0 - (2.0 * _3636)) / _3737) - 2.0, (3.0 + _3636) * 0.14285714924335479736328125, (_3636 / _3738) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3710 = 5.0 * _3636;
                                                float _3711 = _3710 - 6.0;
                                                float _3712 = 11.0 * _3636;
                                                float _3713 = _3712 - 28.0;
                                                float _3715 = (-17.0) - _3712;
                                                float _3717 = (-1.0) - _3710;
                                                _3618 = vec4(_3711, _3713, _3715, _3717);
                                                float _3719 = 4.0 * _3636;
                                                _3619 = vec4(((_3719 - 5.0) / _3711) - 3.0, ((_3719 - 16.0) / _3713) - 1.0, (((-5.0) - (7.0 * _3636)) / _3715) + 1.0, ((-_3636) / _3717) + 3.0);
                                            }
                                        }
                                        float _3638 = _3632.y;
                                        if (_3491 == 3)
                                        {
                                            float _3808 = 2.0 * _3638;
                                            float _3809 = 3.0 - _3808;
                                            float _3810 = 1.0 + _3808;
                                            _3620 = vec4(_3809, _3810, 0.0, 0.0);
                                            _3621 = vec4(((2.0 - _3638) / _3809) - 1.0, (_3638 / _3810) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_3491 == 5)
                                            {
                                                float _3793 = 3.0 * _3638;
                                                float _3794 = 4.0 - _3793;
                                                float _3795 = 1.0 + _3793;
                                                _3620 = vec4(_3794, 7.0, _3795, 0.0);
                                                _3621 = vec4(((3.0 - (2.0 * _3638)) / _3794) - 2.0, (3.0 + _3638) * 0.14285714924335479736328125, (_3638 / _3795) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _3767 = 5.0 * _3638;
                                                float _3768 = _3767 - 6.0;
                                                float _3769 = 11.0 * _3638;
                                                float _3770 = _3769 - 28.0;
                                                float _3772 = (-17.0) - _3769;
                                                float _3774 = (-1.0) - _3767;
                                                _3620 = vec4(_3768, _3770, _3772, _3774);
                                                float _3776 = 4.0 * _3638;
                                                _3621 = vec4(((_3776 - 5.0) / _3768) - 3.0, ((_3776 - 16.0) / _3770) - 1.0, (((-5.0) - (7.0 * _3638)) / _3772) + 1.0, ((-_3638) / _3774) + 3.0);
                                            }
                                        }
                                        int _3641 = (_3491 / 2) + 1;
                                        int _3622 = 0;
                                        float _3623 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_3622 < 4))
                                            {
                                                break;
                                            }
                                            if (_3622 >= _3641)
                                            {
                                                break;
                                            }
                                            int _3624 = 0;
                                            for (;;)
                                            {
                                                if (!(_3624 < 4))
                                                {
                                                    break;
                                                }
                                                if (_3624 >= _3641)
                                                {
                                                    break;
                                                }
                                                int _3666 = _3624;
                                                do
                                                {
                                                    vec2 _3827 = clamp(_3635 + (vec2(_3619[_3666], _3621[_3622]) * _4820), _4965.xy, _4965.zw);
                                                    if (_4966 < 0.0)
                                                    {
                                                        _3820 = texture(tex8, vec3(_3827, _4967));
                                                        break;
                                                    }
                                                    _3820 = texture(tex9, vec4(vec3(_3827, _4966), _4967));
                                                    break;
                                                } while(false);
                                                _3624++;
                                                _3623 += ((_3618[_3666] * _3620[_3622]) * _3820);
                                                continue;
                                            }
                                            _3622++;
                                            continue;
                                        }
                                        _3408 = _3623 / (dot(_3618, vec4(1.0)) * dot(_3620, vec4(1.0)));
                                        break;
                                    }
                                    if (_4821 == 6)
                                    {
                                        int _3501 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _3502 = _4822 * _4820;
                                        float _3846 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _3841 = 0;
                                        float _3842 = 0.0;
                                        float _3847 = float(_3501);
                                        for (;;)
                                        {
                                            if (!(_3841 < 32))
                                            {
                                                break;
                                            }
                                            if (_3841 >= _3501)
                                            {
                                                break;
                                            }
                                            float _3868 = (float(_3841) * 2.3999631404876708984375) + _3846;
                                            do
                                            {
                                                vec2 _3901 = clamp(_4819 + (vec2(cos(_3868), sin(_3868)) * (sqrt((float(_3841) + 0.5) / _3847) * _3502)), _4965.xy, _4965.zw);
                                                if (_4966 < 0.0)
                                                {
                                                    _3894 = texture(tex8, vec3(_3901, _4967));
                                                    break;
                                                }
                                                _3894 = texture(tex9, vec4(vec3(_3901, _4966), _4967));
                                                break;
                                            } while(false);
                                            _3841++;
                                            _3842 += _3894;
                                            continue;
                                        }
                                        _3408 = _3842 / _3847;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _3923 = clamp(_4819, _4965.xy, _4965.zw);
                                        if (_4966 < 0.0)
                                        {
                                            _3916 = texture(tex8, vec3(_3923, _4967));
                                            break;
                                        }
                                        _3916 = texture(tex9, vec4(vec3(_3923, _4966), _4967));
                                        break;
                                    } while(false);
                                    _3408 = _3916;
                                    break;
                                } while(false);
                                _3391 = _3408;
                                break;
                            } while(false);
                            if (_2675 > 0.0)
                            {
                                do
                                {
                                    if (_4850 >= 0.0)
                                    {
                                        _3938 = _4850;
                                        break;
                                    }
                                    do
                                    {
                                        if (_4848 == 1)
                                        {
                                            float _3965 = _4849 * _4847;
                                            float _3966 = _3965 * 0.5;
                                            float _3967 = _3965 * (-0.5);
                                            do
                                            {
                                                vec2 _4063 = clamp(_4846 + vec2(_3967), _4986.xy, _4986.zw);
                                                if (_4987 < 0.0)
                                                {
                                                    _4056 = texture(tex8, vec3(_4063, _4988));
                                                    break;
                                                }
                                                _4056 = texture(tex9, vec4(vec3(_4063, _4987), _4988));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4085 = clamp(_4846 + vec2(_3966, _3967), _4986.xy, _4986.zw);
                                                if (_4987 < 0.0)
                                                {
                                                    _4078 = texture(tex8, vec3(_4085, _4988));
                                                    break;
                                                }
                                                _4078 = texture(tex9, vec4(vec3(_4085, _4987), _4988));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4107 = clamp(_4846 + vec2(_3967, _3966), _4986.xy, _4986.zw);
                                                if (_4987 < 0.0)
                                                {
                                                    _4100 = texture(tex8, vec3(_4107, _4988));
                                                    break;
                                                }
                                                _4100 = texture(tex9, vec4(vec3(_4107, _4987), _4988));
                                                break;
                                            } while(false);
                                            do
                                            {
                                                vec2 _4129 = clamp(_4846 + vec2(_3966), _4986.xy, _4986.zw);
                                                if (_4987 < 0.0)
                                                {
                                                    _4122 = texture(tex8, vec3(_4129, _4988));
                                                    break;
                                                }
                                                _4122 = texture(tex9, vec4(vec3(_4129, _4987), _4988));
                                                break;
                                            } while(false);
                                            _3955 = (((_4056 + _4078) + _4100) + _4122) * 0.25;
                                            break;
                                        }
                                        if (_4848 == 2)
                                        {
                                            int _3957 = -1;
                                            float _3958 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_3957 <= 1))
                                                {
                                                    break;
                                                }
                                                int _3959 = -1;
                                                for (;;)
                                                {
                                                    if (!(_3959 <= 1))
                                                    {
                                                        break;
                                                    }
                                                    do
                                                    {
                                                        vec2 _4151 = clamp(_4846 + (vec2(float(_3959), float(_3957)) * (_4849 * _4847)), _4986.xy, _4986.zw);
                                                        if (_4987 < 0.0)
                                                        {
                                                            _4144 = texture(tex8, vec3(_4151, _4988));
                                                            break;
                                                        }
                                                        _4144 = texture(tex9, vec4(vec3(_4151, _4987), _4988));
                                                        break;
                                                    } while(false);
                                                    _3959++;
                                                    _3958 += _4144;
                                                    continue;
                                                }
                                                _3957++;
                                                continue;
                                            }
                                            _3955 = _3958 * 0.111111111938953399658203125;
                                            break;
                                        }
                                        if (_4848 >= 3)
                                        {
                                            _3956 = _4848 <= 5;
                                        }
                                        else
                                        {
                                            _3956 = false;
                                        }
                                        if (_3956)
                                        {
                                            int _4038 = 3 + (2 * (_4848 - 3));
                                            vec2 _4177 = (_4846 / vec2(_4847)) + vec2(0.5);
                                            vec2 _4178 = floor(_4177);
                                            vec2 _4179 = _4177 - _4178;
                                            vec2 _4182 = (_4178 - vec2(0.5)) * _4847;
                                            float _4183 = _4179.x;
                                            if (_4038 == 3)
                                            {
                                                float _4298 = 2.0 * _4183;
                                                float _4299 = 3.0 - _4298;
                                                float _4300 = 1.0 + _4298;
                                                _4165 = vec4(_4299, _4300, 0.0, 0.0);
                                                _4166 = vec4(((2.0 - _4183) / _4299) - 1.0, (_4183 / _4300) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4038 == 5)
                                                {
                                                    float _4283 = 3.0 * _4183;
                                                    float _4284 = 4.0 - _4283;
                                                    float _4285 = 1.0 + _4283;
                                                    _4165 = vec4(_4284, 7.0, _4285, 0.0);
                                                    _4166 = vec4(((3.0 - (2.0 * _4183)) / _4284) - 2.0, (3.0 + _4183) * 0.14285714924335479736328125, (_4183 / _4285) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4257 = 5.0 * _4183;
                                                    float _4258 = _4257 - 6.0;
                                                    float _4259 = 11.0 * _4183;
                                                    float _4260 = _4259 - 28.0;
                                                    float _4262 = (-17.0) - _4259;
                                                    float _4264 = (-1.0) - _4257;
                                                    _4165 = vec4(_4258, _4260, _4262, _4264);
                                                    float _4266 = 4.0 * _4183;
                                                    _4166 = vec4(((_4266 - 5.0) / _4258) - 3.0, ((_4266 - 16.0) / _4260) - 1.0, (((-5.0) - (7.0 * _4183)) / _4262) + 1.0, ((-_4183) / _4264) + 3.0);
                                                }
                                            }
                                            float _4185 = _4179.y;
                                            if (_4038 == 3)
                                            {
                                                float _4355 = 2.0 * _4185;
                                                float _4356 = 3.0 - _4355;
                                                float _4357 = 1.0 + _4355;
                                                _4167 = vec4(_4356, _4357, 0.0, 0.0);
                                                _4168 = vec4(((2.0 - _4185) / _4356) - 1.0, (_4185 / _4357) + 1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                if (_4038 == 5)
                                                {
                                                    float _4340 = 3.0 * _4185;
                                                    float _4341 = 4.0 - _4340;
                                                    float _4342 = 1.0 + _4340;
                                                    _4167 = vec4(_4341, 7.0, _4342, 0.0);
                                                    _4168 = vec4(((3.0 - (2.0 * _4185)) / _4341) - 2.0, (3.0 + _4185) * 0.14285714924335479736328125, (_4185 / _4342) + 2.0, 0.0);
                                                }
                                                else
                                                {
                                                    float _4314 = 5.0 * _4185;
                                                    float _4315 = _4314 - 6.0;
                                                    float _4316 = 11.0 * _4185;
                                                    float _4317 = _4316 - 28.0;
                                                    float _4319 = (-17.0) - _4316;
                                                    float _4321 = (-1.0) - _4314;
                                                    _4167 = vec4(_4315, _4317, _4319, _4321);
                                                    float _4323 = 4.0 * _4185;
                                                    _4168 = vec4(((_4323 - 5.0) / _4315) - 3.0, ((_4323 - 16.0) / _4317) - 1.0, (((-5.0) - (7.0 * _4185)) / _4319) + 1.0, ((-_4185) / _4321) + 3.0);
                                                }
                                            }
                                            int _4188 = (_4038 / 2) + 1;
                                            int _4169 = 0;
                                            float _4170 = 0.0;
                                            for (;;)
                                            {
                                                if (!(_4169 < 4))
                                                {
                                                    break;
                                                }
                                                if (_4169 >= _4188)
                                                {
                                                    break;
                                                }
                                                int _4171 = 0;
                                                for (;;)
                                                {
                                                    if (!(_4171 < 4))
                                                    {
                                                        break;
                                                    }
                                                    if (_4171 >= _4188)
                                                    {
                                                        break;
                                                    }
                                                    int _4213 = _4171;
                                                    do
                                                    {
                                                        vec2 _4374 = clamp(_4182 + (vec2(_4166[_4213], _4168[_4169]) * _4847), _4986.xy, _4986.zw);
                                                        if (_4987 < 0.0)
                                                        {
                                                            _4367 = texture(tex8, vec3(_4374, _4988));
                                                            break;
                                                        }
                                                        _4367 = texture(tex9, vec4(vec3(_4374, _4987), _4988));
                                                        break;
                                                    } while(false);
                                                    _4171++;
                                                    _4170 += ((_4165[_4213] * _4167[_4169]) * _4367);
                                                    continue;
                                                }
                                                _4169++;
                                                continue;
                                            }
                                            _3955 = _4170 / (dot(_4165, vec4(1.0)) * dot(_4167, vec4(1.0)));
                                            break;
                                        }
                                        if (_4848 == 6)
                                        {
                                            int _4048 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                            float _4049 = _4849 * _4847;
                                            float _4393 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                            int _4388 = 0;
                                            float _4389 = 0.0;
                                            float _4394 = float(_4048);
                                            for (;;)
                                            {
                                                if (!(_4388 < 32))
                                                {
                                                    break;
                                                }
                                                if (_4388 >= _4048)
                                                {
                                                    break;
                                                }
                                                float _4415 = (float(_4388) * 2.3999631404876708984375) + _4393;
                                                do
                                                {
                                                    vec2 _4448 = clamp(_4846 + (vec2(cos(_4415), sin(_4415)) * (sqrt((float(_4388) + 0.5) / _4394) * _4049)), _4986.xy, _4986.zw);
                                                    if (_4987 < 0.0)
                                                    {
                                                        _4441 = texture(tex8, vec3(_4448, _4988));
                                                        break;
                                                    }
                                                    _4441 = texture(tex9, vec4(vec3(_4448, _4987), _4988));
                                                    break;
                                                } while(false);
                                                _4388++;
                                                _4389 += _4441;
                                                continue;
                                            }
                                            _3955 = _4389 / _4394;
                                            break;
                                        }
                                        do
                                        {
                                            vec2 _4470 = clamp(_4846, _4986.xy, _4986.zw);
                                            if (_4987 < 0.0)
                                            {
                                                _4463 = texture(tex8, vec3(_4470, _4988));
                                                break;
                                            }
                                            _4463 = texture(tex9, vec4(vec3(_4470, _4987), _4988));
                                            break;
                                        } while(false);
                                        _3955 = _4463;
                                        break;
                                    } while(false);
                                    _3938 = _3955;
                                    break;
                                } while(false);
                                _2677 = mix(_3391, _3938, _2675);
                            }
                            else
                            {
                                _2677 = _3391;
                            }
                            _2672 = mix(1.0, _2677, _4925.y);
                            break;
                        } while(false);
                        if (n < _459)
                        {
                            _4484 = false;
                            do
                            {
                                if (DeferredShadows_1.gCascadePcf.z < 0.5)
                                {
                                    _4486 = true;
                                }
                                else
                                {
                                    _4486 = (int(_4925.x + 0.5) - 1) != 16;
                                }
                                if (_4486)
                                {
                                    _4484 = true;
                                    _4485 = vec3(1.0);
                                    break;
                                }
                                int _4512 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                int _4487 = 0;
                                for (;;)
                                {
                                    if (!(_4487 < 4))
                                    {
                                        break;
                                    }
                                    if (_4487 >= _4512)
                                    {
                                        break;
                                    }
                                    if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                    {
                                        _4547 = length(_2576 - DeferredShadows_1.gCascadeCenter.data[_4487].xyz);
                                    }
                                    else
                                    {
                                        _4547 = _2576.z;
                                    }
                                    if (_4547 <= DeferredShadows_1.gCascadeSplit[_4487])
                                    {
                                        _4484 = true;
                                        _4485 = _2028[_4487];
                                        break;
                                    }
                                    _4487++;
                                    continue;
                                }
                                if (_4484)
                                {
                                    break;
                                }
                                _4484 = true;
                                _4485 = vec3(1.0);
                                break;
                            } while(false);
                            vec3 _2044 = _4918.xyz * _4485;
                            vec4 _5028 = _4918;
                            _5028.x = _2044.x;
                            _5028.y = _2044.y;
                            _5028.z = _2044.z;
                            _4918 = _5028;
                        }
                        visibility = _2672;
                    }
                    else
                    {
                        visibility = 1.0;
                    }
                    do
                    {
                        int _4575 = int(_4918.w);
                        if (_4575 == 3)
                        {
                            _4570 = -_4919.xyz;
                            _4567 = _10;
                            _4568 = 1.0;
                            _4569 = 1.0;
                        }
                        else
                        {
                            vec3 _4580 = _4917.xyz - _2576;
                            float _4582 = max(length(_4580), 9.9999999747524270787835121154785e-07);
                            if (_4582 >= _4917.w)
                            {
                                break;
                            }
                            vec3 _4588 = _4580 / vec3(_4582);
                            float _4589 = _4582 / _4917.w;
                            float _4594 = clamp(1.0 - (((_4589 * _4589) * _4589) * _4589), 0.0, 1.0);
                            float _4606 = (_4594 * _4594) / max((_4920.x + (_4920.y * _4582)) + ((_4920.z * _4582) * _4582), 9.9999999747524270787835121154785e-07);
                            if (_4575 == 2)
                            {
                                float _4679 = dot(-_4588, _4919.xyz);
                                if (_4679 <= _4921.y)
                                {
                                    break;
                                }
                                if (_4679 < _4921.x)
                                {
                                    _4569 = _4606 * pow(max((_4679 - _4921.y) / max(_4921.x - _4921.y, 9.9999999747524270787835121154785e-07), 0.0), _4919.w);
                                }
                                else
                                {
                                    _4569 = _4606;
                                }
                                _4567 = _10;
                                _4568 = 1.0;
                            }
                            else
                            {
                                if (_4575 == 4)
                                {
                                    vec3 _4644 = -_4580;
                                    float _4647 = dot(_4644, _4919.xyz);
                                    if (_4647 <= _4920.w)
                                    {
                                        break;
                                    }
                                    float _4659 = sqrt(_4920.w * 0.5);
                                    if (_4659 > 0.0)
                                    {
                                        _4567 = smoothstep(_4920.w, _4920.w + _4659, _4647);
                                    }
                                    else
                                    {
                                        _4567 = 1.0;
                                    }
                                    float _4667 = dot(_4644, cross(_4919.xyz, _4922.xyz) * _4922.w) / _4647;
                                    float _4669 = dot(_4644, _4922.xyz) / _4647;
                                    float _4752 = _4923.y + (_4923.w * clamp(_4667 / _4924.z, 0.0, 1.0));
                                    float _4769 = _4921.y / max(abs(_4669 - _4921.x), _4921.y);
                                    float _4671 = _4567;
                                    _4567 = max(_10, _4919.w);
                                    _4568 = 1.0;
                                    _4569 = _4606 * (((((1.0 - smoothstep(_4924.x, _4923.x, abs(_4667))) * (1.0 - smoothstep(_4752 - _4921.w, _4752 + _4921.w, _4669))) * (1.0 - smoothstep(_4924.y, _4923.z, -_4669))) * mix(_4924.w, 1.0, _4769 * _4769)) * _4671);
                                }
                                else
                                {
                                    if (_4575 == 5)
                                    {
                                        float _4618 = dot(-_4580, _4919.xyz);
                                        if (_4618 <= _4920.w)
                                        {
                                            break;
                                        }
                                        float _4627 = sqrt(_4920.w * 0.5);
                                        if (_4627 > 0.0)
                                        {
                                            _4567 = smoothstep(_4920.w, _4920.w + _4627, _4618);
                                        }
                                        else
                                        {
                                            _4567 = 1.0;
                                        }
                                        float _4638 = _4567;
                                        _4567 = max(_10, _4919.w);
                                        _4568 = _4921.w;
                                        _4569 = _4606 * (smoothstep(_4921.y, _4921.x, _4618 / _4582) * _4638);
                                    }
                                    else
                                    {
                                        _4567 = _10;
                                        _4568 = 1.0;
                                        _4569 = _4606;
                                    }
                                }
                            }
                            _4570 = _4588;
                        }
                        float _4705 = _4569 * visibility;
                        float _4707 = dot(_2411, _4570);
                        float _4712 = (_4707 + _4567) / (1.0 + _4567);
                        if (_4712 <= 0.0)
                        {
                            break;
                        }
                        diffuse += ((_4918.xyz * _4712) * _4705);
                        if (_4707 <= 0.0)
                        {
                            break;
                        }
                        specular += (((_4918.xyz * pow(max(dot(_2411, normalize(_4570 + _384)), 0.0), power)) * _4705) * _4568);
                        break;
                    } while(false);
                    break;
                } while(false);
                if (_39_ladder_break)
                {
                    break;
                }
                n++;
                continue;
            }
            lit = (g0.xyz * min(diffuse, vec3(1.0))) + min(specular * g0.w, vec3(1.0));
        }
        else
        {
            lit = vec3(0.0);
        }
        vec3 _490 = sampled_1.xyz;
        vec3 _4781 = abs(_490);
        vec3 _4783 = _4781 * vec3(0.077399380505084991455078125);
        vec3 _4788 = pow((_4781 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4776;
        if (_4781.x <= 0.040449999272823333740234375)
        {
            _4776 = _4783.x;
        }
        else
        {
            _4776 = _4788.x;
        }
        float _4777;
        if (_4781.y <= 0.040449999272823333740234375)
        {
            _4777 = _4783.y;
        }
        else
        {
            _4777 = _4788.y;
        }
        float _4778;
        if (_4781.z <= 0.040449999272823333740234375)
        {
            _4778 = _4783.z;
        }
        else
        {
            _4778 = _4788.z;
        }
        rhi_FragColor = vec4((lit * fog) + ((vec3(ivec3(sign(_490))) * vec3(_4776, _4777, _4778)) * (1.0 - fog)), fog);
        break;
    } while(false);
}

