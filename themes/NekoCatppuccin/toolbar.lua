-- SPDX-License-Identifier: GPL-3.0-or-later
-- 工具栏视觉样式：动作与图标由布局包的 key_list 预设提供

return toolbar {
  back_style = "ic@chevron-triple-left",
  primary_button = btn {
    background = bg {
      type = "circle",
      corner_radius = 10,
      highlight = "hilited_candidate_button_color",
      normal = "none",
      vertical_inset = 4,
      horizontal_inset = 0
    },
    foreground = fg {
      normal = "text_color",
      font_size = 18,
      padding = 2
    }
  },
  buttons = {
    btn {
      foreground = fg {
        normal = "text_color",
        font_size = 18,
        padding = 2
      }
    }
  }
}
