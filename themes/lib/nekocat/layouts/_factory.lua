-- 共享按键构造器：统一逐键配色、功能键度量与常用片段
local S = safe_require("nekocat.colors._key_colors")
local F = safe_require("nekocat.style.font_offset")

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

--- 通用按键：逐键配色 + 局部覆盖
---@param id string
---@param opts? TextKey
---@return TextKey
function K.key(id, opts)
  return key(merge(S[id], opts or {}))
end

--- Shift / CapsLock
---@param opts? TextKey
---@return TextKey
function K.shift(opts)
  return K.key("shift", merge({
    click = "Shift",
    double_click = "CapsLock",
    label_symbol = { { text = "ic@keyboard-caps" } },
    key_text_size = F.size.func
  }, opts or {}))
end

--- BackSpace
---@param opts? TextKey
---@return TextKey
function K.backspace(opts)
  return K.key("backspace", merge({
    click = "BackSpace",
    key_text_size = F.size.func
  }, opts or {}))
end

--- 空格键
---@param opts? TextKey
---@return TextKey
function K.space(opts)
  return K.key("space", merge({
    label = { { text = "schema_name" } },
    click = "Space",
    long_click = "VoiceAssist",
    hint = { { text = "◕ ‿ ◕" } },
    swipe_down = "LiquidEmoji",
    key_text_size = F.size.space,
    key_text_offset_y = F.offset.space_text_y
  }, opts or {}))
end

--- 纯文字标签键
---@param label string
---@param click string
---@param opts? TextKey
---@return TextKey
function K.text(label, click, opts)
  return key(merge({
    label = { { text = label } },
    click = click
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
    hint = { { text = text, color = "blue" } },
    key_hint_offset_y = F.offset.auxhint_hint_y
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
