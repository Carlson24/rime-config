-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local FUNC = F.size.lssp_func
local MAIN = F.size.lssp_key

local function main(style, spec)
  spec.font = spec.font or MAIN
  return Kit.letter(style, spec)
end

local rows = {
  require("layouts.number_row").number_row(),
  Kit.row({
    Kit.letter("lookup",
      { tap = A.ReverseLookup, font = FUNC, width = F.width.narrow_func }),
    main("e",
      { tap = "q", up = "\"", label = "b \u{F82A}", label_symbol = { { text = { "B/A", " ", "\"" }, align = "justify" } }, popup = { "B", "A", "b", "a" } }),
    main("r",
      { tap = "w", up = "+", label = "p \u{F82B}", label_symbol = { { text = { "P/E", " ", "+" }, align = "justify" } }, popup = { "P", "E", "p", "e" } }),
    main("t",
      { tap = "e", up = "-", down = A.KeyboardEditor, label = "m \u{F82C}", label_symbol = { { text = { "M/O", " ", "-" }, align = "justify" } }, popup = { "M", "O", "m", "o" } }),
    main("y",
      { tap = "r", up = ":", label = "r f", label_symbol = { { text = { "R/F", " ", ":" }, align = "justify" } }, popup = { "R", "F", "r", "f" } }),
    main("u",
      { tap = "t", up = "\\", label = "ẑ z", label_symbol = { { text = { "V/Z", " ", "\\" }, align = "justify" } }, popup = { "V", "Z", "v", "z" } }),
    Kit.letter("up",
      { tap = A.Up, font = FUNC, width = F.width.narrow_func })
  }),
  Kit.row({
    Kit.letter("slash",
      { tap = "@", font = FUNC, width = F.width.narrow_func }),
    main("d",
      { tap = "a", up = "<", down = "H", label = "d", label_symbol = { { text = { "D", "一", "<" }, align = "justify", color = { "text", "mauve", "text" } } }, popup = { "D", "d" } }),
    main("f",
      { tap = "s", up = "=", down = "S", label = "t", label_symbol = { { text = { "T", "丨", "=" }, align = "justify", color = { "text", "mauve", "text" } } }, popup = { "T", "t" } }),
    main("g",
      { tap = "d", up = ">", down = "P", label = "n", label_symbol = { { text = { "N", "丿", ">" }, align = "justify", color = { "text", "mauve", "text" } } }, popup = { "N", "n", A.VariantReplace } }),
    main("h",
      { tap = "f", up = "?", down = "N", label = "l", label_symbol = { { text = { "L", "丶", "?" }, align = "justify", color = { "text", "mauve", "text" } } }, popup = { "L", "l" } }),
    main("j",
      { tap = "g", up = ";", down = "Z", label = "ĉ c", label_symbol = { { text = { "I/C", "𠃋", ";" }, align = "justify", color = { "text", "mauve", "text" } } }, popup = { "I", "C", "i", "c", "·", "§" } }),
    Kit.letter("down",
      { tap = A.Down, font = FUNC, width = F.width.narrow_func })
  }),
  Kit.row({
    K.shift { fonts = { key = FUNC }, width = F.width.narrow_func },
    main("x",
      { tap = "z", up = "{", label = "g j", label_symbol = { { text = { "G/J", "ic@select-all", "{" }, align = "justify" } }, popup = { A.SelectAll, "G", "J", "g", "j" } }),
    main("c",
      { tap = "x", up = "_", label = "k q", label_symbol = { { text = { "K/Q", "ic@content-copy", "_" }, align = "justify" } }, popup = { A.Copy, "K", "Q", "k", "q" } }),
    main("v",
      { tap = "c", up = "}", down = A.WindowClipboard, label = "h x", label_symbol = { { text = { "H/X", "ic@content-paste", "}" }, align = "justify" } }, popup = { A.Paste, "H", "X", "h", "x" } }),
    main("b",
      { tap = "v", up = "|", label = "w y", label_symbol = { { text = { "W/Y", "ic@content-cut", "|" }, align = "justify" } }, popup = { A.Cut, "W", "Y", "w", "y" } }),
    main("n",
      { tap = "b", up = "~", label = "ŝ s", label_symbol = { { text = { "U/S", "ic@ideogram-cjk", "~" }, align = "justify" } }, popup = { A.ZiTools, "U", "S", "u", "s" } }),
    K.backspace { fonts = { key = FUNC }, width = F.width.narrow_func }
  }),
  require("layouts.action_row")({})
}

return K.keyboard {
  name = "李氏三拼·3x5b1",
  rows = rows
}
