-- SPDX-License-Identifier: GPL-3.0-or-later
-- 声明式按键/行构造辅助：把常用按键写法收敛为紧凑的规格表

local K = require("lib.factory")

local Kit = {}

local SWIPE_DIRECTIONS = { "up", "down", "left", "right" }

local LETTER_FIELDS = {
  "popup",
  "offset",
  "fonts",
  "width",
  "height",
  "spacer",
  "dynamic",
  "border",
  "key_back_color",
  "key_text_color",
  "label_transform",
  "states",
  "repeatable",
  "functional",
  "shift_lock"
}

local function to_segments(value)
  if type(value) == "string" then
    return { { text = value } }
  end
  if type(value) ~= "table" then
    return nil
  end
  if value.text ~= nil or value.align ~= nil or value.color ~= nil then
    return { value }
  end
  return value
end

local function build_actions(spec)
  if spec.actions then
    return spec.actions
  end
  local swipe = spec.swipe
  for _, dir in ipairs(SWIPE_DIRECTIONS) do
    if spec[dir] ~= nil then
      swipe = swipe or {}
      swipe[dir] = spec[dir]
    end
  end
  return {
    click = spec.tap or spec.click or spec.send,
    long_click = spec.long or spec.long_click,
    double_click = spec.double or spec.double_click,
    swipe = swipe,
    state = spec.state
  }
end

local function build_symbol(spec)
  if spec.label_symbol ~= nil then
    return spec.label_symbol
  end
  local value = spec.symbol
  if value == nil then
    return nil
  end
  local segment
  if type(value) == "string" then
    if spec.symbol_as_text then
      segment = { text = value }
    else
      segment = { text = { " ", value }, align = "justify" }
    end
  elseif value.text ~= nil then
    segment = value
  else
    segment = { text = value, align = "justify" }
  end
  return { segment }
end

--- 声明式字母/功能键
---@param style string|table|nil 显式样式 id；传入 spec 表时省略样式，由 click 自动派生
---@param spec? table 紧凑规格（click/long/up/down/label/symbol/popup/hint/fonts/width 等）
---@return TextKey
function Kit.letter(style, spec)
  if type(style) == "table" then
    spec = style
    style = nil
  end
  spec = spec or {}
  local opts = {
    actions = build_actions(spec),
    label = to_segments(spec.label),
    label_symbol = build_symbol(spec),
    ascii_label = spec.ascii_label and to_segments(spec.ascii_label) or nil,
    hint = spec.hint and to_segments(spec.hint) or nil
  }
  for _, field in ipairs(LETTER_FIELDS) do
    opts[field] = spec[field]
  end
  if spec.font ~= nil then
    opts.fonts = opts.fonts or {}
    opts.fonts.key = spec.font
  end
  for k, v in pairs(spec.extra or {}) do
    opts[k] = v
  end
  if style == nil then
    return key(opts)
  end
  return K.key(style, opts)
end

--- 简单文本键
---@param label string
---@param click string|ActionSpec
---@param opts? table
---@return TextKey
function Kit.text(label, click, opts)
  local merged = merge({ actions = { click = click }, label = label }, opts or {})
  return Kit.letter(merged)
end

--- 把按键规格列表转为一行
---@param keys TextKey[]
---@param opts? table
---@return KeyboardRow
function Kit.row(keys, opts)
  return row(merge({ keys = keys }, opts or {}))
end

--- 生成公共修饰/侧栏占位列表
function Kit.spacers(count, width)
  local list = {}
  for i = 1, count do
    list[i] = K.spacer(width)
  end
  return list
end

return Kit
