#pragma once
#include "core/config/Section.h"

// Моды: группа mods файла config/settings.json
struct ModsSettings : config::Section<ModsSettings, config::Scope::User> {
    CONFIG_FIELD(bool, nativePlugins, false, {.label = "Нативные плагины модов", .tooltip = "Загружать библиотеки из папок plugins включённых модов при запуске. Плагин - программа с правами игры: включайте, только если доверяете автору мода. Выключено - работают только моды с данными. Действует со следующего запуска"})
};

extern ModsSettings& gModsSettings;
