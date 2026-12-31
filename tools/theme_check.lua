#!/usr/bin/env lua5.5
-- 主题与布局包一致性检查（当前目录式主题结构）
-- 用法：lua5.5 tools/theme_check.lua

local script = arg and arg[0] or "tools/theme_check.lua"
local script_dir = script:match("^(.*)[/\\][^/\\]+$") or "."
local root = script_dir .. "/.."
local themes_dir = root .. "/themes"
local theme_dir = themes_dir .. "/NekoCatppuccin"
local layout_dir = themes_dir .. "/layouts/NekoCatppuccin"

local errors = {}
local function fail(fmt, ...)
  errors[#errors + 1] = string.format(fmt, ...)
end

local function add_path(...)
  local parts = { ... }
  for _, path in ipairs(parts) do
    package.path = path .. ";" .. package.path
  end
end

local function identity(t)
  return t
end

theme = identity
style = identity
keyboard = identity
row = identity
key = identity
action = identity
palette = identity
key_styles = identity
toolbar = identity
btn = identity
bg = identity
fg = identity
key_list = identity
liquid_keyboards = identity
layout_package = identity

function scheme(id, t)
  return {
    id = id,
    name = t.name,
    appearance = t.appearance,
    pair = t.pair,
    palette = t.palette,
    colors = t.colors
  }
end

function merge(a, b)
  local result = {}
  for k, v in pairs(a or {}) do
    result[k] = v
  end
  for k, v in pairs(b or {}) do
    if type(result[k]) == "table" and type(v) == "table" then
      result[k] = merge(result[k], v)
    else
      result[k] = v
    end
  end
  return result
end

function insert(t, pos, val)
  local result = {}
  for i = 1, #t do
    if i == pos then
      result[#result + 1] = val
    end
    result[#result + 1] = t[i]
  end
  if pos > #t then
    result[#result + 1] = val
  end
  return result
end

local function file_exists(path)
  local file = io.open(path, "rb")
  if file then
    file:close()
    return true
  end
  return false
end

local function is_image(value)
  if type(value) ~= "string" then
    return false
  end
  local lower = value:lower()
  for _, suffix in ipairs({ ".9.png", ".png", ".webp", ".jpg", ".gif", ".svg" }) do
    if lower:sub(-#suffix) == suffix then
      return true
    end
  end
  return false
end

-- 1. 主题加载与配色检查
add_path(
  theme_dir .. "/?.lua",
  theme_dir .. "/?/init.lua",
  themes_dir .. "/lib/?.lua",
  themes_dir .. "/lib/?/init.lua"
)

local ok, theme_data = pcall(dofile, theme_dir .. "/theme.lua")
if not ok then
  fail("failed to load theme: %s", tostring(theme_data))
else
  local schemes = theme_data.preset_color_schemes or {}
  local scheme_ids = {}
  local image_refs = 0
  local backgrounds_dir = themes_dir .. "/backgrounds"
  local has_backgrounds = file_exists(backgrounds_dir) or file_exists(backgrounds_dir .. "/.")
  for index, entry in ipairs(schemes) do
    local id = entry.id
    if type(id) ~= "string" or id == "" then
      fail("scheme[%d] has empty id", index - 1)
    elseif scheme_ids[id] then
      fail("duplicate scheme id: %s", id)
    else
      scheme_ids[id] = true
    end
    for role, value in pairs(entry.colors or {}) do
      if is_image(value) then
        image_refs = image_refs + 1
        if has_backgrounds and not file_exists(backgrounds_dir .. "/" .. value) then
          fail("scheme '%s' color '%s' references missing background: %s", tostring(id), role, value)
        end
      end
    end
  end
  for _, entry in ipairs(schemes) do
    local pair = entry.pair
    if type(pair) == "string" and pair ~= "" and not scheme_ids[pair] then
      fail("scheme '%s' pair '%s' not found", tostring(entry.id), pair)
    end
  end
  print(string.format("theme: %d schemes, %d background references", #schemes, image_refs))
end

-- 检查 schemes/ 目录与 schemes.lua 登记是否同步
do
  local schemes_lua = theme_dir .. "/colors/schemes.lua"
  local f = io.open(schemes_lua, "r")
  if f then
    local text = f:read("*a")
    f:close()
    local registered = {}
    for module in text:gmatch('"(colors%.schemes%.[%w_]+)"') do
      registered[module] = true
    end
    local list = io.popen('ls "' .. theme_dir .. '/colors/schemes" 2>/dev/null')
    if list then
      for filename in list:lines() do
        local name = filename:match("^(.-)%.lua$")
        if name then
          local module = "colors.schemes." .. name
          if not registered[module] then
            fail("scheme module not registered in colors/schemes.lua: %s", module)
          end
          registered[module] = nil
        end
      end
      list:close()
      for module in pairs(registered) do
        fail("registered scheme module missing file: %s", module)
      end
    end
  end
end

-- 2. 布局包、按键列表与液态键盘检查
add_path(
  layout_dir .. "/?.lua",
  layout_dir .. "/?/init.lua",
  themes_dir .. "/lib/?.lua",
  themes_dir .. "/lib/?/init.lua"
)

local ok_layout, layout_package_data = pcall(dofile, layout_dir .. "/layouts.lua")
if not ok_layout then
  fail("failed to load layout package: %s", tostring(layout_package_data))
else
  local keyboards = layout_package_data.keyboards or {}
  local layout_ids = {}
  local layout_count = 0
  for id, keyboard_data in pairs(keyboards) do
    layout_count = layout_count + 1
    if type(id) ~= "string" or id == "" then
      fail("layout has empty id")
    elseif layout_ids[id] then
      fail("duplicate layout id: %s", id)
    else
      layout_ids[id] = true
    end
    if type(keyboard_data) ~= "table" then
      fail("layout '%s' is not a table", tostring(id))
    end
  end
  for id, keyboard_data in pairs(keyboards) do
    local original = type(keyboard_data) == "table" and keyboard_data.dynamic_original or nil
    if type(original) == "string" and original ~= "" and not layout_ids[original] then
      fail("layout '%s' dynamic_original '%s' not found", tostring(id), original)
    end
  end
  print(string.format("layouts: %d keyboards", layout_count))
end

local ok_key_list, key_list_data = pcall(dofile, layout_dir .. "/key_list.lua")
if not ok_key_list then
  fail("failed to load key_list: %s", tostring(key_list_data))
else
  local total = 0
  for _, section in ipairs({ "toolbar", "candidate_bar", "candidate_popup" }) do
    local data = key_list_data[section]
    if type(data) == "table" then
      local seen = {}
      local function check_presets(presets, section_name)
        if type(presets) ~= "table" then
          return
        end
        for _, preset in ipairs(presets) do
          total = total + 1
          local id = preset.id
          if type(id) ~= "string" or id == "" then
            fail("key_list.%s has empty preset id", section_name)
          elseif seen[id] then
            fail("key_list.%s duplicate preset id: %s", section_name, id)
          else
            seen[id] = true
          end
        end
      end
      if data[1] ~= nil then
        check_presets(data, section)
      else
        for group, presets in pairs(data) do
          check_presets(presets, section .. "." .. tostring(group))
        end
      end
    end
  end
  print(string.format("key_list: %d presets", total))
end

local ok_liquid, liquid_data = pcall(dofile, layout_dir .. "/liquid_keyboards.lua")
if not ok_liquid then
  fail("failed to load liquid_keyboards: %s", tostring(liquid_data))
else
  local seen = {}
  local count = 0
  for index, entry in ipairs(liquid_data or {}) do
    count = count + 1
    local id = entry.id
    if type(id) ~= "string" or id == "" then
      fail("liquid_keyboards[%d] has empty id", index - 1)
    elseif seen[id] then
      fail("duplicate liquid keyboard id: %s", id)
    else
      seen[id] = true
    end
  end
  print(string.format("liquid_keyboards: %d categories", count))
end

if #errors > 0 then
  io.stderr:write("Theme check failed:\n")
  for _, message in ipairs(errors) do
    io.stderr:write("  - " .. message .. "\n")
  end
  os.exit(1)
end

print("Theme check passed")
