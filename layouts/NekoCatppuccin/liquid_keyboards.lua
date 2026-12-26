-- SPDX-License-Identifier: GPL-3.0-or-later
-- 液态键盘分类数据（独立于键盘布局与视觉主题）

local GROUPS = {
  require("layouts.liquid.symbols"),
  require("layouts.liquid.emoji"),
  require("layouts.liquid.scripts")
}

local keyboards = {}
for _, group in ipairs(GROUPS) do
  for _, kb in ipairs(group) do
    keyboards[#keyboards + 1] = kb
  end
end

return liquid_keyboards(keyboards)
