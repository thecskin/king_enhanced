#pragma once

#include "core/common.h"

#include <cmath>
#include <utility>

// Гаусс - Жордан с выбором главного элемента; false - матрица вырождена
inline bool InvertMatrix4(const double (&in)[4][4], double (&out)[4][4]) {
    double work[4][8];
    for (uint32 r = 0; r < 4; ++r) {
        for (uint32 c = 0; c < 4; ++c) {
            work[r][c]     = in[r][c];
            work[r][c + 4] = r == c ? 1.0 : 0.0;
        }
    }
    for (uint32 c = 0; c < 4; ++c) {
        uint32 pivot = c;
        for (uint32 r = c + 1; r < 4; ++r) {
            if (std::fabs(work[r][c]) > std::fabs(work[pivot][c])) {
                pivot = r;
            }
        }
        if (std::fabs(work[pivot][c]) < 1.0e-12) {
            return false;
        }
        if (pivot != c) {
            for (uint32 k = 0; k < 8; ++k) {
                std::swap(work[c][k], work[pivot][k]);
            }
        }
        const double scale = 1.0 / work[c][c];
        for (uint32 k = 0; k < 8; ++k) {
            work[c][k] *= scale;
        }
        for (uint32 r = 0; r < 4; ++r) {
            if (r == c || work[r][c] == 0.0) {
                continue;
            }
            const double factor = work[r][c];
            for (uint32 k = 0; k < 8; ++k) {
                work[r][k] -= factor * work[c][k];
            }
        }
    }
    for (uint32 r = 0; r < 4; ++r) {
        for (uint32 c = 0; c < 4; ++c) {
            out[r][c] = work[r][c + 4];
        }
    }
    return true;
}
