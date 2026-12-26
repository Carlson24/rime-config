-- SPDX-License-Identifier: GPL-3.0-or-later
-- 共享数字行与选字/声调行

local A = require("actions")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local NUMBERS = {
  { "1", "!", "①" }, { "2", "@", "②" }, { "3", "#", "③" }, { "4", "$", "④" }, { "5", "%", "⑤" },
  { "6", "^", "⑥" }, { "7", "&", "⑦" }, { "8", "*", "⑧" }, { "9", "(", "⑨" }, { "0", ")", "⓪" }
}

local function num_key(digit, symbol, state_action)
  return Kit.letter("num" .. digit, {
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

local number_row = function()
  local keys = {}
  for i, spec in ipairs(NUMBERS) do
    keys[i] = num_key(spec[1], spec[2], spec[3])
  end
  return row {
    height = F.height.number_row,
    keys = keys
  }
end

local CANDIDATE_NAMES = {
  "One", "Two", "Three", "Four", "Five",
  "Six", "Seven", "Eight", "Nine", "Zero" }
local composing_keys = {}
for i, name in ipairs(CANDIDATE_NAMES) do
  composing_keys[i] = key { actions = { state = { composing = A["SelectCand" .. name] } } }
end

return {
  number_row = number_row,
  composing_row = row { keys = composing_keys }
}
