-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选工具栏样式与默认候选长按菜单配置
-- 候选类型菜单由 App 设置管理

local A = require("actions")

local BUTTON_FONT_SIZE = 14

local function button_style()
  return btn {
    foreground = fg {
      font_size = BUTTON_FONT_SIZE,
      padding = 2,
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

  -- 默认候选词长按菜单
  popup_width = 65,
  popup_text_size = 16,
  popup_text_color = "text_color",
  popup_background_color = "back_color",
  popup = {
    { action = A.CandPin, label = "置顶" }
  }
}
