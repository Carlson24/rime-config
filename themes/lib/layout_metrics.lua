-- SPDX-License-Identifier: GPL-3.0-or-later
-- 布局度量：不同字体设计差异导致的字号、宽度与偏移微调集中在此

local M = {}

---@class KeyOffsets
M.offset = {
  -- 键盘级
  main_symbol_y   = 3,  -- 26keys_num / 26keys_7x4
  calc_symbol_y   = -4, -- calculator 键盘
  calc_text_y     = 1,  -- calculator 键盘
  calc_pow_text_y = 7,  -- calculator 的 ^ 键

  -- 数字行
  num_text_x      = 3,
  num_symbol_x    = -4,
  num_symbol_y    = 1,
  num_hint_x      = -2,
  num_hint_y      = -3,

  -- 功能键
  func_hint_y     = -3,

  -- 空格 / 操作行
  space_text_y    = 1,
  comma_text_y    = -2,
  period_text_y   = -1,
  switch_text_y   = 1,

  -- 助记布局
  auxhint_text_x  = 1,
  auxhint_text_y  = -1,
  auxhint_hint_y  = -2,
  lssp_symbol_y   = -1,
  lssp_hint_y     = -1
}

---@class KeyWidths
M.width = {
  calc_spacer     = 0.02,
  main_spacer     = 0.05,
  action_key      = 0.1,
  settings_spacer = 0.1,
  narrow_func     = 0.11,
  t9_side         = 0.13,
  t9_spacer       = 0.15,
  wide_func       = 0.15,
  sidebar         = 0.15,
  sidebar_small   = 0.11,
  sidebar_func    = 0.12
}

---@class KeySizes
M.size = {
  auxhint       = 18,
  calc          = 20,
  editor_enter  = 18,
  settings      = 42,
  settings_icon = 11,
  sidebar_text  = 14,
  space         = 15,
  lssp_template = 13,
  lssp_original = 18,

  func          = 23,
  lssp_key      = 21,
  lssp_func     = 20
}

---@class KeyScales
M.scale = {
  q_symbol       = 1.5,
  switch_symbol  = 1.5
}

---@class KeyHeights
M.height = {
  number_row   = 0.13,
  settings_row = 0.3
}

return M
