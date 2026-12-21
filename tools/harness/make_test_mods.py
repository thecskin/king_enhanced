"""Тестовые моды для проверки каталога mods: собираются из файлов игры игрока.

  make_test_mods.py make <папка игры> <папка mods>
  make_test_mods.py check <папка прогона> [--in-game]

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
  9000000001..7  - предметы Мастерской Steam (файлы прямо в папке, mod.cfg): 1 (~priority 5)
                   записан в loadorder.json, новый 6 (10) встаёт перед ним, новый 2 (-1) - после
                   и перекрывает WSTEST.TXT; ASI-плагин 6 не накладывается; 3 конфликтует с 1
                   (~conflicts), 5 грузится после исключительного 4 (~exclusive), у 7 mod.cfg не
                   читается - все три не включаются
  needs-item     - requires предмета 3: не включается
и в <папка игры>/steamapps/workshop/content/4487840 - предмет 9000000008 (подписка Steam в раскладке
steamcmd: игра берёт её сама не на Windows)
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


def write_workshop_item(mods, item_id, files, priority, exclusive=False, conflicts=()):
    """Предмет Мастерской Steam как его кладёт steamcmd: файлы игры прямо в папке, mod.cfg, картинка, .workshop_id"""
    root = mods / item_id
    if root.exists():
        shutil.rmtree(root)
    root.mkdir(parents=True)
    for relative, content in files.items():
        (root / relative).parent.mkdir(parents=True, exist_ok=True)
        (root / relative).write_bytes(content)
    (root / "preview.png").write_bytes(b"not a game file")
    (root / ".workshop_id").write_text(item_id, encoding="utf-8")
    cfg = [f"# harness {item_id}", f"setf ~title Мастерская {item_id}", "setf ~description {", "строка", "}",
           "setf ~version 1.0", f"setf ~priority {priority}", f"setf ~exclusive {1 if exclusive else 0}",
           "setf ~conflicts {" + " ".join(conflicts) + "}"]
    (root / "mod.cfg").write_text("\n".join(cfg) + "\n", encoding="utf-8")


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
    # Предметы Мастерской: новые моды встают по ~priority, меньший грузится позже и побеждает
    # 1 уже в loadorder.json, новый 6 (приоритет 10) встаёт перед ним, новый 2 (-1) - после
    ("Mods: WSTEST.TXT - из 9000000002, перекрывает 9000000006, 9000000001", True),
    ("Mods: 9000000002 1.0 - файлов в data: 1", True),
    ("Mods: пропущен 9000000006\\plugins\\x.asi: код для king.exe оригинала не запускается", True),
    # Выключенный правилом предмет выключает и мод, которому он нужен
    ("Mods: needs-item не включён: нет включённого мода 9000000003", True),
    ("Mods: 9000000003 не включён: конфликтует с 9000000001 (~conflicts)", True),
    ("Mods: 9000000005 не включён: грузится после 9000000004 с ~exclusive", True),
] + ([
    ("Mods: 9000000007 не включён: mod.cfg не читается", True),
    ("Mods: подписка Steam (steamapps\\workshop\\content\\4487840) - предметов 1", True),
    ("Mods: 9000000008 1.0 - файлов в data: 1", True),
] if sys.platform != "win32" else [])
IN_GAME_EXPECTED = "Mods: из списков *.lst - модулей 1, ресурсов 1, звуков 1"


def check(run_dir, in_game):
    log = (run_dir / "king_debug.log").read_text(encoding="utf-8", errors="replace")
    expected = EXPECTED + ([(IN_GAME_EXPECTED, True)] if in_game else [])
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
    write_workshop_item(mods_dir, "9000000001", {"WSTEST.TXT": b"high"}, 5)
    write_workshop_item(mods_dir, "9000000002", {"WSTEST.TXT": b"low"}, -1)
    write_workshop_item(mods_dir, "9000000003", {"WSCONFLICT.TXT": b"x"}, 3, conflicts=("9000000001",))
    write_workshop_item(mods_dir, "9000000004", {"WSEXCL.TXT": b"x"}, -100, exclusive=True)
    write_workshop_item(mods_dir, "9000000005", {"WSAFTER.TXT": b"x"}, -200)
    write_workshop_item(mods_dir, "9000000006", {"WSTEST.TXT": b"top", "plugins/x.asi": b"MZ"}, 10)
    write_workshop_item(mods_dir, "9000000007", {}, 0)
    # Без права на чтение; на Windows chmod чтение не запрещает - там строки проверки нет
    (mods_dir / "9000000007" / "mod.cfg").chmod(0)
    write_mod(mods_dir, "needs-item", "Нужен предмет 3", {}, requires=["9000000003"])
    # Подписка Steam в раскладке steamcmd: игра берёт её сама не на Windows
    write_workshop_item(game_dir / "steamapps" / "workshop" / "content" / "4487840", "9000000008", {"WSSTEAM.TXT": b"x"}, 0)
    junk = mods_dir / "__MACOSX"
    junk.mkdir(exist_ok=True)
    (junk / "._x").write_bytes(b"x")
    order = {"mods": [{"id": "original-menu", "enabled": True}, {"id": "invert-menu", "enabled": True}, {"id": "player-state", "enabled": True},
                      {"id": "legacy-list", "enabled": True}, {"id": "9000000001", "enabled": True}]}
    (mods_dir / "loadorder.json").write_text(json.dumps(order, indent=4) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    make_parser = commands.add_parser("make")
    make_parser.add_argument("game_dir", type=pathlib.Path)
    make_parser.add_argument("mods_dir", type=pathlib.Path)
    check_parser = commands.add_parser("check")
    check_parser.add_argument("run_dir", type=pathlib.Path)
    check_parser.add_argument("--in-game", action="store_true")
    args = parser.parse_args()
    if args.command == "make":
        make(args.game_dir, args.mods_dir)
    elif not check(args.run_dir, args.in_game):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
