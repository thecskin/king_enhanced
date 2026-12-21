"""<исполняемый файл>.symbols: адреса функций и глобальных переменных игры по именам для
нативных плагинов.

  gen_symbols.py <исполняемый файл> --src <папка src> -o <файл .symbols> [--map <карта> --undname undname.exe]

Первая строка - "# king.symbols 3 <отметка образа>": игра берёт файл, только если отметка
совпала с её собственной (platform::ExecutableImageId; подпись и strip её не меняют): Mach-O -
LC_UUID, ELF - GNU build-id, PE - TimeDateStamp и SizeOfImage. Остальные строки: "<смещение от начала образа> <адрес 8.2 или -> <имя без
параметров>\\t<имя с параметрами>" (hex). Имена и смещения - из nm -C (Mach-O, ELF) или из
карты MSVC (/MAP, имена - через undname); начало образа - из заголовков файла (Mach-O: __TEXT,
ELF: наименьший PT_LOAD, PE: базовый адрес карты). Адрес 8.2 - из комментария "// 0xADDR" над
определением функции или на строке определения глобальной переменной (либо над ней), если имя
в определении записано так же, как в сборке, у имени один символ, а адрес в исходнике стоит у
одного определения. Переменные в файле - только такие, с адресом 8.2 (переменные оригинала).
Если собрать файл нельзя (нет nm, необычный формат), старый файл удаляется, сборка не падает.
Python 3.8+.
"""

import argparse
import pathlib
import re
import struct
import subprocess
import sys

FORMAT = 3

ADDRESS_COMMENT = re.compile(r"^\s*//\s*0x([0-9A-Fa-f]{6,8})\b")
# Имя функции в определении: последняя цепочка A::B::f перед "("
DEFINITION_NAME = re.compile(r"((?:[A-Za-z_]\w*::)*~?[A-Za-z_]\w*)\s*\(")
NOT_DEFINITIONS = ("if", "for", "while", "switch", "return", "sizeof", "static_assert", "decltype")
# Соглашения вызова в именах undname: имя функции - после последнего из них
CALLING_CONVENTIONS = re.compile(r"\b__(?:cdecl|thiscall|stdcall|fastcall|vectorcall|clrcall)\s+")
# Имена, которые нельзя назвать из плагина: лямбды, части функций после оптимизации
UNNAMEABLE = ("{lambda", "'lambda", "'unnamed", "[clone ", "{unnamed", "<lambda_", "$_", "__cxx_global_var_init", "_GLOBAL__sub_I",
              "dynamic initializer for", "dynamic atexit destructor for")
# Сущности внутри функций - статические переменные и методы локальных классов (nm: "f()::x",
# undname: "`f'::`2'::x"): имя функции у них в начале, по имени без параметров они совпали бы с
# самой функцией
LOCAL_STATIC = (")::", "'::")


class SymbolsError(Exception):
    pass


def macho_image_id(data):
    """LC_UUID 64-битного Mach-O"""
    ncmds = struct.unpack_from("<I", data, 16)[0]
    offset = 32
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", data, offset)
        if cmd == 0x1B:  # LC_UUID
            return data[offset + 8:offset + 24].hex()
        offset += size
    raise SymbolsError("нет LC_UUID")


def elf_image_id(data):
    """GNU build-id из сегментов PT_NOTE"""
    is64 = data[4] == 2
    endian = "<" if data[5] == 1 else ">"
    phoff = struct.unpack_from(endian + ("Q" if is64 else "I"), data, 0x20 if is64 else 0x1C)[0]
    phentsize, phnum = struct.unpack_from(endian + "HH", data, 0x36 if is64 else 0x2A)
    for i in range(phnum):
        base = phoff + i * phentsize
        if struct.unpack_from(endian + "I", data, base)[0] != 4:  # PT_NOTE
            continue
        if is64:
            offset, size = struct.unpack_from(endian + "Q", data, base + 0x08)[0], struct.unpack_from(endian + "Q", data, base + 0x20)[0]
        else:
            offset, size = struct.unpack_from(endian + "I", data, base + 0x04)[0], struct.unpack_from(endian + "I", data, base + 0x10)[0]
        note = offset
        while note + 12 <= offset + size:
            namesz, descsz, kind = struct.unpack_from(endian + "III", data, note)
            name = data[note + 12:note + 12 + namesz]
            desc = note + 12 + ((namesz + 3) & ~3)
            if kind == 3 and name == b"GNU\0":  # NT_GNU_BUILD_ID
                return data[desc:desc + descsz].hex()
            note = desc + ((descsz + 3) & ~3)
    raise SymbolsError("нет GNU build-id (нужна компоновка с --build-id)")


def pe_image_id(data):
    """TimeDateStamp и SizeOfImage PE"""
    if data[:2] != b"MZ":
        raise SymbolsError("не PE")
    nt = struct.unpack_from("<I", data, 0x3C)[0]
    stamp = struct.unpack_from("<I", data, nt + 8)[0]
    size_of_image = struct.unpack_from("<I", data, nt + 24 + 56)[0]
    return f"{stamp:08x}{size_of_image:x}"


def macho_image_start(data):
    """vmaddr сегмента __TEXT 64-битного Mach-O; None - не такой файл"""
    if len(data) < 32:
        return None
    magic = struct.unpack_from("<I", data, 0)[0]
    if magic in (0xBEBAFECA, 0xCAFEBABE):
        raise SymbolsError("универсальный (fat) Mach-O не поддерживается")
    if magic != 0xFEEDFACF:
        return None
    ncmds = struct.unpack_from("<I", data, 16)[0]
    offset = 32
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", data, offset)
        if cmd == 0x19 and data[offset + 8:offset + 24].rstrip(b"\0") == b"__TEXT":  # LC_SEGMENT_64
            return struct.unpack_from("<Q", data, offset + 24)[0]
        offset += size
    raise SymbolsError("нет сегмента __TEXT")


def elf_image_start(data):
    """Наименьший vaddr сегментов PT_LOAD; None - не ELF"""
    if data[:4] != b"\x7fELF":
        return None
    is64 = data[4] == 2
    endian = "<" if data[5] == 1 else ">"
    phoff = struct.unpack_from(endian + ("Q" if is64 else "I"), data, 0x20 if is64 else 0x1C)[0]
    phentsize, phnum = struct.unpack_from(endian + "HH", data, 0x36 if is64 else 0x2A)
    starts = []
    for i in range(phnum):
        base = phoff + i * phentsize
        if struct.unpack_from(endian + "I", data, base)[0] == 1:  # PT_LOAD
            starts.append(struct.unpack_from(endian + ("Q" if is64 else "I"), data, base + (0x10 if is64 else 0x08))[0])
    if not starts:
        raise SymbolsError("нет сегментов PT_LOAD")
    return min(starts)


def bare_name(name):
    """Имя без параметров: "A::f(int) const" -> "A::f". Скобки в аргументах шаблона, у operator()
    и в "(anonymous namespace)" - не список параметров"""
    marker = "\x01"
    text = name.replace("(anonymous namespace)", marker)
    depth = 0
    i = 0
    while i < len(text):
        if text.startswith("operator", i) and (i == 0 or not (text[i - 1].isalnum() or text[i - 1] == "_")):
            # Знак оператора (<, <<=, (), new[]) - часть имени
            i += len("operator")
            if text.startswith("()", i):
                i += 2
            while i < len(text) and text[i] != "(":
                i += 1
            if depth == 0:
                break
            continue
        if text[i] == "<":
            depth += 1
        elif text[i] == ">":
            depth -= 1
        elif text[i] == "(" and depth == 0:
            break
        i += 1
    return text[:i].replace(marker, "(anonymous namespace)").strip()


# Определение глобальной переменной с адресом на той же строке: "Type gName[...] = ...; // 0xADDR"
VARIABLE_DEFINITION = re.compile(r"((?:[A-Za-z_]\w*::)*[A-Za-z_]\w*)\s*(?:\[[^\]]*\]\s*)*(?:=[^;]*|\{[^;]*)?;\s*//\s*0x([0-9A-Fa-f]{6,8})\b")
# Тип перед именем переменной: слова, ::, <>, указатели и ссылки; return/case/присваивание - не тип
TYPE_PREFIX = re.compile(r"(?!(?:return|case|else|delete|goto|throw)\b)[A-Za-z_][\w:<>,\*& ]*[\w>\*&]")


def is_alias(definition, type_prefix):
    """Ссылка, константный указатель на другую переменную ("T* const x = table;"), extern, using -
    не переменная игры, а ячейка с адресом чужой переменной или не определение"""
    words = type_prefix.split()
    if type_prefix.endswith("&") or (words and words[0] in ("extern", "using", "typedef")):
        return True
    initializer = definition.split("=", 1)[1].split(";", 1)[0].strip() if "=" in definition else ""
    return type_prefix.endswith("* const") and re.fullmatch(r"&?\s*[A-Za-z_][\w:]*", initializer) is not None


def is_local_entity(name):
    """Статическая переменная или класс внутри функции: после списка параметров функции идёт "::"
    ("f()::x", MSVC "`f'::`2'::x"). "(anonymous namespace)::" - не такой случай"""
    plain = name.replace("(anonymous namespace)::", "")
    return any(mark in plain for mark in LOCAL_STATIC)


# Строка определения переменной под строкой с адресом: без скобок вызова до "=" и с ";" в конце
VARIABLE_NAME = re.compile(r"((?:[A-Za-z_]\w*::)*[A-Za-z_]\w*)\s*(?:\[[^\]]*\]\s*)*(?:=[^;]*|\{[^;]*)?;\s*$")


def nm_symbols(executable, image_start, macho):
    """(смещение, имя, данные ли) функций и переменных из nm -C"""
    try:
        output = subprocess.run(["nm", "-C", "--defined-only", str(executable)], capture_output=True, text=True, check=True).stdout
    except (OSError, subprocess.CalledProcessError) as error:
        raise SymbolsError(f"nm не отработал: {error}")
    symbols = []
    for line in output.splitlines():
        parts = line.split(" ", 2)
        # T/t - код, W/w - слабые определения в коде (встроенные функции, шаблоны в ELF);
        # данные: D/d, B/b, S, R/r, у ELF ещё V/v/u (слабые и уникальные, inline-переменные C++17)
        if len(parts) != 3 or parts[1] not in ("T", "t", "W", "w", "D", "d", "B", "b", "S", "R", "r", "V", "v", "u"):
            continue
        name = parts[2]
        if macho and name.startswith("_") and "(" not in name:
            name = name[1:]  # имена C в Mach-O
        symbols.append((int(parts[0], 16) - image_start, name, parts[1] not in ("T", "t", "W", "w")))
    return symbols


def undname_tail(readable):
    """"public: static double __cdecl A::f(void)" -> "A::f()": имя функции - после соглашения
    вызова; у переменной ("class TheGame * gTheGame") - последнее слово"""
    pointer = re.search(r"\(__\w+\s*\*\s*((?:[A-Za-z_]\w*::)*[A-Za-z_]\w*)\)", readable)
    if pointer:
        return pointer.group(1)  # переменная - указатель на функцию: "void (__cdecl* gFn)(int)"
    found = list(CALLING_CONVENTIONS.finditer(readable))
    if found:
        return readable[found[-1].end():].replace("(void)", "()").strip()
    if "(" not in readable:
        return readable.split()[-1]
    return readable.replace("(void)", "()").strip()


# Командная строка Windows - не длиннее 32767 знаков; имена C++ в карте бывают по нескольку сотен знаков
COMMAND_LINE_BUDGET = 30000


def command_batches(names):
    """Имена группами, чтобы строка вызова undname с каждой группой уместилась в COMMAND_LINE_BUDGET"""
    batch, length = [], 0
    for name in names:
        if batch and length + len(name) + 3 > COMMAND_LINE_BUDGET:
            yield batch
            batch, length = [], 0
        batch.append(name)
        length += len(name) + 3  # пробел и кавычки
    if batch:
        yield batch


def map_symbols(map_file, undname):
    """(смещение, имя, данные ли) функций (флаг f) и переменных из карты MSVC, раздел "Publics by Value"""
    text = pathlib.Path(map_file).read_text(encoding="latin-1")
    preferred = re.search(r"Preferred load address is ([0-9A-Fa-f]+)", text)
    if not preferred:
        raise SymbolsError(f"{map_file}: нет строки Preferred load address")
    base = int(preferred.group(1), 16)
    x86 = len(preferred.group(1)) == 8  # 32-битная Windows: у имён C (cdecl) впереди "_"
    decorated = [(int(m.group(2), 16) - base, m.group(1), m.group(3) is None)
                 for m in re.finditer(r"^\s*[0-9A-Fa-f]{4}:[0-9A-Fa-f]{8}\s+(\S+)\s+([0-9A-Fa-f]{8,16})\b(\s+f\b)?", text, re.M)]
    if any(name.startswith("?") for _, name, _ in decorated) and not undname:
        raise SymbolsError("нет undname: имена C++ карты не прочитать")
    readable = {}
    names = [name for _, name, _ in decorated if name.startswith("?")]
    for batch in command_batches(names):
        output = subprocess.run([undname] + batch, capture_output=True, text=True).stdout
        for match in re.finditer(r'Undecoration of :- "(.+?)"\s*is :- "(.+?)"', output):
            readable[match.group(1)] = undname_tail(match.group(2))
    symbols = []
    for offset, name, is_data in decorated:
        if name.startswith("?"):
            if name in readable:
                symbols.append((offset, readable[name], is_data))
        else:
            symbols.append((offset, name[1:] if x86 and name.startswith("_") else name, is_data))
    return symbols


def original_addresses(src_dir):
    """Имя функции, как оно записано в определении -> адрес 8.2. Отбрасываются имя с разными
    адресами и адрес над несколькими определениями (общая заглушка оригинала)"""
    found = {}
    conflicting = set()
    names_by_address = {}

    def record(key, value):
        if found.get(key, value) != value:
            conflicting.add(key)
        found[key] = value
        names_by_address.setdefault(value, set()).add(key)

    for path in sorted(pathlib.Path(src_dir).rglob("*")):
        if path.suffix not in (".cpp", ".h") or "third_party" in path.parts:
            continue
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        for i, line in enumerate(lines):
            address = ADDRESS_COMMENT.match(line)
            if not address and "// 0x" not in line:
                continue
            variable = VARIABLE_DEFINITION.search(line)
            if variable and not line.lstrip().startswith("//"):
                # Глобальная переменная определяется без отступа (с отступом - внутри функции или
                # класса); перед именем - тип (присваивание, return и вызовы не определения)
                prefix = line[:variable.start(1)].strip()
                if not line[0].isspace() and TYPE_PREFIX.fullmatch(prefix) and not is_alias(line, prefix):
                    record(variable.group(1), int(variable.group(2), 16))
                continue
            if not address:
                continue
            # Между комментарием с адресом и определением - только строки комментария
            j = i + 1
            while j < len(lines) and lines[j].lstrip().startswith("//"):
                j += 1
            if j == len(lines) or lines[j].lstrip().startswith("#"):
                continue
            value = int(address.group(1), 16)
            if lines[j].rstrip().endswith(";"):
                # Переменная (без вызова до "="); объявление функции или вызов не берутся
                head = lines[j].split("=", 1)[0]
                variable = VARIABLE_NAME.search(lines[j])
                prefix = lines[j][:variable.start(1)].strip() if variable else ""
                if variable and "(" not in head and not lines[j][0].isspace() and TYPE_PREFIX.fullmatch(prefix) \
                        and not is_alias(lines[j], prefix):
                    record(variable.group(1), value)
                continue
            name = DEFINITION_NAME.search(lines[j])
            if not name or name.group(1) in NOT_DEFINITIONS:
                continue
            record(name.group(1), value)
    shared = {address for address, names in names_by_address.items() if len(names) > 1}
    return {key: value for key, value in found.items() if key not in conflicting and value not in shared}


def join_originals(symbols, originals):
    """Смещение -> адрес 8.2. Имя без параметров совпадает с записанным в определении целиком, у
    имени одно смещение (конструкторы и деструкторы бывают двумя символами с одним адресом), у
    адреса одна функция"""
    offsets_by_bare = {}
    for offset, name, _ in symbols:
        offsets_by_bare.setdefault(bare_name(name), set()).add(offset)
    by_address = {}
    for name, address in originals.items():
        offsets = offsets_by_bare.get(name, set())
        if len(offsets) == 1:
            by_address.setdefault(address, set()).update(offsets)
    return {next(iter(offsets)): address for address, offsets in by_address.items() if len(offsets) == 1}


def build(args):
    data = args.executable.read_bytes()
    if args.map:
        image_id = pe_image_id(data)
        symbols = map_symbols(args.map, args.undname)
    else:
        macho_start = macho_image_start(data)
        if macho_start is not None:
            image_id = macho_image_id(data)
            symbols = nm_symbols(args.executable, macho_start, True)
        else:
            elf_start = elf_image_start(data)
            if elf_start is None:
                raise SymbolsError("не Mach-O 64 и не ELF - для PE нужна карта --map")
            image_id = elf_image_id(data)
            symbols = nm_symbols(args.executable, elf_start, False)
    # Функции - все, кроме безымянных для плагина; переменные - только переменные оригинала, с
    # адресом 8.2 у определения: прочие данные (ссылки и константные указатели на чужие
    # переменные, таблицы компилятора и библиотек) плагину не нужны, а по имени путались бы
    symbols = sorted(s for s in symbols if not any(mark in s[1] for mark in UNNAMEABLE) and not is_local_entity(s[1]))
    originals = join_originals(symbols, original_addresses(args.src))
    symbols = [(offset, name) for offset, name, is_data in symbols if not is_data or offset in originals]
    lines = [f"# king.symbols {FORMAT} {image_id}"]
    for offset, name in symbols:
        original = f"{originals[offset]:x}" if offset in originals else "-"
        lines.append(f"{offset:x} {original} {bare_name(name)}\t{name}")
    with open(args.output, "w", encoding="utf-8", newline="\n") as out:
        out.write("\n".join(lines) + "\n")
    print(f"{args.output}: символов {len(symbols)}, с адресом 8.2 {len(originals)}", file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("executable", type=pathlib.Path)
    parser.add_argument("--src", type=pathlib.Path, required=True)
    parser.add_argument("-o", "--output", type=pathlib.Path, required=True)
    parser.add_argument("--map", type=pathlib.Path, help="карта MSVC (/MAP) - для PE")
    parser.add_argument("--undname", help="undname.exe для имён MSVC")
    args = parser.parse_args()
    try:
        build(args)
    except Exception as error:  # любой отказ генератора не должен ронять сборку игры
        # Без файла плагины не находят функции и переменные, но игра собрана; старый файл - от другой сборки
        if args.output.exists():
            args.output.unlink()
        print(f"gen_symbols: warning: {args.output.name} не собран: {error}", file=sys.stderr)


if __name__ == "__main__":
    main()
