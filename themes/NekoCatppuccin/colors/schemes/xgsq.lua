-- SPDX-License-Identifier: GPL-3.0-or-later
-- 思无邪系列配色 · 国风·贰：元 · 弦歌三千

local B = require("colors.builder")

local DIR_LIGHT = "思无邪/国风·贰/元 · 弦歌三千/"
local DIR_DARK = "思无邪/国风·贰/元 · 弦歌三千  •  深色/"

return B.pair(
  {
    id = "j3",
    name = "元 · 弦歌三千",
    dir = DIR_LIGHT,
    colors = {
      back_color = "#CDD9E6",
      keyboard_back_color = "#CDD9E6",
      text_color = "#697A8D",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#455361",
      off_key_text_color = "#455361",
      on_key_text_color = "#E9300E",
      hilited_popup_back_color = "#687A8B",
      func_key_back_color = "gnf.9.png",
      g_key_back_color = "g.9.png",
      g_hilited_key_back_color = "gh.9.png",
      kp5_key_back_color = "5.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      backspace_key_back_color = "tg.9.png",
      clear_key_back_color = "gn.9.png",
      shift_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      num_key_back_color = "sz.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png",
      enter_key_text_color = "#D0E0EF",
      enter_key_symbol_color = "#D0E0EF",
      enter_hilited_key_text_color = "#455361",
      enter_hilited_key_symbol_color = "#455361"
    }
  },
  {
    id = "j4",
    name = "元 · 弦歌三千  •  深色",
    dir = DIR_DARK,
    colors = {
      back_color = "#272B2F",
      keyboard_back_color = "#272B2F",
      text_color = "#E1EBF5",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#D0E0EF",
      off_key_text_color = "#D0E0EF",
      on_key_text_color = "#E9300E",
      hilited_popup_back_color = "#687A8B",
      func_key_back_color = "gnf.9.png",
      g_key_back_color = "g.9.png",
      g_hilited_key_back_color = "gh.9.png",
      kp5_key_back_color = "5.9.png",
      comma_key_back_color = "zj.9.png",
      comma_hilited_key_back_color = "zjh.9.png",
      period_key_back_color = "zj.9.png",
      period_hilited_key_back_color = "zjh.9.png",
      backspace_key_back_color = "tg.9.png",
      clear_key_back_color = "gn.9.png",
      shift_key_back_color = "gn.9.png",
      lookup_key_back_color = "gn.9.png",
      num_key_back_color = "sz.9.png",
      space_key_back_color = "kg.9.png",
      enter_key_back_color = "hc.9.png"
    }
  }
)
