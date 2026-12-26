-- SPDX-License-Identifier: GPL-3.0-or-later

-- LyraIME 主题 NekoCatppuccin

local theme = theme {
  -- ========================================================================
  -- 元数据
  -- ========================================================================
  name = "NekoCatppuccin",
  version = "5.6",
  author = "Carlson24(鹤衔春雪)",

  style = require("style.general"),

  palettes = {
    latte = palette(require("colors.palettes.latte")),
    mocha = palette(require("colors.palettes.mocha"))
  },

  appearance = {
    light = "default",
    dark = "default_dark"
  },

  preset_color_schemes = require("colors.schemes"),
  candidates_tool = require("ui.candidates"),
  tool_bar = require("ui.toolbar")
}

return theme
