local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "18键数字行布局",
  key_xlit = "qwertyuiopasdfghjklzxcvbnm>qwwrryuiipassffhjjlzxxvbbm",
  rows = {
    safe_require("nekocat.layouts._number_row").number_row(),
    row {
      keys = {
        K.key("w", { label = { { text = " Q " } }, click = "q", label_symbol = { { text = "`" } }, swipe_up = "`", popup = { "Q", "q" } }),
        K.key("e", { label = { { text = "W E" } }, click = "w", label_symbol = { { text = "\"" } }, swipe_up = "\"", popup = { "W", "E", "w", "e" } }),
        K.key("r", { label = { { text = "R T" } }, click = "r", label_symbol = { { text = "+" } }, swipe_up = "+", popup = { "R", "T", "r", "t" } }),
        K.key("t", { label = { { text = " Y " } }, click = "y", label_symbol = { { text = "-" } }, swipe_up = "-", popup = { "Y", "y" }, swipe_down = "KeyboardEditor" }),
        K.key("y", { label = { { text = " U " } }, click = "u", label_symbol = { { text = ":" } }, swipe_up = ":", popup = { "U", "u" } }),
        K.key("u", { label = { { text = "I O" } }, click = "i", label_symbol = { { text = "?" } }, swipe_up = "?", popup = { "I", "O", "i", "o", "?", "¿" } }),
        K.key("p", { label = { { text = " P " } }, click = "p", label_symbol = { { text = "\\" } }, swipe_up = "\\", popup = { "P", "p" } })
      }
    },
    row {
      keys = {
        K.spacer(F.width.main_spacer),
        K.key("s", { label = { { text = " A " } }, click = "a", label_symbol = { { text = "×" } }, swipe_up = "×", popup = { "A", "a" } }),
        K.key("d", { label = { { text = "S D" } }, click = "s", label_symbol = { { text = "÷" } }, swipe_up = "÷", popup = { "S", "D", "s", "d" } }),
        K.key("f", { label = { { text = "F G" } }, click = "f", label_symbol = { { text = "<" } }, swipe_up = "<", popup = { "F", "G", "f", "g" } }),
        K.key("h", { label = { { text = " H " } }, click = "h", label_symbol = { { text = "=" } }, swipe_up = "=", popup = { "H", "h" } }),
        K.key("j", { label = { { text = "J K" } }, click = "j", label_symbol = { { text = ">" } }, swipe_up = ">", popup = { "J", "K", "j", "k" } }),
        K.key("k", { label = { { text = " L " } }, click = "l", label_symbol = { { text = "'" } }, swipe_up = "'", popup = { "L", "l", "·", "§" } }),
        K.spacer(F.width.main_spacer)
      }
    },
    row {
      keys = {
        K.shift { width = F.width.wide_func },
        K.key("x", { label = { { text = " Z " } }, click = "z", label_symbol = { { text = { "{", "ic@select-all" }, align = "justify" } }, swipe_up = "{", popup = { "SelectAll", "Z", "z" } }),
        K.key("c", { label = { { text = "X C" } }, click = "x", label_symbol = { { text = { "_", "ic@content-copy" }, align = "justify" } }, swipe_up = "_", popup = { "Copy", "X", "C", "x", "c" } }),
        K.key("v", { label = { { text = " V " } }, click = "v", label_symbol = { { text = { "}", "ic@content-paste" }, align = "justify" } }, swipe_up = "}", popup = { "Paste", "V", "v", "VariantReplace" }, swipe_down = "WindowClipboard" }),
        K.key("b", { label = { { text = "B N" } }, click = "b", label_symbol = { { text = { "|", "ic@content-cut" }, align = "justify" } }, swipe_up = "|", popup = { "Cut", "B", "N", "b", "n" } }),
        K.key("n", { label = { { text = " M " } }, click = "m", label_symbol = { { text = { "~", "ic@ideogram-cjk" }, align = "justify" } }, swipe_up = "~", popup = { "ZiTools", "M", "m" } }),
        K.backspace { width = F.width.wide_func }
      }
    },
    safe_require("nekocat.layouts._action_row")({}).action
  }
}

return keyboard
