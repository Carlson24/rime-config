-- SPDX-License-Identifier: GPL-3.0-or-later
-- 配色方案汇总（顺序即主题中的展示顺序）

-- 每个模块按配对顺序返回配色方案定义；这里统一转成主题根表要求的
-- `preset_color_schemes = { scheme(id, spec), ... }` 结构。
local SCHEME_MODULES = {
  "colors.schemes.hbhh",
  "colors.schemes.rainbow",
  "colors.schemes.lzyy",
  "colors.schemes.xgsq",
  "colors.schemes.fgly",
  "colors.schemes.sld",
  "colors.schemes.zjsh"
}

local schemes = {}
local seen = {}
for _, module in ipairs(SCHEME_MODULES) do
  for _, entry in ipairs(require(module)) do
    assert(type(entry.id) == "string" and entry.id ~= "", "color scheme id must not be empty")
    assert(entry.spec ~= nil, "color scheme '" .. entry.id .. "' has no spec")
    assert(not seen[entry.id], "duplicate color scheme id: " .. entry.id)
    seen[entry.id] = true
    schemes[#schemes + 1] = scheme(entry.id, entry.spec)
  end
end

return schemes
