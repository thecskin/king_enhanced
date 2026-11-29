// Сглаживание по кадрам: FrameTaa, FrameTaaSharpen. Вершинная стадия - Frame.slang (VSMain)
#include "Common.slang"

struct VSOut {
    float4 pos : SV_Position;
    float2 uv : TEXCOORD0;
};

// Раскладка - rhi::TaaConstants
cbuffer TemporalAa : register(b0) {
    float4 gTaaSize;
    float4 gTaaParams;
};

// FrameTaa: сцена этого кадра и векторы движения - точечный сэмплер, история - линейный.
// FrameTaaSharpen: новая история в tex0
RHI_TEXTURE2D(tex0, 0);
RHI_TEXTURE2D(tex1, 1);
RHI_TEXTURE2D(tex2, 2);

// Вес этого кадра растёт до наибольшего к этому сдвигу, пикселей за кадр
static const float kTaaFastMotion = 12.0;
// Ширина коробки цвета соседей в средних отклонениях
static const float kTaaVarianceGamma = 1.0;
// Точка нарисована без прошлого кадра (z цели движения 2)
static const float kTaaRejectMark = 1.5;

float3 ToYCoCg(float3 c) {
    return float3(dot(c, float3(0.25, 0.5, 0.25)), dot(c, float3(0.5, 0.0, -0.5)), dot(c, float3(-0.25, 0.5, -0.25)));
}

float3 FromYCoCg(float3 c) {
    return float3(c.x + c.y - c.z, c.x + c.z, c.x - c.y - c.z);
}

// История фильтром Катмулла - Рома за пять билинейных выборок (угловые отброшены)
float3 HistoryCatmullRom(float2 uv) {
    float2 sp  = uv * gTaaSize.xy;
    float2 tp  = floor(sp - 0.5) + 0.5;
    float2 f   = sp - tp;
    float2 w0  = f * (-0.5 + f * (1.0 - 0.5 * f));
    float2 w1  = 1.0 + f * f * (-2.5 + 1.5 * f);
    float2 w2  = f * (0.5 + f * (2.0 - 1.5 * f));
    float2 w3  = f * f * (-0.5 + 0.5 * f);
    float2 w12 = w1 + w2;
    float2 t12 = (tp + w2 / w12) * gTaaSize.zw;
    float2 t0  = (tp - 1.0) * gTaaSize.zw;
    float2 t3  = (tp + 2.0) * gTaaSize.zw;
    float3 sum = RHI_SAMPLE_LEVEL(tex1, float2(t12.x, t0.y), 0.0).rgb * (w12.x * w0.y);
    sum += RHI_SAMPLE_LEVEL(tex1, float2(t0.x, t12.y), 0.0).rgb * (w0.x * w12.y);
    sum += RHI_SAMPLE_LEVEL(tex1, t12, 0.0).rgb * (w12.x * w12.y);
    sum += RHI_SAMPLE_LEVEL(tex1, float2(t3.x, t12.y), 0.0).rgb * (w3.x * w12.y);
    sum += RHI_SAMPLE_LEVEL(tex1, float2(t12.x, t3.y), 0.0).rgb * (w12.x * w3.y);
    float weight = w12.x * w0.y + w0.x * w12.y + w12.x * w12.y + w3.x * w12.y + w12.x * w3.y;
    return max(sum / weight, 0.0);
}

// Цвет, который соседи не объясняют, тянется по прямой к середине коробки до её края
float3 ClipToBox(float3 color, float3 low, float3 high) {
    float3 center = 0.5 * (low + high);
    float3 extent = 0.5 * (high - low) + 0.0001;
    float3 offset = color - center;
    float3 ratio  = abs(offset / extent);
    float largest = max(ratio.x, max(ratio.y, ratio.z));
    return largest > 1.0 ? center + offset / largest : color;
}

// История в точке, откуда пришла точка этого кадра, зажимается в коробку цвета её
// соседей 3x3 (YCoCg) и смешивается с этим кадром с весом по яркости. Сдвиг берётся
// самый длинный из соседей: край движется вместе с предметом перед ним
[shader("fragment")]
float4 PSTaa(VSOut i) : SV_Target {
    float3 sum     = float3(0.0, 0.0, 0.0);
    float3 squares = float3(0.0, 0.0, 0.0);
    float3 low     = float3(1.0e9, 1.0e9, 1.0e9);
    float3 high    = float3(-1.0e9, -1.0e9, -1.0e9);
    float3 center  = float3(0.0, 0.0, 0.0);
    float2 motion  = float2(0.0, 0.0);
    float longest  = -1.0;
    for (int y = -1; y <= 1; ++y) {
        for (int x = -1; x <= 1; ++x) {
            float2 uv    = i.uv + float2(x, y) * gTaaSize.zw;
            float3 color = ToYCoCg(RHI_SAMPLE_LEVEL(tex0, uv, 0.0).rgb);
            if (x == 0 && y == 0) {
                center = color;
            }
            sum += color;
            squares += color * color;
            low          = min(low, color);
            high         = max(high, color);
            float2 shift = RHI_SAMPLE_LEVEL(tex2, uv, 0.0).xy;
            float size2  = dot(shift, shift);
            if (size2 > longest) {
                longest = size2;
                motion  = shift;
            }
        }
    }
    float2 historyUv = i.uv - motion;
    float mark       = RHI_SAMPLE_LEVEL(tex2, i.uv, 0.0).z;
    if (gTaaParams.x < 0.5 || mark > kTaaRejectMark || any(historyUv < 0.0) || any(historyUv > 1.0)) {
        return float4(FromYCoCg(center), 1.0);
    }
    float3 mean      = sum / 9.0;
    float3 deviation = sqrt(max(squares / 9.0 - mean * mean, 0.0));
    float3 history   = ClipToBox(ToYCoCg(HistoryCatmullRom(historyUv)), max(low, mean - kTaaVarianceGamma * deviation), min(high, mean + kTaaVarianceGamma * deviation));
    float pixels     = length(motion * gTaaSize.xy);
    float current    = lerp(gTaaParams.y, gTaaParams.z, saturate(pixels / kTaaFastMotion));
    float weightNew  = current / (1.0 + center.x);
    float weightOld  = (1.0 - current) / (1.0 + history.x);
    return float4(FromYCoCg((center * weightNew + history * weightOld) / (weightNew + weightOld)), 1.0);
}

// Нерезкая маска по крестику соседей: история остаётся без неё
[shader("fragment")]
float4 PSTaaSharpen(VSOut i) : SV_Target {
    float3 color = RHI_SAMPLE_LEVEL(tex0, i.uv, 0.0).rgb;
    float3 around = RHI_SAMPLE_LEVEL(tex0, i.uv + float2(gTaaSize.z, 0.0), 0.0).rgb + RHI_SAMPLE_LEVEL(tex0, i.uv - float2(gTaaSize.z, 0.0), 0.0).rgb +
                   RHI_SAMPLE_LEVEL(tex0, i.uv + float2(0.0, gTaaSize.w), 0.0).rgb + RHI_SAMPLE_LEVEL(tex0, i.uv - float2(0.0, gTaaSize.w), 0.0).rgb;
    return float4(saturate(color + gTaaParams.w * (color - 0.25 * around)), 1.0);
}
