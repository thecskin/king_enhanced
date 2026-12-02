#include "graphics/scene3d/DialMasks.h"

#include "core/EmbeddedFile.h"
#include "core/config/Registry.h"
#include "graphics/SurfaceStore.h"
#include "graphics/Texture.h"

#include <SDL3/SDL_iostream.h>
#include <SDL3/SDL_surface.h>
#include <algorithm>
#include <cctype>
#include <cmath>
#include <filesystem>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

extern const EmbeddedFile kDashMaskFiles[];
extern const uint32 kDashMaskFilesCount;

namespace scene3d {

namespace {

constexpr char kMaskDirectory[] = "dash_masks";
// Маска стрелок текстуры - <имя текстуры>.needle.png
constexpr char kNeedleSuffix[] = ".needle";
// Превышение яркости над полем, с которого печать начинает светиться и светится полностью
constexpr float kPrintMin  = 0.03f;
constexpr float kPrintFull = 0.4f;
// Средняя яркость поля, с которой оно считается светлым и перестаёт светиться (до kLightFieldTo - совсем)
constexpr float kLightFieldFrom = 0.45f;
constexpr float kLightFieldTo   = 0.7f;

std::string LowerBaseName(const char* name) {
    std::string result = name ? name : "";
    const size_t slash = result.find_last_of("\\/");
    if (slash != std::string::npos) {
        result.erase(0, slash + 1);
    }
    const size_t dot = result.find_last_of('.');
    if (dot != std::string::npos) {
        result.erase(dot);
    }
    std::transform(result.begin(), result.end(), result.begin(), [](unsigned char c) { return static_cast<char>(std::tolower(c)); });
    return result;
}

// Текстуры света по имени текстуры; nullptr - у текстуры нет масок. Освобождаются в ResetDialMasks
std::unordered_map<std::string, RenderSurface*>& Cache() {
    static std::unordered_map<std::string, RenderSurface*> cache;
    return cache;
}

// Откуда читать маску: файл в каталоге игры (path) или вшитая в exe (embedded)
struct MaskSource {
    std::string path;
    const EmbeddedFile* embedded = nullptr;
};

// Маски: имя без расширения в нижнем регистре -> источник. Сначала вшитые в exe, затем файлы каталога
// config/dash_masks рядом с exe: файл с тем же именем заменяет вшитую маску (для модов кабин). Каталог читается один раз
const std::unordered_map<std::string, MaskSource>& MaskFiles() {
    static const std::unordered_map<std::string, MaskSource> files = [] {
        std::unordered_map<std::string, MaskSource> result;
        for (uint32 i = 0; i < kDashMaskFilesCount; ++i) {
            result[LowerBaseName(kDashMaskFiles[i].mName)].embedded = &kDashMaskFiles[i];
        }
        std::error_code error;
        const std::string directory = config::Registry::PathOf(kMaskDirectory);
        for (const auto& entry : std::filesystem::directory_iterator(directory, error)) {
            if (entry.is_regular_file() && entry.path().extension() == ".png") {
                result[LowerBaseName(entry.path().filename().string().c_str())] = {entry.path().string(), nullptr};
            }
        }
        return result;
    }();
    return files;
}

// Билинейная выборка яркости маски (u, v в долях изображения)
float SampleMask(const std::vector<uint8_t>& grey, int width, int height, float u, float v) {
    const float x  = std::clamp(u * width - 0.5f, 0.0f, width - 1.0f);
    const float y  = std::clamp(v * height - 0.5f, 0.0f, height - 1.0f);
    const int x0   = static_cast<int>(x);
    const int y0   = static_cast<int>(y);
    const int x1   = std::min(x0 + 1, width - 1);
    const int y1   = std::min(y0 + 1, height - 1);
    const float fx = x - x0;
    const float fy = y - y0;
    const float a  = grey[y0 * width + x0] * (1.0f - fx) + grey[y0 * width + x1] * fx;
    const float b  = grey[y1 * width + x0] * (1.0f - fx) + grey[y1 * width + x1] * fx;
    return (a * (1.0f - fy) + b * fy) / 255.0f;
}

// Серый PNG маски в массив яркостей; false - маски нет или она не читается
bool LoadGrey(const MaskSource& source, std::vector<uint8_t>& grey, int& width, int& height) {
    SDL_Surface* const loaded = source.embedded ? SDL_LoadPNG_IO(SDL_IOFromConstMem(source.embedded->mData, source.embedded->mSize), true) : SDL_LoadPNG(source.path.c_str());
    if (!loaded) {
        return false;
    }
    SDL_Surface* const mask = SDL_ConvertSurface(loaded, SDL_PIXELFORMAT_ARGB8888);
    SDL_DestroySurface(loaded);
    if (!mask) {
        return false;
    }
    width  = mask->w;
    height = mask->h;
    grey.resize(static_cast<size_t>(width) * height);
    for (int y = 0; y < height; ++y) {
        const uint32* const row = reinterpret_cast<const uint32*>(static_cast<const uint8_t*>(mask->pixels) + y * mask->pitch);
        for (int x = 0; x < width; ++x) {
            grey[y * width + x] = static_cast<uint8_t>((row[x] >> 16) & 0xFF);
        }
    }
    SDL_DestroySurface(mask);
    return true;
}

// Текстура света из масок циферблата (dial) и стрелок (needle), любая из них может быть nullptr
// pixelsPending - у текстуры ещё нет пикселей: результат (nullptr) окончательным не считается
RenderSurface* Build(const Texture& texture, const MaskSource* dial, const MaskSource* needle, bool& pixelsPending) {
    std::vector<uint8_t> grey(1, 0);
    std::vector<uint8_t> needleGrey(1, 0);
    int maskWidth    = 1;
    int maskHeight   = 1;
    int needleWidth  = 1;
    int needleHeight = 1;
    if (dial && !LoadGrey(*dial, grey, maskWidth, maskHeight)) {
        return nullptr;
    }
    if (needle && !LoadGrey(*needle, needleGrey, needleWidth, needleHeight)) {
        return nullptr;
    }
    std::vector<uint32> source;
    uint32 sourceWidth    = 0;
    uint32 sourceHeight   = 0;
    RenderSurface* result = nullptr;
    if (texture.mDDSurface && gSurfaces.ReadPixels(texture.mDDSurface, source, sourceWidth, sourceHeight) && sourceWidth > 0 && sourceHeight > 0) {
        // Свет считается в размере маски, чтобы рисовать можно было крупнее текстуры
        const uint32 width  = std::max<uint32>({static_cast<uint32>(maskWidth), static_cast<uint32>(needleWidth), sourceWidth});
        const uint32 height = std::max<uint32>({static_cast<uint32>(maskHeight), static_cast<uint32>(needleHeight), sourceHeight});
        // Печать - то, что светлее поля вокруг: поле оценивается средней яркостью окна (9 x 9 пикселей текстуры),
        // вес плавно растёт с превышением, края штрихов остаются пропорционально тусклее ядра
        std::vector<float> weight(static_cast<size_t>(sourceWidth) * sourceHeight);
        {
            std::vector<float> luma(weight.size());
            for (size_t i = 0; i < luma.size(); ++i) {
                const uint32 p = source[i];
                luma[i]        = (0.299f * ((p >> 16) & 0xFF) + 0.587f * ((p >> 8) & 0xFF) + 0.114f * (p & 0xFF)) / 255.0f;
            }
            constexpr int kRadius = 4;
            for (int y = 0; y < static_cast<int>(sourceHeight); ++y) {
                for (int x = 0; x < static_cast<int>(sourceWidth); ++x) {
                    float sum = 0.0f;
                    int count = 0;
                    for (int dy = -kRadius; dy <= kRadius; ++dy) {
                        for (int dx = -kRadius; dx <= kRadius; ++dx) {
                            const int sx = x + dx;
                            const int sy = y + dy;
                            if (sx >= 0 && sy >= 0 && sx < static_cast<int>(sourceWidth) && sy < static_cast<int>(sourceHeight)) {
                                sum += luma[sy * sourceWidth + sx];
                                ++count;
                            }
                        }
                    }
                    const float field    = sum / count;
                    const float contrast = luma[y * sourceWidth + x] - field;
                    float t              = std::clamp((contrast - kPrintMin) / (kPrintFull - kPrintMin), 0.0f, 1.0f);
                    // Круче к ядру штриха: тусклая кайма сглаженного края остаётся тусклой, глиф не расплывается
                    t = t * std::sqrt(t);
                    // На светлом поле печать тёмная и так читается: поле не заливается светом
                    const float light           = std::clamp((field - kLightFieldFrom) / (kLightFieldTo - kLightFieldFrom), 0.0f, 1.0f);
                    weight[y * sourceWidth + x] = t * (1.0f - light * light * (3.0f - 2.0f * light));
                }
            }
        }
        std::vector<uint32> pixels(static_cast<size_t>(width) * height);
        for (uint32 y = 0; y < height; ++y) {
            for (uint32 x = 0; x < width; ++x) {
                const float u      = (x + 0.5f) / width;
                const float v      = (y + 0.5f) / height;
                const float m      = SampleMask(grey, maskWidth, maskHeight, u, v);
                const float needle = SampleMask(needleGrey, needleWidth, needleHeight, u, v);
                const float sx     = std::clamp(u * sourceWidth - 0.5f, 0.0f, sourceWidth - 1.0f);
                const float sy     = std::clamp(v * sourceHeight - 0.5f, 0.0f, sourceHeight - 1.0f);
                const uint32 x0    = static_cast<uint32>(sx);
                const uint32 y0    = static_cast<uint32>(sy);
                const uint32 x1    = std::min(x0 + 1, sourceWidth - 1);
                const uint32 y1    = std::min(y0 + 1, sourceHeight - 1);
                const float fx     = sx - x0;
                const float fy     = sy - y0;
                const float wa     = weight[y0 * sourceWidth + x0] * (1.0f - fx) + weight[y0 * sourceWidth + x1] * fx;
                const float wb     = weight[y1 * sourceWidth + x0] * (1.0f - fx) + weight[y1 * sourceWidth + x1] * fx;
                const float w      = needle > 0.0f ? needle : (wa * (1.0f - fy) + wb * fy) * m;
                uint32 channel[3] {};
                for (int c = 0; c < 3; ++c) {
                    const int shift = 16 - 8 * c;
                    const float a   = ((source[y0 * sourceWidth + x0] >> shift) & 0xFF) * (1.0f - fx) + ((source[y0 * sourceWidth + x1] >> shift) & 0xFF) * fx;
                    const float b   = ((source[y1 * sourceWidth + x0] >> shift) & 0xFF) * (1.0f - fx) + ((source[y1 * sourceWidth + x1] >> shift) & 0xFF) * fx;
                    channel[c]      = static_cast<uint32>(std::lround((a * (1.0f - fy) + b * fy) * w));
                }
                // Альфа: область циферблата - нижняя половина (0..127), стрелка - верхняя (128..255)
                const uint32 alpha    = needle > 0.0f ? 128 + static_cast<uint32>(std::lround(needle * 127.0f)) : static_cast<uint32>(std::lround(m * 127.0f));
                pixels[y * width + x] = alpha << 24 | channel[0] << 16 | channel[1] << 8 | channel[2];
            }
        }
        result = gSurfaces.CreateArgbSurface(width, height, pixels.data());
    } else {
        pixelsPending = true;
    }
    return result;
}

} // namespace

RenderSurface* DialMaskSurface(const Texture& texture) {
    const std::string name = LowerBaseName(texture.mName);
    auto& cache            = Cache();
    const auto cached      = cache.find(name);
    if (cached != cache.end()) {
        return cached->second;
    }
    RenderSurface* surface = nullptr;
    bool pixelsPending     = false;
    const auto& files      = MaskFiles();
    const auto dial        = files.find(name);
    const auto needle      = files.find(name + kNeedleSuffix);
    if (dial != files.end() || needle != files.end()) {
        surface = Build(texture, dial != files.end() ? &dial->second : nullptr, needle != files.end() ? &needle->second : nullptr, pixelsPending);
    }
    // Пока пиксели текстуры не загружены, отказ не запоминается: следующая сборка материала попробует снова
    if (!pixelsPending) {
        cache[name] = surface;
    }
    return surface;
}

void ResetDialMasks() {
    for (const auto& entry : Cache()) {
        if (entry.second) {
            gSurfaces.ReleaseSurface(entry.second);
        }
    }
    Cache().clear();
}

} // namespace scene3d
