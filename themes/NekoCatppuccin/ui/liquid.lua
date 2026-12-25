-- SPDX-License-Identifier: GPL-3.0-or-later
-- 液态键盘配置：字符集数据位于 ui/liquid/*.lua

local GROUPS = {
  require("ui.liquid.symbols"),
  require("ui.liquid.emoji"),
  require("ui.liquid.scripts")
}

local keyboards = {}
for _, group in ipairs(GROUPS) do
  for _, kb in ipairs(group) do
    keyboards[#keyboards + 1] = kb
  end
end

return liquid {
  columns = 6,
  rows = 5,
  bottom_padding = 10,
  keyboards = keyboards
}
