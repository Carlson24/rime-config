-- ========================================================================
-- 配色方案 (ColorScheme)
-- 使用 Catppuccin 调色板：Latte (亮色) + Mocha (暗色)
-- ========================================================================

local rainbow = safe_require("nekocat.colors.swx.rainbow")
local hbhh = safe_require("nekocat.colors.swx.hbhh")
local lzyy = safe_require("nekocat.colors.swx.lzyy")
local xgsq = safe_require("nekocat.colors.swx.xgsq")
local fgly = safe_require("nekocat.colors.swx.fgly")
local sld = safe_require("nekocat.colors.swx.sld")
local zjsh = safe_require("nekocat.colors.swx.zjsh")

local cs = {
  scheme("default", hbhh.e5),
  scheme("default_dark", hbhh.e6),
  scheme("e1", rainbow.e1),
  scheme("j1", lzyy.j1),
  scheme("j2", lzyy.j2),
  scheme("j3", xgsq.j3),
  scheme("j4", xgsq.j4),
  scheme("j7", fgly.j7),
  scheme("j8", fgly.j8),
  scheme("s1", sld.s1),
  scheme("s2", sld.s2),
  scheme("s3", zjsh.s3),
  scheme("s4", zjsh.s4)
}

return cs
