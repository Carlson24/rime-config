-- SPDX-License-Identifier: GPL-3.0-or-later
-- 液态键盘分类入口：汇总各字符集分类、符号与历史记录分类

local GROUPS = {
  require("data.liquid.symbols"),
  require("data.liquid.emoji"),
  require("data.liquid.scripts")
}

local keyboards = {}
for _, group in ipairs(GROUPS) do
  for _, keyboard in ipairs(group) do
    keyboards[#keyboards + 1] = keyboard
  end
end

return liquid_keyboards(keyboards)
