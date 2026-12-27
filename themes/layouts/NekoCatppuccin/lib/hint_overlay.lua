-- SPDX-License-Identifier: GPL-3.0-or-later
-- 助记布局叠加：只声明需要覆盖的助记按键与显式行，其余字段由 extends 深合并保留

local K = require("lib.factory")

local Overlay = {}

---@param hints table<integer, table<integer, string>> 行号 -> 列号 -> 助记文本
---@return table<integer, KeyboardRow>
local function build_hint_patch(hints)
  local rows = {}
  for row_index, columns in pairs(hints or {}) do
    local keys = {}
    for column_index, text in pairs(columns) do
      keys[column_index] = K.simple_hint(text)
    end
    rows[row_index] = row { keys = keys }
  end
  return rows
end

---@class HintOverlaySpec
---@field name? string
---@field label_transform? string
---@field hints? table<integer, table<integer, string>>
---@field rows? table<integer, KeyboardRow>
---@field [string] any 其它键盘字段（如 sidebar_layout）

---@param base TextKeyboard
---@param spec HintOverlaySpec
---@return TextKeyboard
function Overlay.apply(base, spec)
  local patch = {
    rows = build_hint_patch(spec.hints)
  }
  for row_index, row_value in pairs(spec.rows or {}) do
    patch.rows[row_index] = row_value
  end
  for key, value in pairs(spec) do
    if key ~= "name" and key ~= "label_transform" and key ~= "hints" and key ~= "rows" then
      patch[key] = value
    end
  end
  if spec.name then
    patch.name = spec.name
  end
  if spec.label_transform then
    patch.label_transform = spec.label_transform
  end
  return K.extend(base, patch)
end

return Overlay
