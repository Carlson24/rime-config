-- SPDX-License-Identifier: GPL-3.0-or-later
-- 计算器动作与数学函数

local function calc_func(name, expr)
  return action {
    label = name, popup_label = name, text = (expr or name) .. "(){Left}"
  }
end

return function(M)
  for _, name in ipairs({
    "avg", "ncdf", "sum", "mul", "sqrt", "hypot",
    "mod", "exp", "expm1", "erf", "erfc", "pow",
    "sin", "cos", "tan", "asin", "acos", "atan",
    "atan2", "log", "logn", "ceil", "floor", "shl", "shr"
  }) do
    local key = name:sub(1, 1):upper() .. name:sub(2)
    M[key] = calc_func(name)
  end
  M.D2R = calc_func("d2r", "deg2rad")
  M.R2D = calc_func("r2d", "rad2deg")
  M.Calculator = action { label = "ic@calculator-variant", sequence = { M.KeyboardCalculator, "V" } }
end
