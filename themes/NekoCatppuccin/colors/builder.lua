-- SPDX-License-Identifier: GPL-3.0-or-later
-- 配色方案构造器：统一背景图片路径、亮暗配对与公共默认颜色

local Builder = {}

---@class SchemeImageRoles
local IMAGE_ROLES = {
  candidate_background = "ztl.9.png",
  key_back_color = "zj.9.png",
  hilited_key_back_color = "zjh.9.png",
  off_key_back_color = "gn.9.png",
  hilited_off_key_back_color = "zjh.9.png",
  clipboard_entry_back_color = "zj.9.png",
  hilited_clipboard_entry_back_color = "zjh.9.png",
  clipboard_category_back_color = "zj.9.png",
  clipboard_category_selected_back_color = "zjh.9.png",
  sidebar_back_color = "zj.9.png",
  liquid_keyboard_background = "zj.9.png",
  func_key_back_color = "gn.9.png"
}

---@class SchemeLiteralDefaults
local LITERAL_DEFAULTS = {
  hilited_candidate_back_color = "0x00",
  label_color = "#2E81FF",
  hilited_label_color = "#2E81FF"
}

local IMAGE_SUFFIXES = { ".9.png", ".png", ".webp", ".jpg", ".gif", ".svg" }

--- 判断字符串是否为运行时支持的图片文件名。
---@param value string
---@return boolean
local function is_image_name(value)
  local lower = value:lower()
  for _, suffix in ipairs(IMAGE_SUFFIXES) do
    if lower:sub(-#suffix) == suffix then
      return true
    end
  end
  return false
end

--- 将仅含文件名（无子目录）的图片相对当前方案目录解析。
---@param dir string
---@param value string
---@return string
local function resolve_image(dir, value)
  if type(value) == "string"
      and is_image_name(value)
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
    colors[role] = dir .. name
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
