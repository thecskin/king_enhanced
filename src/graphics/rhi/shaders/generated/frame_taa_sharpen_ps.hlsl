// Сгенерировано tools/shaders/build_shaders.py из TemporalAa.slang (PSTaaSharpen), не править
#pragma pack_matrix(column_major)
#ifdef SLANG_HLSL_ENABLE_NVAPI
#include "nvHLSLExtns.h"
#endif

#ifndef __DXC_VERSION_MAJOR
    // warning X3557: loop doesn't seem to do anything, forcing loop to unroll
    #pragma warning(disable: 3557)
#endif

Texture2D<float4 > tex0_0 : register(t0);

SamplerState tex0Sampler_0 : register(s0);

struct SLANG_ParameterGroup_TemporalAa_0
{
    float4 gTaaSize_0;
    float4 gTaaParams_0;
};

cbuffer TemporalAa_0 : register(b0)
{
    SLANG_ParameterGroup_TemporalAa_0 TemporalAa_0;
}
struct VSOut_0
{
    float4 pos_0 : SV_Position;
    float2 uv_0 : TEXCOORD0;
};

float4 PSTaaSharpen(VSOut_0 i_0) : SV_TARGET
{
    float3 color_0 = tex0_0.SampleLevel(tex0Sampler_0, i_0.uv_0, 0.0).xyz;
    return float4(saturate(color_0 + TemporalAa_0.gTaaParams_0.w * (color_0 - 0.25 * (tex0_0.SampleLevel(tex0Sampler_0, i_0.uv_0 + float2(TemporalAa_0.gTaaSize_0.z, 0.0), 0.0).xyz + tex0_0.SampleLevel(tex0Sampler_0, i_0.uv_0 - float2(TemporalAa_0.gTaaSize_0.z, 0.0), 0.0).xyz + tex0_0.SampleLevel(tex0Sampler_0, i_0.uv_0 + float2(0.0, TemporalAa_0.gTaaSize_0.w), 0.0).xyz + tex0_0.SampleLevel(tex0Sampler_0, i_0.uv_0 - float2(0.0, TemporalAa_0.gTaaSize_0.w), 0.0).xyz))), 1.0);
}

