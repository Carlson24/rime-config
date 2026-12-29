#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# 将 FlyPY 解包产物中的 dict.yaml 转换为 Rime rewriter 使用的文本格式。
#
# 用法:
#   python3 tools/convert_flypy_rewriter.py
#   python3 tools/convert_flypy_rewriter.py -i <unpack 目录> -o <输出目录>
#
# 输入默认: tools/flypy/unpack（unpack_flypy.py 的平铺输出）
# 输出默认: tools/flypy/coverd（全部为 .tsv）
#
# 输出格式:
#   code<TAB>text
#
# 转换规则:
#   - 读取 YAML 头部的 columns 列定义，取 text / code 两列
#   - 忽略空行与 # 注释行，去掉 weight / platform 等附加列
#   - $CC("羊", type("羊")) 展开为词条文本「羊」
#   - 其他无法静态表示的 $CC/$AA/$SS 宏命令跳过
#   - 82_upj 的 code 前加 "\"，83_pz 的 code 前加 "oc"
#   - 31_vt、32_yh、81_kf 以及 00_xh 不在 dict.yaml 转换范围内
#   - dual.dict.yaml 只转换普通 5 列且 replace=0 的上下文补全规则
#   - 双检输出为 prefix<TAB>suffix<TAB>code，跳过 replace=1 规则、多段 & 联想链和 ohbm 联想链
#   - 转换后由 00_xh.tsv、11_fl.tsv、51_qmc.tsv 生成 flypy_fixed.tsv

import re
import sys
import shutil
import argparse
from pathlib import Path
from typing import Dict, List, Sequence, Tuple

INPUT_DIR_DEFAULT = "tools/flypy/unpack"
OUTPUT_DIR_DEFAULT = "tools/flypy/coverd"
FIXED_OUTPUT_DEFAULT = "tools/flypy/coverd/fixed_tips.tsv"
FIXED_SYMBOL = " \uf8d1"

# 源文件名（不含 .dict.yaml） -> code 前缀
CONVERT_FILES: Dict[str, str] = {
    "11_fl": "",
    "21_yj": "",
    "22_ej": "",
    "41_fh": "",
    "42_xz": "",
    "51_qmc": "",
    "52_upz": "",
    "53_qmz": "",
    "82_upj": "\\",
    "83_pz": "oc",
}

# $CC("标签", type("词条"))，支持转义字符
CC_TYPE_RE = re.compile(r'^\$CC\("(?:[^"\\]|\\.)*",\s*type\("((?:[^"\\]|\\.)*)"\)\)$')
COMMAND_PREFIXES = ("$CC(", "$AA(", "$SS(")

ESCAPE_MAP = {
    r"\\": "\\",
    r"\"": '"',
    r"\t": "\t",
    r"\n": "\n",
    r"\r": "\r",
}


def unescape_c_string(s: str) -> str:
    """还原双引号字符串中的常见转义序列。"""
    return re.sub(
        r"\\([\\\"tnr])",
        lambda m: ESCAPE_MAP[m.group(0)],
        s,
    )


def parse_columns(lines: List[str]) -> Tuple[int, int]:
    """从 YAML 头部解析 text / code 所在列索引。"""
    in_columns = False
    names: List[str] = []
    for line in lines:
        stripped = line.strip()
        if stripped == "columns:":
            in_columns = True
            continue
        if in_columns:
            if stripped.startswith("- "):
                names.append(stripped[2:].strip())
                continue
            break

    try:
        text_idx = names.index("text")
        code_idx = names.index("code")
    except ValueError as e:
        raise ValueError(f"columns 中缺少 text/code 列: {names}") from e
    return text_idx, code_idx


def convert_dict_file(
    src_path: Path, out_path: Path, code_prefix: str = ""
) -> Tuple[int, int]:
    """转换单个 dict.yaml，返回 (输出条目数, 跳过的宏命令数)。"""
    lines = src_path.read_text(encoding="utf-8-sig").splitlines()

    try:
        terminator = next(i for i, line in enumerate(lines) if line.strip() == "...")
    except StopIteration as e:
        raise ValueError(f"{src_path.name}: 找不到 YAML 头部结束符 ...") from e

    text_idx, code_idx = parse_columns(lines[:terminator])

    rows: List[str] = []
    skipped_commands = 0

    for raw in lines[terminator + 1 :]:
        stripped = raw.strip()
        if not stripped or stripped.startswith("#"):
            continue

        parts = raw.split("\t")
        if len(parts) <= max(text_idx, code_idx):
            continue

        text = parts[text_idx]
        code = parts[code_idx]

        if text.startswith(COMMAND_PREFIXES):
            m = CC_TYPE_RE.match(text)
            if not m:
                skipped_commands += 1
                continue
            text = unescape_c_string(m.group(1))

        rows.append(f"{code_prefix}{code}\t{text}\n")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as fout:
        fout.writelines(rows)

    return len(rows), skipped_commands


def convert_dual_file(
    src_path: Path, out_path: Path
) -> Tuple[int, int]:
    """转换双检规则中的上下文补全，返回 (输出条目数, 跳过条目数)。

    只保留普通 5 列且 replace=0 的上下文补全规则，输出 prefix<TAB>suffix<TAB>code。
    跳过 replace=1 的替换规则、多段 & 联想链、ohbm 联想链以及字段数异常的行。
    """
    lines = src_path.read_text(encoding="utf-8-sig").splitlines()

    try:
        terminator = next(i for i, line in enumerate(lines) if line.strip() == "...")
    except StopIteration as e:
        raise ValueError(f"{src_path.name}: 找不到 YAML 头部结束符 ...") from e

    rows: List[str] = []
    skipped = 0

    for raw in lines[terminator + 1 :]:
        stripped = raw.strip()
        if not stripped or stripped.startswith("#"):
            continue

        sep = "#" if "#" in raw else ("&" if "&" in raw else "")
        if not sep:
            skipped += 1
            continue

        parts = raw.split(sep)
        if len(parts) != 5 or parts[4] != "0":
            skipped += 1
            continue

        prefix, suffix, code = parts[0], parts[1], parts[2]
        if code == "ohbm":
            skipped += 1
            continue
        rows.append(f"{prefix}\t{suffix}\t{code}\n")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as fout:
        fout.writelines(rows)

    return len(rows), skipped


def generate_fixed_table(input_paths: Sequence[Path], out_path: Path) -> int:
    """由 00_xh / 11_fl / 51_qmc 生成 fixed_tips.tsv，返回输出行数。"""
    best: Dict[str, str] = {}
    best_len: Dict[str, int] = {}
    order: List[str] = []

    for path in input_paths:
        if not path.is_file():
            raise FileNotFoundError(f"缺少输入文件: {path}")
        with open(path, "r", encoding="utf-8") as fin:
            for line in fin:
                line = line.rstrip("\n").rstrip("\r")
                if not line:
                    continue
                parts = line.split("\t")
                if len(parts) < 2:
                    continue
                code, value = parts[0], parts[1]
                lc = len(code)
                lv = len(value)

                if 1 <= lc <= 4 and lv == 1:
                    continue
                if lc == 4 and lv in (2, 3):
                    continue

                if value not in best:
                    order.append(value)
                    best[value] = code
                    best_len[value] = lc
                elif lc < best_len[value]:
                    best[value] = code
                    best_len[value] = lc

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as fout:
        for value in order:
            fout.write(f"{best[value]}{FIXED_SYMBOL}\t{value}\n")
    return len(order)


def main():
    parser = argparse.ArgumentParser(
        description="将 FlyPY 解包词库转换为 rewriter 的 tsv 格式，并生成 flypy_fixed.tsv。"
    )
    parser.add_argument(
        "-i",
        "--input-dir",
        default=INPUT_DIR_DEFAULT,
        help=f"unpack 输出目录（默认：{INPUT_DIR_DEFAULT}）",
    )
    parser.add_argument(
        "-o",
        "--output-dir",
        default=OUTPUT_DIR_DEFAULT,
        help=f"tsv 输出目录（默认：{OUTPUT_DIR_DEFAULT}）",
    )
    parser.add_argument(
        "--fixed-output",
        default=FIXED_OUTPUT_DEFAULT,
        help=f"flypy_fixed.tsv 输出路径（默认：{FIXED_OUTPUT_DEFAULT}）",
    )
    parser.add_argument(
        "--no-fixed",
        action="store_true",
        help="只转换词典，不生成 flypy_fixed.tsv",
    )
    args = parser.parse_args()

    input_dir = Path(args.input_dir)
    output_dir = Path(args.output_dir)

    if not input_dir.is_dir():
        print(f"错误: 输入目录不存在: {input_dir}")
        return 1

    xh_src = input_dir / "00_xh.tsv"
    if xh_src.is_file():
        xh_out = output_dir / "00_xh.tsv"
        xh_out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(xh_src, xh_out)
        print(f"同步: {xh_src.name} → {xh_out}")

    for name, prefix in CONVERT_FILES.items():
        src_path = input_dir / f"{name}.dict.yaml"
        if not src_path.is_file():
            print(f"跳过缺失文件: {src_path}")
            continue

        out_path = output_dir / f"{name}.tsv"
        try:
            count, skipped = convert_dict_file(src_path, out_path, prefix)
        except ValueError as e:
            print(f"错误: {e}")
            return 1
        extra = f"，跳过宏命令 {skipped} 条" if skipped else ""
        print(f"转换: {src_path.name} → {out_path.name} ({count} 条{extra})")

    dual_src = input_dir / "dual.dict.yaml"
    if dual_src.is_file():
        dual_out = output_dir / "dual.tsv"
        try:
            dual_count, dual_skipped = convert_dual_file(dual_src, dual_out)
        except ValueError as e:
            print(f"错误: {e}")
            return 1
        print(
            f"转换: {dual_src.name} → {dual_out.name} "
            f"({dual_count} 条，跳过 {dual_skipped} 条)"
        )
    else:
        print(f"跳过缺失文件: {dual_src}")

    if not args.no_fixed:
        fixed_inputs = [
            output_dir / "00_xh.tsv",
            output_dir / "11_fl.tsv",
            output_dir / "51_qmc.tsv",
        ]
        fixed_output = Path(args.fixed_output)
        try:
            fixed_count = generate_fixed_table(fixed_inputs, fixed_output)
        except FileNotFoundError as e:
            print(f"错误: {e}", file=sys.stderr)
            return 1
        print(f"生成: {fixed_output} ({fixed_count} 行)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
