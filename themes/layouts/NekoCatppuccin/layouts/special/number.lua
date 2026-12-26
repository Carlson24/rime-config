-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local function num(style, click, long, label_symbol)
  return Kit.letter(style, {
    tap = click,
    long = long,
    label_symbol = label_symbol
  })
end

local rows = {
  Kit.row({
    num("func", "+", "%"),
    Kit.letter("kp1", { tap = "7" }),
    Kit.letter("kp2", { tap = "8" }),
    Kit.letter("kp3", { tap = "9" }),
    num("func", "*", "×")
  }),
  Kit.row({
    num("func", "-", A.Colon),
    Kit.letter("kp4", { tap = "4" }),
    Kit.letter("kp5", { tap = "5" }),
    Kit.letter("kp6", { tap = "6" }),
    num("func", A.Slash, "÷")
  }),
  Kit.row({
    num("func", A.Paren, A.Bracket),
    Kit.letter("kp7", { tap = "1" }),
    Kit.letter("kp8", { tap = "2" }),
    Kit.letter("kp9", { tap = "3" }),
    K.backspace {}
  }),
  Kit.row({
    Kit.letter("num",
      { tap = A.KeyboardDefault, label = "返回", ascii_label = "返回" }),
    Kit.letter("func",
      { tap = A.Space, long = "N", font = F.size.func, label_symbol = { { text = "日期" } } }),
    Kit.letter("kp0",
      { tap = "0", long = "X" }),
    Kit.letter("func",
      { tap = ".", long = "S", label_symbol = { { text = "金额" } } }),
    Kit.letter("enter",
      { tap = A.Enter, font = F.size.func })
  })
}

return K.keyboard {
  name = "T9数字",
  rows = rows
}
