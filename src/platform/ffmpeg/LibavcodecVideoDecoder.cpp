#ifdef KING_HAVE_LIBAVCODEC

#include "core/Log.h"
#include "platform/VideoDecoderBackends.h"

#include <SDL3/SDL_loadso.h>
#include <algorithm>
#include <cstdio>
#include <cstring>
#include <vector>

#ifdef _MSC_VER
#pragma warning(push, 0)
#endif
extern "C" {
#include <libavcodec/avcodec.h>
#include <libavutil/avutil.h>
#include <libavutil/frame.h>
}
#ifdef _MSC_VER
#pragma warning(pop)
#endif

namespace platform {

namespace {

// Заголовок BITMAPINFOHEADER в начале strf потока
const uint32 kBitmapHeaderSize = 40;
const uint32 kBitCountOffset   = 14;

// FOURCC роликов: Indeo 5 и Cinepak
const uint32 kFourccIv50    = 0x30355649; // "IV50"
const uint32 kFourccCvid    = 0x64697663; // "cvid"
const uint32 kLowerCaseBits = 0x20202020;

// Доли для линейной интерполяции цветности: 8 бит после запятой
const int32 kWeightBits = 8;
const int32 kWeightOne  = 1 << kWeightBits;

// BT.601, ограниченный диапазон, 8 бит после запятой
const int32 kLumaScale  = 298;
const int32 kRedV       = 409;
const int32 kGreenU     = 100;
const int32 kGreenV     = 208;
const int32 kBlueU      = 516;
const int32 kLumaBlack  = 16;
const int32 kChromaZero = 128;
const int32 kRound      = 128;
const int32 kColorBits  = 8;

uint32 ReadU16(const uint8* p) {
    return static_cast<uint32>(p[0]) | (static_cast<uint32>(p[1]) << 8);
}

uint8 ClampByte(int32 value) {
    return static_cast<uint8>(std::clamp(value, 0, 255));
}

// Функции libavcodec и libavutil, найденные в загруженных библиотеках
struct Libavcodec {
    SDL_SharedObject* mCodecLib = nullptr;
    SDL_SharedObject* mUtilLib  = nullptr;

    decltype(&avcodec_version) mVersion             = nullptr;
    decltype(&avutil_version) mUtilVersion          = nullptr;
    decltype(&avcodec_find_decoder) mFindDecoder    = nullptr;
    decltype(&avcodec_alloc_context3) mAllocContext = nullptr;
    decltype(&avcodec_open2) mOpen                  = nullptr;
    decltype(&avcodec_free_context) mFreeContext    = nullptr;
    decltype(&avcodec_send_packet) mSendPacket      = nullptr;
    decltype(&avcodec_receive_frame) mReceiveFrame  = nullptr;
    decltype(&av_packet_alloc) mPacketAlloc         = nullptr;
    decltype(&av_packet_free) mPacketFree           = nullptr;
    decltype(&av_frame_alloc) mFrameAlloc           = nullptr;
    decltype(&av_frame_free) mFrameFree             = nullptr;
    decltype(&av_frame_unref) mFrameUnref           = nullptr;

    template <class Fn>
    bool Bind(SDL_SharedObject* lib, const char* name, Fn& out) {
        out = reinterpret_cast<Fn>(SDL_LoadFunction(lib, name));
        return out != nullptr;
    }

    // Старшая версия библиотеки обязана совпасть с версией заголовков: от неё зависит раскладка AVCodecContext и AVFrame
    bool Load() {
        char name[64];
#ifdef _WIN32
        snprintf(name, sizeof(name), "avcodec-%d.dll", LIBAVCODEC_VERSION_MAJOR);
#elif defined(__APPLE__)
        snprintf(name, sizeof(name), "libavcodec.%d.dylib", LIBAVCODEC_VERSION_MAJOR);
#else
        snprintf(name, sizeof(name), "libavcodec.so.%d", LIBAVCODEC_VERSION_MAJOR);
#endif
        mCodecLib = SDL_LoadObject(name);
        if (mCodecLib == nullptr) {
            return false;
        }
#ifdef _WIN32
        snprintf(name, sizeof(name), "avutil-%d.dll", LIBAVUTIL_VERSION_MAJOR);
#elif defined(__APPLE__)
        snprintf(name, sizeof(name), "libavutil.%d.dylib", LIBAVUTIL_VERSION_MAJOR);
#else
        snprintf(name, sizeof(name), "libavutil.so.%d", LIBAVUTIL_VERSION_MAJOR);
#endif
        mUtilLib = SDL_LoadObject(name);
        if (mUtilLib == nullptr) {
            return false;
        }
        const bool bound = Bind(mCodecLib, "avcodec_version", mVersion) && Bind(mUtilLib, "avutil_version", mUtilVersion) && Bind(mCodecLib, "avcodec_find_decoder", mFindDecoder) && Bind(mCodecLib, "avcodec_alloc_context3", mAllocContext) && Bind(mCodecLib, "avcodec_open2", mOpen) && Bind(mCodecLib, "avcodec_free_context", mFreeContext) && Bind(mCodecLib, "avcodec_send_packet", mSendPacket) && Bind(mCodecLib, "avcodec_receive_frame", mReceiveFrame) && Bind(mCodecLib, "av_packet_alloc", mPacketAlloc) && Bind(mCodecLib, "av_packet_free", mPacketFree) && Bind(mUtilLib, "av_frame_alloc", mFrameAlloc) && Bind(mUtilLib, "av_frame_free", mFrameFree) && Bind(mUtilLib, "av_frame_unref", mFrameUnref);
        return bound && (mVersion() >> 16) == LIBAVCODEC_VERSION_MAJOR && (mUtilVersion() >> 16) == LIBAVUTIL_VERSION_MAJOR;
    }
};

// Загружается один раз за запуск; при неудаче ролики идут через системный распаковщик
const Libavcodec* GetLibavcodec() {
    static Libavcodec lib;
    static const bool loaded = lib.Load();
    if (!loaded) {
        static bool reported = false;
        if (!reported) {
            reported = true;
            WriteDebugWarning("movie: libavcodec not found", 0);
        }
        return nullptr;
    }
    return &lib;
}

AVCodecID CodecIdFor(uint32 fourcc) {
    // Регистр букв FOURCC в роликах разный ("cvid", "CVID")
    const uint32 lower = fourcc | kLowerCaseBits;
    if (lower == (kFourccIv50 | kLowerCaseBits)) {
        return AV_CODEC_ID_INDEO5;
    }
    if (lower == (kFourccCvid | kLowerCaseBits)) {
        return AV_CODEC_ID_CINEPAK;
    }
    return AV_CODEC_ID_NONE;
}

// Веса и индексы линейной интерполяции плоскости цветности для одной оси.
// Центр отсчёта цветности лежит между отсчётами яркости, как у JPEG и MPEG-1.
struct ChromaAxis {
    std::vector<int32> mIndex0;
    std::vector<int32> mIndex1;
    std::vector<int32> mWeight; // доля индекса 1, kWeightBits бит

    void Build(int32 size, int32 chromaSize, int32 shift) {
        mIndex0.resize(size);
        mIndex1.resize(size);
        mWeight.resize(size);
        for (int32 i = 0; i < size; ++i) {
            // положение в отсчётах цветности, в 1/kWeightOne, со сдвигом на полпикселя
            const int32 scale = 1 << shift;
            int32 pos         = ((2 * i + 1 - scale) * kWeightOne) / (2 * scale);
            pos               = std::clamp(pos, 0, (chromaSize - 1) * kWeightOne);
            int32 index       = pos >> kWeightBits;
            mIndex0[i]        = index;
            mIndex1[i]        = std::min(index + 1, chromaSize - 1);
            mWeight[i]        = pos & (kWeightOne - 1);
        }
    }
};

class LibavcodecVideoDecoder : public VideoDecoder {
public:
    ~LibavcodecVideoDecoder() override {
        if (mFrame != nullptr) {
            mLib->mFrameFree(&mFrame);
        }
        if (mPacket != nullptr) {
            mLib->mPacketFree(&mPacket);
        }
        if (mContext != nullptr) {
            mLib->mFreeContext(&mContext);
        }
    }

    OpenResult Init(const Libavcodec* lib, const VideoStreamFormat& format) {
        mLib = lib;
        if (format.mFormat == nullptr || format.mFormatSize < kBitmapHeaderSize) {
            return OpenResult::kFailed;
        }
        const AVCodec* codec = lib->mFindDecoder(CodecIdFor(format.mCodec));
        if (codec == nullptr) {
            return OpenResult::kNoCodec;
        }
        mWidth  = format.mWidth;
        mHeight = format.mHeight < 0 ? -format.mHeight : format.mHeight;

        mContext = lib->mAllocContext(codec);
        mPacket  = lib->mPacketAlloc();
        mFrame   = lib->mFrameAlloc();
        if (mContext == nullptr || mPacket == nullptr || mFrame == nullptr) {
            return OpenResult::kFailed;
        }
        mContext->width                 = mWidth;
        mContext->height                = mHeight;
        mContext->codec_tag             = format.mCodec;
        mContext->bits_per_coded_sample = ReadU16(format.mFormat + kBitCountOffset);
        mContext->thread_count          = 1; // кадр нужен сразу, без задержки на потоки
        if (lib->mOpen(mContext, codec, nullptr) < 0) {
            return OpenResult::kFailed;
        }
        mStride = VideoFrameStride(mWidth);
        return OpenResult::kOk;
    }

    bool Decode(const void* data, uint32 size, uint8* dst) override {
        if (size == 0) {
            // Пустой кадр AVI повторяет предыдущий
            return true;
        }
        mInput.assign(static_cast<const uint8*>(data), static_cast<const uint8*>(data) + size);
        mInput.resize(size + AV_INPUT_BUFFER_PADDING_SIZE, 0);
        mPacket->data  = mInput.data();
        mPacket->size  = static_cast<int>(size);
        const int sent = mLib->mSendPacket(mContext, mPacket);
        if (sent < 0) {
            return false;
        }
        const int got = mLib->mReceiveFrame(mContext, mFrame);
        if (got == AVERROR(EAGAIN)) {
            // Кадр без картинки (пропущенный): на экране остаётся предыдущий
            return true;
        }
        if (got < 0) {
            return false;
        }
        const bool ok = ConvertFrame(*mFrame, dst);
        mLib->mFrameUnref(mFrame);
        return ok;
    }

private:
    bool ConvertFrame(const AVFrame& frame, uint8* dst) {
        if (frame.width != mWidth || frame.height != mHeight) {
            return false;
        }
        switch (static_cast<AVPixelFormat>(frame.format)) {
            case AV_PIX_FMT_YUV410P:
                ConvertPlanar(frame, dst, 2, 2);
                return true;
            case AV_PIX_FMT_YUV420P:
                ConvertPlanar(frame, dst, 1, 1);
                return true;
            case AV_PIX_FMT_YUV422P:
                ConvertPlanar(frame, dst, 1, 0);
                return true;
            case AV_PIX_FMT_YUV444P:
                ConvertPlanar(frame, dst, 0, 0);
                return true;
            case AV_PIX_FMT_RGB24:
                ConvertPacked(frame, dst, true);
                return true;
            case AV_PIX_FMT_BGR24:
                ConvertPacked(frame, dst, false);
                return true;
            case AV_PIX_FMT_GRAY8:
                ConvertGray(frame, dst);
                return true;
            default:
                return false;
        }
    }

    // Строка кадра в выходном буфере: DIB лежит снизу вверх
    uint8* OutRow(uint8* dst, int32 y) const {
        return dst + static_cast<size_t>(mHeight - 1 - y) * mStride;
    }

    void ConvertPlanar(const AVFrame& frame, uint8* dst, int32 shiftX, int32 shiftY) {
        const int32 chromaW = (mWidth + (1 << shiftX) - 1) >> shiftX;
        const int32 chromaH = (mHeight + (1 << shiftY) - 1) >> shiftY;
        if (mAxisShiftX != shiftX || mAxisShiftY != shiftY) {
            mXAxis.Build(mWidth, chromaW, shiftX);
            mYAxis.Build(mHeight, chromaH, shiftY);
            mAxisShiftX = shiftX;
            mAxisShiftY = shiftY;
        }
        for (int32 y = 0; y < mHeight; ++y) {
            const uint8* luma = frame.data[0] + static_cast<ptrdiff_t>(y) * frame.linesize[0];
            const uint8* u0   = frame.data[1] + static_cast<ptrdiff_t>(mYAxis.mIndex0[y]) * frame.linesize[1];
            const uint8* u1   = frame.data[1] + static_cast<ptrdiff_t>(mYAxis.mIndex1[y]) * frame.linesize[1];
            const uint8* v0   = frame.data[2] + static_cast<ptrdiff_t>(mYAxis.mIndex0[y]) * frame.linesize[2];
            const uint8* v1   = frame.data[2] + static_cast<ptrdiff_t>(mYAxis.mIndex1[y]) * frame.linesize[2];
            const int32 wy    = mYAxis.mWeight[y];
            uint8* out        = OutRow(dst, y);
            for (int32 x = 0; x < mWidth; ++x) {
                const int32 x0 = mXAxis.mIndex0[x];
                const int32 x1 = mXAxis.mIndex1[x];
                const int32 wx = mXAxis.mWeight[x];
                const int32 u  = Bilinear(u0[x0], u0[x1], u1[x0], u1[x1], wx, wy);
                const int32 v  = Bilinear(v0[x0], v0[x1], v1[x0], v1[x1], wx, wy);
                const int32 c  = (luma[x] - kLumaBlack) * kLumaScale + kRound;
                const int32 d  = u - kChromaZero;
                const int32 e  = v - kChromaZero;
                out[0]         = ClampByte((c + kBlueU * d) >> kColorBits);
                out[1]         = ClampByte((c - kGreenU * d - kGreenV * e) >> kColorBits);
                out[2]         = ClampByte((c + kRedV * e) >> kColorBits);
                out += 3;
            }
        }
    }

    static int32 Bilinear(int32 a, int32 b, int32 c, int32 d, int32 wx, int32 wy) {
        const int32 top    = a * (kWeightOne - wx) + b * wx;
        const int32 bottom = c * (kWeightOne - wx) + d * wx;
        return (top * (kWeightOne - wy) + bottom * wy + (1 << (2 * kWeightBits - 1))) >> (2 * kWeightBits);
    }

    void ConvertPacked(const AVFrame& frame, uint8* dst, bool swapRedBlue) {
        for (int32 y = 0; y < mHeight; ++y) {
            const uint8* in = frame.data[0] + static_cast<ptrdiff_t>(y) * frame.linesize[0];
            uint8* out      = OutRow(dst, y);
            for (int32 x = 0; x < mWidth; ++x) {
                out[0] = in[swapRedBlue ? 2 : 0];
                out[1] = in[1];
                out[2] = in[swapRedBlue ? 0 : 2];
                in += 3;
                out += 3;
            }
        }
    }

    void ConvertGray(const AVFrame& frame, uint8* dst) {
        for (int32 y = 0; y < mHeight; ++y) {
            const uint8* in = frame.data[0] + static_cast<ptrdiff_t>(y) * frame.linesize[0];
            uint8* out      = OutRow(dst, y);
            for (int32 x = 0; x < mWidth; ++x) {
                out[0] = out[1] = out[2] = in[x];
                out += 3;
            }
        }
    }

    const Libavcodec* mLib   = nullptr;
    AVCodecContext* mContext = nullptr;
    AVPacket* mPacket        = nullptr;
    AVFrame* mFrame          = nullptr;
    int32 mWidth             = 0;
    int32 mHeight            = 0;
    uint32 mStride           = 0;
    std::vector<uint8> mInput; // пакет с запасом байт в конце, как требует libavcodec
    ChromaAxis mXAxis;
    ChromaAxis mYAxis;
    int32 mAxisShiftX = -1;
    int32 mAxisShiftY = -1;
};

} // namespace

std::unique_ptr<VideoDecoder> OpenLibavcodecVideoDecoder(const VideoStreamFormat& format, VideoDecoder::OpenResult* result) {
    if (CodecIdFor(format.mCodec) == AV_CODEC_ID_NONE) {
        *result = VideoDecoder::OpenResult::kNoCodec;
        return nullptr;
    }
    const Libavcodec* lib = GetLibavcodec();
    if (lib == nullptr) {
        *result = VideoDecoder::OpenResult::kNoCodec;
        return nullptr;
    }
    std::unique_ptr<LibavcodecVideoDecoder> decoder(new LibavcodecVideoDecoder());
    *result = decoder->Init(lib, format);
    if (*result != VideoDecoder::OpenResult::kOk) {
        return nullptr;
    }
    return decoder;
}

} // namespace platform

#endif
