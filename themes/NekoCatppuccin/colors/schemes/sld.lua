-- SPDX-License-Identifier: GPL-3.0-or-later
-- 思无邪系列配色 · 时尚·壹：森 · 零度

local B = require("colors.builder")

local DIR_LIGHT = "思无邪/时尚·壹/森 · 零度/"
local DIR_DARK = "思无邪/时尚·壹/森 · 零度  •  深色/"

return B.pair(
  {
    id = "s1",
    name = "森 · 零度",
    dir = DIR_LIGHT,
    colors = {
      back_color = "#D1D2CF",
      keyboard_back_color = "jp.9.png",
      text_color = "#303336",
      hilited_candidate_text_color = "#DC143C",
      hilited_text_color = "#FF1900",
      key_text_color = "#303336",
      off_key_text_color = "#303336",
      on_key_text_color = "#AA5034",
      hilited_popup_back_color = "#363B39",
      func_key_back_color = "tg.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      num_key_back_color = "tg.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png",
      enter_key_text_color = "#CFD0CC",
      enter_key_symbol_color = "#CFD0CC",
      enter_hilited_key_text_color = "#303336",
      enter_hilited_key_symbol_color = "#303336",
      kp1_key_back_color = "1.9.png",
      kp1_hilited_key_back_color = "1h.9.png"
    }
  },
  {
    id = "s2",
    name = "森 · 零度  •  深色",
    dir = DIR_DARK,
    colors = {
      back_color = "#2D2F2E",
      keyboard_back_color = "jp.9.png",
      text_color = "#E9E9E9",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#E9E9E9",
      off_key_text_color = "#E9E9E9",
      on_key_text_color = "#E57C5C",
      hilited_popup_back_color = "#636460",
      func_key_back_color = "tg.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      num_key_back_color = "tg.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png",
      enter_key_text_color = "#CFD0CC",
      enter_key_symbol_color = "#CFD0CC",
      kp1_key_back_color = "1.9.png",
      kp1_hilited_key_back_color = "1h.9.png"
    }
  }
)
