-- SPDX-License-Identifier: GPL-3.0-or-later
-- 计算器动作与数学函数

local Keyboards = require("actions.keyboards")

local function calc_func(name, expr)
  return action {
    label = name,
    popup_label = name,
    text = (expr or name) .. "(){Left}"
  }
end

local A = {}

local FUNCTIONS = {
  "avg", "ncdf", "sum", "mul", "sqrt", "hypot",
  "mod", "exp", "expm1", "erf", "erfc", "pow",
  "sin", "cos", "tan", "asin", "acos", "atan",
  "atan2", "log", "logn", "ceil", "floor", "shl", "shr"
}
for _, name in ipairs(FUNCTIONS) do
  local action_name = name:sub(1, 1):upper() .. name:sub(2)
  A[action_name] = calc_func(name)
end

A.D2R = calc_func("d2r", "deg2rad")
A.R2D = calc_func("r2d", "rad2deg")
A.Calculator = action {
  label = "ic@calculator-variant",
  sequence = { Keyboards.KeyboardCalculator, "V" }
}

return A
