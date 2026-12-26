-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local rows = {
  require("layouts.number_row").number_row(),
  Kit.row({
    Kit.letter("q",
      { tap = "q", up = "`", symbol = { text = { " ", "`" }, align = "justify", scale = 1.5 }, popup = { "Q" } }),
    Kit.letter("w",
      { tap = "w", up = "~", symbol = "~", popup = { "W" } }),
    Kit.letter("e",
      { tap = "e", up = "+", symbol = "+", popup = { "E" } }),
    Kit.letter("r",
      { tap = "r", up = "-", symbol = "-", popup = { "R" } }),
    Kit.letter("t",
      { tap = "t", up = "\"", symbol = "\"", popup = { "T" } }),
    Kit.letter("y",
      { tap = "y", up = "<", symbol = "<", popup = { "Y" } }),
    Kit.letter("u",
      { tap = "u", up = "=", symbol = "=", popup = { "U" } }),
    Kit.letter("i",
      { tap = "i", up = ">", symbol = ">", popup = { "I" } }),
    Kit.letter("o",
      { tap = "o", up = "_", symbol = "_", popup = { "O" } }),
    Kit.letter("p",
      { tap = "p", up = "\\", symbol = "\\", popup = { "P" } })
  }),
  Kit.row({
    K.spacer(F.width.main_spacer),
    Kit.letter("a",
      { tap = "a", up = "?", symbol = "?", popup = { "A", "?", "¿" } }),
    Kit.letter("s",
      { tap = "s", up = "×", symbol = "×", popup = { "S" } }),
    Kit.letter("d",
      { tap = "d", up = "÷", symbol = "÷", popup = { "D" } }),
    Kit.letter("f",
      { tap = "f", up = "{", symbol = "{", popup = { "F" } }),
    Kit.letter("g",
      { tap = "g", down = A.KeyboardEditor, symbol = "ic@apps", popup = { "G", A.WindowMenu } }),
    Kit.letter("h",
      { tap = "h", up = "}", symbol = "}", popup = { "H" } }),
    Kit.letter("j",
      { tap = "j", up = "|", symbol = "|", popup = { "J" } }),
    Kit.letter("k",
      { tap = "k", up = ":", symbol = ":", popup = { "K", "·", "§" } }),
    Kit.letter("l",
      { tap = "l", up = ";", symbol = ";", popup = { "L" } }),
    K.spacer(F.width.main_spacer)
  }),
  Kit.row({
    K.shift { width = F.width.wide_func },
    Kit.letter("z",
      { tap = "z", symbol = { text = { " ", "ic@select-all" }, align = "justify" }, popup = { A.SelectAll, "Z" } }),
    Kit.letter("x",
      { tap = "x", symbol = { text = { " ", "ic@content-cut" }, align = "justify" }, popup = { A.Cut, "X" } }),
    Kit.letter("c",
      { tap = "c", symbol = { text = { " ", "ic@content-copy" }, align = "justify" }, popup = { A.Copy, "C" } }),
    Kit.letter("v",
      { tap = "v", down = A.WindowClipboard, symbol = { text = { " ", "ic@content-paste" }, align = "justify" }, popup = { A.Paste, "V", A.VariantReplace } }),
    Kit.letter("b",
      { tap = "b", symbol = { text = { " ", "ic@ideogram-cjk" }, align = "justify" }, popup = { A.ZiTools, "B" } }),
    Kit.letter("n",
      { tap = "n", symbol = { text = { " ", "ic@page-first" }, align = "justify" }, popup = { A.Page_Up, "N" } }),
    Kit.letter("m",
      { tap = "m", symbol = { text = { " ", "ic@page-last" }, align = "justify" }, popup = { A.Page_Down, "M" } }),
    K.backspace { width = F.width.wide_func }
  }),
  require("layouts.action_row")({ mode_switch = true })
}

return K.keyboard {
  offset = { symbol = { y = F.offset.main_symbol_y } },
  name = "26键·数字行",
  rows = rows
}
