#pragma once

class TheGame;

// Свет вида из кабины. В оригинале кабина светится только своим фоновым светом по часу
// суток: днём ярче мира за стеклом, ночью - половиной дневного. С graphics.quality.cabLight
// её собственный свет (цвет вершин, эмиссия и фоновый) - доля света оригинала по тому,
// насколько светел мир, освещённый цвет не выше дневной доли
class CabLight {
public:
    // Перед видом кабины: множители этого кадра в Scene3D
    void Begin(const TheGame& game);
    // После вида кабины: остальные виды - как в оригинале
    void End();

private:
    // Свет мира: фоновый свет погоды и половина солнца, яркость 0..1
    static float GetWorldLight(float held);

    float mWorldLight {-1.0f};
};

extern CabLight gCabLight;
