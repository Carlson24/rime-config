-- SPDX-License-Identifier: GPL-3.0-or-later
-- 思无邪系列配色 · 国风·贰：宋 · 落纸云烟

local B = require("colors.builder")

local DIR_LIGHT = "思无邪/国风·贰/宋 · 落纸云烟/"
local DIR_DARK = "思无邪/国风·贰/宋 · 落纸云烟  •  深色/"

return B.pair(
  {
    id = "j1",
    name = "宋 · 落纸云烟",
    dir = DIR_LIGHT,
    colors = {
      back_color = "#CDC2BF",
      keyboard_back_color = "jp.9.png",
      text_color = "#403A38",
      hilited_candidate_text_color = "#DC143C",
      hilited_text_color = "#FF1900",
      key_text_color = "#5F5856",
      off_key_text_color = "#5F5856",
      hilited_off_key_back_color = "zj.9.png",
      on_key_text_color = "#AA5034",
      hilited_popup_back_color = "#D16241",
      func_key_back_color = "kgh.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      backspace_hilited_key_back_color = "hc.9.png",
      num_key_back_color = "sz.9.png",
      space_key_back_color = "kg.9.png",
      space_hilited_key_back_color = "kgh.9.png",
      enter_key_back_color = "hc.9.png",
      enter_hilited_key_back_color = "sz.9.png",
      backspace_key_text_color = "#F3EFEE",
      enter_key_text_color = "#F3EFEE",
      enter_key_symbol_color = "#F3EFEE",
      enter_hilited_key_text_color = "#5F5856",
      enter_hilited_key_symbol_color = "#5F5856"
    }
  },
  {
    id = "j2",
    name = "宋 · 落纸云烟  •  深色",
    dir = DIR_DARK,
    colors = {
      back_color = "#3C3736",
      keyboard_back_color = "jp.9.png",
      text_color = "#EBDDD8",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#EBDDD8",
      off_key_text_color = "#EBDDD8",
      hilited_off_key_back_color = "zj.9.png",
      on_key_text_color = "#E57C5C",
      hilited_popup_back_color = "#D16241",
      func_key_back_color = "gnf.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      shift_key_back_color = "gn.9.png",
      clear_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      backspace_key_back_color = "tg.9.png",
      num_key_back_color = "sz.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "sz.9.png"
    }
  }
)
