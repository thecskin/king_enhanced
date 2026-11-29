#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из TemporalAa.slang (PSTaaSharpen), не править
precision mediump float;
precision highp int;

layout(std140) uniform TemporalAa
{
    highp vec4 gTaaSize;
    highp vec4 gTaaParams;
} TemporalAa_1;

uniform highp sampler2D tex0;

in highp vec2 vUv;
layout(location = 0) out highp vec4 rhi_FragColor;

void main()
{
    highp vec3 color = textureLod(tex0, vUv, 0.0).xyz;
    rhi_FragColor = vec4(clamp(color + ((color - ((((textureLod(tex0, vUv + vec2(TemporalAa_1.gTaaSize.z, 0.0), 0.0).xyz + textureLod(tex0, vUv - vec2(TemporalAa_1.gTaaSize.z, 0.0), 0.0).xyz) + textureLod(tex0, vUv + vec2(0.0, TemporalAa_1.gTaaSize.w), 0.0).xyz) + textureLod(tex0, vUv - vec2(0.0, TemporalAa_1.gTaaSize.w), 0.0).xyz) * 0.25)) * TemporalAa_1.gTaaParams.w), vec3(0.0), vec3(1.0)), 1.0);
}

