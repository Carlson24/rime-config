-- SPDX-License-Identifier: GPL-3.0-or-later
-- 思无邪系列配色 · 国风·贰：清 · 浮光掠影

local B = require("colors.builder")

local DIR_LIGHT = "思无邪/国风·贰/清 · 浮光掠影/"
local DIR_DARK = "思无邪/国风·贰/清 · 浮光掠影  •  深色/"

return B.pair(
  {
    id = "j7",
    name = "清 · 浮光掠影",
    dir = DIR_LIGHT,
    colors = {
      back_color = "#EAEAF3",
      keyboard_back_color = "jp.9.png",
      text_color = "#414B5C",
      hilited_candidate_text_color = "#BA4444",
      hilited_text_color = "#FF1900",
      key_text_color = "#414B5C",
      off_key_text_color = "#414B5C",
      on_key_text_color = "#BA4444",
      hilited_popup_back_color = "#BC4747",
      hilited_popup_text_color = "#DDDDDD",
      func_key_back_color = "gnf.9.png",
      g_key_back_color = "g.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      backspace_key_text_color = "#DDDDDD",
      num_key_back_color = "sz.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png",
      enter_key_text_color = "#414B5C",
      enter_key_symbol_color = "#414B5C",
      kp5_key_back_color = "5.9.png"
    }
  },
  {
    id = "j8",
    name = "清 · 浮光掠影  •  深色",
    dir = DIR_DARK,
    colors = {
      back_color = "#1B201C",
      keyboard_back_color = "jp.9.png",
      text_color = "#D9E6FA",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#D6E4FB",
      off_key_text_color = "#E8F2FF",
      on_key_text_color = "#E55C5C",
      hilited_popup_back_color = "#BC4747",
      func_key_back_color = "gnf.9.png",
      g_key_back_color = "g.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      num_key_back_color = "sz.9.png",
      num_key_text_color = "#414B5C",
      num_key_symbol_color = "#414B5C",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png",
      kp5_key_back_color = "5.9.png"
    }
  }
)
