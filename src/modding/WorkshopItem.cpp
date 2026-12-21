#include "modding/WorkshopItem.h"

#include <cstdlib>
#include <sstream>
#include <string_view>

namespace {

const std::string_view kSpaces = " \t\r";

std::string_view Trim(std::string_view text) {
    const size_t begin = text.find_first_not_of(kSpaces);
    if (begin == std::string_view::npos) {
        return {};
    }
    return text.substr(begin, text.find_last_not_of(kSpaces) - begin + 1);
}

} // namespace

void WorkshopItem::Parse(const std::string& text) {
    // Метка UTF-8 в начале файла - не часть первой строки
    std::istringstream lines(text.rfind("\xEF\xBB\xBF", 0) == 0 ? text.substr(3) : text);
    std::string line;
    while (std::getline(lines, line)) {
        const std::string_view directive = Trim(line);
        if (directive.rfind("setf", 0) != 0 || directive.size() < 5 || kSpaces.find(directive[4]) == std::string_view::npos) {
            continue;
        }
        const std::string_view rest = Trim(directive.substr(4));
        if (rest.empty() || rest.front() != '~') {
            continue;
        }
        const std::string_view name = rest.substr(1);
        const size_t keyEnd         = name.find_first_of(kSpaces);
        const std::string_view key  = name.substr(0, keyEnd);
        std::string value(keyEnd == std::string_view::npos ? std::string_view() : Trim(name.substr(keyEnd)));
        // Значение в {} может занимать несколько строк: до строки с закрывающей скобкой
        if (!value.empty() && value.front() == '{') {
            while (value.find('}') == std::string::npos && std::getline(lines, line)) {
                value += "\n" + line;
            }
            const size_t close = value.rfind('}');
            value              = std::string(Trim(std::string_view(value).substr(1, close == std::string::npos ? std::string::npos : close - 1)));
        }
        if (key == "title") {
            mTitle = value;
        } else if (key == "version") {
            mVersion = value;
        } else if (key == "preview_image" && !value.empty()) {
            mPreviewImage = value;
        } else if (key == "priority") {
            char* end           = nullptr;
            const long priority = std::strtol(value.c_str(), &end, 10);
            if (end != value.c_str() && *end == '\0') {
                mPriority = static_cast<int32>(priority);
            }
        } else if (key == "exclusive") {
            mExclusive = value == "1" || value == "true";
        } else if (key == "conflicts") {
            std::istringstream ids(value);
            for (std::string id; ids >> id;) {
                mConflicts.push_back(id);
            }
        }
    }
}
