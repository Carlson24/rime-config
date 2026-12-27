-- SPDX-License-Identifier: GPL-3.0-or-later
-- 全局样式 (GeneralStyle)
-- 仅包含视觉默认值；用户偏好与设备相关设置由 App 设置统一管理。

return style {
  shadow = { radius = 0, direction = { "right", "down" } },
  border = { width = 1 },
  round_corner = { all = 6 },
  horizontal_gap = 2,
  vertical_gap = 1,
  content_padding = 4,

  -- 弹出气泡
  popup_bottom_margin = 68,
  popup_width = 38,
  popup_height = 50,
  popup_key_height = 52,

  -- 回车键标签
  enter_labels = {
    go = "ic@web",
    done = "ic@check",
    next = "ic@keyboard_return",
    pre = "ic@keyboard_return",
    search = "ic@magnify",
    send = "ic@keyboard_return",
    default = "ic@keyboard_return"
  },

  -- 全局字号
  fonts = {
    candidate = 19,
    candidate_label = 15,
    comment = 8,
    key = 19,
    key_long = 16,
    label = 22,
    symbol = 10,
    hint = 9,
    popup = 20,
    sidebar = 18,
    liquid_tabs = 18,
    clipboard = 13,
    clipboard_category = 14
  }
}
