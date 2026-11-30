# Сторонние компоненты

Все библиотеки лежат в `src/third_party` вместе с текстами своих лицензий и собираются вместе с проектом.

| Компонент | Версия | Лицензия | Текст лицензии |
|---|---|---|---|
| [SDL3](https://libsdl.org) | 3.4.18 | zlib | `src/third_party/SDL3/LICENSE.txt` |
| [FreeType](https://freetype.org) | 2.14.3 | FreeType License (FTL) | `src/third_party/freetype/LICENSE.TXT`, `src/third_party/freetype/docs/FTL.TXT` |
| [ENet](http://enet.bespin.org) | 1.3.18 | MIT | `src/third_party/enet/LICENSE` |
| [Dear ImGui](https://github.com/ocornut/imgui) | 1.91.8 | MIT | `src/third_party/imgui/LICENSE.txt` |
| [miniaudio](https://miniaud.io) | 0.11.25 | Public Domain или MIT-0 | `src/third_party/miniaudio/LICENSE` |
| [nlohmann/json](https://github.com/nlohmann/json) | 3.11.3 | MIT | `src/third_party/nlohmann/LICENSE.MIT` |
| [SimpleIni](https://github.com/brofield/simpleini) | - | MIT | `src/third_party/simpleini/LICENCE.txt` |
| [FFmpeg](https://ffmpeg.org) (libavcodec, libavutil) | 7.1.1 | LGPL 2.1 или новее | https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html |
| [Noto Sans](https://notofonts.github.io) | - | SIL Open Font License 1.1 | `src/third_party/fonts/OFL.txt` |

FFmpeg в репозиторий не входит и в exe не вшит: игра берёт из него заголовки при сборке и во время работы загружает отдельную динамическую библиотеку (`avcodec-61.dll` и `avutil-59.dll` на Windows, `libavcodec.so.61` на Linux), чтобы распаковывать ролики Indeo 5 и Cinepak. Сборка собирается без GPL и nonfree (`tools/ffmpeg/build.sh`: только распаковщики `indeo5` и `cinepak`); исходный код FFmpeg 7.1.1 - https://ffmpeg.org/releases/ffmpeg-7.1.1.tar.xz. Заменить библиотеку своей сборкой той же старшей версии можно, подменив файл рядом с exe. Файлы библиотеки поставляются с текстом LGPL 2.1.

FreeType используется под лицензией FTL:

> Portions of this software are copyright © The FreeType Project (www.freetype.org). All rights reserved.

Сборка для Android включает Java-классы SDL3 (`android/app/src/main/java/org/libsdl`, лицензия zlib) и Gradle Wrapper (Apache License 2.0).

Инструменты сборки шейдеров (Slang, SPIRV-Cross, fxc) в репозиторий не входят; их лицензии на сгенерированные шейдеры не распространяются.
