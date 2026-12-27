-- SPDX-License-Identifier: GPL-3.0-or-later
-- 14 键小鹤双拼助记数据（普通版与侧栏版共用）

local K = require("lib.factory")
local Rows = require("lib.rows")
local F = require("layout_metrics")

local HINTS = {
  [2] = {
    [2] = "iu ei",
    [3] = "e uan",
    [4] = "ue üe un",
    [5] = "u i",
    [6] = "o uo ie"
  },
  [3] = {
    [2] = "a ong iong",
    [3] = "ai en",
    [4] = "eng ang",
    [5] = "an uai ing",
    [6] = "iang uang"
  }
}
local LAST_ROW = {
  "ou ia ua",
  "ao ui ü",
  "in iao",
  "ian" }

---@param sidebar? boolean
---@return { hints: table, first_row: KeyboardRow }
return function(sidebar)
  local hints = {}
  for r, cols in pairs(HINTS) do
    hints[r] = cols
  end
  local last = {}
  local start_col = sidebar and 3 or 2
  for i, text in ipairs(LAST_ROW) do
    last[start_col + i - 1] = text
  end
  hints[4] = last

  local composing = Rows.composing_row
  if sidebar then
    composing = row {
      keys = insert(composing.keys, 1, K.spacer(F.width.sidebar_small))
    }
  end
  return { hints = hints, first_row = composing }
end
