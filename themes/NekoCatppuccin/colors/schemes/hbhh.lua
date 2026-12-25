-- SPDX-License-Identifier: GPL-3.0-or-later
-- 思无邪系列配色 · 纯真：灰白 / 灰黑

local B = require("colors.builder")

return B.pair(
  {
    id = "default",
    name = "灰白",
    dir = "思无邪/纯真/灰白/",
    colors = {
      back_color = "#FDFDFD",
      keyboard_back_color = "#D0D3DC",
      text_color = "#535353",
      hilited_candidate_text_color = "#DC143C",
      hilited_text_color = "#FF1900",
      key_text_color = "#535353",
      off_key_text_color = "#323232",
      hilited_off_key_back_color = "思无邪/纯真/灰白/gnh.9.png",
      on_key_text_color = "#E9300E",
      hilited_popup_back_color = "#3266A0",
      liquid_keyboard_divider_color = "#D0D3DC",
      func_hilited_key_back_color = "思无邪/纯真/灰白/gnh.9.png",
      comma_key_back_color = "思无邪/纯真/灰白/zj.9.png",
      comma_hilited_key_back_color = "思无邪/纯真/灰白/zjh.9.png",
      period_key_back_color = "思无邪/纯真/灰白/zj.9.png",
      period_hilited_key_back_color = "思无邪/纯真/灰白/zjh.9.png",
      enter_key_back_color = "思无邪/纯真/灰白/hc.9.png",
      enter_hilited_key_back_color = "思无邪/纯真/灰白/hch.9.png",
      enter_key_text_color = "#F9F9F9",
      enter_key_symbol_color = "#F9F9F9"
    }
  },
  {
    id = "default_dark",
    name = "灰黑",
    dir = "思无邪/纯真/灰黑/",
    colors = {
      back_color = "#3A3A3A",
      keyboard_back_color = "#292929",
      text_color = "#DDDDDD",
      hilited_candidate_text_color = "#FF6666",
      hilited_text_color = "#FF6666",
      key_text_color = "#DDDDDD",
      off_key_text_color = "#DDDDDD",
      hilited_off_key_back_color = "思无邪/纯真/灰黑/gnh.9.png",
      on_key_text_color = "#E9300E",
      hilited_popup_back_color = "#3266A0",
      func_hilited_key_back_color = "思无邪/纯真/灰黑/gnh.9.png",
      comma_key_back_color = "思无邪/纯真/灰黑/zj.9.png",
      comma_hilited_key_back_color = "思无邪/纯真/灰黑/zjh.9.png",
      period_key_back_color = "思无邪/纯真/灰黑/zj.9.png",
      period_hilited_key_back_color = "思无邪/纯真/灰黑/zjh.9.png"
    }
  }
)
