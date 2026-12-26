#!/usr/bin/env lua
-- 主题一致性检查：加载两个主题、校验数量、模块引用与度量字面量。

local script = arg and arg[0] or "tools/theme_check.lua"
local script_dir = script:match("^(.*)[/\\][^/\\]+$") or "."
local root = script_dir .. "/.."

package.path = table.concat({
  root .. "/layouts/lib/?.lua",
  root .. "/layouts/lib/?/init.lua",
  root .. "/themes/?.lua",
  root .. "/themes/?/init.lua",
  package.path
}, ";")

local function id(t)
  return t
end

theme = id
style = id
keyboard = id
row = id
key = id
preedit = id
sync_input = id
window = id
toolbar = id
btn = id
bg = id
fg = id
liquid = id
fallback = id
scheme = function(a, b)
  return { id = a, colors = b }
end
pk = function(_, b)
  return b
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

safe_require = require

local EXPECTED = {
  keyboards = 261,
  schemes = 13,
  keys = 138
}

local function assert_eq(actual, expected, label)
  if actual ~= expected then
    error(string.format("%s: expected %s, got %s", label, tostring(expected), tostring(actual)))
  end
end

local function count(t)
  local n = 0
  for _ in pairs(t) do
    n = n + 1
  end
  return n
end

local function read_file(path)
  local f = assert(io.open(path, "r"))
  local text = f:read("*a")
  f:close()
  return text
end

local function list_lua_files(dir)
  local files = {}
  local pipe = assert(io.popen('find "' .. dir .. '" -name "*.lua" -type f'))
  for path in pipe:lines() do
    files[#files + 1] = path
  end
  pipe:close()
  table.sort(files)
  return files
end

--- 1. 主题结构断言
local themes = {
  {
    file = "NekoCatppuccin.lua",
    height = 255,
    candidate_height = 35
  },
  {
    file = "NekoCatppuccinPad.lua",
    height = 285,
    candidate_height = 40
  }
}

for _, expected in ipairs(themes) do
  local t = assert(dofile(root .. "/themes/" .. expected.file))
  assert_eq(count(t.preset_keyboards), EXPECTED.keyboards, expected.file .. " preset_keyboards")
  assert_eq(#t.preset_color_schemes, EXPECTED.schemes, expected.file .. " preset_color_schemes")
  assert_eq(count(t.preset_keys), EXPECTED.keys, expected.file .. " preset_keys")
  assert_eq(t.style.keyboard_height, expected.height, expected.file .. " keyboard_height")
  assert_eq(t.style.candidate_view_height, expected.candidate_height, expected.file .. " candidate_view_height")
end

--- 2. safe_require 目标存在
local lib_dir = root .. "/layouts/lib/"
local modules = {}
for _, path in ipairs(list_lua_files(root .. "/layouts/lib")) do
  local name = path:sub(#lib_dir + 1):gsub("%.lua$", ""):gsub("/", ".")
  modules[name] = true
end

local missing = {}
for _, path in ipairs(list_lua_files(root .. "/layouts/lib")) do
  local text = read_file(path)
  for modname in text:gmatch('safe_require%("([^"]+)"%)') do
    if not modules[modname] then
      missing[#missing + 1] = path .. " -> " .. modname
    end
  end
end
if #missing > 0 then
  error("missing modules:\n" .. table.concat(missing, "\n"))
end

--- 3. 所有 lib 模块可独立加载（包括未注册到 preset_keyboards 的布局）
for _, path in ipairs(list_lua_files(root .. "/layouts/lib")) do
  local name = path:sub(#lib_dir + 1):gsub("%.lua$", ""):gsub("/", ".")
  local ok, err = pcall(require, name)
  if not ok then
    error("module load failed: " .. name .. "\n" .. tostring(err))
  end
end

--- 4. 旧字段与布局中的数字 offset 字面量
local old_fields = {
  "num_key_symbol_offset_x",
  "num_key_symbol_offset_y",
  "num_key_hint_offset_y",
  "func_key_hint_offset_y"
}
local offset_fields = {
  "key_text_offset_x",
  "key_text_offset_y",
  "key_symbol_offset_x",
  "key_symbol_offset_y",
  "key_hint_offset_x",
  "key_hint_offset_y"
}

for _, path in ipairs(list_lua_files(root .. "/layouts/lib")) do
  local text = read_file(path)
  for _, field in ipairs(old_fields) do
    if text:find(field, 1, true) then
      error("legacy field found: " .. path .. " -> " .. field)
    end
  end
end

for _, path in ipairs(list_lua_files(root .. "/layouts/lib/nekocat/layouts")) do
  local text = read_file(path)
  for _, field in ipairs(offset_fields) do
    local pattern = field .. "%s*=%s*%-?%d+"
    if text:find(pattern) then
      error("numeric offset literal found: " .. path .. " -> " .. field)
    end
  end
end

print(string.format(
  "theme check OK: %d keyboards, %d schemes, %d preset keys",
  EXPECTED.keyboards,
  EXPECTED.schemes,
  EXPECTED.keys
))
