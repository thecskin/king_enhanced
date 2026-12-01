// Сгенерировано tools/shaders/build_shaders.py из Frame.slang (PSFxaa), не править
#pragma pack_matrix(column_major)
#ifdef SLANG_HLSL_ENABLE_NVAPI
#include "nvHLSLExtns.h"
#endif

#ifndef __DXC_VERSION_MAJOR
    // warning X3557: loop doesn't seem to do anything, forcing loop to unroll
    #pragma warning(disable: 3557)
#endif

Texture2D<float4 > frameTex_0 : register(t0);

SamplerState frameTexSampler_0 : register(s0);

static const float  kFxaaStep_0[int(12)] = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.5, 2.0, 2.0, 2.0, 2.0, 4.0, 8.0 };
float FxaaLuma_0(float2 uv_0)
{
    return dot(frameTex_0.SampleLevel(frameTexSampler_0, uv_0, 0.0).xyz, float3(0.29899999499320984, 0.58700001239776611, 0.11400000005960464));
}

struct VSOut_0
{
    float4 pos_0 : SV_Position;
    float2 uv_1 : TEXCOORD0;
};

float4 PSFxaa(VSOut_0 i_0) : SV_TARGET
{
    float2 size_0;
    frameTex_0.GetDimensions(size_0[int(0)], size_0[int(1)]);
    float2 texel_0 = 1.0 / size_0;
    float3 rgbM_0 = frameTex_0.SampleLevel(frameTexSampler_0, i_0.uv_1, 0.0).xyz;
    float lumaM_0 = dot(rgbM_0, float3(0.29899999499320984, 0.58700001239776611, 0.11400000005960464));
    float _S1 = texel_0.y;
    float2 _S2 = float2(0.0, _S1);
    float lumaS_0 = FxaaLuma_0(i_0.uv_1 + _S2);
    float lumaN_0 = FxaaLuma_0(i_0.uv_1 - _S2);
    float _S3 = texel_0.x;
    float2 _S4 = float2(_S3, 0.0);
    float lumaW_0 = FxaaLuma_0(i_0.uv_1 - _S4);
    float lumaE_0 = FxaaLuma_0(i_0.uv_1 + _S4);
    float lumaMax_0 = max(lumaM_0, max(max(lumaS_0, lumaN_0), max(lumaW_0, lumaE_0)));
    float lumaRange_0 = lumaMax_0 - min(lumaM_0, min(min(lumaS_0, lumaN_0), min(lumaW_0, lumaE_0)));
    if(lumaRange_0 < max(0.03119999915361404, lumaMax_0 * 0.125))
    {
        return float4(rgbM_0, 1.0);
    }
    float _S5 = - _S3;
    float lumaSW_0 = FxaaLuma_0(i_0.uv_1 + float2(_S5, _S1));
    float _S6 = - _S1;
    float lumaNE_0 = FxaaLuma_0(i_0.uv_1 + float2(_S3, _S6));
    float lumaNW_0 = FxaaLuma_0(i_0.uv_1 - texel_0);
    float lumaSE_0 = FxaaLuma_0(i_0.uv_1 + texel_0);
    float lumaNS_0 = lumaS_0 + lumaN_0;
    float lumaWE_0 = lumaW_0 + lumaE_0;
    float lumaWCorners_0 = lumaSW_0 + lumaNW_0;
    float lumaECorners_0 = lumaSE_0 + lumaNE_0;
    float _S7 = -2.0 * lumaM_0;
    bool horizontal_0 = abs(-2.0 * lumaW_0 + lumaWCorners_0) + abs(_S7 + lumaNS_0) * 2.0 + abs(-2.0 * lumaE_0 + lumaECorners_0) >= abs(-2.0 * lumaN_0 + (lumaNE_0 + lumaNW_0)) + abs(_S7 + lumaWE_0) * 2.0 + abs(-2.0 * lumaS_0 + (lumaSW_0 + lumaSE_0));
    float luma1_0;
    if(horizontal_0)
    {
        luma1_0 = lumaS_0;
    }
    else
    {
        luma1_0 = lumaW_0;
    }
    float luma2_0;
    if(horizontal_0)
    {
        luma2_0 = lumaN_0;
    }
    else
    {
        luma2_0 = lumaE_0;
    }
    float _S8 = abs(luma1_0 - lumaM_0);
    float _S9 = abs(luma2_0 - lumaM_0);
    bool side1_0 = _S8 >= _S9;
    float gradient_0 = 0.25 * max(_S8, _S9);
    float end1_0;
    float2 across_0;
    if(horizontal_0)
    {
        if(side1_0)
        {
            end1_0 = _S1;
        }
        else
        {
            end1_0 = _S6;
        }
        across_0 = float2(0.0, end1_0);
    }
    else
    {
        if(side1_0)
        {
            end1_0 = _S5;
        }
        else
        {
            end1_0 = _S3;
        }
        across_0 = float2(end1_0, 0.0);
    }
    if(side1_0)
    {
    }
    else
    {
        luma1_0 = luma2_0;
    }
    float lumaLocal_0 = 0.5 * (luma1_0 + lumaM_0);
    float2 edgeUv_0 = i_0.uv_1 + 0.5 * across_0;
    float2 along_0;
    if(horizontal_0)
    {
        along_0 = _S4;
    }
    else
    {
        along_0 = _S2;
    }
    float2 uv1_0 = edgeUv_0 - along_0;
    float2 uv2_0 = edgeUv_0 + along_0;
    float end1_1 = FxaaLuma_0(uv1_0) - lumaLocal_0;
    float end2_0 = FxaaLuma_0(uv2_0) - lumaLocal_0;
    bool _S10 = abs(end2_0) >= gradient_0;
    bool reached1_0 = abs(end1_1) >= gradient_0;
    bool reached2_0 = _S10;
    end1_0 = end1_1;
    float end2_1 = end2_0;
    int n_0 = int(1);
    float2 uv1_1 = uv1_0;
    float2 uv2_1 = uv2_0;
    for(;;)
    {
        bool _S11;
        if(n_0 < int(12))
        {
            if(reached1_0)
            {
                _S11 = reached2_0;
            }
            else
            {
                _S11 = false;
            }
            _S11 = !_S11;
        }
        else
        {
            _S11 = false;
        }
        if(_S11)
        {
        }
        else
        {
            break;
        }
        if(!reached1_0)
        {
            float2 uv1_2 = uv1_1 - along_0 * kFxaaStep_0[n_0];
            float end1_2 = FxaaLuma_0(uv1_2) - lumaLocal_0;
            reached1_0 = abs(end1_2) >= gradient_0;
            end1_0 = end1_2;
            uv1_1 = uv1_2;
        }
        if(!reached2_0)
        {
            float2 uv2_2 = uv2_1 + along_0 * kFxaaStep_0[n_0];
            float end2_2 = FxaaLuma_0(uv2_2) - lumaLocal_0;
            reached2_0 = abs(end2_2) >= gradient_0;
            end2_1 = end2_2;
            uv2_1 = uv2_2;
        }
        n_0 = n_0 + int(1);
    }
    float distance1_0;
    if(horizontal_0)
    {
        distance1_0 = i_0.uv_1.x - uv1_1.x;
    }
    else
    {
        distance1_0 = i_0.uv_1.y - uv1_1.y;
    }
    float distance2_0;
    if(horizontal_0)
    {
        distance2_0 = uv2_1.x - i_0.uv_1.x;
    }
    else
    {
        distance2_0 = uv2_1.y - i_0.uv_1.y;
    }
    float edgeBlend_0 = 0.5 - min(distance1_0, distance2_0) / (distance1_0 + distance2_0);
    bool centerDarker_0 = lumaM_0 < lumaLocal_0;
    if(distance1_0 < distance2_0)
    {
        luma1_0 = end1_0;
    }
    else
    {
        luma1_0 = end2_1;
    }
    float blend_0;
    if(luma1_0 < 0.0 != centerDarker_0)
    {
        blend_0 = edgeBlend_0;
    }
    else
    {
        blend_0 = 0.0;
    }
    float subpix_0 = saturate(abs(0.0833333358168602 * (2.0 * (lumaNS_0 + lumaWE_0) + lumaWCorners_0 + lumaECorners_0) - lumaM_0) / lumaRange_0);
    float subpixCurve_0 = (-2.0 * subpix_0 + 3.0) * subpix_0 * subpix_0;
    return float4(frameTex_0.SampleLevel(frameTexSampler_0, i_0.uv_1 + max(blend_0, subpixCurve_0 * subpixCurve_0 * 0.75) * across_0, 0.0).xyz, 1.0);
}

