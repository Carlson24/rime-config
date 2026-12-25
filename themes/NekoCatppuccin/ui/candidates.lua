-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选工具栏与长按菜单配置

local A = require("actions")

local BUTTON_FONT_SIZE = 14

local function nav_button(action, style)
  return btn {
    action = action,
    foreground = fg {
      style = style,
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
    nav_button(A.Up, "ic@arrow-up-bold"),
    nav_button(A.Down, "ic@arrow-down-bold"),
    nav_button(A.BackSpace, "ic@backspace-outline"),
    nav_button(A.CommitPreedit, "ic@keyboard-return")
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
