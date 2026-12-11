-- ========================================================================
-- 预设键盘布局 (TextKeyboard)
-- ========================================================================

local kb26 = safe_require("nekocat.layouts.base.26keys_num")
local kb_number = safe_require("nekocat.layouts.special.number")

---@type { [string]: TextKeyboard }
local tk = {
  default                = kb26,
  calculator             = safe_require("nekocat.layouts.special.calculator"),
  editor                 = safe_require("nekocat.layouts.special.editor"),
  number                 = kb_number,
  settings               = safe_require("nekocat.layouts.special.settings"),
  wanxiang_pro           = kb26,
  wanxiang_flypy         = safe_require("nekocat.layouts.hint.26keys_num_hint_flypy"),
  wanxiang_flypy_18keys  = safe_require("nekocat.layouts.hint.18keys_num_hint_flypy"),
  wanxiang_flypy_14keys  = safe_require("nekocat.layouts.hint.14keys_num_sidebar_hint_flypy"),
  wanxiang_flypy_9keys   = safe_require("nekocat.layouts.base.t9_flypy"),
  wanxiang_flypy_26keys  = safe_require("nekocat.layouts.hint.26keys_7x4_hint_flypy"),
  wanxiang_flypy_r14keys = safe_require("nekocat.layouts.hint.14keys_num_hint_flypy"),
  wanxiang_tiger         = safe_require("nekocat.layouts.hint.26keys_num_hint_tiger"),
  wanxiang_l17keys       = safe_require("nekocat.layouts.hint.17keys_num_hint"),
  wanxiang_t9            = safe_require("nekocat.layouts.base.t9"),
  triple_pinyin_lssp     = safe_require("nekocat.layouts.lssp.hint"),
  wanxiang_yoemin        = safe_require("nekocat.layouts.lssp.dynamic_first"),
  wanxiang_english       = merge(kb26, keyboard { name = "万象英文" }),
  t9_number              = merge(kb_number, keyboard { ascii_mode = true }),
  english                = merge(kb26,
    keyboard { name = "英文布局", ascii_mode = true, rows = { [5] = { keys = { [6] = key { click = "KeyboardDefault" } } } } })
}

-- 李氏三拼 3x5b1 动态第二码: 15 个键盘由工厂模块数据驱动生成
local lssp_two_b1 = safe_require("nekocat.layouts.lssp.dynamic_second")
for k, v in pairs(lssp_two_b1) do
  tk[k] = v
end

-- 李氏三拼 3x5b1 动态第三码: 全部 207 个键盘由工厂模块数据驱动生成
local third_b1 = safe_require("nekocat.layouts.lssp.dynamic_third")
for k, v in pairs(third_b1) do
  tk[k] = v
end

return tk
