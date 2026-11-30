// Вывод кадра: Frame, FrameSharp, FrameFxaa, FrameFxaaRect. Полноэкранный треугольник
// или квад прямоугольника по номеру вершины
#include "Common.slang"

struct VSOut {
    float4 pos : SV_Position;
    float2 uv : TEXCOORD0;
};

[shader("vertex")]
VSOut VSMain(uint id : SV_VertexID) {
    VSOut o;
    float2 uv = float2((id << 1) & 2, id & 2);
    o.uv      = uv;
    o.pos     = RhiPosition(float4(uv * float2(2.0, -2.0) + float2(-1.0, 1.0), 0.0, 1.0));
    return o;
}

// Прямоугольник FrameFxaaRect в долях цели: левый, верхний, правый, нижний край
cbuffer FrameRect : register(b0) {
    float4 gRect;
};

// Квад прямоугольника gRect двумя треугольниками по номеру вершины (6 вершин);
// координаты текстуры - те же доли, вьюпорт - вся цель
[shader("vertex")]
VSOut VSRect(uint id : SV_VertexID) {
    static const uint kCorner[6] = {0, 1, 2, 1, 3, 2};
    uint corner = kCorner[id];
    VSOut o;
    float2 uv = lerp(gRect.xy, gRect.zw, float2(float(corner & 1), float(corner >> 1)));
    o.uv      = uv;
    o.pos     = RhiPosition(float4(uv * float2(2.0, -2.0) + float2(-1.0, 1.0), 0.0, 1.0));
    return o;
}

RHI_TEXTURE2D(frameTex, 0);

[shader("fragment")]
float4 PSMain(VSOut i) : SV_Target {
    return float4(RHI_SAMPLE(frameTex, i.uv).rgb, 1.0);
}

[shader("fragment")]
float4 PSSharp(VSOut i) : SV_Target {
    // Сглаживается только полоска шириной в пиксель экрана на границе текселей
    float2 size;
    frameTex.GetDimensions(size.x, size.y);
    float2 texel = i.uv * size;
    float2 seam  = floor(texel + 0.5);
    float2 uv    = (seam + clamp((texel - seam) / fwidth(texel), -0.5, 0.5)) / size;
    return float4(RHI_SAMPLE(frameTex, uv).rgb, 1.0);
}

// FXAA 3.11, вариант quality (Лоттес): поиск края по яркости, проход вдоль края в обе
// стороны, смешивание поперёк края по месту точки на нём и смешивание одиночных точек.
// Выборки - тексели цели того же размера, линейный сэмплер, уровень 0 (в цикле нет производных)
static const float kFxaaSubpix           = 0.75;
static const float kFxaaEdgeThreshold    = 0.125;
static const float kFxaaEdgeThresholdMin = 0.0312;
static const int kFxaaSteps              = 12;
static const float kFxaaStep[kFxaaSteps] = {1.0, 1.0, 1.0, 1.0, 1.0, 1.5, 2.0, 2.0, 2.0, 2.0, 4.0, 8.0};
static const float3 kFxaaLuma            = float3(0.299, 0.587, 0.114);

float FxaaLuma(float2 uv) {
    return dot(RHI_SAMPLE_LEVEL(frameTex, uv, 0.0).rgb, kFxaaLuma);
}

[shader("fragment")]
float4 PSFxaa(VSOut i) : SV_Target {
    float2 size;
    frameTex.GetDimensions(size.x, size.y);
    const float2 texel = 1.0 / size;
    const float2 uv    = i.uv;
    const float3 rgbM  = RHI_SAMPLE_LEVEL(frameTex, uv, 0.0).rgb;
    const float lumaM  = dot(rgbM, kFxaaLuma);
    // Ось v текстуры идёт вниз по кадру
    const float lumaS     = FxaaLuma(uv + float2(0.0, texel.y));
    const float lumaN     = FxaaLuma(uv - float2(0.0, texel.y));
    const float lumaW     = FxaaLuma(uv - float2(texel.x, 0.0));
    const float lumaE     = FxaaLuma(uv + float2(texel.x, 0.0));
    const float lumaMin   = min(lumaM, min(min(lumaS, lumaN), min(lumaW, lumaE)));
    const float lumaMax   = max(lumaM, max(max(lumaS, lumaN), max(lumaW, lumaE)));
    const float lumaRange = lumaMax - lumaMin;
    if (lumaRange < max(kFxaaEdgeThresholdMin, lumaMax * kFxaaEdgeThreshold)) {
        return float4(rgbM, 1.0);
    }
    const float lumaSW = FxaaLuma(uv + float2(-texel.x, texel.y));
    const float lumaNE = FxaaLuma(uv + float2(texel.x, -texel.y));
    const float lumaNW = FxaaLuma(uv - texel);
    const float lumaSE = FxaaLuma(uv + texel);
    const float lumaNS = lumaS + lumaN;
    const float lumaWE = lumaW + lumaE;
    const float lumaWCorners = lumaSW + lumaNW;
    const float lumaSCorners = lumaSW + lumaSE;
    const float lumaECorners = lumaSE + lumaNE;
    const float lumaNCorners = lumaNE + lumaNW;
    const float edgeH = abs(-2.0 * lumaW + lumaWCorners) + abs(-2.0 * lumaM + lumaNS) * 2.0 + abs(-2.0 * lumaE + lumaECorners);
    const float edgeV = abs(-2.0 * lumaN + lumaNCorners) + abs(-2.0 * lumaM + lumaWE) * 2.0 + abs(-2.0 * lumaS + lumaSCorners);
    const bool horizontal = edgeH >= edgeV;

    // Сторона края с большим перепадом
    const float luma1      = horizontal ? lumaS : lumaW;
    const float luma2      = horizontal ? lumaN : lumaE;
    const float gradient1  = luma1 - lumaM;
    const float gradient2  = luma2 - lumaM;
    const bool side1       = abs(gradient1) >= abs(gradient2);
    const float gradient   = 0.25 * max(abs(gradient1), abs(gradient2));
    const float2 across    = horizontal ? float2(0.0, side1 ? texel.y : -texel.y) : float2(side1 ? -texel.x : texel.x, 0.0);
    const float lumaLocal  = 0.5 * ((side1 ? luma1 : luma2) + lumaM);
    const float2 edgeUv    = uv + 0.5 * across;
    const float2 along     = horizontal ? float2(texel.x, 0.0) : float2(0.0, texel.y);

    // Проход вдоль края до конца в обе стороны
    float2 uv1   = edgeUv - along * kFxaaStep[0];
    float2 uv2   = edgeUv + along * kFxaaStep[0];
    float end1   = FxaaLuma(uv1) - lumaLocal;
    float end2   = FxaaLuma(uv2) - lumaLocal;
    bool reached1 = abs(end1) >= gradient;
    bool reached2 = abs(end2) >= gradient;
    for (int n = 1; n < kFxaaSteps && !(reached1 && reached2); ++n) {
        if (!reached1) {
            uv1 -= along * kFxaaStep[n];
            end1     = FxaaLuma(uv1) - lumaLocal;
            reached1 = abs(end1) >= gradient;
        }
        if (!reached2) {
            uv2 += along * kFxaaStep[n];
            end2     = FxaaLuma(uv2) - lumaLocal;
            reached2 = abs(end2) >= gradient;
        }
    }
    const float distance1 = horizontal ? uv.x - uv1.x : uv.y - uv1.y;
    const float distance2 = horizontal ? uv2.x - uv.x : uv2.y - uv.y;
    const bool nearer1    = distance1 < distance2;
    const float edgeBlend = 0.5 - min(distance1, distance2) / (distance1 + distance2);
    // Смешивание только с той стороны, где конец края ярче или темнее точки так же, как её сосед
    const bool centerDarker = lumaM < lumaLocal;
    float blend             = (((nearer1 ? end1 : end2) < 0.0) != centerDarker) ? edgeBlend : 0.0;

    // Одиночные точки: доля отличия от среднего соседей
    const float lumaAverage = (1.0 / 12.0) * (2.0 * (lumaNS + lumaWE) + lumaWCorners + lumaECorners);
    const float subpix      = saturate(abs(lumaAverage - lumaM) / lumaRange);
    const float subpixCurve = (-2.0 * subpix + 3.0) * subpix * subpix;
    blend                   = max(blend, subpixCurve * subpixCurve * kFxaaSubpix);
    return float4(RHI_SAMPLE_LEVEL(frameTex, uv + blend * across, 0.0).rgb, 1.0);
}
