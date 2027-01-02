// SPDX-License-Identifier: GPL-3.0-or-later
// LyraIME 视觉主题 NekoCatppuccin

{
  name: "NekoCatppuccin",
  version: "5.6",
  author: "Carlson24(鹤衔春雪)",
  style: import "NekoCatppuccin/style.libsonnet",
  palettes: {
    latte: import "NekoCatppuccin/colors/palettes/latte.libsonnet",
    mocha: import "NekoCatppuccin/colors/palettes/mocha.libsonnet"
  },
  appearance: {
    light: "default",
    dark: "default_dark"
  },
  preset_color_schemes: import "NekoCatppuccin/colors/schemes.libsonnet",
  candidates_tool: import "NekoCatppuccin/candidates.libsonnet",
  tool_bar: import "NekoCatppuccin/toolbar.libsonnet"
}
