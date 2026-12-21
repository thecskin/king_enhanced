"""Копия машины игры под новым префиксом - заготовка мода новой машины.

  clone_truck.py <папка игры> <префикс машины> <новый префикс> <папка мода>

Из COMMON\\TRUCKS.B3D берутся блоки верхнего уровня этой машины (имя начинается с
префикса, и он - самый длинный из префиксов техники, подходящих к имени: "Zil" не забирает
блоки "ZilR"), из COMMON\\TRUCKS.OVL - её кластеры "<префикс>N_car_cl". В именах блоков и в
ссылках внутри них (поля имён по 32 байта, в том числе "refer_...") префикс заменяется
новым. Материалы и текстуры остаются общими: в модуль идут список материалов TRUCKS.B3D
целиком и копия TRUCKS.RES, в которых каждый материал и каждая текстура получают метку
копии в начале имени: материалы и текстуры регистрируются по имени, и с теми же именами
копия перекрыла бы их у машин игры. Кабина копируется так же из
COMMON\\CABINES.B3D/.RES/.OVL по префиксу кабины исходной машины.

В <папка мода> появляются res\\<новый>.b3d, .res, .ovl, список list.lst (формат
KoTR_ResourceLoader), vehicles\\<новый>.tch - секция техники "base = <префикс>": запись
исходной машины под новым префиксом, vehicles\\evehicles.sch и vehicles\\vd.sch - записи
реестра техники исходной машины (по окраскам) с новыми scheme-именами и отображаемое имя
(--name, иначе новый префикс). Файлы .sch пишутся текстом, без шифрования.
"""

import argparse
import re
import pathlib
import struct
import sys
import zlib

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "b3d_tool"))
import b3d  # noqa: E402

sys.path.insert(0, str(HERE.parent / "sch_tool"))
import sch_decrypt  # noqa: E402

NAME_SIZE = 32
# TechData: префикс ресурсов машины (0x8FE) и префикс её кабины (0x912), по 20 байт
TECH_PREFIX_OFFSET = 0x8FE
TECH_CAB_PREFIX_OFFSET = 0x912
TECH_PREFIX_SIZE = 0x912 - 0x8FE
REFER = b"refer_"


def find_file(directory, name):
    for entry in directory.iterdir():
        if entry.name.lower() == name.lower():
            return entry
    raise FileNotFoundError(f"{name} не найден в {directory}")


def tech_prefixes(vehicle_tech, offset=TECH_PREFIX_OFFSET):
    """Префиксы ресурсов (или кабин) всех записей кэша vehicle.tech"""
    data = vehicle_tech.read_bytes()
    (path_len,) = struct.unpack_from("<I", data, 0)
    pos = 4 + path_len + 4
    stride, count = struct.unpack_from("<ii", data, pos)
    pos += 8 + 4 * 7
    prefixes = []
    for i in range(count):
        record = data[pos + i * stride:pos + (i + 1) * stride]
        raw = record[offset:offset + TECH_PREFIX_SIZE]
        prefixes.append(raw.split(b"\0")[0])
    return prefixes


# Имена, которые игра собирает с текстом перед префиксом: "hit_%s" - модель коллизии
# машины (VehicleNodes). Остальные имена машины начинаются с префикса
LEADS = (b"hit_",)


def split_lead(name):
    for lead in LEADS:
        if name.startswith(lead):
            return lead, name[len(lead):]
    return b"", name


def owner(name, prefixes):
    """Самый длинный префикс техники, с которого начинается имя (после "hit_")"""
    best = b""
    _, rest = split_lead(name)
    for prefix in prefixes:
        if rest.startswith(prefix) and len(prefix) > len(best):
            best = prefix
    return best


def top_level_blocks(data):
    """(имя, начало, конец) блоков верхнего уровня; начало - после 333, конец - перед 555"""
    r = b3d.Reader(data)
    r.skip(4)
    r.i()
    r.i()
    r.i()
    block_offset = r.i()
    r.p = 4 * block_offset
    r.expect(b3d.SECTION_BEGIN)
    blocks = []
    while True:
        marker = r.i()
        while marker == b3d.LIST_END:
            marker = r.i()
        if marker == b3d.SECTION_END:
            return blocks
        if marker != b3d.BLOCK_BEGIN:
            raise b3d.B3dError("неожиданный маркер %d на 0x%X" % (marker, r.p - 4))
        start = r.p
        name = data[start:start + NAME_SIZE].split(b"\0")[0]
        kind = struct.unpack_from("<i", data, start + NAME_SIZE)[0]
        if kind == 0:
            r.p = start + NAME_SIZE + 4 + 0x2C
        elif kind == 1:
            r.p = start + NAME_SIZE + 4 + 2 * NAME_SIZE
        else:
            r.p = start
            b3d._block(r)
        end = r.p
        r.expect(b3d.BLOCK_END)
        blocks.append((name, start, end))


TEXT_BYTES = set(b"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")


def name_at(data, pos):
    """Имя в поле по pos: текст до нуля внутри 32 байт, и слово перед полем - не текст (иначе
    pos - середина другого имени: "hit_Kenworth" по границе 4 даёт "Kenworth"). Хвост поля
    после нуля в файлах бывает и не нулевым. None - здесь не поле имени. Ищутся только
    имена известных блоков и материалов, поэтому случайное совпадение данных с именем на
    деле не встречается"""
    field = data[pos:pos + NAME_SIZE]
    end = field.find(b"\0")
    if end <= 0:
        return None
    if pos >= 4 and all(byte in TEXT_BYTES for byte in data[pos - 4:pos]):
        return None
    return bytes(field[:end])


FILE_SECTIONS = {b"TEXTUREFILES", b"MASKFILES", b"SOUNDFILES", b"PALETTEFILES", b"BACKFILES"}
LINE_SECTIONS = {b"COLORS", b"EFFECTS", b"SOUNDS", b"MATERIALS"}


def clone_tag(new_prefix):
    """Короткая метка копии для имён материалов и текстур (имена материалов в .b3d - до 31 символа)"""
    return b"~" + ("%04x" % (zlib.crc32(new_prefix) & 0xFFFF)).encode()


def tag_texture(name, tag):
    """txr\\T2000_kab.txr -> txr\\~1a2bT2000_kab.txr"""
    folder, sep, base = name.rpartition(b"\\")
    return folder + sep + tag + base


def rewrite_res(data, tag):
    """Копия .res: первое слово строк MATERIALS и TEXTUREFILES с меткой, остальное как есть"""
    out = bytearray()
    pos = 0
    while pos < len(data):
        end = data.index(b"\0", pos)
        header = data[pos:end]
        out += header + b"\0"
        pos = end + 1
        words = header.split()
        if not words:
            continue
        key, count = words[0], int(words[1]) if len(words) > 1 else 0
        if key not in FILE_SECTIONS and key not in LINE_SECTIONS:
            raise ValueError(f"неизвестный ключ {key!r} в .res на 0x{pos:X}")
        done = 0
        while done < count:
            end = data.index(b"\0", pos)
            line = data[pos:end]
            pos = end + 1
            if line.split():
                first = line.split()[0]
                if key == b"MATERIALS":
                    line = tag + line
                elif key == b"TEXTUREFILES":
                    line = tag_texture(first, tag) + line[len(first):]
                done += 1
            out += line + b"\0"
            if key in FILE_SECTIONS and (key != b"SOUNDFILES" or line.split()):
                (size,) = struct.unpack_from("<i", data, pos)
                out += data[pos:pos + 4 + size]
                pos += 4 + size
    return bytes(out)


def tag_materials(materials, tag):
    """Секция материалов .b3d (int count + имена по 32 байта) с меткой в начале имён"""
    (count,) = struct.unpack_from("<i", materials, 0)
    out = bytearray(materials[:4])
    for i in range(count):
        name = materials[4 + i * NAME_SIZE:4 + (i + 1) * NAME_SIZE].split(b"\0")[0]
        tagged = tag + name
        if len(tagged) >= NAME_SIZE:
            raise ValueError(f"материал {tagged!r} длиннее {NAME_SIZE - 1} символов")
        out += tagged.ljust(NAME_SIZE, b"\0")
    return bytes(out) + materials[4 + count * NAME_SIZE:]


def subtree_names(data, start):
    """Имена блока верхнего уровня и всех вложенных блоков"""
    if struct.unpack_from("<i", data, start + NAME_SIZE)[0] in (0, 1):
        return [data[start:start + NAME_SIZE].split(b"\0")[0]]
    r = b3d.Reader(data)
    r.p = start
    return [node.name.encode("cp1251") for path in b3d._block(r).walk() for node in path[-1:]]


def rename_fields(block, mapping):
    """Поля имён (32 байта по границе 4) с именем из mapping - имена блоков копии и ссылки на
    них, в том числе "refer_..." - получают новое имя. Ссылки на остальные блоки (кабина
    исходной машины, общие части TRUCKS.B3D) остаются: их модули загружены
    всегда. Возврат - число замен"""
    out = bytearray(block)
    count = 0
    for pos in range(0, len(out) - NAME_SIZE + 1, 4):
        text = name_at(out, pos)
        if text is None:
            continue
        head = REFER if text.startswith(REFER) else b""
        renamed = mapping.get(text[len(head):])
        if renamed is None:
            continue
        renamed = head + renamed
        if len(renamed) >= NAME_SIZE:
            raise ValueError(f"имя {renamed!r} длиннее {NAME_SIZE - 1} символов")
        out[pos:pos + NAME_SIZE] = renamed.ljust(NAME_SIZE, b"\0")
        count += 1
    return bytes(out), count


def res_material_textures(data):
    """Номер материала .res -> имя его текстуры (tex/ttx/itx), без текстуры - нет в словаре"""
    textures = []
    materials = {}
    pos = 0
    while pos < len(data):
        end = data.index(b"\0", pos)
        words = data[pos:end].split()
        pos = end + 1
        if not words:
            continue
        key, count = words[0], int(words[1]) if len(words) > 1 else 0
        done = 0
        while done < count:
            end = data.index(b"\0", pos)
            line = data[pos:end]
            pos = end + 1
            parts = line.split()
            if parts:
                if key == b"TEXTUREFILES":
                    textures.append(parts[0])
                elif key == b"MATERIALS":
                    for i, word in enumerate(parts[:-1]):
                        if word in (b"tex", b"ttx", b"itx"):
                            materials[done] = int(parts[i + 1]) - 1
                done += 1
            if key in FILE_SECTIONS and (key != b"SOUNDFILES" or parts):
                (size,) = struct.unpack_from("<i", data, pos)
                pos += 4 + size
    return {m: textures[t] for m, t in materials.items() if 0 <= t < len(textures)}


def cluster_textures(text, prefix, prefixes):
    """Текстуры кластеров машины в .ovl"""
    textures = set()
    current = None
    for line in text.splitlines():
        words = line.split()
        if words[:1] == ["CLUSTER"] and len(words) == 2:
            name = words[1].encode("cp1251")
            current = name.startswith(prefix) and owner(name, prefixes) == prefix
        elif words[:1] == ["END"]:
            current = None
        elif current and words:
            textures.add(words[0].encode("cp1251"))
    return textures


def subtree_materials(data, start):
    """Номера материалов граней и блоков-материалов в поддереве блока верхнего уровня"""
    if struct.unpack_from("<i", data, start + NAME_SIZE)[0] in (0, 1):
        return set()
    r = b3d.Reader(data)
    r.p = start
    used = set()
    for path in b3d._block(r).walk():
        node = path[-1]
        if "material" in node.info:
            used.add(node.info["material"])
        for face in node.info.get("faces", ()):
            used.add(face.material)
    return used


def referenced_names(data, start, end, known):
    """Имена блоков из known, на которые ссылаются поля имён блока"""
    found = set()
    for pos in range(start, end - NAME_SIZE + 1, 4):
        text = name_at(data, pos)
        if text is None:
            continue
        _, name = (REFER, text[len(REFER):]) if text.startswith(REFER) else (b"", text)
        if name in known:
            found.add(name)
    return found


def plan_b3d(data, prefix, new_prefix, prefixes, module_letter, own_materials):
    """Блоки машины: верхнего уровня с её префиксом, те, в которых лежат блоки с её префиксом
    (группа "$$$Group_N" с фарами "<префикс>FFaraL"), и блоки, на которые они ссылаются и
    которые сами или через свои ссылки рисуются материалами с текстурами кластеров машины
    (кузов "$$$Group_N_truck" и его модели LNKTRK...): такие
    блоки без копии рисовались бы текстурами исходной машины, которые без неё не загружены.
    Возврат - их диапазоны и новые имена: имена с префиксом - с новым префиксом, остальные
    имена взятых блоков верхнего уровня - новые "$$$<новый>_<буква модуля>N", чтобы не
    перекрыть блоки исходной машины в общем реестре имён"""
    blocks = top_level_blocks(data)
    by_name = {name: i for i, (name, _, _) in enumerate(blocks) if name}
    taken = set()
    mapping = {}

    def take(index, own):
        taken.add(index)
        name = blocks[index][0]
        for n in own:
            lead, rest = split_lead(n)
            mapping[n] = lead + new_prefix + rest[len(prefix):]
        if name and name not in own:
            mapping[name] = b"$$$" + new_prefix + b"_" + module_letter + str(len(taken)).encode()

    # Блок рисуется материалами машины сам или через блоки, на которые ссылается
    # (группа кузова ссылается на модели LNKTRK..., грани - в них)
    memo = {}

    def uses_own(index, visiting):
        if index in memo:
            return memo[index]
        if index in visiting:
            return False
        visiting.add(index)
        _, start, end = blocks[index]
        result = bool(subtree_materials(data, start) & own_materials) or any(
            uses_own(by_name[ref], visiting) for ref in referenced_names(data, start, end, by_name) if not owner(ref, prefixes))
        visiting.discard(index)
        memo[index] = result
        return result

    for index, (name, start, end) in enumerate(blocks):
        own = {n for n in subtree_names(data, start) if n and owner(n, prefixes) == prefix}
        if own:
            take(index, own)
    queue = sorted(taken)
    while queue:
        _, start, end = blocks[queue.pop()]
        for ref in referenced_names(data, start, end, by_name):
            index = by_name[ref]
            if index in taken or owner(ref, prefixes):
                continue
            if uses_own(index, set()):
                take(index, set())
                queue.append(index)
    if not taken:
        return [], {}
    ranges = [(start, end) for index, (_, start, end) in enumerate(blocks) if index in taken]
    return ranges, mapping


def material_names(data):
    (mat_offset,) = struct.unpack_from("<i", data, 8)
    (count,) = struct.unpack_from("<i", data, 4 * mat_offset)
    base = 4 * mat_offset + 4
    return [data[base + i * NAME_SIZE:base + (i + 1) * NAME_SIZE].split(b"\0")[0] for i in range(count)]


def render_b3d(data, ranges, mapping, tag):
    """Модуль копии: список материалов исходного .b3d с меткой и взятые блоки с новыми
    именами (mapping - имена блоков копии всех её модулей и материалов). Возврат - файл и
    число замен"""
    (mat_offset,) = struct.unpack_from("<i", data, 8)
    (block_offset,) = struct.unpack_from("<i", data, 16)
    materials = tag_materials(data[4 * mat_offset:4 * block_offset], tag)
    names = dict(mapping)
    for name in material_names(data):
        names.setdefault(name, tag + name)
    renamed = 0
    blocks = struct.pack("<i", b3d.SECTION_BEGIN)
    for start, end in ranges:
        block, count = rename_fields(data[start:end], names)
        blocks += struct.pack("<i", b3d.BLOCK_BEGIN) + block + struct.pack("<i", b3d.BLOCK_END)
        renamed += count
    blocks += struct.pack("<i", b3d.SECTION_END)
    header_dwords = 6
    mat_dwords = len(materials) // 4
    block_dwords = len(blocks) // 4
    header = b"b3d\0" + struct.pack("<5i", header_dwords + mat_dwords + block_dwords, header_dwords, mat_dwords,
                                     header_dwords + mat_dwords, block_dwords)
    return header + materials + blocks, renamed


def clone_ovl(text, prefix, new_prefix, prefixes):
    """Секции CLUSTER машины с новым префиксом в имени кластера и меткой копии в именах текстур"""
    tag = clone_tag(new_prefix).decode()
    out = []
    section = None
    for line in text.splitlines():
        words = line.split()
        if words[:1] == ["CLUSTER"] and len(words) == 2:
            name = words[1].encode("cp1251")
            if name.startswith(prefix) and owner(name, prefixes) == prefix:
                section = ["CLUSTER " + (new_prefix + name[len(prefix):]).decode("cp1251")]
            continue
        if section is None:
            continue
        if words and not words[0] == "END":
            line = tag_texture(words[0].encode("cp1251"), tag.encode()).decode("cp1251")
        section.append(line)
        if words[:1] == ["END"]:
            out.extend(section)
            section = None
    return out


def scheme_records(text, tech_name):
    """Записи (vehicle ...) с этим именем узла техники: текст записи и её scheme-имя"""
    records = []
    pos = 0
    while True:
        match = re.search(r'\(\s*vehicle\s+(\S+)\s+"' + re.escape(tech_name) + r'"', text[pos:])
        if not match:
            return records
        start = pos + match.start()
        depth = 0
        for end in range(start, len(text)):
            depth += {"(": 1, ")": -1}.get(text[end], 0)
            if depth == 0:
                break
        records.append((text[start:end + 1], match.group(1)))
        pos = end + 1


def new_scheme_name(name, prefix, new_prefix):
    """KENWORTH_TRACTOR1 -> WESTRUNNER_TRACTOR1; имя не с префиксом машины (ZIL_... у ZilR)
    получает новый префикс перед собой"""
    old = prefix.upper()
    if name.startswith(old):
        return new_prefix.upper() + name[len(old):]
    return new_prefix.upper() + "_" + name


def clone_scheme(game_dir, prefix, new_prefix, display_name):
    evehicles = sch_decrypt.decrypt_file(find_file(game_dir, "evehicles.sch")).decode("cp1251")
    records = scheme_records(evehicles, prefix)
    if not records:
        raise ValueError(f"в evehicles.sch нет записей машины {prefix}")
    out_records = []
    names = []
    new_names = []
    for record, name in records:
        new_name = new_scheme_name(name, prefix, new_prefix)
        renamed = record.replace(name, new_name, 1).replace(f'"{prefix}"', f'"{new_prefix}"', 1)
        out_records.append("  " + " ".join(renamed.split()))
        names.append(f'  ( {new_name} . "{display_name}" )')
        new_names.append(new_name)
    # Меню (дилер, сетевая игра) берут окраски по именам <основа>1..4
    menu = {}
    base = new_names[0][:-1]
    # Полуприцепы у дилера не продаются, в сетевой игре выбирают только тягачи
    kind = re.match(r'\(\s*vehicle\s+\S+\s+"[^"]*"\s+\S+\s+(\S+)', records[0][0])
    kind = kind.group(1) if kind else ""
    if sorted(new_names)[:4] == [f"{base}{paint}" for paint in range(1, 5)] and kind != "semitrailer":
        menu["models"] = base
        if kind == "tractor":
            menu["multiplayer"] = "1"
    return "(\n" + "\n".join(out_records) + "\n)\n", "(\n" + "\n".join(names) + "\n)\n", menu


PREFIX_PATTERN = re.compile(r"[A-Za-z][A-Za-z0-9]{1,14}")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("game_dir", type=pathlib.Path)
    parser.add_argument("prefix")
    parser.add_argument("new_prefix")
    parser.add_argument("mod_dir", type=pathlib.Path)
    parser.add_argument("--name", help="отображаемое имя (по умолчанию - новый префикс)")
    args = parser.parse_args()

    # Префикс входит в имена блоков (до 31 символа) и файлов: только латиница и цифры
    if not PREFIX_PATTERN.fullmatch(args.new_prefix):
        raise SystemExit(f"{args.new_prefix}: префикс - латинская буква и ещё 1-14 латинских букв или цифр")
    if args.name is not None and ('"' in args.name or "\\" in args.name):
        raise SystemExit("--name: без кавычек и обратной косой черты - имя пишется строкой Scheme в vd.sch")
    if args.mod_dir.exists() and (not args.mod_dir.is_dir() or any(args.mod_dir.iterdir())):
        raise SystemExit(f"{args.mod_dir}: уже есть (файл или непустая папка) - копия пишется в новую или пустую папку")
    prefix = args.prefix.encode("cp1251")
    new_prefix = args.new_prefix.encode("cp1251")
    vehicle_tech = find_file(args.game_dir, "vehicle.tech")
    prefixes = tech_prefixes(vehicle_tech)
    cab_prefixes = tech_prefixes(vehicle_tech, TECH_CAB_PREFIX_OFFSET)
    if prefix not in prefixes:
        raise SystemExit(f"{args.prefix}: такого префикса нет в vehicle.tech")
    # Игра сравнивает часть имён без учёта регистра: пересечения ищутся так же
    lower = new_prefix.lower()
    if any(p.lower().startswith(lower) or lower.startswith(p.lower()) for p in prefixes + cab_prefixes):
        raise SystemExit(f"{args.new_prefix}: префикс пересекается с префиксом машины или кабины игры")

    common = find_file(args.game_dir, "COMMON")
    name = args.new_prefix.lower()
    tag = clone_tag(new_prefix)
    cab_prefix = cab_prefixes[prefixes.index(prefix)]

    # Машина - из TRUCKS, её кабина - из CABINES под тем же новым префиксом: материалы
    # кабины берут текстуры кластеров машины по имени, а у копии эти имена с меткой.
    # Всё собирается в памяти, папка мода пишется, только когда собралось без ошибок
    sources = (("TRUCKS", prefix, prefixes, "", b"t"), ("CABINES", cab_prefix, cab_prefixes, "_cab", b"c"))
    plans = []
    mapping = {}
    for source, old, owners, suffix, letter in sources:
        data = find_file(common, source + ".B3D").read_bytes()
        clash = [n for n, _, _ in top_level_blocks(data) if split_lead(n)[1].lower().startswith(lower)]
        if clash:
            raise SystemExit(f"{args.new_prefix}: в {source}.B3D уже есть блоки с этим началом имени: {clash[0].decode('cp1251')}")
        textures = cluster_textures(find_file(common, source + ".OVL").read_text(encoding="cp1251"), old, owners)
        own_materials = {m for m, t in res_material_textures(find_file(common, source + ".RES").read_bytes()).items() if t in textures}
        ranges, names = plan_b3d(data, old, new_prefix, owners, letter, own_materials)
        plans.append((data, ranges))
        mapping.update(names)
    if not plans[0][1]:
        raise SystemExit(f"{args.prefix}: в TRUCKS.B3D нет блоков этой машины")
    # Без кабины в CABINES (полуприцепы) копия берёт кабину исходной машины
    has_cab = bool(plans[1][1])
    files = {}
    report = []
    modules = []
    for (source, old, owners, suffix, letter), (data, ranges) in zip(sources, plans):
        if not ranges:
            continue
        b3d_data, renamed = render_b3d(data, ranges, mapping, tag)
        ovl = clone_ovl(find_file(common, source + ".OVL").read_text(encoding="cp1251"), old, new_prefix, owners)
        files[f"res/{name}{suffix}.b3d"] = b3d_data
        files[f"res/{name}{suffix}.res"] = rewrite_res(find_file(common, source + ".RES").read_bytes(), tag)
        files[f"res/{name}{suffix}.ovl"] = ("\r\n".join(ovl) + "\r\n").encode("cp1251")
        modules.append(name + suffix)
        report.append(f"{source}: блоков {len(ranges)}, переименовано полей {renamed}, кластеров {sum(1 for l in ovl if l.startswith('CLUSTER'))}")
    files["list.lst"] = "".join(f"[MODULE_{i}]\r\npath = res\\\\\r\nname = {m}\r\n\r\n" for i, m in enumerate(modules, 1)).encode("cp1251")
    evehicles, names, menu = clone_scheme(args.game_dir, args.prefix, args.new_prefix, args.name or args.new_prefix)
    tch = {"base": args.prefix, "prefix": args.new_prefix, "prefixCab": args.new_prefix if has_cab else cab_prefix.decode("cp1251"), **menu}
    files[f"vehicles/{args.new_prefix}.tch"] = (f"[{args.new_prefix}]\r\n" + "".join(f"{key} = {value}\r\n" for key, value in tch.items())).encode("cp1251")
    files["vehicles/evehicles.sch"] = evehicles.replace("\n", "\r\n").encode("cp1251")
    files["vehicles/vd.sch"] = names.replace("\n", "\r\n").encode("cp1251")

    for relative, content in files.items():
        target = args.mod_dir / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)
    print("\n".join(report))


if __name__ == "__main__":
    try:
        main()
    except (ValueError, FileNotFoundError, b3d.B3dError) as error:
        raise SystemExit(f"ошибка: {error}")
