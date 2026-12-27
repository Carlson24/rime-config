#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# 从 WindInput/FlyPY 安装包提取 data/schemas/flypy 下的文件，并将 wdat 词典解包为 TSV。
#
# 用法:
#   python3 tools/unpack_flypy.py
#   python3 tools/unpack_flypy.py -i FlyPY-Setup.exe -o out/unpack
#
# 行为:
#   1. 解析 WINDPKG v3 自解压安装包（footer + header + zstd 固实压缩块），
#      仅提取路径以 data/schemas/flypy/ 开头的条目，校验大小与 CRC32。
#   2. 对提取结果中所有 *.wdat 解包（支持 WDAT v6 及文本池混淆标志），
#      按 order 排序后输出同名 .tsv：仅保留「编码\t词条」两列。
#   3. 输出文件直接平铺到输出目录（默认 tools/flypy/unpack）。

import os
import sys
import glob
import zlib
import struct
import argparse
import subprocess
from pathlib import Path
from typing import Dict, List, Tuple

EXE_DEFAULT = "tools/flypy/FlyPY-Setup*.exe"
OUTPUT_DIR_DEFAULT = "tools/flypy/unpack"

HEADER_MAGIC = b"WINDPKG\0"
FOOTER_MAGIC = b"WINDEND\0"
SCHEMA_PREFIX = "data/schemas/flypy/"

WDAT_MAGIC = b"WDAT"
WDAT_VERSION = 6
WDAT_OBFUSCATED = 1 << 31
WDAT_HEADER_SIZE = 48
WDAT_LEAF_SIZE = 8
WDAT_ENTRY_SIZE = 22


class ArchiveError(Exception):
    pass


class WdatError(Exception):
    pass


# ---------- 第一步：提取安装包中的词库文件 ----------
def parse_windpkg(data: bytes) -> Tuple[List[Tuple[str, int, int, int]], bytes]:
    """解析 WINDPKG v3 头部，返回 [(path, offset, size, crc32), ...] 与压缩块。"""
    if len(data) < 16 or data[-8:] != FOOTER_MAGIC:
        raise ArchiveError("不是有效的 WINDPKG 安装包（缺少 WINDEND footer）")

    header_off = struct.unpack_from("<Q", data, len(data) - 16)[0]
    if header_off >= len(data) or data[header_off : header_off + 8] != HEADER_MAGIC:
        raise ArchiveError("找不到 WINDPKG 头部或头部 magic 无效")

    pos = header_off + 8
    version, compression = struct.unpack_from("<IB", data, pos)
    pos += 5
    if version != 3:
        raise ArchiveError(f"不支持的 WINDPKG 版本: {version}（仅支持 v3）")
    if compression != 0:
        raise ArchiveError(
            f"不支持的压缩类型: {compression}（仅支持 zstd / 0）"
        )

    def read_blob(what: str) -> bytes:
        nonlocal pos
        if pos + 4 > len(data):
            raise ArchiveError(f"头部截断: {what} 长度缺失")
        length = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        if pos + length > len(data):
            raise ArchiveError(f"头部截断: {what} 数据不足")
        blob = data[pos : pos + length]
        pos += length
        return blob

    read_blob("manifest")
    read_blob("logo")

    if pos + 12 > len(data):
        raise ArchiveError("头部截断: entry_count / solid_size 缺失")
    entry_count, solid_size = struct.unpack_from("<IQ", data, pos)
    pos += 12

    entries = []
    for _ in range(entry_count):
        if pos + 2 > len(data):
            raise ArchiveError("头部截断: 条目路径长度缺失")
        path_len = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        if pos + path_len + 28 > len(data):
            raise ArchiveError("头部截断: 条目记录不完整")
        path = data[pos : pos + path_len].decode("utf-8")
        pos += path_len
        offset, _compressed_size, original_size, crc32 = struct.unpack_from(
            "<QQQI", data, pos
        )
        pos += 28
        entries.append((path, offset, original_size, crc32))

    if solid_size > header_off:
        raise ArchiveError("固实压缩块大小越界")
    block_start = header_off - solid_size
    compressed = data[block_start:header_off]
    return entries, compressed


def decompress_zstd(compressed: bytes) -> bytes:
    """调用系统 zstd 解压固实块。"""
    try:
        proc = subprocess.run(
            ["zstd", "-d", "-c"],
            input=compressed,
            capture_output=True,
        )
    except FileNotFoundError as e:
        raise ArchiveError("未找到 zstd 命令，请先安装 zstd") from e
    if proc.returncode != 0:
        msg = proc.stderr.decode("utf-8", errors="replace").strip()
        raise ArchiveError(f"zstd 解压失败: {msg}")
    return proc.stdout


def extract_schema_files(exe_path: Path, output_dir: Path) -> List[Path]:
    """从安装包中仅提取 data/schemas/flypy/ 下的文件，返回提取出的文件路径。"""
    data = exe_path.read_bytes()
    entries, compressed = parse_windpkg(data)
    stream = decompress_zstd(compressed)

    selected = [e for e in entries if e[0].startswith(SCHEMA_PREFIX)]
    if not selected:
        raise ArchiveError(f"安装包中未找到 {SCHEMA_PREFIX} 下的文件")

    extracted: List[Path] = []
    root = output_dir.resolve()
    for path, offset, size, crc32 in selected:
        name = Path(path).name
        if not name or name in (".", ".."):
            raise ArchiveError(f"非法输出文件名: {path}")
        # 平铺输出；同时防止路径穿越
        dest = (output_dir / name).resolve()
        if os.path.commonpath([str(dest), str(root)]) != str(root):
            raise ArchiveError(f"非法输出路径: {path}")

        content = stream[offset : offset + size]
        if len(content) != size:
            raise ArchiveError(f"文件大小不匹配: {path}")
        actual_crc = zlib.crc32(content) & 0xFFFFFFFF
        if actual_crc != crc32:
            raise ArchiveError(
                f"CRC32 校验失败: {path}（期望 {crc32:#x}，实际 {actual_crc:#x}）"
            )

        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(content)
        extracted.append(dest)
        print(f"提取: {name} ({size} 字节)")

    return extracted


# ---------- 第二步：解包 WDAT 词典 ----------
# 文本池混淆：按池内偏移生成掩码字节再异或（与 WindInput datformat.rs 一致）
def deobfuscate_pool(pool: bytes) -> bytes:
    out = bytearray(pool)
    for i, b in enumerate(out):
        x = ((i * 0x9E3779B1) & 0xFFFFFFFF) ^ 0x5A173C2D
        mask = (x ^ (x >> 15) ^ (x >> 7)) & 0xFF
        out[i] = b ^ mask
    return bytes(out)


def read_charmap(data: bytes, off: int) -> Dict[int, int]:
    """读取 CharMap 偏移，返回 {紧凑码: 原始字节}。"""
    max_code = struct.unpack_from("<i", data, off)[0]
    rev: Dict[int, int] = {}
    for b in range(256):
        code = struct.unpack_from("<i", data, off + 4 + b * 4)[0]
        if 0 < code <= max_code:
            rev[code] = b
    return rev


def iter_wdat_entries(
    data: bytes,
    pool: bytes,
    dat_off: int,
    leaf_off: int,
    entry_off: int,
    dat_size: int,
    rev_map: Dict[int, int],
):
    """遍历 Double-Array Trie，产出 (编码, 词条, weight, order, boundary)。"""
    base = struct.unpack_from(f"<{dat_size}i", data, dat_off)
    check = struct.unpack_from(f"<{dat_size}i", data, dat_off + dat_size * 4)
    bytes_by_code = sorted(rev_map.items())

    def dump_leaf(leaf: int):
        o = leaf_off + leaf * WDAT_LEAF_SIZE
        eoff, elen, _ = struct.unpack_from("<IHH", data, o)
        base_o = entry_off + eoff
        for i in range(elen):
            o = base_o + i * WDAT_ENTRY_SIZE
            if o + WDAT_ENTRY_SIZE > len(data):
                break
            text_off, text_len, weight, order, boundary = struct.unpack_from(
                "<IHiiQ", data, o
            )
            text = pool[text_off : text_off + text_len].decode("utf-8")
            yield text, weight, order, boundary

    stack: List[Tuple[int, bytes]] = [(0, b"")]
    while stack:
        state, prefix = stack.pop()
        for code, b in reversed(bytes_by_code):
            target = base[state] + code
            if 0 <= target < dat_size and check[target] == state:
                stack.append((target, prefix + bytes([b])))

        terminal = base[state]
        if (
            0 <= terminal < dat_size
            and check[terminal] == state
            and base[terminal] < 0
        ):
            code_str = prefix.decode("ascii")
            for text, weight, order, boundary in dump_leaf(-base[terminal] - 1):
                yield code_str, text, weight, order, boundary


def dump_wdat(wdat_path: Path, out_path: Path, section: str = "main") -> int:
    """将 WDAT 文件的主表或简拼区段导出为 TSV，返回条目数。"""
    data = wdat_path.read_bytes()
    if len(data) < WDAT_HEADER_SIZE:
        raise WdatError(f"{wdat_path.name}: 文件过短")
    if data[:4] != WDAT_MAGIC:
        raise WdatError(f"{wdat_path.name}: WDAT magic 无效")

    (
        _magic,
        raw_version,
        dat_size,
        _leaf_count,
        dat_off,
        leaf_off,
        entry_off,
        str_off,
        abbrev_off,
        _meta_off,
        _entry_count,
        char_map_off,
    ) = struct.unpack_from("<4s11I", data, 0)

    version = raw_version & 0x7FFFFFFF
    obfuscated = bool(raw_version & WDAT_OBFUSCATED)
    if version != WDAT_VERSION:
        raise WdatError(
            f"{wdat_path.name}: 不支持的 WDAT 版本 {version}（仅支持 v{WDAT_VERSION}）"
        )

    if section == "main":
        view = (dat_off, leaf_off, entry_off, dat_size, char_map_off)
    else:
        if not abbrev_off or abbrev_off + 24 > len(data):
            return 0
        a_dat_size = struct.unpack_from("<I", data, abbrev_off)[0]
        a_dat_off = struct.unpack_from("<I", data, abbrev_off + 8)[0]
        a_leaf_off = struct.unpack_from("<I", data, abbrev_off + 12)[0]
        a_entry_off = struct.unpack_from("<I", data, abbrev_off + 16)[0]
        a_char_map_off = struct.unpack_from("<I", data, abbrev_off + 20)[0]
        view = (a_dat_off, a_leaf_off, a_entry_off, a_dat_size, a_char_map_off)

    v_dat_off, v_leaf_off, v_entry_off, v_dat_size, v_char_map_off = view
    if v_char_map_off + 1028 > len(data) or v_dat_off + v_dat_size * 12 > len(data):
        raise WdatError(f"{wdat_path.name}: 偏移越界")

    str_end = abbrev_off if abbrev_off else char_map_off
    if str_end < str_off or str_end > len(data):
        raise WdatError(f"{wdat_path.name}: 字符串池范围无效")
    pool = data[str_off:str_end]
    if obfuscated:
        pool = deobfuscate_pool(pool)
    try:
        pool.decode("utf-8")
    except UnicodeDecodeError as e:
        raise WdatError(f"{wdat_path.name}: 文本池解码后不是合法 UTF-8") from e

    rev_map = read_charmap(data, v_char_map_off)
    rows = [
        (order, code, text)
        for code, text, _weight, order, _boundary in iter_wdat_entries(
            data, pool, v_dat_off, v_leaf_off, v_entry_off, v_dat_size, rev_map
        )
    ]
    rows.sort(key=lambda r: (r[0], r[1], r[2]))
    with open(out_path, "w", encoding="utf-8", newline="\n") as fout:
        for _order, code, text in rows:
            fout.write(f"{code}\t{text}\n")
    return len(rows)


def unpack_all_wdats(files: List[Path]):
    for path in sorted(files, key=lambda p: p.name):
        if path.suffix.lower() != ".wdat":
            continue
        main_tsv = path.with_suffix(".tsv")
        count = dump_wdat(path, main_tsv, "main")
        print(f"解包: {path.name} → {main_tsv.name} ({count} 条)")

        # 若存在简拼区段，额外导出
        data = path.read_bytes()
        abbrev_off = struct.unpack_from("<I", data, 32)[0] if len(data) >= 48 else 0
        if abbrev_off:
            abbrev_tsv = path.with_suffix(".abbrev.tsv")
            a_count = dump_wdat(path, abbrev_tsv, "abbrev")
            if a_count:
                print(f"解包: {path.name} 简拼 → {abbrev_tsv.name} ({a_count} 条)")


def resolve_exe(input_arg: str) -> Path:
    """解析安装包路径；支持通配符，多个匹配时取修改时间最新的文件。"""
    if any(ch in input_arg for ch in "*?["):
        matches = [Path(p) for p in glob.glob(input_arg) if Path(p).is_file()]
        if not matches:
            raise FileNotFoundError(f"找不到匹配的安装包: {input_arg}")
        return max(matches, key=lambda p: p.stat().st_mtime)
    return Path(input_arg)


def main():
    parser = argparse.ArgumentParser(
        description="从 FlyPY 安装包提取 data/schemas/flypy 文件并解包 wdat 词典。"
    )
    parser.add_argument(
        "-i",
        "--input",
        default=EXE_DEFAULT,
        help=f"安装包 exe 路径或通配符（默认：{EXE_DEFAULT}）",
    )
    parser.add_argument(
        "-o",
        "--output-dir",
        default=OUTPUT_DIR_DEFAULT,
        help=f"平铺输出目录（默认：{OUTPUT_DIR_DEFAULT}）",
    )
    args = parser.parse_args()

    try:
        exe_path = resolve_exe(args.input)
    except FileNotFoundError as e:
        print(f"错误: {e}", file=sys.stderr)
        return 1
    if not exe_path.is_file():
        print(f"错误: 找不到安装包: {exe_path}", file=sys.stderr)
        return 1
    print(f"安装包: {exe_path}")

    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    try:
        extracted = extract_schema_files(exe_path, output_dir)
        print(f"\n共提取 {len(extracted)} 个文件")

        wdats = [p for p in extracted if p.suffix.lower() == ".wdat"]
        unpack_all_wdats(wdats)
    except (ArchiveError, WdatError) as e:
        print(f"错误: {e}", file=sys.stderr)
        return 1

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
