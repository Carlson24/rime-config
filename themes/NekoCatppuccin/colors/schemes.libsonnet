// SPDX-License-Identifier: GPL-3.0-or-later
// 配色方案汇总（顺序即主题中的展示顺序）

local modules = [
  import 'NekoCatppuccin/colors/schemes/hbhh.libsonnet',
  import 'NekoCatppuccin/colors/schemes/rainbow.libsonnet',
  import 'NekoCatppuccin/colors/schemes/lzyy.libsonnet',
  import 'NekoCatppuccin/colors/schemes/xgsq.libsonnet',
  import 'NekoCatppuccin/colors/schemes/fgly.libsonnet',
  import 'NekoCatppuccin/colors/schemes/sld.libsonnet',
  import 'NekoCatppuccin/colors/schemes/zjsh.libsonnet',
];

std.flattenArrays([
  [
    entry.spec + { id: entry.id }
    for entry in moduleEntries
  ]
  for moduleEntries in modules
])
