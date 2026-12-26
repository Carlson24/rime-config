-- SPDX-License-Identifier: GPL-3.0-or-later
-- 共享底部操作行

local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

---@param opts? { mode_switch?: boolean }
---@return KeyboardRow
return function(opts)
  opts = opts or {}
  return Kit.row({
    Kit.letter("num", {
      tap = A.KeyboardNumber,
      state = { has_menu = A.Tab },
      font = F.size.func,
      symbol = "ic@calculator-variant",
      symbol_as_text = true,
      popup = { A.Calculator, A.LiquidEmoji, A.ThemeReload, A.Deploy },
      width = F.width.wide_func
    }),
    Kit.letter("switch", {
      tap = "/",
      long = "/",
      up = "'",
      down = A.HintSwitch,
      state = { has_menu = A.Semicolon },
      offset = { hint = { y = F.offset.func_hint_y } },
      label_symbol = { { text = "'", scale = 1.5 } },
      hint = "ic@lightbulb-outline",
      width = F.width.narrow_func
    }),
    Kit.letter("comma", {
      tap = ",",
      long = "[",
      up = "[",
      down = A.ThemeList,
      offset = { text = { y = F.offset.comma_text_y }, hint = { y = F.offset.func_hint_y } },
      font = F.size.func,
      label = "，",
      hint = "ic@palette-swatch-outline",
      width = F.width.action_key
    }),
    K.space { offset = { hint = { y = F.offset.func_hint_y } } },
    Kit.letter("period", {
      tap = ".",
      long = "]",
      up = "]",
      down = A.SchemeList,
      offset = { text = { y = F.offset.period_text_y }, hint = { y = F.offset.func_hint_y } },
      font = F.size.func,
      label = "。",
      hint = "ic@list-box-outline",
      width = F.width.action_key
    }),
    Kit.letter("switch", {
      tap = opts.mode_switch and A.ModeSwitch or A.Keyboard45Eng,
      long = A.KeyboardList,
      down = A.IMESwitch,
      state = { has_menu = A.Escape },
      offset = { text = { y = F.offset.switch_text_y }, hint = { y = F.offset.func_hint_y } },
      label_symbol = { { text = "ic@keyboard-settings-outline" } },
      hint = "ic@web",
      width = F.width.narrow_func
    }),
    Kit.letter("enter", {
      tap = A.Enter,
      long = A.ColorList,
      font = F.size.func,
      label = "enter_labels",
      width = F.width.wide_func
    })
  })
end
