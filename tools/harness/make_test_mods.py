"""Тестовые моды для проверки каталога mods: собираются из файлов игры игрока.

  make_test_mods.py make <папка игры> <папка mods> [--moduleloader]
  make_test_mods.py check <папка прогона> [--in-game] [--moduleloader]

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
  module-loader  - с --moduleloader: data/ModuleLoader.ini (список KoTR_ModuleLoader, пути от
                   папки игры): ресурс - копия COMMON\\esc16.RES как mlesc16.res, [INCLUDE] -
                   список со звуком mlTestSound и ссылкой обратно на ModuleLoader.ini (круг);
                   datapack/extra.lst - список ResourceLoader в папке с именем на "data"
и mods/loadorder.json: original-menu, затем invert-menu (побеждает последний - фон
инвертирован). Файлы игры не меняются.
"""

import argparse
import array
import math
import importlib.util
import json
import pathlib
import shutil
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
MODULE_LOADER_IN_GAME = "Mods: из списков *.lst - модулей 1, ресурсов 2, звуков 3"
MODULE_LOADER_LINES = [
    ("Mods: ModuleLoader.ini - модулей 0, ресурсов 1, звуков 1", True),
    # Список в data/ - не список ResourceLoader; datapack/ - обычная папка, её список читается
    ("data\\mlmod\\sounds.lst - список в data/ не читается как список KoTR_ResourceLoader", True),
    ("Mods: module-loader\\datapack\\extra.lst - модулей 0, ресурсов 0, звуков 1", True),
]


def write_module_loader_mod(mods, game_dir):
    """Файлы мода - в data/: пути ModuleLoader считаются от папки игры"""
    root = mods / "module-loader"
    if root.exists():
        shutil.rmtree(root)
    data = root / "data" / "mlmod"
    data.mkdir(parents=True)
    shutil.copyfile(find_file(find_file(game_dir, "COMMON"), "esc16.RES"), data / "mlesc16.res")
    test_wav(data / "mltone.wav")
    write_list(root / "data" / "ModuleLoader.ini",
               "[COMMON]\nDisplayConsole = off\n\n[RESOURCE_1]\npath = mlmod\\\\\nname = mlesc\n\n"
               "[INCLUDE]\nlist_1 = mlmod\\\\sounds.lst\n")
    datapack = root / "datapack"
    datapack.mkdir()
    test_wav(datapack / "extra.wav")
    write_list(datapack / "extra.lst", "[SOUND_1]\npath = extra.wav\nname = mlExtraSound\n")
    write_list(data / "sounds.lst",
               "[SOUND_1]\npath = mlmod\\\\mltone.wav\nname = mlTestSound\n\n[INCLUDE]\nlist_1 = ModuleLoader.ini\n")


def check(run_dir, in_game, module_loader=False):
    log = (run_dir / "king_debug.log").read_text(encoding="utf-8", errors="replace")
    in_game_line = MODULE_LOADER_IN_GAME if module_loader else IN_GAME_EXPECTED
    expected = EXPECTED + ([(in_game_line, True)] if in_game else []) + (MODULE_LOADER_LINES if module_loader else [])
    failed = 0
    for text, present in expected:
        if (text in log) != present:
            failed += 1
            print(("НЕТ   " if present else "ЛИШНЕЕ ") + text)
    print(f"проверено строк: {len(expected)}, не совпало: {failed}")
    return failed == 0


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
    make_parser.add_argument("--moduleloader", action="store_true")
    check_parser = commands.add_parser("check")
    check_parser.add_argument("run_dir", type=pathlib.Path)
    check_parser.add_argument("--in-game", action="store_true")
    check_parser.add_argument("--moduleloader", action="store_true")
    args = parser.parse_args()
    if args.command == "make":
        make(args.game_dir, args.mods_dir)
        if args.moduleloader:
            write_module_loader_mod(args.mods_dir, args.game_dir)
    elif not check(args.run_dir, args.in_game, args.moduleloader):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
