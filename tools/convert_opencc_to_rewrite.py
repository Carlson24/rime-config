#!/usr/bin/env python3
"""Convert OpenCC resources into rime-rewrite data files and presets.

The converter reads the OpenCC text dictionaries (``key<TAB>value1 value2``)
and JSON conversion configs, then writes:

* one ``key<TAB>value`` line per value into ``<output>/*.txt``;
* a ``presets.yaml`` that maps every OpenCC conversion config to an ordered
  list of rewrite stages.

Only the OpenCC text dictionaries and conversion chains are used.  Internal
OpenCC settings such as ``segmentation`` and ``may_output_tofu`` have no
rewrite equivalent and are intentionally ignored.

Usage:
    python3 tools/convert_opencc_to_rewrite.py
    python3 tools/convert_opencc_to_rewrite.py --source opencc --output opencc/rewrite
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path, PurePosixPath
from typing import Iterable

# Maximum line size accepted by the rewrite compiler.
MAX_LINE_BYTES = 16 * 1024 * 1024

# Stable, readable stage names for the file groups used by the OpenCC configs.
# The key is the ordered tuple of file names; a config using a different order
# is a different stage on purpose because rewrite keeps value order.
STAGE_NAMES: dict[tuple[str, ...], str] = {
    ("CJK_Compatibility_Ideographs.txt",): "normalize",
    (
        "STPhrases.txt",
        "STPhrases_GeneratedFromRegionalPhrases.txt",
        "STCharacters.txt",
    ): "s2t_base",
    ("TSPhrases.txt", "TSCharactersExt.txt", "TSCharacters.txt"): "t2s_base",
    ("TWVariantsPhrases.txt", "TWVariants.txt"): "tw_variants",
    ("TWVariantsRevPhrases.txt", "TWVariantsRev.txt"): "tw_variants_rev",
    ("TWPhrases.txt", "TWVariantsPhrases.txt", "TWVariants.txt"): "tw_phrases",
    (
        "TWPhrasesRev.txt",
        "TWVariantsRevPhrases.txt",
        "TWVariantsRev.txt",
    ): "tw_phrases_rev",
    ("HKVariantsPhrases.txt", "HKVariants.txt"): "hk_variants",
    ("HKVariantsRevPhrases.txt", "HKVariantsRev.txt"): "hk_variants_rev",
    ("HKPhrases.txt", "HKVariantsPhrases.txt", "HKVariants.txt"): "hk_phrases",
    (
        "HKPhrasesRev.txt",
        "HKVariantsRevPhrases.txt",
        "HKVariantsRev.txt",
    ): "hk_phrases_rev",
    ("JPShinjitaiPhrases.txt", "JPShinjitaiCharacters.txt"): "jp_shinjitai",
    ("JPShinjitaiCharactersRev.txt",): "jp_shinjitai_rev",
}


def flatten_dict(node: dict) -> list[str]:
    """Return the ordered file list of a (possibly nested) OpenCC dict node."""
    files: list[str] = []
    if "file" in node:
        files.append(node["file"])
    else:
        for child in node.get("dicts", []):
            files.extend(flatten_dict(child))
    return files


def extract_stages(config: dict) -> list[list[str]]:
    """Map an OpenCC config to ordered rewrite stage file lists."""
    stages: list[list[str]] = []
    for entry in config.get("normalization", []):
        files = flatten_dict(entry.get("dict", {}))
        if files:
            stages.append(files)
    for entry in config.get("conversion_chain", []):
        files = flatten_dict(entry.get("dict", {}))
        if files:
            stages.append(files)
    return stages


def stage_name(files: list[str], fallback_index: int) -> str:
    key = tuple(files)
    if key in STAGE_NAMES:
        return STAGE_NAMES[key]
    stem = PurePosixPath(files[0]).stem if files else "stage"
    slug = "".join(ch if ch.isalnum() else "_" for ch in stem).strip("_").lower()
    return f"{slug or 'stage'}_{fallback_index}"


def read_dictionary(path: Path) -> list[tuple[str, list[str]]]:
    """Read an OpenCC text dictionary, keeping key and value order."""
    entries: list[tuple[str, list[str]]] = []
    with path.open("r", encoding="utf-8-sig", newline="") as stream:
        for line_number, raw in enumerate(stream, 1):
            line = raw.rstrip("\r\n")
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            if "\t" not in line:
                raise ValueError(
                    f"{path}:{line_number}: expected key<TAB>value"
                )
            key, value_text = line.split("\t", 1)
            if not key or not value_text:
                raise ValueError(
                    f"{path}:{line_number}: empty key or value"
                )
            values = value_text.split(" ")
            if any(not value for value in values):
                raise ValueError(
                    f"{path}:{line_number}: value contains an empty token"
                )
            entries.append((key, values))
    return entries


def write_dictionary(path: Path, entries: list[tuple[str, list[str]]]) -> int:
    """Write one line per value; return the number of written lines."""
    written = 0
    with path.open("w", encoding="utf-8", newline="\n") as stream:
        for key, values in entries:
            for value in values:
                line = f"{key}\t{value}\n"
                if len(line.encode("utf-8")) > MAX_LINE_BYTES:
                    raise ValueError(f"{path}: generated line exceeds 16 MiB")
                stream.write(line)
                written += 1
    return written


def verify_dictionary(
    source_path: Path,
    generated_path: Path,
    source_entries: list[tuple[str, list[str]]],
) -> None:
    """Check that the generated TSV groups back to the source value lists."""
    source: dict[str, list[str]] = {}
    for key, values in source_entries:
        source.setdefault(key, []).extend(values)

    generated: dict[str, list[str]] = {}
    seen_lines = 0
    with generated_path.open("r", encoding="utf-8", newline="") as stream:
        for line_number, raw in enumerate(stream, 1):
            line = raw.rstrip("\r\n")
            if not line:
                raise ValueError(f"{generated_path}:{line_number}: empty line")
            if line.startswith("\ufeff"):
                raise ValueError(f"{generated_path}:{line_number}: BOM found")
            if line.startswith("#"):
                raise ValueError(
                    f"{generated_path}:{line_number}: key starts with '#'"
                )
            if line.count("\t") != 1:
                raise ValueError(
                    f"{generated_path}:{line_number}: expected exactly one TAB"
                )
            key, value = line.split("\t", 1)
            if not key or not value:
                raise ValueError(
                    f"{generated_path}:{line_number}: empty key or value"
                )
            generated.setdefault(key, []).append(value)
            seen_lines += 1

    if source != generated:
        missing = sorted(set(source) - set(generated))
        extra = sorted(set(generated) - set(source))
        changed = [
            key
            for key in set(source) & set(generated)
            if source[key] != generated[key]
        ]
        detail = []
        if missing:
            detail.append(f"missing keys: {missing[:5]}")
        if extra:
            detail.append(f"extra keys: {extra[:5]}")
        if changed:
            detail.append(f"changed values: {changed[:5]}")
        raise ValueError(
            f"round-trip mismatch for {source_path.name}: " + "; ".join(detail)
        )
    if seen_lines != sum(len(values) for values in source.values()):
        raise ValueError(f"line count mismatch for {source_path.name}")


def render_presets(
    presets: dict[str, list[str]], stages: dict[str, list[str]]
) -> str:
    lines = ["version: 1", "", "presets:"]
    for preset in sorted(presets):
        lines.append(f"  {preset}:")
        for name in presets[preset]:
            lines.append(f"    - {name}")
    lines.append("")
    lines.append("stages:")
    for name in sorted(stages):
        lines.append(f"  {name}:")
        lines.append("    files:")
        for file_name in stages[name]:
            lines.append(f"      - {file_name}")
    lines.append("")
    return "\n".join(lines)


def load_configs(source: Path) -> dict[str, dict]:
    configs: dict[str, dict] = {}
    for path in sorted(source.glob("*.json")):
        if path.name == "opencc-resource-manifest.json":
            continue
        with path.open("r", encoding="utf-8") as stream:
            configs[path.stem] = json.load(stream)
    return configs


def convert(source: Path, output: Path) -> None:
    if not source.is_dir():
        raise SystemExit(f"source directory not found: {source}")

    configs = load_configs(source)
    if not configs:
        raise SystemExit(f"no OpenCC configs found in {source}")

    presets: dict[str, list[str]] = {}
    stages: dict[str, list[str]] = {}
    for preset, config in configs.items():
        stage_names: list[str] = []
        for files in extract_stages(config):
            name = stage_name(files, len(stages))
            if name in stages and stages[name] != files:
                raise SystemExit(
                    f"stage name collision for '{name}': {stages[name]} vs {files}"
                )
            stages[name] = files
            stage_names.append(name)
        presets[preset] = stage_names

    referenced = {name for files in stages.values() for name in files}
    available = {path.name for path in source.glob("*.txt")}
    missing = sorted(referenced - available)
    if missing:
        raise SystemExit(f"configs reference missing dictionaries: {missing}")

    output.mkdir(parents=True, exist_ok=True)

    total_in = 0
    total_out = 0
    for name in sorted(available):
        source_path = source / name
        entries = read_dictionary(source_path)
        output_path = output / name
        written = write_dictionary(output_path, entries)
        verify_dictionary(source_path, output_path, entries)
        total_in += sum(len(values) for _, values in entries)
        total_out += written

    (output / "presets.yaml").write_text(
        render_presets(presets, stages), encoding="utf-8", newline="\n"
    )

    print(f"converted {len(available)} dictionaries")
    print(f"values: {total_in} -> {total_out} lines")
    print(f"presets: {len(presets)}, stages: {len(stages)}")
    print(f"output: {output}")


def parse_args(argv: Iterable[str]) -> argparse.Namespace:
    default_source = Path(__file__).resolve().parent.parent / "opencc"
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--source",
        type=Path,
        default=default_source,
        help="OpenCC resource directory (default: plugins/rewrite/opencc)",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="output directory (default: <source>/rewrite)",
    )
    return parser.parse_args(argv)


def main(argv: Iterable[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    output = args.output or (args.source / "rewrite")
    convert(args.source, output)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
