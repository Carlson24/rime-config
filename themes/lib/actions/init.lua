-- SPDX-License-Identifier: GPL-3.0-or-later
-- 动作门面：聚合各领域动作模块并导出 A，布局通过 require("actions") 引用

local MODULES = {
  "actions.basic",
  "actions.editing",
  "actions.keyboards",
  "actions.navigation",
  "actions.input",
  "actions.calculator"
}

---@type { [string]: ActionSpec }
local A = {}

for _, module in ipairs(MODULES) do
  for name, value in pairs(require(module)) do
    if A[name] ~= nil then
      error("duplicate action name '" .. tostring(name) .. "'")
    end
    A[name] = value
  end
end

return A
