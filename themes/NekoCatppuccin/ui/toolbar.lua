-- SPDX-License-Identifier: GPL-3.0-or-later
-- 工具栏配置：统一前景/背景构造

local A = require("actions")

local FONT_SIZE = 18
local PADDING = 2

local function button_fg(style)
  local spec = { normal = "text_color", font_size = FONT_SIZE, padding = PADDING }
  if type(style) == "table" then
    spec.option_styles = style
  else
    spec.style = style
  end
  return fg(spec)
end

local function button(action, style, extra)
  return btn(merge({
    action = action,
    foreground = button_fg(style)
  }, extra or {}))
end

return toolbar {
  back_style = "ic@chevron-triple-left",
  primary_button = btn {
    action = A.KeyboardSettings,
    background = bg {
      type = "circle",
      corner_radius = 10,
      highlight = "hilited_candidate_button_color",
      normal = "none",
      vertical_inset = 4,
      horizontal_inset = 0
    },
    foreground = button_fg("ic@cogs")
  },
  buttons = {
    button(A.HideKeyboard, "ic@keyboard-close"),
    button(A.VoiceSwitch, { "ic@microphone", "ic@stop-circle" }),
    button(A.LiquidHistory, "ic@symbol"),
    button(A.WindowClipboard, "ic@clipboard-list-outline"),
    button(A.FloatingSwitch, { "ic@dock-window", "ic@keyboard-outline" }),
    button(A.Redo, "ic@rotate-right"),
    button(A.KeyboardEditor, "ic@cursor-move"),
    button(A.Undo, "ic@rotate-left")
  }
}
