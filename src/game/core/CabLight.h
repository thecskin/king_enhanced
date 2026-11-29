#pragma once

class TheGame;

// Свет вида из кабины. В оригинале кабина светится только своим фоновым светом по часу
// суток и днём ярче мира за стеклом. С graphics.quality.cabLight её собственный свет (цвет
// вершин, эмиссия и фоновый) - доля света оригинала, освещённый цвет не выше этой доли
class CabLight {
public:
    // Перед видом кабины: множители этого кадра в Scene3D
    void Begin(const TheGame& game);
    // После вида кабины: остальные виды - как в оригинале
    void End();

    // Доля собственного света кабины и потолок освещённого цвета в последнем кадре
    float GetOwnShare() const { return mOwnShare; }
    float GetCeiling() const { return mCeiling; }

private:
    float mOwnShare {1.0f};
    float mCeiling {1.0f};
};

extern CabLight gCabLight;
