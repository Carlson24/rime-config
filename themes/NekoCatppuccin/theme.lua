-- SPDX-License-Identifier: GPL-3.0-or-later

-- LyraIME 主题 NekoCatppuccin

local theme = theme {
  -- ========================================================================
  -- 元数据
  -- ========================================================================
  name = "NekoCatppuccin",
  version = "5.6",
  author = "Carlson24(鹤衔春雪)",

  style = merge(require("style.general"), style {
    keyboard_height = 255,
    keyboard_height_land = 150
  }),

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
  tool_bar = require("ui.toolbar"),
  keyboard_order = require("keyboard_order"),
  preset_keyboards = require("layouts.presets"),
  liquid_keyboard = require("ui.liquid")
}

return theme
