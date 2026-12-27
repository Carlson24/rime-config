-- SPDX-License-Identifier: GPL-3.0-or-later
-- 配色方案构造器：统一背景图片路径、亮暗配对与公共默认颜色

local Builder = {}

---@class SchemeImageRoles
local IMAGE_ROLES = {
  candidate_background = "ztl",
  key_back_color = "zj",
  hilited_key_back_color = "zjh",
  off_key_back_color = "gn",
  hilited_off_key_back_color = "zjh",
  clipboard_entry_back_color = "zj",
  hilited_clipboard_entry_back_color = "zjh",
  clipboard_category_back_color = "zj",
  clipboard_category_selected_back_color = "zjh",
  sidebar_back_color = "zj",
  liquid_keyboard_background = "zj",
  func_key_back_color = "gn"
}

---@class SchemeLiteralDefaults
local LITERAL_DEFAULTS = {
  hilited_candidate_back_color = "0x00",
  label_color = "#2E81FF",
  hilited_label_color = "#2E81FF"
}

--- 将仅含文件名（无子目录）的 .9.png 相对当前方案目录解析。
---@param dir string
---@param value string
---@return string
local function resolve_image(dir, value)
  if type(value) == "string"
      and value:sub(-6) == ".9.png"
      and not value:find("/", 1, true) then
    return dir .. value
  end
  return value
end

--- 根据方案覆盖值补全公共图片与派生颜色角色。
---@param colors table<string, string>
---@param dir string
---@param spec table
local function fill_defaults(colors, dir, spec)
  for role, name in pairs(IMAGE_ROLES) do
    colors[role] = dir .. name .. ".9.png"
  end
  for role, value in pairs(LITERAL_DEFAULTS) do
    colors[role] = value
  end
  for role, value in pairs(spec.colors or {}) do
    colors[role] = resolve_image(dir, value)
  end

  local function fill(role, value)
    if colors[role] == nil and value ~= nil then
      colors[role] = value
    end
  end

  fill("candidate_text_color", colors.text_color)
  fill("key_symbol_color", colors.key_text_color)
  fill("hilited_comment_text_color", colors.hilited_candidate_text_color)
  fill("comment_text_color", colors.hilited_text_color)
  fill("popup_back_color", colors.back_color)
  fill("liquid_keyboard_divider_color", colors.back_color)
end

---@param spec table
---@param appearance string
---@param pair string
---@return ColorScheme
local function build(spec, appearance, pair)
  local colors = {}
  local dir = spec.dir or ""
  fill_defaults(colors, dir, spec)

  return {
    name = spec.name or "",
    appearance = spec.appearance or appearance,
    pair = spec.pair or pair or "",
    palette = spec.palette or (appearance == "dark" and "mocha" or "latte"),
    colors = colors
  }
end

--- 生成一对亮/暗方案，自动建立 pair 引用。
---@return { id: string, spec: ColorScheme }[]
function Builder.pair(light, dark)
  return {
    { id = light.id, spec = build(light, "light", dark.id) },
    { id = dark.id,  spec = build(dark, "dark", light.id) }
  }
end

--- 生成单个方案。
---@return { id: string, spec: ColorScheme }[]
function Builder.single(spec)
  return {
    { id = spec.id, spec = build(spec, spec.appearance or "light", spec.pair or "") }
  }
end

return Builder
