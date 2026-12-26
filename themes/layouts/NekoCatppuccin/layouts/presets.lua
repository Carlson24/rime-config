-- SPDX-License-Identifier: GPL-3.0-or-later
-- 预设键盘注册表：模块组装与派生变体集中在此

local A = require("actions")
local K = require("layouts.factory")
local kb26 = require("layouts.base.26keys_num")
local kb_number = require("layouts.special.number")

local MODULES = {
  default = "layouts.base.26keys_num",
  calculator = "layouts.special.calculator",
  editor = "layouts.special.editor",
  number = "layouts.special.number",
  settings = "layouts.special.settings",
  wanxiang_pro = "layouts.base.26keys_num",
  wanflypy = "layouts.hint.26keys_num_hint_flypy",
  wanflypy_18keys = "layouts.hint.18keys_num_hint_flypy",
  wanflypy_14keys = "layouts.hint.14keys_num_sidebar_hint_flypy",
  wanflypy_9keys = "layouts.base.t9_flypy",
  wanflypy_26keys = "layouts.hint.26keys_7x4_hint_flypy",
  wanflypy_r14keys = "layouts.hint.14keys_num_hint_flypy",
  wanxiang_tiger = "layouts.hint.26keys_num_hint_tiger",
  wanxiang_l17keys = "layouts.hint.17keys_num_hint",
  wanxiang_t9 = "layouts.base.t9",
  wanxiang_t9_26 = "layouts.base.t9_26",
  triple_pinyin_lssp = "layouts.lssp.hint",
  wanlssp = "layouts.lssp.dynamic_first"
}

---@type { [string]: TextKeyboard }
local tk = {}
for id, module in pairs(MODULES) do
  tk[id] = require(module)
end

tk.t9_number = K.extend(kb_number, { ascii_mode = true })
tk.english = K.extend(kb26, {
  name = "英文",
  ascii_mode = true,
  rows = { [5] = { keys = { [6] = key { actions = { click = A.KeyboardDefault } } } } }
})

local function register_generated(module)
  for id, layout in pairs(require(module)) do
    tk[id] = layout
  end
end

register_generated("layouts.lssp.dynamic_second")
register_generated("layouts.lssp.dynamic_third")

return tk
