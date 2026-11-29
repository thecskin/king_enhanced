#include "ui/AudioOptions.h"

#include "audio/AudioSettings.h"
#include "third_party/imgui/imgui.h"

#include <algorithm>

const AudioLabels kAudioLabelsRussian = {
    "Звук",
    "Мягкая панорама",
    "Звук сбоку слышен обоими ушами, дальним - тише (на 10 дБ, когда звук ровно сбоку), и плавно переходит из стороны в сторону. Выключено - как в оригинале: всё, что дальше 45 градусов от направления взгляда, звучит только в одном ухе",
    "Эффект Доплера",
    "Двигатели проезжающих машин звучат выше, пока машина приближается, и ниже, когда она удаляется. Выключено - как в оригинале: высота звука двигателя не меняется",
    "Сирена у каждой полицейской машины",
    "Каждая полицейская машина с включённой сиреной слышна со своего места. Выключено - как в оригинале: у машин одной модели одна сирена на всех, и слышна только та машина, что нарисована последней",
    "Эхо в тоннелях и на улицах",
    "В тоннеле двигатель, гудок и удары звучат с долгим эхом, на улице между домами, в выемке и под мостом - с коротким. Голоса по рации, звуки кабины и погоды эха не дают. Выключено - как в оригинале: звук везде одинаковый",
    "Затихание сирены, с",
    "За сколько секунд затихает сирена, когда полицейская машина её выключает или пропадает из виду. 0 - как в оригинале: сирена обрывается сразу",
    "Гроза, дождь, ветер, море",
    "Доля громкости грома, дождя, ветра и прибоя: 0.5 - вдвое тише (на 6 дБ), двигатели в грозу и у моря слышны. 1 - как в оригинале: гром и прибой заглушают всё",
    "Как в оригинале",
};

const AudioLabels kAudioLabelsEnglish = {
    "Sound",
    "Soft panning",
    "A sound from the side is heard by both ears, the far one quieter (10 dB when the sound is straight to the side), and moves smoothly from side to side. Off - as in the original: anything more than 45 degrees off the view direction plays in one ear only",
    "Doppler effect",
    "Engines of passing vehicles sound higher while the vehicle approaches and lower as it moves away. Off - as in the original: the engine pitch does not change",
    "A siren for every police car",
    "Every police car with its siren on is heard from where it is. Off - as in the original: cars of one model share one siren, and only the car drawn last is heard",
    "Echo in tunnels and streets",
    "In a tunnel the engine, horn and crashes ring with a long echo; between houses, in a cutting and under a bridge with a short one. Radio voices, cab and weather sounds have no echo. Off - as in the original: everything sounds the same everywhere",
    "Siren fade, s",
    "How many seconds a siren takes to die away when the police car switches it off or drops out of view. 0 - as in the original: the siren stops at once",
    "Storm, rain, wind, sea",
    "Share of the thunder, rain, wind and surf volume: 0.5 - half as loud (6 dB), engines can be heard in a storm and by the sea. 1 - as in the original: thunder and surf drown everything",
    "As in the original",
};

const AudioLabels& GetAudioLabels(const DisplayLabels& display) {
    return &display == &kDisplayLabelsEnglish ? kAudioLabelsEnglish : kAudioLabelsRussian;
}

AudioValues ReadAudioValues() {
    AudioValues values;
    values.softPan     = gAudioSettings.softPan;
    values.doppler     = gAudioSettings.doppler;
    values.ambience    = gAudioSettings.ambience;
    values.sirenPerCar = gAudioSettings.sirenPerCar;
    values.sirenFade   = gAudioSettings.sirenFade;
    values.reverb      = gAudioSettings.reverb;
    return values;
}

void ApplyAudioValues(const AudioValues& values) {
    gAudioSettings.softPan     = values.softPan;
    gAudioSettings.doppler     = values.doppler;
    gAudioSettings.ambience    = values.ambience;
    gAudioSettings.sirenPerCar = values.sirenPerCar;
    gAudioSettings.sirenFade   = values.sirenFade;
    gAudioSettings.reverb      = values.reverb;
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
    const float startX     = ImGui::GetCursorPosX();
    const float labelWidth = std::max(ImGui::CalcTextSize(labels.mAmbience).x, ImGui::CalcTextSize(labels.mSirenFade).x);
    const float fieldX     = startX + labelWidth + ImGui::GetStyle().ItemSpacing.x * 2.0f;
    const float fieldWidth = std::max(startX + width - fieldX, ImGui::GetFontSize() * 4.0f);
    bool changed           = false;
    changed |= CheckboxRow("##softPan", values.softPan, labels.mSoftPan, labels.mSoftPanTip, startX, text);
    changed |= CheckboxRow("##doppler", values.doppler, labels.mDoppler, labels.mDopplerTip, startX, text);
    changed |= CheckboxRow("##sirenPerCar", values.sirenPerCar, labels.mSirenPerCar, labels.mSirenPerCarTip, startX, text);
    changed |= CheckboxRow("##reverb", values.reverb, labels.mReverb, labels.mReverbTip, startX, text);
    ImGui::Spacing();
    float sirenFade = static_cast<float>(values.sirenFade);
    ImGui::SetCursorPosX(startX);
    ImGui::AlignTextToFramePadding();
    text(labels.mSirenFade);
    ItemTooltip(labels.mSirenFadeTip);
    ImGui::SameLine(fieldX);
    ImGui::SetNextItemWidth(fieldWidth);
    if (ImGui::SliderFloat("##sirenFade", &sirenFade, 0.0f, static_cast<float>(AudioSettings::kMaxSirenFade), "%.1f", ImGuiSliderFlags_AlwaysClamp)) {
        values.sirenFade = sirenFade;
        changed          = true;
    }
    ItemTooltip(labels.mSirenFadeTip);
    float ambience = static_cast<float>(values.ambience);
    ImGui::SetCursorPosX(startX);
    ImGui::AlignTextToFramePadding();
    text(labels.mAmbience);
    ItemTooltip(labels.mAmbienceTip);
    ImGui::SameLine(fieldX);
    ImGui::SetNextItemWidth(fieldWidth);
    if (ImGui::SliderFloat("##ambience", &ambience, 0.0f, 1.0f, "%.2f", ImGuiSliderFlags_AlwaysClamp)) {
        values.ambience = ambience;
        changed         = true;
    }
    ItemTooltip(labels.mAmbienceTip);
    ImGui::SetCursorPosX(fieldX);
    if (ImGui::Button(labels.mOriginalValue)) {
        values.ambience = AudioSettings::kOriginalAmbience;
        changed         = true;
    }
    return changed;
}
