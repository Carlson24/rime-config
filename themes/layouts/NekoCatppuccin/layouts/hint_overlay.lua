-- SPDX-License-Identifier: GPL-3.0-or-later
-- 给基础布局叠加助记数据：只声明发生变化的按键，其余字段由 extends 深合并保留

local K = require("layouts.factory")

local Overlay = {}

---@param base TextKeyboard
---@param spec { name?: string, label_transform?: string, rows?: table<integer, table<integer, string>>, opts?: table }
---@return TextKeyboard
function Overlay.apply(base, spec)
  local rows = {}
  for r, cols in pairs(spec.rows or {}) do
    local keys = {}
    for c, text in pairs(cols) do
      keys[c] = K.simple_hint(text)
    end
    rows[r] = row { keys = keys }
  end
  local patch = merge({
    rows = rows
  }, spec.opts or {})
  if spec.name then patch.name = spec.name end
  if spec.label_transform then patch.label_transform = spec.label_transform end
  return K.extend(base, patch)
end

return Overlay
