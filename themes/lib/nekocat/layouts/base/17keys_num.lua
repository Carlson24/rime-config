local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "乱序17数字行布局",
  rows = {
    safe_require("nekocat.layouts._number_row").number_row(),
    row {
      keys = {
        K.key("lookup", { click = "ReverseLookup", width = F.width.narrow_func }),
        K.key("e", { label = { { text = "H P" } }, click = "h", label_symbol = { { text = "\"" } }, swipe_up = "`", popup = { "H", "P", "A", "h", "p", "a" } }),
        K.key("r", { label = { { text = "Sh" } }, click = "s", label_symbol = { { text = "+" } }, swipe_up = "~", popup = { "U", "u" } }),
        K.key("t", { label = { { text = "Zh" } }, click = "z", label_symbol = { { text = "-" } }, swipe_up = "{", popup = { "V", "v" } }),
        K.key("y", { label = { { text = " B " } }, click = "b", label_symbol = { { text = ":" } }, swipe_up = "}", popup = { "B", "b" } }),
        K.key("u", { label = { { text = "oXv" } }, click = "x", label_symbol = { { text = "?" } }, swipe_up = "+", popup = { "O", "X", "o", "x", "?", "¿" } }),
        K.key("i", { label = { { text = "M S" } }, click = "m", label_symbol = { { text = "\\" } }, swipe_up = "=", popup = { "M", "S", "m", "s" } })
      }
    },
    row {
      keys = {
        K.key("slash", { click = "@", width = F.width.narrow_func }),
        K.key("d", { label = { { text = " L " } }, click = "l", label_symbol = { { text = "×" } }, swipe_up = "×", popup = { "L", "l" } }),
        K.key("f", { label = { { text = " D " } }, click = "d", label_symbol = { { text = "÷" } }, swipe_up = "÷", popup = { "D", "d", "U", "u" } }),
        K.key("g", { label = { { text = " Y " } }, click = "y", label_symbol = { { text = "<" } }, swipe_up = "<", popup = { "Y", "y" }, swipe_down = "KeyboardEditor" }),
        K.key("h", { label = { { text = "W Z" } }, click = "w", label_symbol = { { text = "=" } }, swipe_up = "=", popup = { "W", "Z", "E", "w", "z", "e" } }),
        K.key("j", { label = { { text = "J K" } }, click = "j", label_symbol = { { text = ">" } }, swipe_up = ">", popup = { "J", "K", "I", "j", "k", "i" } }),
        K.key("k", { label = { { text = "N R" } }, click = "n", label_symbol = { { text = ";" } }, swipe_up = ";", popup = { "N", "R", "n", "r", "·", "§" } })
      }
    },
    row {
      keys = {
        K.shift { width = F.width.narrow_func },
        K.key("x", { label = { { text = "Ch" } }, click = "c", label_symbol = { { text = { "{", "ic@select-all" }, align = "justify" } }, swipe_up = "{", popup = { "SelectAll", "I", "i" } }),
        K.key("c", { label = { { text = "Q~" } }, click = "q", label_symbol = { { text = { "_", "ic@content-copy" }, align = "justify" } }, swipe_up = "_", popup = { "Copy", "Q", "q" } }),
        K.key("v", { label = { { text = " G " } }, click = "g", label_symbol = { { text = { "}", "ic@content-paste" }, align = "justify" } }, swipe_up = "}", popup = { "Paste", "G", "g", "VariantReplace" }, swipe_down = "WindowClipboard" }),
        K.key("b", { label = { { text = "F C" } }, click = "f", label_symbol = { { text = { "|", "ic@content-cut" }, align = "justify" } }, swipe_up = "|", popup = { "Cut", "F", "C", "f", "c" } }),
        K.key("n", { label = { { text = " T " } }, click = "t", label_symbol = { { text = { "~", "ic@ideogram-cjk" }, align = "justify" } }, swipe_up = "~", popup = { "ZiTools", "T", "t" } }),
        K.backspace {}
      }
    },
    safe_require("nekocat.layouts._action_row")({}).action
  }
}

return keyboard
