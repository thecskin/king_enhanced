# Пример нативного плагина KE: библиотека для папки мода plugins/<платформа>/.
# cmake -S tools/modding/example_plugin -B build-plugin && cmake --build build-plugin
# Windows: -A Win32 - для plugins/windows-x86 (king.exe), -A x64 - для plugins/windows-x64 (king64.exe)
cmake_minimum_required(VERSION 3.16)
project(ke_example_plugin C)

add_library(example_plugin MODULE example_plugin.c)
target_include_directories(example_plugin PRIVATE ${CMAKE_CURRENT_LIST_DIR}/../../../src/modding/include)
set_target_properties(example_plugin PROPERTIES PREFIX "" C_STANDARD 99 C_STANDARD_REQUIRED ON C_VISIBILITY_PRESET hidden)
if(APPLE)
    set_target_properties(example_plugin PROPERTIES SUFFIX ".dylib")
endif()
