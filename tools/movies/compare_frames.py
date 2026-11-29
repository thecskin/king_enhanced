"""Сравнивает кадры BGR 24 (сверху вниз, без выравнивания строк) из двух файлов:
compare_frames.py ширина высота наш.raw эталон.raw [допуск]

Эталон - ffmpeg -i ролик -fps_mode passthrough -f rawvideo -pix_fmt bgr24 -sws_flags bilinear.
Печатает число кадров, среднюю и наибольшую разницу по каналу, долю каналов с разницей
больше допуска и худший кадр. Нужен numpy."""
import sys

import numpy as np


def main():
    width, height = int(sys.argv[1]), int(sys.argv[2])
    ours = np.memmap(sys.argv[3], dtype=np.uint8, mode="r")
    ref = np.memmap(sys.argv[4], dtype=np.uint8, mode="r")
    tolerance = int(sys.argv[5]) if len(sys.argv) > 5 else 4
    size = width * height * 3
    frames = min(len(ours), len(ref)) // size
    print("кадров: наш %d, эталон %d" % (len(ours) // size, len(ref) // size))
    total = 0.0
    worst = (0.0, 0)
    peak = 0
    over = 0
    for i in range(frames):
        a = np.asarray(ours[i * size:(i + 1) * size], dtype=np.int16)
        b = np.asarray(ref[i * size:(i + 1) * size], dtype=np.int16)
        d = np.abs(a - b)
        mean = float(d.mean())
        total += mean
        peak = max(peak, int(d.max()))
        over += int((d > tolerance).sum())
        if mean > worst[0]:
            worst = (mean, i)
    print("средняя разница %.3f, наибольшая %d, доля каналов с разницей больше %d: %.4f%%, худший кадр %d (%.3f)"
          % (total / frames, peak, tolerance, 100.0 * over / (frames * size), worst[1], worst[0]))


main()
