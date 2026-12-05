-- SPDX-License-Identifier: GPL-3.0-or-later
-- 共享底部操作行，5 个基础键盘布局共用

local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

---@param opts { mode_switch: boolean? }
---@return { action: KeyboardRow }
return function(opts)
  local action = row {
    keys = {
      K.key("num", {
        click = "KeyboardNumber",
        label_symbol = { { text = "ic@calculator-variant" } },
        popup = { "Calculator", "LiquidEmoji", "ThemeReload", "Deploy" },
        has_menu = "Tab",
        width = F.width.wide_func,
        key_text_size = F.func_key_text_size
      }),
      K.key("switch", {
        click = "/",
        label_symbol = { { text = "'", scale = 1.5 } },
        long_click = "/",
        swipe_up = "'",
        hint = { { text = "ic@lightbulb-outline" } },
        swipe_down = "HintSwitch",
        has_menu = "Semicolon",
        key_hint_offset_y = F.offset.func_hint_y,
        width = F.width.narrow_func
      }),
      K.key("comma", {
        label = { { text = "，" } },
        click = ",",
        long_click = "[",
        swipe_up = "[",
        hint = { { text = "ic@palette-swatch-outline" } },
        swipe_down = "ThemeList",
        width = F.width.action_key,
        key_text_size = F.func_key_text_size,
        key_text_offset_y = F.offset.comma_text_y,
        key_hint_offset_y = F.offset.func_hint_y
      }),
      K.space {
        key_hint_offset_y = F.offset.func_hint_y
      },
      K.key("period", {
        label = { { text = "。" } },
        click = ".",
        long_click = "]",
        swipe_up = "]",
        hint = { { text = "ic@list-box-outline" } },
        swipe_down = "SchemeList",
        width = F.width.action_key,
        key_text_size = F.func_key_text_size,
        key_text_offset_y = F.offset.period_text_y,
        key_hint_offset_y = F.offset.func_hint_y
      }),
      K.key("switch", {
        click = opts.mode_switch and "ModeSwitch" or "Keyboard45Eng",
        label_symbol = { { text = "ic@keyboard-settings-outline" } },
        long_click = "KeyboardList",
        hint = { { text = "ic@web" } },
        swipe_down = "IMESwitch",
        has_menu = "Escape",
        width = F.width.narrow_func,
        key_text_offset_y = F.offset.switch_text_y,
        key_hint_offset_y = F.offset.func_hint_y
      }),
      K.key("enter", {
        label = { { text = "enter_labels" } },
        click = "Enter",
        long_click = "ColorList",
        width = F.width.wide_func,
        key_text_size = F.func_key_text_size
      })
    }
  }

  return { action = action }
end
