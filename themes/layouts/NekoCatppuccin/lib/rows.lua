-- SPDX-License-Identifier: GPL-3.0-or-later
-- 共享行构造：数字行、选字行与底部操作行

local A = require("actions")
local K = require("lib.factory")
local Kit = require("lib.kit")
local F = require("layout_metrics")

local Rows = {}

local NUMBERS = {
  { "1", "!", "①" },
  { "2", "@", "②" },
  { "3", "#", "③" },
  { "4", "$", "④" },
  { "5", "%", "⑤" },
  { "6", "^", "⑥" },
  { "7", "&", "⑦" },
  { "8", "*", "⑧" },
  { "9", "(", "⑨" },
  { "0", ")", "⓪" }
}

---@param digit string
---@param symbol string
---@param state_action string|ActionSpec
---@return TextKey
local function number_key(digit, symbol, state_action)
  return Kit.letter({
    tap = digit,
    long = symbol,
    up = symbol,
    down = state_action,
    offset = {
      text = { x = F.offset.num_text_x },
      symbol = { x = F.offset.num_symbol_x, y = F.offset.num_symbol_y },
      hint = { x = F.offset.num_hint_x, y = F.offset.num_hint_y }
    },
    label = { { align = "left" } },
    label_symbol = { { text = symbol, align = "right" } },
    hint = { { text = "ic@numeric-" .. digit .. "-circle-outline", align = "right" } }
  })
end

---@return KeyboardRow
function Rows.number_row()
  local keys = {}
  for i, spec in ipairs(NUMBERS) do
    keys[i] = number_key(spec[1], spec[2], spec[3])
  end
  return row {
    height = F.height.number_row,
    keys = keys
  }
end

local CANDIDATE_NAMES = {
  "One", "Two", "Three", "Four", "Five",
  "Six", "Seven", "Eight", "Nine", "Zero"
}

local function build_composing_row()
  local keys = {}
  for i, name in ipairs(CANDIDATE_NAMES) do
    keys[i] = key { actions = { state = { composing = A["SelectCand" .. name] } } }
  end
  return row { keys = keys }
end

Rows.composing_row = build_composing_row()

---@param opts? { mode_switch?: boolean }
---@return KeyboardRow
function Rows.action_row(opts)
  opts = opts or {}
  return Kit.row({
    Kit.letter("num", {
      tap = A.KeyboardNumber,
      state = { has_menu = A.Tab },
      font = F.size.func,
      symbol = "ic@calculator-variant",
      symbol_as_text = true,
      popup = { A.Calculator, A.LiquidEmoji, A.ReloadAll, A.Deploy },
      width = F.width.wide_func
    }),
    Kit.letter("switch", {
      tap = "/",
      long = "/",
      up = "'",
      down = A.HintSwitch,
      state = { has_menu = A.Semicolon },
      offset = { hint = { y = F.offset.func_hint_y } },
      label_symbol = { { text = "'", scale = F.scale.switch_symbol } },
      hint = "ic@lightbulb-outline",
      width = F.width.narrow_func
    }),
    Kit.letter({
      tap = ",",
      long = "[",
      up = "[",
      down = A.ThemeList,
      offset = { text = { y = F.offset.comma_text_y }, hint = { y = F.offset.func_hint_y } },
      font = F.size.func,
      label = "，",
      hint = "ic@palette-swatch-outline",
      width = F.width.action_key
    }),
    K.space { offset = { hint = { y = F.offset.func_hint_y } } },
    Kit.letter({
      tap = ".",
      long = "]",
      up = "]",
      down = A.SchemeList,
      offset = { text = { y = F.offset.period_text_y }, hint = { y = F.offset.func_hint_y } },
      font = F.size.func,
      label = "。",
      hint = "ic@list-box-outline",
      width = F.width.action_key
    }),
    Kit.letter("switch", {
      tap = opts.mode_switch and A.ModeSwitch or A.Keyboard45Eng,
      long = A.KeyboardList,
      down = A.IMESwitch,
      state = { has_menu = A.Escape },
      offset = { text = { y = F.offset.switch_text_y }, hint = { y = F.offset.func_hint_y } },
      label_symbol = { { text = "ic@keyboard-settings-outline" } },
      hint = "ic@web",
      width = F.width.narrow_func
    }),
    Kit.letter({
      tap = A.Enter,
      long = A.ColorList,
      font = F.size.func,
      label = "enter_labels",
      width = F.width.wide_func
    })
  })
end

return Rows
