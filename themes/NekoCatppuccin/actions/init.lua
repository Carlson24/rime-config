-- SPDX-License-Identifier: GPL-3.0-or-later
-- 动作门面：统一创建并导出 A，布局通过 require("actions") 引用

---@type { [string]: ActionSpec }
local A = {}

require("actions.basic")(A)
require("actions.editing")(A)
require("actions.navigation")(A)
require("actions.input")(A)
require("actions.calculator")(A)

return A
