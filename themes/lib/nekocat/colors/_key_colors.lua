-- SPDX-License-Identifier: GPL-3.0-or-later
-- 按键独立配色生成器
--
-- 为全部按键生成配色引用，读取 SchemeColors 表中的独立配色键名。
-- 四级回退链：{key_id}_{field} → {row_group}_{field} → {func}_{field} → {field}
--   - qwertyuiop          → top_row
--   - asdfghjkl           → home_row
--   - zxcvbnm             → bottom_row
--   - num0～num9          → num_row
--   - shift/enter/…       → func
--   - func/space/行分组   → 直接回退全局
--
-- 模块返回一个预计算的样式表，直接包含全部 key() 片段。
-- 所有颜色字段引用行分组键名（如 "num_row_key_back_color"）或全局键名（如 "key_back_color"），
-- 由主题引擎运行时解析。无需传入 scheme_colors 即可直接使用。
--
-- 用法（配色方案中）：
--   scheme("my", {
--     key_back_color         = "0x1e1e2e",
--     a_key_back_color       = "0xFF0000",        -- 逐键覆盖（可选）
--     num_row_key_back_color = "0x00FF00",        -- 行分组覆盖
--     func_key_back_color    = "0x0000FF",        -- 功能键分组覆盖
--   })
--
-- 用法（键盘布局中）：
--   local S = safe_require("nekocat.colors._key_colors")
--   key(merge(S.a,       { click = "a",       label = "a" })),
--   key(merge(S.shift,   { click = "Shift_L" })),
--   key(merge(S.num0,    { click = "0",       label = "0" })),
--   key(merge(S.c,       { click = "c",       label = "c" })),  -- 无独立配色，回退全局
--
-- 逐键精确覆盖（需要 scheme_colors 时）：
--   local override = S.make_letter_key_styles(my_scheme_colors)
--   key(merge(override.a, { click = "a", label = "a" })),

local ROW_GROUPS = {
  top_row = {
    "q", "w", "e", "r", "t", "y", "u", "i", "o", "p"
  },
  home_row = {
    "a", "s", "d", "f", "g", "h", "j", "k", "l"
  },
  bottom_row = {
    "z", "x", "c", "v", "b", "n", "m"
  },
  num_row = {
    "num0", "num1", "num2", "num3", "num4",
    "num5", "num6", "num7", "num8", "num9"
  },
  mainkey = {
    "kp0", "kp1", "kp2", "kp3", "kp4",
    "kp5", "kp6", "kp7", "kp8", "kp9"
  },
  func = {
    "shift", "backspace", "num", "delete", "comma", "period", "slash", "semicolon",
    "ctrl", "alt", "enter", "switch", "tab", "capslock", "escape", "clear",
    "up", "down", "left", "right", "lookup"
  }
}

-- 行分组自身也有回退目标
local GROUP_ALIAS = {
  num_row = "func",
  top_row = "mainkey",
  home_row = "mainkey",
  bottom_row = "mainkey"
}

local FALLBACK_ROWS = {}
for group, ids in pairs(ROW_GROUPS) do
  for _, id in ipairs(ids) do
    FALLBACK_ROWS[id] = group
  end
end
for group, target in pairs(GROUP_ALIAS) do
  FALLBACK_ROWS[group] = target
end

local KEY_IDS = {}
for id in pairs(FALLBACK_ROWS) do
  KEY_IDS[#KEY_IDS + 1] = id
end
for _, id in ipairs({ "func", "space", "mainkey" }) do
  KEY_IDS[#KEY_IDS + 1] = id
end
table.sort(KEY_IDS)

local COLOR_FIELDS = {
  "key_back_color",
  "key_text_color",
  "key_symbol_color",
  "key_border_color",
  "hilited_key_back_color",
  "hilited_key_text_color",
  "hilited_key_symbol_color"
}

---@class KeyColorModule : KeyColorStyles
---@field [string] TextKey
---@field make_letter_key_styles fun(scheme_colors: SchemeColors): KeyColorStyles
---@field fallback_colors { [string]: string }
---@field build_fallback_colors fun(): { [string]: string }

--- 按给定解析函数生成全部按键的样式表。
---@param resolve fun(key_id: string, field: string): string
---@return KeyColorModule
local function build_styles(resolve)
  local styles = {}
  for _, key_id in ipairs(KEY_IDS) do
    local fields = {}
    for _, field in ipairs(COLOR_FIELDS) do
      fields[field] = resolve(key_id, field)
    end
    styles[key_id] = key(fields)
  end
  return styles
end

--- 基于逐键配色名计算全部按键的预建样式表。
--- 每个字段引用 {key_id}_{field} 键名（如 "num0_key_back_color"），
--- 颜色值由 fallback_colors 在运行时逐级回退到实际色值。
--- 返回 { a = key{key_back_color="a_key_back_color", ...}, num0 = key{...}, ... }
---@return KeyColorModule
local function make_row_group_styles()
  return build_styles(function(key_id, field)
    return key_id .. "_" .. field
  end)
end

--- 构建 fallback_colors 映射表：{key_id}_{field} → 回退键名
---
--- 例如：num0_key_back_color → num_row_key_back_color → key_back_color
--- 例如：shift_key_back_color → func_key_back_color → key_back_color
---
--- 用于主题根表 fallback_colors，由主题引擎在运行时逐级回退解析颜色。
---@return { [string]: string }
local function build_fallback_colors()
  local fc = {}
  for _, key_id in ipairs(KEY_IDS) do
    local row = FALLBACK_ROWS[key_id]
    for _, field in ipairs(COLOR_FIELDS) do
      local key_specific = key_id .. "_" .. field
      if row then
        fc[key_specific] = row .. "_" .. field
      else
        fc[key_specific] = field
      end
    end
  end
  return fc
end

local M = make_row_group_styles()

--- 基于 scheme_colors 生成逐键精确覆盖的样式表。
---
--- 四级回退链：{key_id}_{field} → {row_group}_{field} → {field}
---   - qwertyuiop → top_row / asdfghjkl → home_row / zxcvbnm → bottom_row / num0～9 → num_row
---   - shift/backspace/enter/… → func
---   - func/space/行分组 → 直接回退全局 field
---
--- 返回值中颜色字段均为 SchemeColors 键名字符串，由主题引擎运行时解析为实际色值。
---
--- 用法：
---   local ks = safe_require("nekocat.colors._key_colors")
---   local styles = ks.make_letter_key_styles(my_scheme_colors)
---   key(merge(styles.a, { click = "a", label = "a" })),
---
---@param scheme_colors SchemeColors  # 配色方案的 colors 表
---@return KeyColorStyles             # 全部按键的配色引用
local function make_letter_key_styles(scheme_colors)
  return build_styles(function(key_id, field)
    local specific = key_id .. "_" .. field
    if scheme_colors[specific] then
      return specific
    end

    local row = FALLBACK_ROWS[key_id]
    if row then
      return scheme_colors[row .. "_" .. field] or field
    end

    return field
  end)
end

M.make_letter_key_styles = make_letter_key_styles
M.fallback_colors = build_fallback_colors()
M.build_fallback_colors = build_fallback_colors

return M
