-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选工具栏样式与候选长按菜单配置
-- 长按菜单（popup / popup_by_type）暂保留现状，后续单独重做迁移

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

  -- 候选词长按菜单
  popup_width = 65,
  popup_text_size = 16,
  popup_text_color = "text_color",
  popup_background_color = "back_color",
  popup = {
    { action = A.CandPin, label = "置顶" }
  },
  popup_by_type = {
    pinned = {
      popup_width = 100,
      popup = {
        { action = A.CandPin, label = "取消置顶" },
        { action = A.CandUp, label = "前移该词" },
        { action = A.CandDown, label = "后移该词" },
        { action = A.CandDelete, label = "删除该词" }
      }
    },
    user_phrase = {
      popup_width = 100,
      popup = {
        { action = A.CandPin, label = "置顶该词" },
        { action = A.CandDelete, label = "删除该词" }
      }
    }
  }
}
