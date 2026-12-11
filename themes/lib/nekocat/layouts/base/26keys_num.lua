local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "26键数字行布局",
  key_symbol_offset_y = F.offset.main_symbol_y,
  rows = {
    safe_require("nekocat.layouts._number_row").number_row(),
    row {
      keys = {
        K.key("q", { click = "q", label_symbol = { { text = { " ", "`" }, align = "justify", scale = 1.5 } }, swipe_up = "`", popup = { "Q" } }),
        K.key("w", { click = "w", label_symbol = { { text = { " ", "~" }, align = "justify" } }, swipe_up = "~", popup = { "W" } }),
        K.key("e", { click = "e", label_symbol = { { text = { " ", "+" }, align = "justify" } }, swipe_up = "+", popup = { "E" } }),
        K.key("r", { click = "r", label_symbol = { { text = { " ", "-" }, align = "justify" } }, swipe_up = "-", popup = { "R" } }),
        K.key("t", { click = "t", label_symbol = { { text = { " ", "\"" }, align = "justify" } }, swipe_up = "\"", popup = { "T" } }),
        K.key("y", { click = "y", label_symbol = { { text = { " ", "<" }, align = "justify" } }, swipe_up = "<", popup = { "Y" } }),
        K.key("u", { click = "u", label_symbol = { { text = { " ", "=" }, align = "justify" } }, swipe_up = "=", popup = { "U" } }),
        K.key("i", { click = "i", label_symbol = { { text = { " ", ">" }, align = "justify" } }, swipe_up = ">", popup = { "I" } }),
        K.key("o", { click = "o", label_symbol = { { text = { " ", "_" }, align = "justify" } }, swipe_up = "_", popup = { "O" } }),
        K.key("p", { click = "p", label_symbol = { { text = { " ", "\\" }, align = "justify" } }, swipe_up = "\\", popup = { "P" } })
      }
    },
    row {
      keys = {
        K.spacer(F.width.main_spacer),
        K.key("a", { click = "a", label_symbol = { { text = { " ", "?" }, align = "justify" } }, swipe_up = "?", popup = { "A", "?", "¿" } }),
        K.key("s", { click = "s", label_symbol = { { text = { " ", "×" }, align = "justify" } }, swipe_up = "×", popup = { "S" } }),
        K.key("d", { click = "d", label_symbol = { { text = { " ", "÷" }, align = "justify" } }, swipe_up = "÷", popup = { "D" } }),
        K.key("f", { click = "f", label_symbol = { { text = { " ", "{" }, align = "justify" } }, swipe_up = "{", popup = { "F" } }),
        K.key("g", { click = "g", label_symbol = { { text = { " ", "ic@apps" }, align = "justify" } }, popup = { "G", "WindowMenu" }, swipe_down = "KeyboardEditor" }),
        K.key("h", { click = "h", label_symbol = { { text = { " ", "}" }, align = "justify" } }, swipe_up = "}", popup = { "H" } }),
        K.key("j", { click = "j", label_symbol = { { text = { " ", "|" }, align = "justify" } }, swipe_up = "|", popup = { "J" } }),
        K.key("k", { click = "k", label_symbol = { { text = { " ", ":" }, align = "justify" } }, swipe_up = ":", popup = { "K", "·", "§" } }),
        K.key("l", { click = "l", label_symbol = { { text = { " ", ";" }, align = "justify" } }, swipe_up = ";", popup = { "L" } }),
        K.spacer(F.width.main_spacer)
      }
    },
    row {
      keys = {
        K.shift { width = F.width.wide_func },
        K.key("z", { click = "z", label_symbol = { { text = { " ", "ic@select-all" }, align = "justify" } }, popup = { "SelectAll", "Z" } }),
        K.key("x", { click = "x", label_symbol = { { text = { " ", "ic@content-cut" }, align = "justify" } }, popup = { "Cut", "X" } }),
        K.key("c", { click = "c", label_symbol = { { text = { " ", "ic@content-copy" }, align = "justify" } }, popup = { "Copy", "C" } }),
        K.key("v", { click = "v", label_symbol = { { text = { " ", "ic@content-paste" }, align = "justify" } }, popup = { "Paste", "V", "VariantReplace" }, swipe_down = "WindowClipboard" }),
        K.key("b", { click = "b", label_symbol = { { text = { " ", "ic@ideogram-cjk" }, align = "justify" } }, popup = { "ZiTools", "B" } }),
        K.key("n", { click = "n", label_symbol = { { text = { " ", "ic@page-first" }, align = "justify" } }, popup = { "Page_Up", "N" } }),
        K.key("m", { click = "m", label_symbol = { { text = { " ", "ic@page-last" }, align = "justify" } }, popup = { "Page_Down", "M" } }),
        K.backspace { width = F.width.wide_func }
      }
    },
    safe_require("nekocat.layouts._action_row")({ mode_switch = true }).action
  }
}

return keyboard
