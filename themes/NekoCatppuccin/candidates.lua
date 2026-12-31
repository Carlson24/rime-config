-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选工具栏与候选长按菜单视觉样式
-- 默认菜单、自定义类型菜单与类型宽度均由 App 设置管理。

local BUTTON_FONT_SIZE = 14
local BUTTON_PADDING = 2

local function button_style()
  return btn {
    foreground = fg {
      font_size = BUTTON_FONT_SIZE,
      padding = BUTTON_PADDING,
      normal = "text_color"
    }
  }
end

return {
  -- 候选页面
  nav_width = 41,
  background = "back_color",
  separator_color = "back_color",
  buttons = {
    button_style()
  },

  -- 候选词长按菜单样式
  popup_text_size = 16,
  popup_text_color = "text_color",
  popup_background_color = "back_color"
}
