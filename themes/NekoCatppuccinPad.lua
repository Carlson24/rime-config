-- SPDX-License-Identifier: GPL-3.0-or-later

-- LyraIME 主题 NekoCatppuccinPad

return theme {
  name = "NekoCatppuccinPad",
  extends = "NekoCatppuccin",
  layout_package = "NekoCatppuccin",

  style = {
    keyboard_height = 285,      -- [int] 竖屏键盘高度 (px)
    keyboard_height_land = 150, -- [int] 横屏键盘高度 (px)
    candidate_view_height = 40  -- [int] 候选区高度
  }
}
