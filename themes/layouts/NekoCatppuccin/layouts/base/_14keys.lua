-- SPDX-License-Identifier: GPL-3.0-or-later
-- 14 键基础布局的共享行构造（普通版与侧栏版共用）

local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

---@param sidebar? boolean
---@return KeyboardRow[]
return function(sidebar)
  local side_width = F.width.sidebar_small
  local shift_width = sidebar and F.width.sidebar_func or F.width.narrow_func
  local backspace_width = sidebar and F.width.sidebar_func or nil

  local function row_keys(list)
    if sidebar then
      table.insert(list, 1, K.spacer(side_width))
    end
    return list
  end

  local first_row = {
    Kit.letter("e",
      { tap = "q", up = "\"", label = "Q W", symbol = "\"", popup = { "Q", "W", "q", "w" } }),
    Kit.letter("r",
      { tap = "e", up = "+", label = "E R", symbol = "+", popup = { "E", "R", "e", "r" } }),
    Kit.letter("t",
      { tap = "t", up = "-", label = "T Y", symbol = "-", popup = { "T", "Y", "t", "y" } }),
    Kit.letter("y",
      { tap = "u", up = ":", label = "U I", symbol = ":", popup = { "U", "I", "u", "i" } }),
    Kit.letter("u",
      { tap = "o", up = "\\", label = "O P", symbol = "\\", popup = { "O", "P", "o", "p" } })
  }
  if not sidebar then
    table.insert(first_row, 1,
      Kit.letter("lookup", { tap = A.ReverseLookup, width = F.width.narrow_func }))
  end

  local second_row = {
    Kit.letter("a",
      { tap = "a", up = "<", label = "A S", symbol = "<", popup = { "A", "S", "a", "s" } }),
    Kit.letter("f",
      { tap = "d", up = "=", label = "D F", symbol = "=", popup = { "D", "F", "d", "f" } }),
    Kit.letter("g",
      { tap = "g", up = ">", down = A.KeyboardEditor, label = "G H", symbol = ">", popup = { "G", "H", "g", "h" } }),
    Kit.letter("h",
      { tap = "j", up = "?", label = "J K", symbol = "?", popup = { "J", "K", "j", "k", "?", "¿" } }),
    Kit.letter("l",
      { tap = "l", up = ";", label = " L ", symbol = ";", popup = { "L", "l", "·", "§" } })
  }
  if not sidebar then
    table.insert(second_row, 1,
      Kit.letter("slash", { tap = "@", width = F.width.narrow_func }))
  end

  local third_row = {
    K.shift { width = shift_width },
    Kit.letter("x",
      { tap = "z", up = "{", label = "Z X", label_symbol = { { text = { "{", "ic@select-all" }, align = "justify" } }, popup = { A.SelectAll, "Z", "X", "z", "x" } }),
    Kit.letter("c",
      { tap = "c", up = "_", label = "C V", label_symbol = { { text = { "_", "ic@content-copy" }, align = "justify" } }, popup = { A.Copy, "C", "V", "c", "v" } }),
    Kit.letter("v",
      { tap = "b", up = "}", down = A.WindowClipboard, label = "B N", label_symbol = { { text = { "}", "ic@content-paste" }, align = "justify" } }, popup = { A.Paste, "B", "N", "b", "n" } }),
    Kit.letter("m",
      { tap = "m", up = "|", label = " M ", label_symbol = { { text = { "~", "ic@content-cut" }, align = "justify" } }, popup = { A.Cut, "M", "m", A.VariantReplace } }),
    K.backspace { width = backspace_width }
  }

  return {
    Kit.row(row_keys(first_row)),
    Kit.row(row_keys(second_row)),
    Kit.row(row_keys(third_row))
  }
end
