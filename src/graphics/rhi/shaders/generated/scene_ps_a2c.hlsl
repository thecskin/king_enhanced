// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSMain SCENE_A2C=1 SCENE_DISCARD=0), не править
#pragma pack_matrix(column_major)
#ifdef SLANG_HLSL_ENABLE_NVAPI
#include "nvHLSLExtns.h"
#endif

#ifndef __DXC_VERSION_MAJOR
    // warning X3557: loop doesn't seem to do anything, forcing loop to unroll
    #pragma warning(disable: 3557)
#endif

struct SLANG_ParameterGroup_SceneMaterial_0
{
    float4 gTextureFactor_0;
    float4 gAlphaRef_0;
    int4  gStageOp_0[int(4)];
    int4  gStageArg_0[int(4)];
    float4  gStageBump_0[int(4)];
    float4 gMatDiffuse_0;
    float4 gMatAmbient_0;
    float4 gMatSpecular_0;
    float4 gMatEmissive_0;
    float4 gMatParams_0;
    int4 gMatSources_0;
    int4 gMatFlags_0;
    int4 gUvMode_0;
    float4  gUvMove_0[int(4)];
    float4  gUvParams_0[int(4)];
};

cbuffer SceneMaterial_0 : register(b2)
{
    SLANG_ParameterGroup_SceneMaterial_0 SceneMaterial_0;
}
Texture2D<float4 > tex0_0 : register(t0);

SamplerState tex0Sampler_0 : register(s0);

struct SLANG_ParameterGroup_SceneFrame_0
{
    float4 gFrameTime_0;
};

cbuffer SceneFrame_0 : register(b4)
{
    SLANG_ParameterGroup_SceneFrame_0 SceneFrame_0;
}
Texture2D<float4 > tex1_0 : register(t1);

SamplerState tex1Sampler_0 : register(s1);

Texture2D<float4 > tex2_0 : register(t2);

SamplerState tex2Sampler_0 : register(s2);

Texture2D<float4 > tex3_0 : register(t3);

SamplerState tex3Sampler_0 : register(s3);

struct Light_0
{
    float4 diffuse_0;
    float4 specular_0;
    float4 ambient_0;
    float4 position_0;
    float4 direction_0;
    float4 attenuation_0;
    float4 spot_0;
};

struct _MatrixStorage_float4x4natural_0
{
    float4  data_0[int(4)];
};

struct SLANG_ParameterGroup_SceneEnvironment_natural_0
{
    float4 gAmbient_0;
    float4 gFogColor_0;
    float4 gFogRange_0;
    int4 gLightCount_0;
    Light_0  gLights_0[int(8)];
    float4 gCabDimming_0;
    float4  gDials_0[int(6)];
    float4 gDialTint_0;
    _MatrixStorage_float4x4natural_0 gDialClipToWorld_0;
    float4 gDialViewport_0;
};

cbuffer SceneEnvironment_0 : register(b1)
{
    SLANG_ParameterGroup_SceneEnvironment_natural_0 SceneEnvironment_0;
}
float4x4 unpackStorage_0(_MatrixStorage_float4x4natural_0 _S1)
{
    return float4x4(_S1.data_0[int(0)][int(0)], _S1.data_0[int(0)][int(1)], _S1.data_0[int(0)][int(2)], _S1.data_0[int(0)][int(3)], _S1.data_0[int(1)][int(0)], _S1.data_0[int(1)][int(1)], _S1.data_0[int(1)][int(2)], _S1.data_0[int(1)][int(3)], _S1.data_0[int(2)][int(0)], _S1.data_0[int(2)][int(1)], _S1.data_0[int(2)][int(2)], _S1.data_0[int(2)][int(3)], _S1.data_0[int(3)][int(0)], _S1.data_0[int(3)][int(1)], _S1.data_0[int(3)][int(2)], _S1.data_0[int(3)][int(3)]);
}

struct VSOut_0
{
    float4 pos_0 : SV_Position;
    float4 diffuse_1 : COLOR0;
    float4 specular_1 : COLOR1;
    float2 uv0_0 : TEXCOORD0;
    float2 uv1_0 : TEXCOORD1;
    float2 uv2_0 : TEXCOORD2;
    float2 uv3_0 : TEXCOORD3;
    float fog_0 : TEXCOORD4;
};

float2 SelectUv_0(VSOut_0 i_0, int index_0)
{
    float2 uv_0;
    if(index_0 == int(1))
    {
        uv_0 = i_0.uv1_0;
    }
    else
    {
        if(index_0 == int(2))
        {
            uv_0 = i_0.uv2_0;
        }
        else
        {
            if(index_0 == int(3))
            {
                uv_0 = i_0.uv3_0;
            }
            else
            {
                uv_0 = i_0.uv0_0;
            }
        }
    }
    return uv_0;
}

float4 BumpMatrix_0(int index_1)
{
    float4 m_0 = SceneMaterial_0.gStageBump_0[index_1];
    float4 m_1;
    if((SceneMaterial_0.gMatFlags_0.w >> index_1 & int(1)) != int(0))
    {
        float angle_0 = m_0.y * SceneFrame_0.gFrameTime_0.x;
        float _S2 = m_0.x;
        float c_0 = cos(angle_0) * _S2;
        float s_0 = sin(angle_0) * _S2;
        m_1 = float4(c_0, s_0, - s_0, c_0);
    }
    else
    {
        m_1 = m_0;
    }
    return m_1;
}

float2 BumpOffset_0(float4 m_2, float4 texel_0)
{
    float2 d_0 = (texel_0.xy * 255.0 - 128.0) / 128.0;
    float _S3 = d_0.x;
    float _S4 = d_0.y;
    return float2(m_2.x * _S3 + m_2.z * _S4, m_2.y * _S3 + m_2.w * _S4);
}

float2 BumpOffsetFromConstants_0(int index_2, float4 texel_1)
{
    bool _S5;
    if(SceneMaterial_0.gStageOp_0[index_2].x != int(22))
    {
        _S5 = true;
    }
    else
    {
        _S5 = SceneMaterial_0.gStageArg_0[index_2].w == int(0);
    }
    if(_S5)
    {
        return float2(0.0, 0.0);
    }
    return BumpOffset_0(BumpMatrix_0(index_2), texel_1);
}

float4 SelectArg_0(int arg_0, float4 current_0, float4 texel_2, float4 diffuse_2, float4 factor_0)
{
    int source_0 = arg_0 & int(15);
    float4 result_0;
    if(source_0 == int(0))
    {
        result_0 = diffuse_2;
    }
    else
    {
        if(source_0 == int(2))
        {
            result_0 = texel_2;
        }
        else
        {
            if(source_0 == int(3))
            {
                result_0 = factor_0;
            }
            else
            {
                result_0 = current_0;
            }
        }
    }
    return result_0;
}

float4 Combine_0(int op_0, float4 a1_0, float4 a2_0, float4 current_1, float4 texel_3, float4 factor_1)
{
    float4 result_1;
    if(op_0 == int(2))
    {
        result_1 = a1_0;
    }
    else
    {
        if(op_0 == int(3))
        {
            result_1 = a2_0;
        }
        else
        {
            if(op_0 == int(4))
            {
                result_1 = a1_0 * a2_0;
            }
            else
            {
                if(op_0 == int(5))
                {
                    result_1 = a1_0 * a2_0 * 2.0;
                }
                else
                {
                    if(op_0 == int(7))
                    {
                        result_1 = a1_0 + a2_0;
                    }
                    else
                    {
                        if(op_0 == int(13))
                        {
                            result_1 = lerp(a2_0, a1_0, (float4)texel_3.w);
                        }
                        else
                        {
                            if(op_0 == int(14))
                            {
                                result_1 = lerp(a2_0, a1_0, (float4)factor_1.w);
                            }
                            else
                            {
                                if(op_0 == int(16))
                                {
                                    result_1 = lerp(a2_0, a1_0, (float4)current_1.w);
                                }
                                else
                                {
                                    result_1 = current_1;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return result_1;
}

float4 Stage_0(int colorOp_0, int colorArg1_0, int colorArg2_0, int alphaOp_0, int alphaArg1_0, int alphaArg2_0, float4 current_2, float4 texel_4, float4 diffuse_3, float4 factor_2)
{
    return float4(Combine_0(colorOp_0, SelectArg_0(colorArg1_0, current_2, texel_4, diffuse_3, factor_2), SelectArg_0(colorArg2_0, current_2, texel_4, diffuse_3, factor_2), current_2, texel_4, factor_2).xyz, Combine_0(alphaOp_0, SelectArg_0(alphaArg1_0, current_2, texel_4, diffuse_3, factor_2), SelectArg_0(alphaArg2_0, current_2, texel_4, diffuse_3, factor_2), current_2, texel_4, factor_2).w);
}

float4 StageFromConstants_0(int index_3, float4 current_3, float4 texel_5, float4 diffuse_4)
{
    return Stage_0(SceneMaterial_0.gStageOp_0[index_3].x, SceneMaterial_0.gStageOp_0[index_3].y, SceneMaterial_0.gStageOp_0[index_3].z, SceneMaterial_0.gStageOp_0[index_3].w, SceneMaterial_0.gStageArg_0[index_3].x, SceneMaterial_0.gStageArg_0[index_3].y, current_3, texel_5, diffuse_4, SceneMaterial_0.gTextureFactor_0);
}

float Coverage_0(float value_0, float threshold_0, float width_0, bool pass_0)
{
    if(width_0 < 0.0009765625)
    {
        float _S6;
        if(pass_0)
        {
            _S6 = 1.0;
        }
        else
        {
            _S6 = 0.0;
        }
        return _S6;
    }
    return saturate((value_0 - threshold_0) / width_0 + 0.5);
}

float KeyCoverageFromConstants_0(float4 alpha_0, float4 width_1)
{
    float coverage_0 = 1.0;
    int index_4 = int(0);
    for(;;)
    {
        if(index_4 < int(4))
        {
        }
        else
        {
            break;
        }
        if(SceneMaterial_0.gStageOp_0[index_4].x <= int(1))
        {
            break;
        }
        if(SceneMaterial_0.gStageArg_0[index_4].w == int(2))
        {
            coverage_0 = min(coverage_0, Coverage_0(alpha_0[index_4], 0.5, width_1[index_4], alpha_0[index_4] >= 0.5));
        }
        index_4 = index_4 + int(1);
    }
    return coverage_0;
}

float4 MulRow_0(float4 v_0, float4x4 m_3)
{
    return mul(v_0, m_3);
}

float3 DialWorldPosition_0(float4 fragment_0)
{
    float4 world_0 = MulRow_0(float4(float2((fragment_0.x - SceneEnvironment_0.gDialViewport_0.x) / SceneEnvironment_0.gDialViewport_0.z * 2.0 - 1.0, 1.0 - (fragment_0.y - SceneEnvironment_0.gDialViewport_0.y) / SceneEnvironment_0.gDialViewport_0.w * 2.0), fragment_0.z, 1.0), unpackStorage_0(SceneEnvironment_0.gDialClipToWorld_0));
    return world_0.xyz / world_0.w;
}

float3 DialBacklight_0(VSOut_0 i_1, float3 color_0, float3 texel_6)
{
    float3 position_1 = DialWorldPosition_0(i_1.pos_0);
    float3 _S7 = normalize(cross(ddx(position_1), ddy(position_1)));
    float lit_0 = 0.0;
    int k_0 = int(0);
    for(;;)
    {
        if(k_0 < int(3))
        {
        }
        else
        {
            break;
        }
        float4 center_0 = SceneEnvironment_0.gDials_0[int(2) * k_0];
        float4 normal_0 = SceneEnvironment_0.gDials_0[int(2) * k_0 + int(1)];
        float _S8 = SceneEnvironment_0.gDials_0[int(2) * k_0].w;
        if(_S8 > 0.0)
        {
            float3 d_1 = position_1 - center_0.xyz;
            float3 _S9 = normal_0.xyz;
            float along_0 = dot(d_1, _S9);
            float _S10 = normal_0.w;
            lit_0 = max(lit_0, smoothstep(0.69999998807907104, 0.89999997615814209, abs(dot(_S7, _S9))) * (1.0 - smoothstep(_S8 * 0.80000001192092896, _S8, length(d_1 - along_0 * _S9))) * (1.0 - smoothstep(_S10 * 0.60000002384185791, _S10, abs(along_0))));
        }
        k_0 = k_0 + int(1);
    }
    return lerp(color_0, max(color_0, texel_6 * SceneEnvironment_0.gDialTint_0.xyz), (float3)saturate(lit_0 * SceneEnvironment_0.gDialTint_0.w));
}

float4 SceneResult_0(VSOut_0 i_2, float4 color_1)
{
    return color_1;
}

float4 PSMain(VSOut_0 i_3) : SV_TARGET
{
    float4 current_4 = i_3.diffuse_1;
    float4 white_0 = float4(1.0, 1.0, 1.0, 1.0);
    float4 t0_0 = tex0_0.Sample(tex0Sampler_0, SelectUv_0(i_3, SceneMaterial_0.gStageArg_0[int(0)].z));
    float4 t1_0 = tex1_0.Sample(tex1Sampler_0, SelectUv_0(i_3, SceneMaterial_0.gStageArg_0[int(1)].z) + BumpOffsetFromConstants_0(int(0), t0_0));
    float4 t2_0 = tex2_0.Sample(tex2Sampler_0, SelectUv_0(i_3, SceneMaterial_0.gStageArg_0[int(2)].z) + BumpOffsetFromConstants_0(int(1), t1_0));
    float4 _S11 = tex3_0.Sample(tex3Sampler_0, SelectUv_0(i_3, SceneMaterial_0.gStageArg_0[int(3)].z) + BumpOffsetFromConstants_0(int(2), t2_0));
    float4 t0_1;
    if(SceneMaterial_0.gStageArg_0[int(0)].w == int(0))
    {
        t0_1 = white_0;
    }
    else
    {
        t0_1 = t0_0;
    }
    float4 t1_1;
    if(SceneMaterial_0.gStageArg_0[int(1)].w == int(0))
    {
        t1_1 = white_0;
    }
    else
    {
        t1_1 = t1_0;
    }
    float4 t2_1;
    if(SceneMaterial_0.gStageArg_0[int(2)].w == int(0))
    {
        t2_1 = white_0;
    }
    else
    {
        t2_1 = t2_0;
    }
    float4 t3_0;
    if(SceneMaterial_0.gStageArg_0[int(3)].w == int(0))
    {
        t3_0 = white_0;
    }
    else
    {
        t3_0 = _S11;
    }
    float4 keyAlpha_0 = float4(t0_1.w, t1_1.w, t2_1.w, t3_0.w);
    float4 keyWidth_0 = (fwidth((keyAlpha_0)));
    if(SceneMaterial_0.gStageOp_0[int(0)].x > int(1))
    {
        current_4 = StageFromConstants_0(int(0), current_4, t0_1, i_3.diffuse_1);
        if(SceneMaterial_0.gStageOp_0[int(1)].x > int(1))
        {
            current_4 = StageFromConstants_0(int(1), current_4, t1_1, i_3.diffuse_1);
            if(SceneMaterial_0.gStageOp_0[int(2)].x > int(1))
            {
                current_4 = StageFromConstants_0(int(2), current_4, t2_1, i_3.diffuse_1);
                if(SceneMaterial_0.gStageOp_0[int(3)].x > int(1))
                {
                    current_4 = StageFromConstants_0(int(3), current_4, t3_0, i_3.diffuse_1);
                }
            }
        }
    }
    float coverage_1 = KeyCoverageFromConstants_0(keyAlpha_0, keyWidth_0);
    float alphaWidth_0 = (fwidth((current_4.w)));
    float coverage_2;
    if(SceneMaterial_0.gMatFlags_0.z != int(0))
    {
        coverage_2 = min(coverage_1, Coverage_0(current_4.w, SceneMaterial_0.gAlphaRef_0.x, alphaWidth_0, current_4.w > SceneMaterial_0.gAlphaRef_0.x));
    }
    else
    {
        coverage_2 = coverage_1;
    }
    current_4[int(3)] = coverage_2;
    current_4.xyz = saturate(current_4.xyz + i_3.specular_1.xyz);
    current_4.xyz = lerp(SceneEnvironment_0.gFogColor_0.xyz, current_4.xyz, (float3)i_3.fog_0);
    bool _S12;
    if(SceneEnvironment_0.gDialTint_0.w > 0.0)
    {
        _S12 = SceneMaterial_0.gStageArg_0[int(0)].w != int(0);
    }
    else
    {
        _S12 = false;
    }
    if(_S12)
    {
        current_4.xyz = DialBacklight_0(i_3, current_4.xyz, t0_1.xyz);
    }
    return SceneResult_0(i_3, current_4);
}

