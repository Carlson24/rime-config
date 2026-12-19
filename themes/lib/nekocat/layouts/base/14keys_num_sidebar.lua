local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local num_row = safe_require("nekocat.layouts._number_row").number_row()
local num_row_with_spacer = row {
  height = num_row.height,
  keys = insert(num_row.keys, 1, K.spacer(F.width.sidebar_small))
}

local keyboard = K.keyboard {
  name = "14键数字行侧栏布局",
  key_xlit = "qwertyuiopasdfghjklzxcvbnm>qqeettuuooaaddggjjlzzccbbm",
  sidebar_mode = true,
  sidebar_layout = "keyboard",
  sidebar_width = F.width.sidebar_small,
  sidebar_text_size = 14,
  sidebar_position = "left",
  sidebar_span_rows = 4,
  sidebar_show_items = 4,
  sidebar_symbols = { "，", "。", "？", "！", "、", "：", "；" },
  rows = {
    num_row_with_spacer,
    row {
      keys = {
        K.spacer(F.width.sidebar_small),
        K.key("e", { label = { { text = "Q W" } }, click = "q", label_symbol = { { text = "\"" } }, swipe_up = "\"", popup = { "Q", "W", "q", "w" } }),
        K.key("r", { label = { { text = "E R" } }, click = "e", label_symbol = { { text = "+" } }, swipe_up = "+", popup = { "E", "R", "e", "r" } }),
        K.key("t", { label = { { text = "T Y" } }, click = "t", label_symbol = { { text = "-" } }, swipe_up = "-", popup = { "T", "Y", "t", "y" } }),
        K.key("y", { label = { { text = "U I" } }, click = "u", label_symbol = { { text = ":" } }, swipe_up = ":", popup = { "U", "I", "u", "i" } }),
        K.key("u", { label = { { text = "O P" } }, click = "o", label_symbol = { { text = "\\" } }, swipe_up = "\\", popup = { "O", "P", "o", "p" } })
      }
    },
    row {
      keys = {
        K.spacer(F.width.sidebar_small),
        K.key("a", { label = { { text = "A S" } }, click = "a", label_symbol = { { text = "<" } }, swipe_up = "<", popup = { "A", "S", "a", "s" } }),
        K.key("f", { label = { { text = "D F" } }, click = "d", label_symbol = { { text = "=" } }, swipe_up = "=", popup = { "D", "F", "d", "f" } }),
        K.key("g", { label = { { text = "G H" } }, click = "g", label_symbol = { { text = ">" } }, swipe_up = ">", popup = { "G", "H", "g", "h" }, swipe_down = "KeyboardEditor" }),
        K.key("h", { label = { { text = "J K" } }, click = "j", label_symbol = { { text = "?" } }, swipe_up = "?", popup = { "J", "K", "j", "k", "?", "¿" } }),
        K.key("l", { label = { { text = " L " } }, click = "l", label_symbol = { { text = ";" } }, swipe_up = ";", popup = { "L", "l", "·", "§" } })
      }
    },
    row {
      keys = {
        K.spacer(F.width.sidebar_small),
        K.shift { width = F.width.sidebar_func },
        K.key("x", { label = { { text = "Z X" } }, click = "z", label_symbol = { { text = { "{", "ic@select-all" }, align = "justify" } }, swipe_up = "{", popup = { "SelectAll", "Z", "X", "z", "x" } }),
        K.key("c", { label = { { text = "C V" } }, click = "c", label_symbol = { { text = { "_", "ic@content-copy" }, align = "justify" } }, swipe_up = "_", popup = { "Copy", "C", "V", "c", "v" } }),
        K.key("v", { label = { { text = "B N" } }, click = "b", label_symbol = { { text = { "}", "ic@content-paste" }, align = "justify" } }, swipe_up = "}", popup = { "Paste", "B", "N", "b", "n" }, swipe_down = "WindowClipboard" }),
        K.key("m", { label = { { text = " M " } }, click = "m", label_symbol = { { text = { "~", "ic@content-cut" }, align = "justify" } }, swipe_up = "|", popup = { "Cut", "M", "m", "VariantReplace" } }),
        K.backspace { width = F.width.sidebar_func }
      }
    },
    safe_require("nekocat.layouts._action_row")({}).action
  }
}

return keyboard
