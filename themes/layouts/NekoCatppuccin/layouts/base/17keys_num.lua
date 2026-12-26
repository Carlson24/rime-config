-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local rows = {
  require("layouts.number_row").number_row(),
  Kit.row({
    Kit.letter("lookup",
      { tap = A.ReverseLookup, width = F.width.narrow_func }),
    Kit.letter("e",
      { tap = "h", up = "`", label = "H P", symbol = "\"", popup = { "H", "P", "A", "h", "p", "a" } }),
    Kit.letter("r",
      { tap = "s", up = "~", label = "Sh", symbol = "+", popup = { "U", "u" } }),
    Kit.letter("t",
      { tap = "z", up = "{", label = "Zh", symbol = "-", popup = { "V", "v" } }),
    Kit.letter("y",
      { tap = "b", up = "}", label = " B ", symbol = ":", popup = { "B", "b" } }),
    Kit.letter("u",
      { tap = "x", up = "+", label = "oXv", symbol = "?", popup = { "O", "X", "o", "x", "?", "¿" } }),
    Kit.letter("i",
      { tap = "m", up = "=", label = "M S", symbol = "\\", popup = { "M", "S", "m", "s" } })
  }),
  Kit.row({
    Kit.letter("slash",
      { tap = "@", width = F.width.narrow_func }),
    Kit.letter("d",
      { tap = "l", up = "×", label = " L ", symbol = "×", popup = { "L", "l" } }),
    Kit.letter("f",
      { tap = "d", up = "÷", label = " D ", symbol = "÷", popup = { "D", "d", "U", "u" } }),
    Kit.letter("g",
      { tap = "y", up = "<", down = A.KeyboardEditor, label = " Y ", symbol = "<", popup = { "Y", "y" } }),
    Kit.letter("h",
      { tap = "w", up = "=", label = "W Z", symbol = "=", popup = { "W", "Z", "E", "w", "z", "e" } }),
    Kit.letter("j",
      { tap = "j", up = ">", label = "J K", symbol = ">", popup = { "J", "K", "I", "j", "k", "i" } }),
    Kit.letter("k",
      { tap = "n", up = ";", label = "N R", symbol = ";", popup = { "N", "R", "n", "r", "·", "§" } })
  }),
  Kit.row({
    K.shift { width = F.width.narrow_func },
    Kit.letter("x",
      { tap = "c", up = "{", label = "Ch", label_symbol = { { text = { " ", "ic@select-all", "{" }, align = "justify" } }, popup = { A.SelectAll, "I", "i" } }),
    Kit.letter("c",
      { tap = "q", up = "_", label = "Q~", label_symbol = { { text = { " ", "ic@content-copy", "_" }, align = "justify" } }, popup = { A.Copy, "Q", "q" } }),
    Kit.letter("v",
      { tap = "g", up = "}", down = A.WindowClipboard, label = " G ", label_symbol = { { text = { " ", "ic@content-paste", "}" }, align = "justify" } }, popup = { A.Paste, "G", "g", A.VariantReplace } }),
    Kit.letter("b",
      { tap = "f", up = "|", label = "F C", label_symbol = { { text = { " ", "ic@content-cut", "|" }, align = "justify" } }, popup = { A.Cut, "F", "C", "f", "c" } }),
    Kit.letter("n",
      { tap = "t", up = "~", label = " T ", label_symbol = { { text = { " ", "ic@ideogram-cjk", "~" }, align = "justify" } }, popup = { A.ZiTools, "T", "t" } }),
    K.backspace {}
  }),
  require("layouts.action_row")({})
}

return K.keyboard {
  name = "乱序17·数字行",
  rows = rows
}
