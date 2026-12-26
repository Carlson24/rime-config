-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local function spacer()
  return K.spacer(F.width.calc_spacer)
end

local function calc_row(keys)
  local list = insert(keys, 1, spacer())
  list[#list + 1] = spacer()
  return Kit.row(list)
end

local function calc_label(label, click, opts)
  return K.text(label, click, opts)
end

local function plain(click, long, label_symbol, opts)
  return Kit.letter(nil, merge({
    tap = click,
    long = long,
    label_symbol = label_symbol and { { text = label_symbol } } or nil
  }, opts or {}))
end

local rows = {
  calc_row {
    calc_label("avg", A.Avg, { actions = { long_click = A.Ncdf }, label_symbol = { { text = "ncdf" } } }),
    calc_label("sum", A.Sum, { actions = { long_click = A.Mul }, label_symbol = { { text = "mul" } } }),
    calc_label("sin", A.Sin, { actions = { long_click = A.Asin }, label_symbol = { { text = "asin" } } }),
    calc_label("cos", A.Cos, { actions = { long_click = A.Acos }, label_symbol = { { text = "acos" } } }),
    calc_label("tan", A.Tan, { label_symbol = { { text = "atan" } }, popup = { A.Atan, A.Atan2 } }),
    K.backspace { fonts = { key = F.size.calc } }
  },
  calc_row {
    calc_label("log", A.Log, { actions = { long_click = A.Logn }, label_symbol = { { text = "logn" } } }),
    calc_label("exp", A.Exp, { actions = { long_click = A.Expm1 }, label_symbol = { { text = "expm1" } } }),
    calc_label("sqrt", A.Sqrt, { actions = { long_click = A.Hypot }, label_symbol = { { text = "hypot" } } }),
    calc_label("erf", A.Erf, { actions = { long_click = A.Erfc }, label_symbol = { { text = "erfc" } } }),
    plain("^", A.Pow, "pow", { offset = { text = { y = F.offset.calc_pow_text_y } } }),
    plain("/", A.Mod, "mod")
  },
  calc_row {
    plain("(", A.Ceil, "ceil"),
    plain(")", A.Floor, "floor"),
    plain("7"),
    plain("8"),
    plain("9"),
    plain("*", "×")
  },
  calc_row {
    plain(A.Left, A.D2R, "d2r"),
    plain(A.Right, A.R2D, "r2d"),
    plain("4"),
    Kit.letter("kp5", { tap = "5" }),
    plain("6"),
    plain("-")
  },
  calc_row {
    plain("=", nil, "<<>>", { popup = { A.Shl, A.Shr } }),
    calc_label("π", "pi", { actions = { long_click = "exp(1)" }, label_symbol = { { text = "e" } } }),
    plain("1"),
    plain("2"),
    plain("3"),
    plain("+")
  },
  calc_row {
    Kit.letter("num", { tap = A.KeyboardDefault, label = "返回", ascii_label = "返回" }),
    Kit.letter("func", { tap = A.Formula, label = "算式", ascii_label = "算式" }),
    plain(","),
    plain("0"),
    plain("."),
    Kit.letter("enter", { tap = A.Enter, font = F.size.calc })
  }
}

return K.keyboard {
  offset = { text = { y = F.offset.calc_text_y }, symbol = { y = F.offset.calc_symbol_y } },
  name = "计算器",
  rows = rows
}
