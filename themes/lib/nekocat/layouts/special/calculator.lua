local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local function spacer()
  return K.spacer(F.width.calc_spacer)
end

local function calc_row(keys)
  keys = insert(keys, 1, spacer())
  keys[#keys + 1] = spacer()
  return row { keys = keys }
end

local keyboard = K.keyboard {
  name = "计算器",
  key_symbol_offset_y = F.offset.calc_symbol_y,
  key_text_offset_y = F.offset.calc_text_y,
  rows = {
    calc_row {
      K.text("avg", "Avg", { label_symbol = { { text = "ncdf" } }, long_click = "Ncdf" }),
      K.text("sum", "Sum", { label_symbol = { { text = "mul" } }, long_click = "Mul" }),
      K.text("sin", "Sin", { label_symbol = { { text = "asin" } }, long_click = "Asin" }),
      K.text("cos", "Cos", { label_symbol = { { text = "acos" } }, long_click = "Acos" }),
      K.text("tan", "Tan", { label_symbol = { { text = "atan" } }, popup = { "Atan", "Atan2" } }),
      K.backspace { key_text_size = F.size.calc }
    },
    calc_row {
      K.text("log", "Log", { label_symbol = { { text = "logn" } }, long_click = "Logn" }),
      K.text("exp", "Exp", { label_symbol = { { text = "expm1" } }, long_click = "Expm1" }),
      K.text("sqrt", "Sqrt", { label_symbol = { { text = "hypot" } }, long_click = "Hypot" }),
      K.text("erf", "Erf", { label_symbol = { { text = "erfc" } }, long_click = "Erfc" }),
      key { click = "^", label_symbol = { { text = "pow" } }, long_click = "Pow", key_text_offset_y = F.offset.calc_pow_text_y },
      key { click = "/", label_symbol = { { text = "mod" } }, long_click = "Mod" }
    },
    calc_row {
      key { click = "(", label_symbol = { { text = "ceil" } }, long_click = "Ceil" },
      key { click = ")", label_symbol = { { text = "floor" } }, long_click = "Floor" },
      key { click = "7" },
      key { click = "8" },
      key { click = "9" },
      key { click = "*", long_click = "×" }
    },
    calc_row {
      key { click = "Left", label_symbol = { { text = "d2r" } }, long_click = "D2R" },
      key { click = "Right", label_symbol = { { text = "r2d" } }, long_click = "R2D" },
      key { click = "4" },
      K.key("kp5", { click = "5" }),
      key { click = "6" },
      key { click = "-" }
    },
    calc_row {
      key { click = "=", label_symbol = { { text = "<<>>" } }, popup = { "Shl", "Shr" } },
      K.text("π", "pi", { label_symbol = { { text = "e" } }, long_click = "exp(1)" }),
      key { click = "1" },
      key { click = "2" },
      key { click = "3" },
      key { click = "+" }
    },
    calc_row {
      K.key("num", { ascii_label = { { text = "返回" } }, label = { { text = "返回" } }, click = "KeyboardDefault" }),
      K.key("func", { ascii_label = { { text = "算式" } }, label = { { text = "算式" } }, click = "Formula" }),
      key { click = "," },
      key { click = "0" },
      key { click = "." },
      K.key("enter", { click = "Enter", key_text_size = F.size.calc })
    }
  }
}

return keyboard
