#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Frame.slang (VSRect), не править

const uint _21[6] = uint[](0u, 1u, 2u, 1u, 3u, 2u);

layout(std140) uniform FrameRect
{
    vec4 gRect;
} FrameRect_1;

struct RhiConstants_std140
{
    float flipY;
};

uniform RhiConstants_std140 rhi;

out vec2 vUv;

void main()
{
    uint _20 = uint(gl_VertexID);
    vec2 _46 = mix(FrameRect_1.gRect.xy, FrameRect_1.gRect.zw, vec2(float(_21[_20] & 1u), float(_21[_20] >> uint(1))));
    vec2 _57 = (_46 * vec2(2.0, -2.0)) + vec2(-1.0, 1.0);
    gl_Position = vec4(_57.x, _57.y * rhi.flipY, -1.0, 1.0);
    vUv = _46;
}

