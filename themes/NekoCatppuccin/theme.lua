-- SPDX-License-Identifier: GPL-3.0-or-later
-- LyraIME 视觉主题 NekoCatppuccin

return theme {
  name = "NekoCatppuccin",
  version = "5.6",
  author = "Carlson24(鹤衔春雪)",

  -- 视觉全局样式
  style = require("style"),

  -- 命名调色板（供配色 token 与标签颜色引用）
  palettes = {
    latte = palette(require("colors.palettes.latte")),
    mocha = palette(require("colors.palettes.mocha"))
  },

  -- 默认亮/暗配色方案
  appearance = {
    light = "default",
    dark = "default_dark"
  },

  -- 配色方案列表、候选工具栏样式、顶部工具栏样式
  preset_color_schemes = require("colors.schemes"),
  candidates_tool = require("candidates"),
  tool_bar = require("toolbar")
}
