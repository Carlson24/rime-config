local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "26键7x4布局",
  key_symbol_offset_y = F.offset.main_symbol_y,
  rows = {
    row {
      keys = {
        K.key("q", { click = "q", label_symbol = { { text = { " ", "`" }, align = "justify", scale = 1.5 } }, swipe_up = "`", popup = { "Q" } }),
        K.key("w", { click = "w", label_symbol = { { text = { " ", "~" }, align = "justify" } }, swipe_up = "~", hint = { { text = "1" } }, swipe_down = "1", popup = { "W" } }),
        K.key("e", { click = "e", label_symbol = { { text = { " ", "\"" }, align = "justify" } }, swipe_up = "\"", hint = { { text = "2" } }, swipe_down = "2", popup = { "E" } }),
        K.key("t", { click = "t", label_symbol = { { text = { " ", "^" }, align = "justify" } }, swipe_up = "^", hint = { { text = "3" } }, swipe_down = "3", popup = { "T" } }),
        K.key("i", { click = "i", label_symbol = { { text = { " ", "_" }, align = "justify" } }, swipe_up = "_", hint = { { text = "4" } }, swipe_down = "4", popup = { "I" } }),
        K.key("o", { click = "o", label_symbol = { { text = { " ", "&" }, align = "justify" } }, swipe_up = "&", hint = { { text = "5" } }, swipe_down = "5", popup = { "O" } }),
        K.key("p", { click = "p", label_symbol = { { text = { " ", "\\" }, align = "justify" } }, swipe_up = "\\", popup = { "P" } })
      }
    },
    row {
      keys = {
        K.key("a", { click = "a", label_symbol = { { text = { " ", ":" }, align = "justify" } }, swipe_up = ":", popup = { "A", "·", "§" } }),
        K.key("s", { click = "s", label_symbol = { { text = { " ", "+" }, align = "justify" } }, swipe_up = "+", hint = { { text = "6" } }, swipe_down = "6", popup = { "S" } }),
        K.key("r", { click = "r", label_symbol = { { text = { " ", "-" }, align = "justify" } }, swipe_up = "-", hint = { { text = "7" } }, swipe_down = "7", popup = { "R" } }),
        K.key("y", { click = "y", label_symbol = { { text = { " ", "#" }, align = "justify" } }, swipe_up = "#", hint = { { text = "8" } }, swipe_down = "8", popup = { "Y" } }),
        K.key("u", { click = "u", label_symbol = { { text = { " ", "(" }, align = "justify" } }, swipe_up = "(", hint = { { text = "9" } }, swipe_down = "9", popup = { "U" } }),
        K.key("k", { click = "k", label_symbol = { { text = { " ", ")" }, align = "justify" } }, swipe_up = ")", hint = { { text = "0" } }, swipe_down = "0", popup = { "K" } }),
        K.key("l", { click = "l", label_symbol = { { text = { " ", ";" }, align = "justify" } }, swipe_up = ";", popup = { "L" } })
      }
    },
    row {
      keys = {
        K.key("z", { click = "z", label_symbol = { { text = { " ", "ic@page-first", "!" }, align = "justify" } }, swipe_up = "!", popup = { "Z", "Page_Up" } }),
        K.key("d", { click = "d", label_symbol = { { text = { " ", "*" }, align = "justify" } }, swipe_up = "*", popup = { "D", "×" } }),
        K.key("f", { click = "f", label_symbol = { { text = { " ", "=" }, align = "justify" } }, swipe_up = "=", popup = { "F", "÷" } }),
        K.key("g", { click = "g", label_symbol = { { text = { " ", "ic@apps", "%" }, align = "justify" } }, swipe_up = "%", swipe_down = "KeyboardEditor", popup = { "G", "WindowMenu" } }),
        K.key("h", { click = "h", label_symbol = { { text = { " ", "<" }, align = "justify" } }, swipe_up = "<", popup = { "H" } }),
        K.key("j", { click = "j", label_symbol = { { text = { " ", ">" }, align = "justify" } }, swipe_up = ">", popup = { "J" } }),
        K.key("m", { click = "m", label_symbol = { { text = { " ", "ic@page-last", "?" }, align = "justify" } }, swipe_up = "?", popup = { "M", "¿", "Page_Down" } })
      }
    },
    row {
      keys = {
        K.shift {},
        K.key("x", { click = "x", label_symbol = { { text = { " ", "ic@select-all", "@" }, align = "justify" } }, swipe_up = "@", popup = { "SelectAll", "X" } }),
        K.key("c", { click = "c", label_symbol = { { text = { " ", "ic@content-cut", "|" }, align = "justify" } }, swipe_up = "|", popup = { "Cut", "C" } }),
        K.key("v", { click = "v", label_symbol = { { text = { " ", "ic@content-copy", "$" }, align = "justify" } }, swipe_up = "$", swipe_down = "WindowClipboard", popup = { "Copy", "V", "VariantReplace" } }),
        K.key("b", { click = "b", label_symbol = { { text = { " ", "ic@content-paste", "{" }, align = "justify" } }, swipe_up = "{", popup = { "Paste", "B" } }),
        K.key("n", { click = "n", label_symbol = { { text = { " ", "ic@ideogram-cjk", "}" }, align = "justify" } }, swipe_up = "}", popup = { "ZiTools", "N" } }),
        K.backspace {}
      }
    },
    safe_require("nekocat.layouts._action_row")({ mode_switch = true }).action
  }
}

return keyboard
