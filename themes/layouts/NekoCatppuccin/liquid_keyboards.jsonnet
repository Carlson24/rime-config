// SPDX-License-Identifier: GPL-3.0-or-later
// 液态键盘分类入口：汇总各字符集分类、符号与历史记录分类

local GROUPS = [
  import 'layouts/NekoCatppuccin/data/liquid/symbols.libsonnet',
  import 'layouts/NekoCatppuccin/data/liquid/emoji.libsonnet',
  import 'layouts/NekoCatppuccin/data/liquid/scripts.libsonnet',
];

std.flattenArrays(GROUPS)
