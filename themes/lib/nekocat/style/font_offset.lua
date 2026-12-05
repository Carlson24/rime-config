-- 用于微调不同字体设计差异导致的问题
-- 也用于微调多布局字号、宽度与偏移差异

local M = {}

---@class KeyOffsets
M.offset = {
  -- 键盘级
  main_symbol_y   = 3,  -- 47keys / 35keys_nonum
  calc_symbol_y   = -4, -- calculator 键盘
  calc_text_y     = 1,  -- calculator 键盘
  calc_pow_text_y = 7,  -- calculator 的 ^ 键

  -- 数字行
  num_symbol_x = -2,
  num_symbol_y = 1,
  num_hint_y   = -3,

  -- 功能键
  func_hint_y = -2,

  -- 空格 / 操作行
  space_text_y  = 1,
  comma_text_y  = -2,
  period_text_y = -1,
  switch_text_y = 1,

  -- 助记布局
  auxhint_text_y = -1,
  auxhint_hint_y = -2,
  lssp_symbol_y  = -1,
  lssp_hint_y    = 1
}

---@class KeyWidths
M.width = {
  calc_spacer     = 0.02,
  main_spacer     = 0.05,
  action_key      = 0.1,
  settings_spacer = 0.1,
  narrow_func     = 0.11,
  t9_side         = 0.13,
  wide_func       = 0.15,
  sidebar         = 0.15
}

---@class KeySizes
M.size = {
  auxhint       = 18,
  calc          = 20,
  editor_enter  = 18,
  settings      = 42,
  space         = 15,
  lssp_template = 13,
  lssp_original = 18
}

---@class KeyHeights
M.height = {
  number_row   = 0.13,
  settings_row = 0.3
}

M.auxhint = key {
  key_text_size = M.size.auxhint,
  key_hint_offset_y = M.offset.auxhint_hint_y
}

M.auxhint_7 = key {
  key_text_offset_y = M.offset.auxhint_text_y,
  key_hint_offset_y = M.offset.auxhint_hint_y
}

M.lsspdynamic = key {
  key_symbol_offset_y = M.offset.lssp_symbol_y,
  key_hint_offset_y = M.offset.lssp_hint_y
}

M.func_key_text_size = 23
M.lssp_key_text_size = 21
M.lssp_func_key_text_size = 20

return M
