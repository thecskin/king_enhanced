#pragma once
#include "core/common.h"

#include <string>
#include <vector>

// Предмет Мастерской Steam: папка с файлами игры по их путям от папки игры и описанием
// mod.cfg (формат издателя: строки "setf ~ключ значение", многострочное значение - в {}).
// Порядок нескольких предметов задают ~priority, ~exclusive и ~conflicts
struct WorkshopItem {
    static constexpr const char* kDescriptorName = "mod.cfg";

    std::string mTitle;   // UTF-8
    std::string mVersion; // UTF-8
    std::string mPreviewImage {"preview.png"};
    // Предметы идут от большего приоритета к меньшему; файл предмета, загруженного позже, побеждает
    int32 mPriority {};
    // Предметы после этого в порядке загрузки не включаются
    bool mExclusive {};
    // id предметов (номера Мастерской), с которыми этот не включается: из пары остаётся загруженный раньше
    std::vector<std::string> mConflicts;

    // Текст mod.cfg. Строки не с setf - комментарии; неизвестные ключи и неверные значения
    // пропускаются, поле остаётся по умолчанию, как у синхронизатора издателя
    void Parse(const std::string& text);
};
