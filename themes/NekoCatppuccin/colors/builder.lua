-- SPDX-License-Identifier: GPL-3.0-or-later
-- 配色方案构造器：统一图片路径、亮暗配对与公共默认角色

local Builder = {}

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

local LITERAL_DEFAULTS = {
  hilited_candidate_back_color = "0x00",
  label_color = "#2E81FF",
  hilited_label_color = "#2E81FF"
}

local function resolve_image(dir, value)
  if type(value) == "string"
      and value:sub(-6) == ".9.png"
      and not value:find("/", 1, true) then
    return dir .. value
  end
  return value
end

local function build(spec, mode, pair)
  local colors = {}
  local dir = spec.dir or ""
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
    if colors[role] == nil and value ~= nil then colors[role] = value end
  end
  fill("candidate_text_color", colors.text_color)
  fill("key_symbol_color", colors.key_text_color)
  fill("hilited_comment_text_color", colors.hilited_candidate_text_color)
  fill("comment_text_color", colors.hilited_text_color)
  fill("popup_back_color", colors.back_color)
  fill("liquid_keyboard_divider_color", colors.back_color)

  return {
    name = spec.name or "",
    appearance = spec.appearance or mode,
    pair = spec.pair or pair or "",
    palette = spec.palette or (mode == "dark" and "mocha" or "latte"),
    colors = colors
  }
end

--- 生成一对亮/暗方案，自动建立 pair 引用
---@return { id: string, spec: ColorScheme }[]
function Builder.pair(light, dark)
  return {
    { id = light.id, spec = build(light, "light", dark.id) },
    { id = dark.id,  spec = build(dark, "dark", light.id) }
  }
end

--- 生成单个方案
---@return { id: string, spec: ColorScheme }[]
function Builder.single(spec)
  return {
    { id = spec.id, spec = build(spec, spec.appearance or "light", spec.pair or "") }
  }
end

return Builder
