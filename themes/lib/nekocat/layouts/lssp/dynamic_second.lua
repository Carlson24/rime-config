-- SPDX-License-Identifier: GPL-3.0-or-later
-- LSSP 动态第二码键盘工厂（3x5b1）
-- 数据与生成逻辑见 _data / _factory

local factory = safe_require("nekocat.layouts.lssp._factory")

return factory.make_second({
  tag = "b1_",
  label = "3x5b1",
  order = { 1, 2, 3, 4, 5 },
  base = "nekocat.layouts.lssp.dynamic_first"
})
