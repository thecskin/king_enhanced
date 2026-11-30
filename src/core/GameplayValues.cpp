#include "core/GameplayValues.h"

#include <type_traits>

GameplayValues GameplayValues::Current() {
    GameplayValues values;
    values.ForEach([](auto& copy, auto& live) { std::decay_t<decltype(copy)>::CopyFields(copy, live); });
    return values;
}

void GameplayValues::Apply() const {
    ForEach([](auto& copy, auto& live) { std::decay_t<decltype(copy)>::CopyFields(live, copy); });
}
