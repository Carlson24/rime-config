local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "数字布局",
  rows = {
    row {
      keys = {
        K.key("func", { click = "+", long_click = "%" }),
        K.key("kp1", { click = "7" }),
        K.key("kp2", { click = "8" }),
        K.key("kp3", { click = "9" }),
        K.key("func", { click = "*", long_click = "×" })
      }
    },
    row {
      keys = {
        K.key("func", { click = "-", long_click = "Colon" }),
        K.key("kp4", { click = "4" }),
        K.key("kp5", { click = "5" }),
        K.key("kp6", { click = "6" }),
        K.key("func", { click = "Slash", long_click = "÷" })
      }
    },
    row {
      keys = {
        K.key("func", { click = "Paren", long_click = "Bracket" }),
        K.key("kp7", { click = "1" }),
        K.key("kp8", { click = "2" }),
        K.key("kp9", { click = "3" }),
        K.backspace {}
      }
    },
    row {
      keys = {
        K.key("num", { ascii_label = { { text = "返回" } }, label = { { text = "返回" } }, click = "KeyboardDefault" }),
        K.key("func", { click = "Space", label_symbol = { { text = "日期" } }, long_click = "N", key_text_size = F.func_key_text_size }),
        K.key("kp0", { click = "0", long_click = "X" }),
        K.key("func", { click = ".", label_symbol = { { text = "金额" } }, long_click = "S" }),
        K.key("enter", { click = "Enter", key_text_size = F.func_key_text_size })
      }
    }
  }
}

return keyboard
