---@type KeyColorStyles
local S = safe_require("nekocat.colors._key_colors")

local keyboard = keyboard {
  name = "计算器",
  author = "Carlson24(鹤衔春雪)",
  ascii_mode = false,
  label_transform = "NONE",
  lock = false,
  key_symbol_offset_y = -4,
  key_text_offset_y = 1,
  rows = {
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key { label = { { text = "avg" } }, click = "Avg", label_symbol = { { text = "ncdf" } }, long_click = "Ncdf" },
        key { label = { { text = "sum" } }, click = "Sum", label_symbol = { { text = "mul" } }, long_click = "Mul" },
        key { label = { { text = "sin" } }, click = "Sin", label_symbol = { { text = "asin" } }, long_click = "Asin" },
        key { label = { { text = "cos" } }, click = "Cos", label_symbol = { { text = "acos" } }, long_click = "Acos" },
        key { label = { { text = "tan" } }, click = "Tan", label_symbol = { { text = "atan" } }, popup = { "Atan", "Atan2" } },
        key(merge(S.backspace, { click = "BackSpace", key_text_size = 20 })),
        key { spacer = true, width = 0.02 }
      }
    },
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key { label = { { text = "log" } }, click = "Log", label_symbol = { { text = "logn" } }, long_click = "Logn" },
        key { label = { { text = "exp" } }, click = "Exp", label_symbol = { { text = "expm1" } }, long_click = "Expm1" },
        key { label = { { text = "sqrt" } }, click = "Sqrt", label_symbol = { { text = "hypot" } }, long_click = "Hypot" },
        key { label = { { text = "erf" } }, click = "Erf", label_symbol = { { text = "erfc" } }, long_click = "Erfc" },
        key { click = "^", label_symbol = { { text = "pow" } }, long_click = "Pow", key_text_offset_y = 7 },
        key { click = "/", label_symbol = { { text = "mod" } }, long_click = "Mod" },
        key { spacer = true, width = 0.02 }
      }
    },
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key { click = "(", label_symbol = { { text = "ceil" } }, long_click = "Ceil" },
        key { click = ")", label_symbol = { { text = "floor" } }, long_click = "Floor" },
        key { click = "7" },
        key { click = "8" },
        key { click = "9" },
        key { click = "*", long_click = "×" },
        key { spacer = true, width = 0.02 }
      }
    },
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key { click = "Left", label_symbol = { { text = "d2r" } }, long_click = "D2R" },
        key { click = "Right", label_symbol = { { text = "r2d" } }, long_click = "R2D" },
        key { click = "4" },
        key(merge(S.kp5, key { click = "5" })),
        key { click = "6" },
        key { click = "-" },
        key { spacer = true, width = 0.02 }
      }
    },
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key { click = "=", label_symbol = { { text = "<<>>" } }, popup = { "Shl", "Shr" } },
        key { label = { { text = "π" } }, click = "pi", label_symbol = { { text = "e" } }, long_click = "exp(1)" },
        key { click = "1" },
        key { click = "2" },
        key { click = "3" },
        key { click = "+" },
        key { spacer = true, width = 0.02 }
      }
    },
    row {
      keys = {
        key { spacer = true, width = 0.02 },
        key(merge(S.num, { ascii_label = { { text = "返回" } }, label = { { text = "返回" } }, click = "KeyboardDefault" })),
        key(merge(S.func, { ascii_label = { { text = "算式" } }, label = { { text = "算式" } }, click = "Formula" })),
        key { click = "," },
        key { click = "0" },
        key { click = "." },
        key(merge(S.enter, { click = "Enter", key_text_size = 20 })),
        key { spacer = true, width = 0.02 }
      }
    }
  }
}

return keyboard
