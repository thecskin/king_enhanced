// Сгенерировано tools/shaders/build_shaders.py из TemporalAa.slang (PSTaa), не править
#pragma pack_matrix(column_major)
#ifdef SLANG_HLSL_ENABLE_NVAPI
#include "nvHLSLExtns.h"
#endif

#ifndef __DXC_VERSION_MAJOR
    // warning X3557: loop doesn't seem to do anything, forcing loop to unroll
    #pragma warning(disable: 3557)
#endif

struct SLANG_ParameterGroup_TemporalAa_0
{
    float4 gTaaSize_0;
    float4 gTaaParams_0;
};

cbuffer TemporalAa_0 : register(b0)
{
    SLANG_ParameterGroup_TemporalAa_0 TemporalAa_0;
}
Texture2D<float4 > tex0_0 : register(t0);

SamplerState tex0Sampler_0 : register(s0);

Texture2D<float4 > tex2_0 : register(t2);

SamplerState tex2Sampler_0 : register(s2);

Texture2D<float4 > tex1_0 : register(t1);

SamplerState tex1Sampler_0 : register(s1);

float3 ToYCoCg_0(float3 c_0)
{
    return float3(dot(c_0, float3(0.25, 0.5, 0.25)), dot(c_0, float3(0.5, 0.0, -0.5)), dot(c_0, float3(-0.25, 0.5, -0.25)));
}

float3 FromYCoCg_0(float3 c_1)
{
    float _S1 = c_1.x;
    float _S2 = c_1.y;
    float _S3 = c_1.z;
    return float3(_S1 + _S2 - _S3, _S1 + _S3, _S1 - _S2 - _S3);
}

float3 HistoryCatmullRom_0(float2 uv_0)
{
    float2 sp_0 = uv_0 * TemporalAa_0.gTaaSize_0.xy;
    float2 tp_0 = floor(sp_0 - 0.5) + 0.5;
    float2 f_0 = sp_0 - tp_0;
    float2 _S4 = 0.5 * f_0;
    float2 w0_0 = f_0 * (-0.5 + f_0 * (1.0 - _S4));
    float2 _S5 = f_0 * f_0;
    float2 _S6 = 1.5 * f_0;
    float2 w2_0 = f_0 * (0.5 + f_0 * (2.0 - _S6));
    float2 w3_0 = _S5 * (-0.5 + _S4);
    float2 w12_0 = 1.0 + _S5 * (-2.5 + _S6) + w2_0;
    float2 t12_0 = (tp_0 + w2_0 / w12_0) * TemporalAa_0.gTaaSize_0.zw;
    float2 t0_0 = (tp_0 - 1.0) * TemporalAa_0.gTaaSize_0.zw;
    float2 t3_0 = (tp_0 + 2.0) * TemporalAa_0.gTaaSize_0.zw;
    float _S7 = t12_0.x;
    float _S8 = w12_0.x;
    float _S9 = _S8 * w0_0.y;
    float _S10 = t12_0.y;
    float _S11 = w12_0.y;
    float _S12 = w0_0.x * _S11;
    float _S13 = _S8 * _S11;
    float _S14 = w3_0.x * _S11;
    float _S15 = _S8 * w3_0.y;
    return max((tex1_0.SampleLevel(tex1Sampler_0, float2(_S7, t0_0.y), 0.0).xyz * _S9 + tex1_0.SampleLevel(tex1Sampler_0, float2(t0_0.x, _S10), 0.0).xyz * _S12 + tex1_0.SampleLevel(tex1Sampler_0, t12_0, 0.0).xyz * _S13 + tex1_0.SampleLevel(tex1Sampler_0, float2(t3_0.x, _S10), 0.0).xyz * _S14 + tex1_0.SampleLevel(tex1Sampler_0, float2(_S7, t3_0.y), 0.0).xyz * _S15) / (_S9 + _S12 + _S13 + _S14 + _S15), (float3)0.0);
}

float3 ClipToBox_0(float3 color_0, float3 low_0, float3 high_0)
{
    float3 center_0 = 0.5 * (low_0 + high_0);
    float3 offset_0 = color_0 - center_0;
    float3 ratio_0 = abs(offset_0 / (0.5 * (high_0 - low_0) + 0.00009999999747379));
    float largest_0 = max(ratio_0.x, max(ratio_0.y, ratio_0.z));
    float3 _S16;
    if(largest_0 > 1.0)
    {
        _S16 = center_0 + offset_0 / largest_0;
    }
    else
    {
        _S16 = color_0;
    }
    return _S16;
}

struct VSOut_0
{
    float4 pos_0 : SV_Position;
    float2 uv_1 : TEXCOORD0;
};

float4 PSTaa(VSOut_0 i_0) : SV_TARGET
{
    bool _S17;
    float3 _S18 = float3(0.0, 0.0, 0.0);
    float3 _S19 = float3(-1.0e+09, -1.0e+09, -1.0e+09);
    float2 _S20 = float2(0.0, 0.0);
    float3 low_1 = float3(1.0e+09, 1.0e+09, 1.0e+09);
    float3 high_1 = _S19;
    float longest_0 = -1.0;
    float2 motion_0 = _S20;
    float3 center_1 = _S18;
    int y_0 = int(-1);
    float3 sum_0 = _S18;
    float3 squares_0 = _S18;
    for(;;)
    {
        if(y_0 <= int(1))
        {
        }
        else
        {
            break;
        }
        float longest_1 = longest_0;
        float2 motion_1 = motion_0;
        float3 center_2 = center_1;
        int x_0 = int(-1);
        for(;;)
        {
            if(x_0 <= int(1))
            {
            }
            else
            {
                break;
            }
            float2 uv_2 = i_0.uv_1 + float2(float(x_0), float(y_0)) * TemporalAa_0.gTaaSize_0.zw;
            float3 color_1 = ToYCoCg_0(tex0_0.SampleLevel(tex0Sampler_0, uv_2, 0.0).xyz);
            if(x_0 == int(0))
            {
                _S17 = y_0 == int(0);
            }
            else
            {
                _S17 = false;
            }
            if(_S17)
            {
                center_2 = color_1;
            }
            float3 sum_1 = sum_0 + color_1;
            float3 squares_1 = squares_0 + color_1 * color_1;
            float3 _S21 = min(low_1, color_1);
            float3 _S22 = max(high_1, color_1);
            float2 shift_0 = tex2_0.SampleLevel(tex2Sampler_0, uv_2, 0.0).xy;
            float size2_0 = dot(shift_0, shift_0);
            if(size2_0 > longest_1)
            {
                longest_1 = size2_0;
                motion_1 = shift_0;
            }
            int x_1 = x_0 + int(1);
            low_1 = _S21;
            high_1 = _S22;
            x_0 = x_1;
            sum_0 = sum_1;
            squares_0 = squares_1;
        }
        int y_1 = y_0 + int(1);
        longest_0 = longest_1;
        motion_0 = motion_1;
        center_1 = center_2;
        y_0 = y_1;
    }
    float2 historyUv_0 = i_0.uv_1 - motion_0;
    float mark_0 = tex2_0.SampleLevel(tex2Sampler_0, i_0.uv_1, 0.0).z;
    if(TemporalAa_0.gTaaParams_0.x < 0.5)
    {
        _S17 = true;
    }
    else
    {
        _S17 = mark_0 > 1.5;
    }
    if(_S17)
    {
        _S17 = true;
    }
    else
    {
        _S17 = any(historyUv_0 < 0.0);
    }
    if(_S17)
    {
        _S17 = true;
    }
    else
    {
        _S17 = any(historyUv_0 > 1.0);
    }
    if(_S17)
    {
        return float4(FromYCoCg_0(center_1), 1.0);
    }
    float3 mean_0 = sum_0 / 9.0;
    float3 deviation_0 = sqrt(max(squares_0 / 9.0 - mean_0 * mean_0, (float3)0.0));
    float3 history_0 = ClipToBox_0(ToYCoCg_0(HistoryCatmullRom_0(historyUv_0)), max(low_1, mean_0 - deviation_0), min(high_1, mean_0 + deviation_0));
    float current_0 = lerp(TemporalAa_0.gTaaParams_0.y, TemporalAa_0.gTaaParams_0.z, saturate(length(motion_0 * TemporalAa_0.gTaaSize_0.xy) / 12.0));
    float weightNew_0 = current_0 / (1.0 + center_1.x);
    float weightOld_0 = (1.0 - current_0) / (1.0 + history_0.x);
    return float4(FromYCoCg_0((center_1 * weightNew_0 + history_0 * weightOld_0) / (weightNew_0 + weightOld_0)), 1.0);
}

