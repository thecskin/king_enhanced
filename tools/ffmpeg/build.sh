#!/usr/bin/env bash
# Минимальная сборка FFmpeg для роликов: libavcodec с двумя распаковщиками (Indeo 5 и Cinepak) и libavutil,
# динамические библиотеки под LGPL. Игра берёт из неё заголовки при сборке и грузит библиотеку при первом ролике.
#
#   tools/ffmpeg/build.sh <префикс> [x86|x64]
#
# Windows: из оболочки MSYS2 с MSVC в PATH (на CI - msvc-dev-cmd); вторым аргументом задаётся
# разрядность. Linux и macOS: обычная оболочка с make и компилятором (разрядность не нужна).
# Результат: <префикс>/include, <префикс>/lib, <префикс>/bin (DLL на Windows).
# Затем: cmake -DKING_FFMPEG_ROOT=<префикс> ...
set -euo pipefail

FFMPEG_VERSION=7.1.1
FFMPEG_SHA256=733984395e0dbbe5c046abda2dc49a5544e7e0e1e2366bba849222ae9e3a03b1

prefix=$(realpath -m "${1:?prefix}")
arch=${2:-}
work=${FFMPEG_WORK:-$(mktemp -d)}

cd "$work"
if [ ! -f ffmpeg-$FFMPEG_VERSION.tar.xz ]; then
    curl -fsSL -o ffmpeg-$FFMPEG_VERSION.tar.xz https://ffmpeg.org/releases/ffmpeg-$FFMPEG_VERSION.tar.xz
fi
echo "$FFMPEG_SHA256  ffmpeg-$FFMPEG_VERSION.tar.xz" | sha256sum -c -
rm -rf ffmpeg-$FFMPEG_VERSION
tar xf ffmpeg-$FFMPEG_VERSION.tar.xz
cd ffmpeg-$FFMPEG_VERSION

# Без GPL и nonfree: сборка остаётся под LGPL 2.1. Ассемблер отключён: на кадрах 640x480 при 12 к/с он не нужен
args=(
    --prefix="$prefix"
    --disable-everything
    --enable-decoder=indeo5,cinepak
    --disable-programs --disable-doc --disable-debug
    --disable-avformat --disable-avfilter --disable-avdevice --disable-swscale --disable-swresample
    --disable-network --disable-autodetect --disable-x86asm
    --enable-shared --disable-static
)
case "$(uname -s)" in
MINGW* | MSYS* | CYGWIN*)
    case "$arch" in
    x86) args+=(--arch=x86 --target-os=win32 --toolchain=msvc) ;;
    x64) args+=(--arch=x86_64 --target-os=win32 --toolchain=msvc) ;;
    *) echo "на Windows вторым аргументом нужен x86 или x64" >&2; exit 1 ;;
    esac
    ;;
esac

./configure "${args[@]}"
make -j"$(nproc)"
make install
