-- SPDX-License-Identifier: GPL-3.0-or-later
-- 配色方案汇总（顺序即主题中的展示顺序）

local MODULES = {
  "colors.schemes.hbhh",
  "colors.schemes.rainbow",
  "colors.schemes.lzyy",
  "colors.schemes.xgsq",
  "colors.schemes.fgly",
  "colors.schemes.sld",
  "colors.schemes.zjsh"
}

local schemes = {}
for _, name in ipairs(MODULES) do
  for _, entry in ipairs(require(name)) do
    schemes[#schemes + 1] = scheme(entry.id, entry.spec)
  end
end

return schemes
