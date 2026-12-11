#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
向 Rime 用户词库追加词条。

读音来自 tools/zi.csv（字、带调拼音、频率），多音字会逐字交互选择。
写入后默认按“字数 → 首音节字母序 → 完整读音 → 词语”排序，
可用 --no-sort 关闭排序。

用法:
    python tools/add_userdict.py 词语
    python tools/add_userdict.py 词语 114514
    python tools/add_userdict.py 词语 --file dicts/user.dict.yaml
    python tools/add_userdict.py --input words.txt
    python tools/add_userdict.py --input words.txt --weight 114514 --default

输入文件每行一个词；空行与以 # 开头的行会被忽略，重复词只处理一次。
批量模式下词频可用 --weight 指定（也可直接写数字位置参数），
所有词共用同一词频。

示例输出条目:
    词语\tcí yǔ\t114514
"""

from __future__ import annotations

import argparse
import os
import stat
import string
import sys
import tempfile
import unicodedata
from pathlib import Path

DEFAULT_WEIGHT = 114514
DEFAULT_DICT = Path(__file__).resolve().parent.parent / "dicts" / "user.dict.yaml"
ZI_CSV = Path(__file__).resolve().parent / "zi.csv"

# 除 zi.csv 中实际出现过的拼音字符外，额外允许的组合声调符号
TONE_MARKS = "\u0300\u0301\u0304\u030c\u0308\u0307"


class Abort(Exception):
    """带着退出码中止执行。"""

    def __init__(self, message: str, code: int = 1):
        super().__init__(message)
        self.code = code


def normalize_pinyin(text: str) -> str:
    return unicodedata.normalize("NFC", text.strip().lower())


def load_readings(path: Path) -> dict[str, list[tuple[str, int]]]:
    """读取 zi.csv，返回 字 -> [(拼音, 频率), ...]，按频率从高到低排序。"""
    if not path.is_file():
        raise Abort(f"错误：找不到读音表 {path}")

    readings: dict[str, list[tuple[str, int]]] = {}
    with open(path, "r", encoding="utf-8-sig", newline="") as f:
        for line in f:
            line = line.rstrip("\r\n")
            if not line:
                continue
            fields = line.split("\t")
            if len(fields) < 2:
                continue
            char, pinyin = fields[0], fields[1]
            if not char or not pinyin:
                continue
            try:
                freq = int(fields[2]) if len(fields) >= 3 and fields[2].strip() else 0
            except ValueError:
                freq = 0
            readings.setdefault(char, []).append((pinyin, freq))

    # Python 的排序是稳定的，同频时保留 zi.csv 中的原始顺序
    for options in readings.values():
        options.sort(key=lambda item: item[1], reverse=True)
    return readings


def build_allowed_chars(readings: dict[str, list[tuple[str, int]]]) -> set[str]:
    """手动输入拼音时允许的字符集合，以 zi.csv 中实际出现的字符为准。"""
    allowed = set(string.ascii_lowercase)
    allowed.update(TONE_MARKS)
    for options in readings.values():
        for pinyin, _ in options:
            allowed.update(pinyin)
    return allowed


def is_valid_pinyin(pinyin: str, allowed: set[str]) -> bool:
    return bool(pinyin) and all(char in allowed for char in pinyin)


def read_input(prompt: str) -> str:
    try:
        return input(prompt).strip()
    except EOFError:
        raise Abort("已取消，未修改词库。", code=0)


class Prompter:
    def __init__(self, use_default: bool, allowed: set[str]):
        self.use_default = use_default
        self.allowed = allowed
        self.is_tty = sys.stdin.isatty()

    def choose_reading(self, char: str, options: list[tuple[str, int]]) -> str:
        if len(options) == 1:
            return options[0][0]
        if self.use_default:
            return options[0][0]
        if not self.is_tty:
            raise Abort(
                f"错误：“{char}”是多音字，当前不是交互终端；"
                "请加 --default 自动选择最高频读音。"
            )

        print(f"“{char}”是多音字，请选择读音：")
        for index, (pinyin, freq) in enumerate(options, 1):
            print(f"  {index}) {pinyin}    字频 {freq}")

        while True:
            raw = read_input("请输入编号（q 退出）：")
            if raw.lower() in ("q", "quit"):
                raise Abort("已取消，未修改词库。", code=0)
            if raw.isdigit():
                index = int(raw)
                if 1 <= index <= len(options):
                    return options[index - 1][0]
                print(f"请输入 1-{len(options)} 之间的编号。")
                continue
            pinyin = normalize_pinyin(raw)
            if is_valid_pinyin(pinyin, self.allowed):
                return pinyin
            print("无效输入：请输入编号，或直接输入一个拼音。")

    def prompt_missing(self, char: str) -> str:
        if self.use_default:
            raise Abort(f"错误：“{char}”未在 zi.csv 中找到，无法自动注音。")
        if not self.is_tty:
            raise Abort(
                f"错误：“{char}”未在 zi.csv 中找到，当前不是交互终端，无法手动输入读音。"
            )

        print(f"“{char}”未在 zi.csv 中找到。")
        while True:
            raw = read_input("请手动输入该字的拼音（回车或 q 放弃）：")
            if not raw or raw.lower() in ("q", "quit"):
                raise Abort("已取消，未修改词库。", code=0)
            pinyin = normalize_pinyin(raw)
            if is_valid_pinyin(pinyin, self.allowed):
                return pinyin
            print("无效拼音，请重新输入。")


def read_dict(path: Path) -> str:
    try:
        with open(path, "r", encoding="utf-8", newline="") as f:
            return f.read()
    except OSError as exc:
        raise Abort(f"错误：无法读取目标词库 {path}：{exc}")


def validate_word(word: str, location: str = "") -> None:
    where = f"{location}：" if location else ""
    if not word:
        raise Abort(f"错误：{where}词语不能为空。")
    if word != word.strip():
        raise Abort(f"错误：{where}词语首尾不能有空白。")
    if any(char in word for char in "\t\r\n"):
        raise Abort(f"错误：{where}词语不能包含制表符或换行。")
    if word.startswith("#"):
        raise Abort(f"错误：{where}词语不能以 # 开头（会被当作注释）。")


def load_words(path_text: str) -> list[str]:
    """读取每行一个词的输入文件，忽略空行、注释行与重复词。"""
    path = Path(path_text).expanduser()
    try:
        with open(path, "r", encoding="utf-8-sig", newline="") as f:
            raw_lines = f.read().splitlines()
    except OSError as exc:
        raise Abort(f"错误：无法读取输入文件 {path}：{exc}")

    words: list[str] = []
    seen: set[str] = set()
    for index, raw in enumerate(raw_lines, 1):
        word = raw.strip()
        if not word or word.startswith("#"):
            continue
        validate_word(word, f"第 {index} 行")
        if word not in seen:
            seen.add(word)
            words.append(word)

    if not words:
        raise Abort(f"错误：输入文件 {path} 中没有有效词语。")
    return words


def find_body_start(lines: list[str]) -> int | None:
    """返回词库数据段起始下标（即 ... 之后的下一行）。"""
    start = None
    for index, line in enumerate(lines):
        if line.rstrip("\r\n") == "---":
            start = index
            break
    if start is None:
        return None
    for index in range(start + 1, len(lines)):
        if lines[index].rstrip("\r\n") == "...":
            return index + 1
    return None


def detect_newline(text: str) -> str:
    return "\r\n" if "\r\n" in text else "\n"


def find_word_lines(
    lines: list[str], body_start: int, word: str
) -> list[tuple[int, str]]:
    result: list[tuple[int, str]] = []
    for index in range(body_start, len(lines)):
        content = lines[index].rstrip("\r\n")
        if not content or content.startswith("#"):
            continue
        if content.split("\t")[0] == word:
            result.append((index, content))
    return result


def display_line(line: str) -> str:
    return line.replace("\t", "\\t")


def tone_insensitive(text: str) -> str:
    """去掉声调与大小写差异；ü 按仓库约定转为 v。"""
    decomposed = unicodedata.normalize("NFD", text)
    result: list[str] = []
    index = 0
    while index < len(decomposed):
        char = decomposed[index]
        if (
            char == "u"
            and index + 1 < len(decomposed)
            and decomposed[index + 1] == "\u0308"
        ):
            result.append("v")
            index += 2
            continue
        if unicodedata.combining(char):
            index += 1
            continue
        result.append(char)
        index += 1
    return "".join(result).casefold()


def entry_sort_key(line: str) -> tuple[int, str, str, str]:
    """排序键：字数 → 首音节 → 完整读音 → 词语。"""
    content = line.rstrip("\r\n")
    fields = content.split("\t")
    word = fields[0]
    code = fields[1] if len(fields) >= 2 else ""
    syllables = code.split()
    first_syllable = syllables[0] if syllables else word[:1]
    return (
        len(word),
        tone_insensitive(first_syllable),
        tone_insensitive(code),
        word,
    )


def sort_body(text: str, body_start: int, newline: str) -> str:
    """只重排数据行，表头、注释和空行保持原位。"""
    if text and not text.endswith(("\n", "\r")):
        text += newline

    lines = text.splitlines(keepends=True)
    entry_indices: list[int] = []
    for index in range(body_start, len(lines)):
        content = lines[index].rstrip("\r\n")
        if content and not content.startswith("#"):
            entry_indices.append(index)

    entries = [lines[index] for index in entry_indices]
    entries.sort(key=entry_sort_key)
    for index, line in zip(entry_indices, entries):
        lines[index] = line
    return "".join(lines)


def append_entry(text: str, entry: str, newline: str) -> str:
    if text and not text.endswith(("\n", "\r")):
        text += newline
    return text + entry + newline


def overwrite_entry(
    text: str,
    lines: list[str],
    body_start: int,
    word: str,
    entry: str,
    newline: str,
) -> str:
    kept: list[str] = []
    for index, line in enumerate(lines):
        if index >= body_start:
            content = line.rstrip("\r\n")
            if (
                content
                and not content.startswith("#")
                and content.split("\t")[0] == word
            ):
                continue
        kept.append(line)
    return append_entry("".join(kept), entry, newline)


def atomic_write(path: Path, content: str) -> None:
    """先写临时文件再原子替换，避免中途损坏词库。"""
    fd, temp_path = tempfile.mkstemp(
        prefix=f".{path.name}.", suffix=".tmp", dir=str(path.parent)
    )
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="") as f:
            f.write(content)
        try:
            mode = stat.S_IMODE(os.stat(path).st_mode)
            os.chmod(temp_path, mode)
        except OSError:
            pass
        os.replace(temp_path, path)
    except BaseException:
        try:
            os.unlink(temp_path)
        except OSError:
            pass
        raise


def resolve_existing(
    word: str,
    existing: list[tuple[int, str]],
    entry: str,
    dry_run: bool,
    use_default: bool,
) -> str:
    """处理同词已存在的情况，返回 exact / skip / append / overwrite / dry-run。"""
    # 只有唯一一条且完全相同时才直接跳过；存在多条时仍允许用户选择覆盖清理
    if len(existing) == 1 and existing[0][1] == entry:
        return "exact"

    print(f"“{word}”已存在：")
    for _, content in existing:
        print(f"  现有：{display_line(content)}")

    if dry_run:
        return "dry-run"
    if use_default:
        raise Abort(
            "错误：目标词库中已存在该词但条目不同，"
            "请去掉 --default 进行交互处理。"
        )
    if not sys.stdin.isatty():
        raise Abort("错误：目标词库中已存在该词，需要交互选择覆盖/追加/跳过。")

    while True:
        raw = read_input("  [o] 覆盖  [a] 追加异读  [s] 跳过（默认 s）：").lower()
        if raw in ("q", "quit"):
            raise Abort("已取消，未修改词库。", code=0)
        if raw in ("", "s", "skip", "跳过"):
            return "skip"
        if raw in ("o", "overwrite", "覆盖"):
            return "overwrite"
        if raw in ("a", "append", "追加"):
            return "append"
        print("请输入 o、a 或 s。")


def build_entry(
    word: str,
    weight: int,
    readings: dict[str, list[tuple[str, int]]],
    prompter: Prompter,
) -> str:
    syllables: list[str] = []
    for index, char in enumerate(word, 1):
        options = readings.get(char)
        if options:
            pinyin = prompter.choose_reading(char, options)
        else:
            pinyin = prompter.prompt_missing(char)
        syllables.append(pinyin)
        print(f"[{index}/{len(word)}] {char} → {pinyin}")
    return f"{word}\t{' '.join(syllables)}\t{weight}"


def run(args: argparse.Namespace) -> int:
    if args.input is not None:
        if args.word is not None:
            # 位置参数在批量模式下没有词语可填，允许把它当作词频使用
            if args.weight is None and args.word.isdigit():
                args.weight = args.word
                args.word = None
            else:
                raise Abort(
                    "错误：使用 --input 时不能再提供词语位置参数；"
                    "如需设置词频请用 --weight。"
                )
        words = load_words(args.input)
        is_batch = True
    else:
        word = args.word
        if not word:
            raise Abort("错误：请提供词语，或用 --input 指定词表文件。")
        validate_word(word)
        words = [word]
        is_batch = False

    if args.weight is not None and args.weight_opt is not None:
        raise Abort("错误：不能同时使用位置参数词频和 --weight。")
    raw_weight = args.weight_opt if args.weight_opt is not None else args.weight

    if raw_weight is None:
        weight = DEFAULT_WEIGHT
    else:
        try:
            weight = int(raw_weight)
        except (TypeError, ValueError):
            raise Abort(f"错误：词频必须是整数，收到 {raw_weight!r}。")
        if weight < 0:
            raise Abort("错误：词频不能为负数。")

    dict_path = (
        Path(args.file).expanduser() if args.file is not None else DEFAULT_DICT
    )
    if not dict_path.is_file():
        raise Abort(f"错误：目标词库不存在：{dict_path}")

    text = read_dict(dict_path)
    lines = text.splitlines(keepends=True)
    body_start = find_body_start(lines)
    if body_start is None:
        raise Abort(
            f"错误：{dict_path} 中未找到以 --- 开始、以 ... 结束的词库头部。"
        )
    newline = detect_newline(text)

    readings = load_readings(ZI_CSV)
    allowed = build_allowed_chars(readings)
    prompter = Prompter(args.default, allowed)

    default_note = "（默认）" if raw_weight is None else ""
    if is_batch:
        print(
            f"共 {len(words)} 个词，频率：{weight}{default_note}\n"
            f"目标：{dict_path}"
        )

    stats = {
        "append": 0,
        "overwrite": 0,
        "skip": 0,
        "exact": 0,
        "dry-run": 0,
    }
    changed = False
    last_action = "append"
    total = len(words)

    for position, word in enumerate(words, 1):
        prefix = f"[{position}/{total}] " if is_batch else ""
        print(f"{prefix}词：{word}    频率：{weight}{default_note}")

        entry = build_entry(word, weight, readings, prompter)
        print(f"条目：{display_line(entry)}")
        if not is_batch:
            print(f"目标：{dict_path}")

        existing = find_word_lines(lines, body_start, word)
        action = "append"
        if existing:
            action = resolve_existing(
                word, existing, entry, args.dry_run, args.default
            )

        if args.dry_run or action == "dry-run":
            if not args.no_sort:
                sort_key = entry_sort_key(entry)
                print(f"排序：字数 {sort_key[0]}，首音节 {sort_key[1]}")
            print("（dry-run：未写入文件）")
            stats[action if action in stats else "dry-run"] += 1
            continue
        if action == "exact":
            print("已存在相同条目，未修改词库。")
            stats["exact"] += 1
            continue
        if action == "skip":
            print("已跳过，未修改词库。")
            stats["skip"] += 1
            continue

        if action == "overwrite":
            text = overwrite_entry(
                text, lines, body_start, word, entry, newline
            )
            stats["overwrite"] += 1
        else:
            text = append_entry(text, entry, newline)
            stats["append"] += 1

        changed = True
        last_action = action
        lines = text.splitlines(keepends=True)

    if args.dry_run:
        if is_batch:
            print(
                f"完成（dry-run）：新增 {stats['append']}，"
                f"覆盖 {stats['overwrite']}，跳过 {stats['skip']}，"
                f"已存在相同 {stats['exact']}，待处理冲突 {stats['dry-run']}。"
            )
        return 0

    if not changed:
        if is_batch:
            print(
                f"完成：未新增词条（跳过 {stats['skip']}，"
                f"已存在相同 {stats['exact']}）。"
            )
        else:
            print("未修改词库。")
        return 0

    if not args.no_sort:
        text = sort_body(text, body_start, newline)

    try:
        atomic_write(dict_path, text)
    except OSError as exc:
        raise Abort(f"错误：写入失败：{exc}")

    sort_note = "" if args.no_sort else "，已按字数与首字排序"
    if is_batch:
        print(
            f"完成：新增 {stats['append']}，覆盖 {stats['overwrite']}，"
            f"跳过 {stats['skip']}，已存在相同 {stats['exact']}。"
        )
        print(
            f"已写入词库{sort_note}。"
            "如使用 Rime，请重新部署使词库生效。"
        )
    else:
        action_label = "覆盖" if last_action == "overwrite" else "追加"
        print(
            f"已{action_label}写入词库{sort_note}。"
            "如使用 Rime，请重新部署使词库生效。"
        )
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="向 Rime 用户词库追加词条，读音取自 tools/zi.csv",
    )
    parser.add_argument(
        "word",
        nargs="?",
        default=None,
        help="待添加词语（与 --input 二选一）",
    )
    parser.add_argument(
        "weight",
        nargs="?",
        default=None,
        metavar="词频",
        help=f"词频（非负整数），默认 {DEFAULT_WEIGHT}",
    )
    parser.add_argument(
        "-i",
        "--input",
        default=None,
        metavar="PATH",
        help="输入词表文件，每行一个词；空行与 # 开头的行会被忽略",
    )
    parser.add_argument(
        "--weight",
        dest="weight_opt",
        default=None,
        metavar="词频",
        help="批量模式下为所有词设置词频",
    )
    parser.add_argument(
        "--file",
        default=None,
        metavar="PATH",
        help="目标词库，默认 dicts/user.dict.yaml",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="只显示结果，不写入文件",
    )
    parser.add_argument(
        "--default",
        action="store_true",
        help="非交互模式：多音字自动选择最高频读音",
    )
    parser.add_argument(
        "--no-sort",
        action="store_true",
        help="不排序，直接追加到词库末尾",
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return run(args)
    except Abort as exc:
        sys.stdout.flush()
        print(str(exc), file=sys.stderr)
        return exc.code
    except KeyboardInterrupt:
        sys.stdout.flush()
        print("已取消，未修改词库。", file=sys.stderr)
        return 130


if __name__ == "__main__":
    sys.exit(main())
