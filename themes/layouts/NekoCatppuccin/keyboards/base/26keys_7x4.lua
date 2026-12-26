-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("lib.factory")
local Kit = require("lib.kit")
local F = require("layout_metrics")

local rows = {
  Kit.row({
    Kit.letter("q",
      { tap = "q", up = "`", symbol = { text = { " ", "`" }, align = "justify", scale = F.scale.q_symbol }, popup = { "Q" } }),
    Kit.letter("w",
      { tap = "w", up = "~", down = "1", symbol = "~", hint = "1", popup = { "W" } }),
    Kit.letter("e",
      { tap = "e", up = "\"", down = "2", symbol = "\"", hint = "2", popup = { "E" } }),
    Kit.letter("t",
      { tap = "t", up = "^", down = "3", symbol = "^", hint = "3", popup = { "T" } }),
    Kit.letter("i",
      { tap = "i", up = "_", down = "4", symbol = "_", hint = "4", popup = { "I" } }),
    Kit.letter("o",
      { tap = "o", up = "&", down = "5", symbol = "&", hint = "5", popup = { "O" } }),
    Kit.letter("p", { tap = "p", up = "\\", symbol = "\\", popup = { "P" } })
  }),
  Kit.row({
    Kit.letter("a",
      { tap = "a", up = ":", symbol = ":", popup = { "A", "·", "§" } }),
    Kit.letter("s",
      { tap = "s", up = "+", down = "6", symbol = "+", hint = "6", popup = { "S" } }),
    Kit.letter("r",
      { tap = "r", up = "-", down = "7", symbol = "-", hint = "7", popup = { "R" } }),
    Kit.letter("y",
      { tap = "y", up = "#", down = "8", symbol = "#", hint = "8", popup = { "Y" } }),
    Kit.letter("u",
      { tap = "u", up = "(", down = "9", symbol = "(", hint = "9", popup = { "U" } }),
    Kit.letter("k",
      { tap = "k", up = ")", down = "0", symbol = ")", hint = "0", popup = { "K" } }),
    Kit.letter("l", { tap = "l", up = ";", symbol = ";", popup = { "L" } })
  }),
  Kit.row({
    Kit.letter("z",
      { tap = "z", up = "!", symbol = { text = { " ", "ic@page-first", "!" }, align = "justify" }, popup = { "Z", A.Page_Up } }),
    Kit.letter("d",
      { tap = "d", up = "*", symbol = "*", popup = { "D", "×" } }),
    Kit.letter("f",
      { tap = "f", up = "=", symbol = "=", popup = { "F", "÷" } }),
    Kit.letter("g",
      { tap = "g", up = "%", down = A.KeyboardEditor, symbol = { text = { " ", "ic@apps", "%" }, align = "justify" }, popup = { "G", A.WindowMenu } }),
    Kit.letter("h",
      { tap = "h", up = "<", symbol = "<", popup = { "H" } }),
    Kit.letter("j",
      { tap = "j", up = ">", symbol = ">", popup = { "J" } }),
    Kit.letter("m",
      { tap = "m", up = "?", symbol = { text = { " ", "ic@page-last", "?" }, align = "justify" }, popup = { "M", "¿", A.Page_Down } })
  }),
  Kit.row({
    K.shift {},
    Kit.letter("x",
      { tap = "x", up = "@", symbol = { text = { " ", "ic@select-all", "@" }, align = "justify" }, popup = { A.SelectAll, "X" } }),
    Kit.letter("c",
      { tap = "c", up = "|", symbol = { text = { " ", "ic@content-cut", "|" }, align = "justify" }, popup = { A.Cut, "C" } }),
    Kit.letter("v",
      { tap = "v", up = "$", down = A.WindowClipboard, symbol = { text = { " ", "ic@content-copy", "$" }, align = "justify" }, popup = { A.Copy, "V", A.VariantReplace } }),
    Kit.letter("b",
      { tap = "b", up = "{", symbol = { text = { " ", "ic@content-paste", "{" }, align = "justify" }, popup = { A.Paste, "B" } }),
    Kit.letter("n",
      { tap = "n", up = "}", symbol = { text = { " ", "ic@ideogram-cjk", "}" }, align = "justify" }, popup = { A.ZiTools, "N" } }),
    K.backspace {}
  }),
  require("lib.rows").action_row({ mode_switch = true })
}

return K.keyboard {
  offset = { symbol = { y = F.offset.main_symbol_y } },
  name = "26键·7x4",
  rows = rows
}
