#include "ui/AudioOptions.h"

#include "audio/AudioSettings.h"
#include "third_party/imgui/imgui.h"

const AudioLabels kAudioLabelsRussian = {
    "Звук",
    "Мягкая панорама",
    "Звук сбоку слышен обоими ушами, дальним - тише (на 10 дБ, когда звук ровно сбоку), и плавно переходит из стороны в сторону. Выключено - как в оригинале: всё, что дальше 45 градусов от направления взгляда, звучит только в одном ухе",
    "Эффект Доплера",
    "Двигатели проезжающих машин звучат выше, пока машина приближается, и ниже, когда она удаляется. Выключено - как в оригинале: высота звука двигателя не меняется",
};

const AudioLabels kAudioLabelsEnglish = {
    "Sound",
    "Soft panning",
    "A sound from the side is heard by both ears, the far one quieter (10 dB when the sound is straight to the side), and moves smoothly from side to side. Off - as in the original: anything more than 45 degrees off the view direction plays in one ear only",
    "Doppler effect",
    "Engines of passing vehicles sound higher while the vehicle approaches and lower as it moves away. Off - as in the original: the engine pitch does not change",
};

const AudioLabels& GetAudioLabels(const DisplayLabels& display) {
    return &display == &kDisplayLabelsEnglish ? kAudioLabelsEnglish : kAudioLabelsRussian;
}

AudioValues ReadAudioValues() {
    AudioValues values;
    values.softPan = gAudioSettings.softPan;
    values.doppler = gAudioSettings.doppler;
    return values;
}

void ApplyAudioValues(const AudioValues& values) {
    gAudioSettings.softPan = values.softPan;
    gAudioSettings.doppler = values.doppler;
}

namespace {

// Флажок с подписью, которую рисует text: у текста флажка imgui тени нет
bool CheckboxRow(const char* id, bool& value, const char* label, const char* tip, float startX, void (*text)(const char*)) {
    ImGui::SetCursorPosX(startX);
    const bool changed = ImGui::Checkbox(id, &value);
    ItemTooltip(tip);
    ImGui::SameLine(0.0f, ImGui::GetStyle().ItemInnerSpacing.x);
    ImGui::AlignTextToFramePadding();
    text(label);
    ItemTooltip(tip);
    return changed;
}

} // namespace

bool DrawAudioOptions(const AudioLabels& labels, AudioValues& values, float width, void (*text)(const char*)) {
    (void)width;
    const float startX = ImGui::GetCursorPosX();
    bool changed       = false;
    changed |= CheckboxRow("##softPan", values.softPan, labels.mSoftPan, labels.mSoftPanTip, startX, text);
    changed |= CheckboxRow("##doppler", values.doppler, labels.mDoppler, labels.mDopplerTip, startX, text);
    return changed;
}
