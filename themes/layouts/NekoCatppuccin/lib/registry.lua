-- SPDX-License-Identifier: GPL-3.0-or-later
-- 预设键盘注册表：集中声明基础键盘、派生变体与动态键盘

local A = require("actions")
local K = require("lib.factory")

--- 基础布局 id -> 布局模块路径
local BASE_LAYOUTS = {
  default = "keyboards.base.26keys_num",
  calculator = "keyboards.special.calculator",
  editor = "keyboards.special.editor",
  number = "keyboards.special.number",
  settings = "keyboards.special.settings",
  wanxiang_pro = "keyboards.base.26keys_num",
  wanflypy = "keyboards.hints.26keys_num_hint_flypy",
  wanflypy_18keys = "keyboards.hints.18keys_num_hint_flypy",
  wanflypy_14keys = "keyboards.hints.14keys_num_sidebar_hint_flypy",
  wanflypy_9keys = "keyboards.base.t9_flypy",
  wanflypy_26keys = "keyboards.hints.26keys_7x4_hint_flypy",
  wanflypy_r14keys = "keyboards.hints.14keys_num_hint_flypy",
  wanxiang_tiger = "keyboards.hints.26keys_num_hint_tiger",
  wanxiang_l17keys = "keyboards.hints.17keys_num_hint",
  wanxiang_t9 = "keyboards.base.t9",
  wanxiang_t9_26 = "keyboards.base.t9_26",
  triple_pinyin_lssp = "keyboards.lssp.hint",
  wanlssp = "keyboards.lssp.dynamic_first"
}

--- 生成式动态布局模块（每个模块导出若干 layout id）
local GENERATED_LAYOUT_MODULES = {
  "keyboards.lssp.dynamic_second",
  "keyboards.lssp.dynamic_third"
}

local function build_layouts()
  ---@type { [string]: TextKeyboard }
  local layouts = {}

  ---@param id string
  ---@param layout TextKeyboard
  local function register(id, layout)
    assert(type(id) == "string" and id ~= "", "layout id must not be empty")
    assert(layout ~= nil, "layout '" .. id .. "' is nil")
    assert(layouts[id] == nil, "duplicate layout id: " .. id)
    layouts[id] = layout
  end

  for id, module in pairs(BASE_LAYOUTS) do
    register(id, require(module))
  end

  register("t9_number", K.extend(require("keyboards.special.number"),
    { ascii_mode = true }))
  register("english", K.extend(require("keyboards.base.26keys_num"), {
    name = "英文",
    ascii_mode = true,
    rows = { [5] = { keys = { [6] = key { actions = { click = A.KeyboardDefault } } } } }
  }))

  for _, module in ipairs(GENERATED_LAYOUT_MODULES) do
    for id, layout in pairs(require(module)) do
      register(id, layout)
    end
  end

  return layouts
end

return build_layouts()
