#pragma once
#include "platform/VideoDecoder.h"

namespace platform {

// Распаковщик, который есть в системе: Video for Windows (ICM) на Windows,
// на остальных системах - заглушка без кодеков
std::unique_ptr<VideoDecoder> OpenSystemVideoDecoder(const VideoStreamFormat& format, VideoDecoder::OpenResult* result);

#ifdef KING_HAVE_LIBAVCODEC
// Распаковщик на libavcodec (Indeo 5, Cinepak, MPEG-4 Part 2), библиотека грузится при первом вызове
std::unique_ptr<VideoDecoder> OpenLibavcodecVideoDecoder(const VideoStreamFormat& format, VideoDecoder::OpenResult* result);
#endif

} // namespace platform
