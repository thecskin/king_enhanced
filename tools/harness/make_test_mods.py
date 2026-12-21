"""Тестовые моды для проверки каталога mods: собираются из файлов игры игрока.

  make_test_mods.py make <папка игры> <папка mods> [--plugin <библиотека> [--plugin-platform <папка>]]
  make_test_mods.py check <папка прогона> [--in-game] [--plugin on|off [--exit]]

make кладёт моды в <папка mods>, check проверяет строки "Mods:" в king_debug.log прогона
с этими модами (--in-game - прогон дошёл до игры, списки *.lst загружены).

В <папка mods> появляются:
  invert-menu    - data/LOAD.RES, у фона главного меню (m\\back_main.txr) индексы цветов инвертированы
  original-menu  - data/LOAD.RES без изменений: конфликт с invert-menu по одному файлу
  player-state   - data/TRUCK.INI: состояние игрока, наложение его пропускает
  legacy-list    - список KoTR_ResourceLoader (list.lst): модуль - копия MTB\\tb под именем
                   modtb (имена блоков не совпадают с модулями одиночной игры), ресурс - копия
                   COMMON\\esc16.RES как modesc16.res, звук - сгенерированный WAV под новым
                   именем modTestSound
  needs-missing  - requires мода, которого нет: не включается
  cycle-a/b      - requires друг на друга: оба не включаются
  after-a/b      - loadAfter друг на друга: оба включаются, круг пишется в журнал
  future-api     - api 99: не включается
  bad-name       - data/Café.txt: имени нет в CP1251, файл пропускается
  __MACOSX       - служебная папка архиватора (файл "._x"): не мод
  legacy-list    - ещё broken.lst с записью на несуществующий модуль: запись пропускается
  native-example - с --plugin: собранный пример плагина (tools/modding/example_plugin) в
                   plugins/<платформа>/ и рядом not-a-library - файл с тем же расширением,
                   который не библиотека: первый загружается, второй нет
  native-bare    - с --plugin: тот же пример, у мода только папка plugins (без mod.json);
                   в порядке загрузки после native-example, его перехват TaskPager::Draw на
                   Windows получает отказ
и mods/loadorder.json: original-menu, затем invert-menu (побеждает последний - фон
инвертирован). Файлы игры не меняются.
"""

import argparse
import array
import math
import importlib.util
import json
import pathlib
import platform
import shutil
import sys
import wave

HERE = pathlib.Path(__file__).resolve().parent
TEXTURE_NAME = "m\\back_main.txr"


def load_res_texture():
    path = HERE.parent / "res_texture" / "res_texture.py"
    spec = importlib.util.spec_from_file_location("res_texture", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def find_file(directory, name):
    """Файл игры без учёта регистра"""
    for entry in directory.iterdir():
        if entry.name.lower() == name.lower():
            return entry
    raise FileNotFoundError(f"{name} не найден в {directory}")


def inverted_load_res(data, res_texture):
    out = bytearray(data)
    for texture in res_texture.parse_res(data):
        if texture.name.lower() != TEXTURE_NAME.lower():
            continue
        body = data[texture.body_pos:texture.body_pos + texture.size]
        info = res_texture.TextureInfo(body)
        if info.bits != 8:
            raise ValueError(f"{TEXTURE_NAME}: ожидались 8 бит на пиксель")
        # Цвета 8-битных текстур меню берутся из палитры модуля (PALETTEFILES), а не из
        # палитры текстуры: меняются сами индексы
        start = texture.body_pos + info.pixel_pos
        for i in range(start, start + info.width * info.height):
            out[i] = 255 - out[i]
        return bytes(out)
    raise ValueError(f"{TEXTURE_NAME} нет в LOAD.RES")


def test_wav(path):
    """0.2 с тона 440 Гц, 22050 Гц, 16 бит, моно"""
    rate = 22050
    samples = array.array("h", (int(8000 * math.sin(2 * math.pi * 440 * i / rate)) for i in range(rate // 5)))
    with wave.open(str(path), "wb") as out:
        out.setnchannels(1)
        out.setsampwidth(2)
        out.setframerate(rate)
        out.writeframes(samples.tobytes())


def write_legacy_mod(mods, game_dir):
    root = mods / "legacy-list"
    if root.exists():
        shutil.rmtree(root)
    (root / "res" / "snd").mkdir(parents=True)
    common = find_file(game_dir, "COMMON")
    truckball = find_file(game_dir, "MTB")
    shutil.copyfile(find_file(truckball, "tb.b3d"), root / "res" / "modtb.b3d")
    shutil.copyfile(find_file(truckball, "tb.res"), root / "res" / "modtb.res")
    shutil.copyfile(find_file(common, "esc16.RES"), root / "res" / "modesc16.res")
    test_wav(root / "res" / "snd" / "tone.wav")
    write_list(root / "list.lst",
               "[MODULE_1]\npath = res\\\\\nname = modtb\n\n"
               "[RESOURCE_1]\npath = res\\\\\nname = modesc\n\n"
               "[SOUND_1]\npath = res\\\\snd\\\\tone.wav\nname = modTestSound\n")
    write_list(root / "broken.lst", "[MODULE_1]\npath = res\\\\\nname = nosuchmodule\n")


def write_list(path, text):
    """Список в формате загрузчика: CP1251, CRLF"""
    with open(path, "w", encoding="cp1251", newline="\r\n") as out:
        out.write(text)


def write_mod(mods, mod_id, name, files, **manifest_keys):
    root = mods / mod_id
    if root.exists():
        shutil.rmtree(root)
    root.mkdir(parents=True)
    for relative, content in files.items():
        target = root / "data" / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
    manifest = {"name": name, "version": "1", "author": "harness", "api": 1, **manifest_keys}
    (root / "mod.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=4) + "\n", encoding="utf-8")


# Строки журнала, которые даёт прогон с этими модами: (подстрока, нужна ли она)
EXPECTED = [
    ("Mods: LOAD.RES - из invert-menu, перекрывает original-menu", True),
    ("Mods: пропущен player-state\\data\\TRUCK.INI: состояние игрока моды не заменяют", True),
    ("Mods: пропущен bad-name\\data\\Caf?.txt: имя не записывается в кодировке игры (CP1251)", True),
    ("Mods: needs-missing не включён: нет включённого мода no-such-mod", True),
    ("Mods: cycle-a не включён: круговая зависимость в requires: cycle-a, cycle-b", True),
    ("Mods: cycle-b не включён: круговая зависимость в requires: cycle-a, cycle-b", True),
    ("Mods: after-a - круг в loadAfter, мод встаёт по порядку игрока", True),
    ("Mods: after-b 1 - файлов в data: 0", True),
    ("Mods: future-api не включён: нужна версия описания 99, игра знает 1", True),
    ("Mods: legacy-list\\list.lst - модулей 1, ресурсов 1, звуков 1", True),
    # Разделители путей в этой строке - родные для платформы
    ("broken.lst: нет файла mods", True),
    ("nosuchmodule.b3d", True),
    ("__MACOSX", False),
]
IN_GAME_EXPECTED = "Mods: из списков *.lst - модулей 1, ресурсов 1, звуков 1"
# Кортеж - части одной строки журнала
PLUGIN_EXPECTED = [
    (("Mods: native-example/example_plugin", "example plugin loaded"), True),
    (("Mods: native-example/example_plugin", "find GameApp::ProcessFrame: found"), True),
    (("Mods: native-example/example_plugin", "find_original 0x42EC50: LoadEVehiclesFromScheme"), True),
    (("Mods: native-example/example_plugin", "find_original 0x696CC0: gTheGame"), True),
    (("Mods: native-example/example_plugin", "alias 0x6D207C: not found"), True),
    (("Mods: плагин ", "example_plugin", " загружен"), True),
    (("Mods: плагин ", "not-a-library", "не работает: библиотека не загрузилась"), True),
    # Мод из одной папки plugins, без mod.json
    (("Mods: native-bare/example_plugin", "example plugin loaded"), True),
] + ([
    # Перехват одной функции двумя плагинами: первым в порядке загрузки грузится native-example
    (("Mods: native-example/example_plugin", "hook TaskPager::Draw: ok"), True),
    (("Mods: native-bare/example_plugin", "функцию уже перехватил native-example/example_plugin"), True),
    (("Mods: native-bare/example_plugin", "hook TaskPager::Draw: taken"), True),
] if sys.platform == "win32" else [
    # Перехват есть только в сборках Windows
    (("Mods: native-example/example_plugin", "перехвата нет на этой платформе"), True),
    (("Mods: native-example/example_plugin", "hook TaskPager::Draw: unsupported"), True),
])
# Те же моды с настройками по умолчанию: плагины видны, но не загружены
PLUGIN_OFF_EXPECTED = [
    ("Mods: нативные плагины выключены в настройках - не загружено: 3", True),
    ("example plugin loaded", False),
]


def has_line(log_lines, text):
    parts = text if isinstance(text, tuple) else (text,)
    return any(all(part in line for part in parts) for line in log_lines)


def plugin_platform():
    """Папка plugins/<платформа> для игры, собранной под эту же систему"""
    machine = platform.machine().lower()
    arch = {"arm64": "arm64", "aarch64": "arm64", "x86_64": "x64", "amd64": "x64"}.get(machine, machine)
    system = {"darwin": "macos", "linux": "linux", "win32": "windows"}.get(sys.platform, sys.platform)
    return f"{system}-{arch}"


# Прогон plugin_exit.txt с плагином: игра, перезапуск (конец и новое начало), выход
PLUGIN_EXIT_SEQUENCE = ["game start", "game end", "game start", "game end", "shutdown"]


def check_plugin_sequence(log):
    lines = [line.rsplit(": ", 1)[-1] for line in log.splitlines() if "native-example/example_plugin" in line and line.rsplit(": ", 1)[-1] in PLUGIN_EXIT_SEQUENCE]
    if lines != PLUGIN_EXIT_SEQUENCE:
        print("НЕТ   порядок событий плагина " + " -> ".join(PLUGIN_EXIT_SEQUENCE) + ", в журнале: " + " -> ".join(lines))
        return False
    return True


def check(run_dir, in_game, plugin, exited=False):
    log = (run_dir / "king_debug.log").read_text(encoding="utf-8", errors="replace")
    expected = EXPECTED + ([(IN_GAME_EXPECTED, True)] if in_game else []) + ({"on": PLUGIN_EXPECTED, "off": PLUGIN_OFF_EXPECTED}.get(plugin, []))
    failed = 0
    log_lines = log.splitlines()
    for text, present in expected:
        if has_line(log_lines, text) != present:
            failed += 1
            print(("НЕТ   " if present else "ЛИШНЕЕ ") + (" ... ".join(text) if isinstance(text, tuple) else text))
    if plugin and exited:
        failed += 0 if check_plugin_sequence(log) else 1
        expected = expected + [("порядок событий плагина", True)]
    print(f"проверено строк: {len(expected)}, не совпало: {failed}")
    return failed == 0


def make_plugin_mod(mods_dir, library, platform_dir):
    write_mod(mods_dir, "native-example", "Пример нативного плагина", {})
    target = mods_dir / "native-example" / "plugins" / platform_dir
    target.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(library, target / library.name)
    (target / ("not-a-library" + library.suffix)).write_bytes(b"not a library")
    bare = mods_dir / "native-bare"
    if bare.exists():
        shutil.rmtree(bare)
    (bare / "plugins" / platform_dir).mkdir(parents=True)
    shutil.copyfile(library, bare / "plugins" / platform_dir / library.name)
    # Порядок задан явно: оба плагина перехватывают одну функцию, перехват достаётся первому
    order_file = mods_dir / "loadorder.json"
    order = json.loads(order_file.read_text(encoding="utf-8"))
    order["mods"] += [{"id": "native-example", "enabled": True}, {"id": "native-bare", "enabled": True}]
    order_file.write_text(json.dumps(order, indent=4) + "\n", encoding="utf-8")


def make(game_dir, mods_dir):
    res_texture = load_res_texture()
    load_res = find_file(game_dir, "LOAD.RES").read_bytes()
    truck_ini = find_file(game_dir, "TRUCK.INI").read_bytes()

    mods_dir.mkdir(parents=True, exist_ok=True)
    write_mod(mods_dir, "invert-menu", "Инвертированный фон меню", {"LOAD.RES": inverted_load_res(load_res, res_texture)})
    write_mod(mods_dir, "original-menu", "Исходный фон меню", {"LOAD.RES": load_res})
    write_mod(mods_dir, "player-state", "Чужой truck.ini", {"TRUCK.INI": truck_ini})
    write_legacy_mod(mods_dir, game_dir)
    write_mod(mods_dir, "needs-missing", "Без нужного мода", {}, requires=["no-such-mod"])
    write_mod(mods_dir, "cycle-a", "Круг requires A", {}, requires=["cycle-b"])
    write_mod(mods_dir, "cycle-b", "Круг requires B", {}, requires=["cycle-a"])
    write_mod(mods_dir, "after-a", "Круг loadAfter A", {}, loadAfter=["after-b"])
    write_mod(mods_dir, "after-b", "Круг loadAfter B", {}, loadAfter=["after-a"])
    write_mod(mods_dir, "future-api", "Мод для новой игры", {}, api=99)
    write_mod(mods_dir, "bad-name", "Имя вне CP1251", {"Café.txt": b"x"})
    junk = mods_dir / "__MACOSX"
    junk.mkdir(exist_ok=True)
    (junk / "._x").write_bytes(b"x")
    order = {"mods": [{"id": "original-menu", "enabled": True}, {"id": "invert-menu", "enabled": True}, {"id": "player-state", "enabled": True},
                      {"id": "legacy-list", "enabled": True}]}
    (mods_dir / "loadorder.json").write_text(json.dumps(order, indent=4) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    make_parser = commands.add_parser("make")
    make_parser.add_argument("game_dir", type=pathlib.Path)
    make_parser.add_argument("mods_dir", type=pathlib.Path)
    make_parser.add_argument("--plugin", type=pathlib.Path, help="собранный пример плагина")
    make_parser.add_argument("--plugin-platform", default=plugin_platform(), help="папка в plugins/ (по умолчанию - эта система)")
    check_parser = commands.add_parser("check")
    check_parser.add_argument("run_dir", type=pathlib.Path)
    check_parser.add_argument("--in-game", action="store_true")
    check_parser.add_argument("--plugin", choices=("on", "off"), help="прогон с модами --plugin: плагины включены или по умолчанию")
    check_parser.add_argument("--exit", action="store_true", help="прогон plugin_exit.txt: порядок событий плагина")
    args = parser.parse_args()
    if args.command == "make":
        make(args.game_dir, args.mods_dir)
        if args.plugin:
            make_plugin_mod(args.mods_dir, args.plugin, args.plugin_platform)
    elif not check(args.run_dir, args.in_game, args.plugin, args.exit):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
