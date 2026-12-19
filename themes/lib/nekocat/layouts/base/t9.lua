local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "T9布局",
  key_hint_offset_y = F.offset.func_hint_y,
  key_xlit = "abcdefghijklmnopqrstuvwxyz>22233344455566677778889999",
  sidebar_mode = true,
  sidebar_layout = { keys = "keyboard", segment_alias = true },
  sidebar_width = F.width.sidebar,
  sidebar_position = "left",
  sidebar_span_rows = 3,
  sidebar_show_items = 4,
  sidebar_symbols = { "，", "。", "？", "！", "、", "：", "；" },
  rows = {
    row {
      keys = {
        K.spacer(0.15),
        K.key("kp1", { label = { { text = "分词" } }, click = "1", label_symbol = { { text = "`" } }, swipe_up = "`", hint = { { text = "1" } } }),
        K.key("kp2", { label = { { text = "ABC" } }, click = "2", label_symbol = { { text = "#" } }, swipe_up = "#", popup = { "a", "b", "c", "A", "B", "C" }, hint = { { text = "2" } } }),
        K.key("kp3", { label = { { text = "DEF" } }, click = "3", label_symbol = { { text = "@" } }, swipe_up = "@", popup = { "d", "e", "f", "D", "E", "F" }, hint = { { text = "3" } } }),
        K.backspace { width = F.width.wide_func }
      }
    },
    row {
      keys = {
        K.spacer(0.15),
        K.key("kp4", { label = { { text = "GHI" } }, click = "4", label_symbol = { { text = "$" } }, swipe_up = "$", popup = { "g", "h", "i", "G", "H", "I" }, hint = { { text = "4" } } }),
        K.key("kp5", { label = { { text = "JKL" } }, click = "5", label_symbol = { { text = "%" } }, swipe_up = "%", popup = { "j", "k", "l", "J", "K", "L" }, hint = { { text = "5" } } }),
        K.key("kp6", { label = { { text = "MNO" } }, click = "6", label_symbol = { { text = "&" } }, swipe_up = "&", popup = { "m", "n", "o", "M", "N", "O" }, hint = { { text = "6" } } }),
        K.key("clear", { click = "SidebarClear", key_text_size = F.size.func, width = F.width.wide_func })
      }
    },
    row {
      keys = {
        K.spacer(0.15),
        K.key("kp7", { label = { { text = "PQRS" } }, click = "7", label_symbol = { { text = "+" } }, swipe_up = "+", popup = { "p", "q", "r", "s", "P", "Q", "R", "S" }, hint = { { text = "7" } } }),
        K.key("kp8", { label = { { text = "TUV" } }, click = "8", label_symbol = { { text = "-" } }, swipe_up = "-", popup = { "t", "u", "v", "T", "U", "V" }, hint = { { text = "8" } } }),
        K.key("kp9", { label = { { text = "WXYZ" } }, click = "9", label_symbol = { { text = "=" } }, swipe_up = "=", popup = { "w", "x", "y", "z", "W", "X", "Y", "Z" }, hint = { { text = "9" } } }),
        K.key("func", { click = "@", key_text_size = F.size.func, width = F.width.wide_func })
      }
    },
    row {
      keys = {
        K.key("num", { click = "KeyboardT9Number", label_symbol = { { text = "ic@calculator-variant" } }, popup = { "Calculator", "ThemeReload", "Deploy" }, has_menu = "Tab", key_text_size = F.size.func, width = F.width.wide_func }),
        K.key("slash", { click = "/", label_symbol = { { text = "[" } }, swipe_up = "[", hint = { { text = "ic@list-box-outline" } }, swipe_down = "SchemeList", key_text_size = F.size.func, width = F.width.t9_side }),
        K.space {},
        K.key("switch", { click = "Keyboard45Eng", label_symbol = { { text = "]" } }, swipe_up = "]", long_click = "KeyboardList", hint = { { text = "ic@web" } }, swipe_down = "IMESwitch", key_text_size = F.size.func, width = F.width.t9_side }),
        K.key("enter", { label = { { text = "enter_labels" } }, click = "Enter", long_click = "ColorList", key_text_size = F.size.func, width = F.width.wide_func })
      }
    }
  }
}

return keyboard
