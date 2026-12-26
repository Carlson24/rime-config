-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("lib.factory")
local Kit = require("lib.kit")
local F = require("layout_metrics")

local function digit_key(style, digit, up, label, popup)
  return Kit.letter(style, {
    tap = digit,
    up = up,
    label = label,
    symbol = up,
    hint = digit,
    popup = popup
  })
end

local rows = {
  Kit.row({
    K.spacer(F.width.t9_spacer),
    digit_key("kp1", "1", "`", "分词", nil),
    digit_key("kp2", "2", "#", "ABC", { "a", "b", "c", "A", "B", "C" }),
    digit_key("kp3", "3", "@", "DEF", { "d", "e", "f", "D", "E", "F" }),
    K.backspace { width = F.width.wide_func }
  }),
  Kit.row({
    K.spacer(F.width.t9_spacer),
    digit_key("kp4", "4", "$", "GHI", { "g", "h", "i", "G", "H", "I" }),
    digit_key("kp5", "5", "%", "JKL", { "j", "k", "l", "J", "K", "L" }),
    digit_key("kp6", "6", "&", "MNO", { "m", "n", "o", "M", "N", "O" }),
    Kit.letter("clear",
      { tap = A.SidebarClear, font = F.size.func, width = F.width.wide_func })
  }),
  Kit.row({
    K.spacer(F.width.t9_spacer),
    digit_key("kp7", "7", "+", "PQRS", { "p", "q", "r", "s", "P", "Q", "R", "S" }),
    digit_key("kp8", "8", "-", "TUV", { "t", "u", "v", "T", "U", "V" }),
    digit_key("kp9", "9", "=", "WXYZ", { "w", "x", "y", "z", "W", "X", "Y", "Z" }),
    Kit.letter("func",
      { tap = "@", font = F.size.func, width = F.width.wide_func })
  }),
  Kit.row({
    Kit.letter("num",
      {
        tap = A.KeyboardT9Number,
        state = { has_menu = A.Tab },
        font = F.size.func,
        symbol = "ic@calculator-variant",
        symbol_as_text = true,
        popup = { A.Calculator, A.ThemeReload, A.Deploy },
        width =
            F.width.wide_func
      }),
    Kit.letter("slash",
      {
        tap = "/",
        up = "[",
        down = A.SchemeList,
        font = F.size.func,
        symbol = "[",
        hint = "ic@list-box-outline",
        width =
            F.width.t9_side
      }),
    K.space {},
    Kit.letter("switch",
      {
        tap = A.Keyboard45Eng,
        long = A.KeyboardList,
        up = "]",
        down = A.IMESwitch,
        font = F.size.func,
        symbol = "]",
        hint =
        "ic@web",
        width = F.width.t9_side
      }),
    Kit.letter("enter",
      {
        tap = A.Enter,
        long = A.ColorList,
        font = F.size.func,
        label =
        "enter_labels",
        width = F.width.wide_func
      })
  })
}

return K.keyboard {
  offset = { hint = { y = F.offset.func_hint_y } },
  name = "T9",
  key_xlit = "abcdefghijklmnopqrstuvwxyz>22233344455566677778889999",
  sidebar_mode = true,
  sidebar_layout = { keys = "keyboard", segment_alias = true },
  sidebar_width = F.width.sidebar,
  sidebar_position = "left",
  sidebar_round_corner = -1,
  sidebar_span_rows = 3,
  sidebar_show_items = 4,
  sidebar_symbols = { "，", "。", "？", "！", "、", "：", "；" },
  rows = rows
}
