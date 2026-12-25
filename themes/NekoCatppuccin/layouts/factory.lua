-- 共享按键构造器：统一样式角色、功能键度量与常用片段
local A = require("actions")
local F = require("style.metrics")

local K = {}

--- 声明键盘并填充公共字段
---@param t TextKeyboard
---@return TextKeyboard
function K.keyboard(t)
  return keyboard(merge({
    author = "Carlson24(鹤衔春雪)",
    ascii_mode = false,
    label_transform = "NONE",
    lock = false
  }, t))
end

--- 基于已有键盘派生变体
---@param base TextKeyboard
---@param t TextKeyboard
---@return TextKeyboard
function K.extend(base, t)
  return keyboard(merge(base, keyboard(t)))
end

--- 通用按键：通过 style 角色逐键/分组配色 + 局部覆盖
---@param id string
---@param opts? TextKey
---@return TextKey
function K.key(id, opts)
  return key(merge({ style = id }, opts or {}))
end

--- Shift / CapsLock
---@param opts? TextKey
---@return TextKey
function K.shift(opts)
  return K.key("shift", merge({
    actions = { click = A.Shift, double_click = A.CapsLock },
    fonts = { key = F.size.func },
    label_symbol = { { text = "ic@keyboard-caps" } }
  }, opts or {}))
end

--- BackSpace
---@param opts? TextKey
---@return TextKey
function K.backspace(opts)
  return K.key("backspace", merge({
    actions = { click = A.BackSpace },
    fonts = { key = F.size.func }
  }, opts or {}))
end

--- 空格键
---@param opts? TextKey
---@return TextKey
function K.space(opts)
  return K.key("space", merge({
    actions = { click = A.Space, long_click = A.VoiceAssist, swipe = { down = A.LiquidEmoji } },
    offset = { text = { y = F.offset.space_text_y } },
    fonts = { key = F.size.space },
    label = { { text = "schema_name" } },
    hint = { { text = "◕ ‿ ◕" } }
  }, opts or {}))
end

--- 纯文字标签键
---@param label string
---@param click string|ActionSpec
---@param opts? TextKey
---@return TextKey
function K.text(label, click, opts)
  return key(merge({
    actions = { click = click },
    label = { { text = label } }
  }, opts or {}))
end

--- 空白占位键
---@param width number
---@return TextKey
function K.spacer(width)
  return key { spacer = true, width = width }
end

--- 简单助记：蓝色提示文字
---@param text string
---@return TextKey
function K.simple_hint(text)
  return key {
    offset = { hint = { y = F.offset.auxhint_hint_y } },
    hint = { { text = text, color = "blue" } }
  }
end

--- 复杂助记：返回以指定偏移为基础的构造函数
---@param offset TextKey
---@return fun(parts: LabelSpec, opts?: TextKey): TextKey
function K.hint_builder(offset)
  return function(parts, opts)
    local t = key(merge(offset, key {
      label = { { align = "left", valign = "top" } },
      hint = parts
    }))
    return opts and merge(t, opts) or t
  end
end

return K
