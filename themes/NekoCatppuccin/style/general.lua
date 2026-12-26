-- ========================================================================
-- 全局样式 (GeneralStyle)
-- 每个属性后注释说明其类型和用途，可注释掉使用默认值
-- ========================================================================
local gs = style {
  shadow = { radius = 0, direction = { "right", "down" } },
  border = { width = 1 },
  round_corner = { all = 6 },
  horizontal_gap = 2,
  vertical_gap = 1,
  content_padding = 4,
  candidate_view_height = 35,
  candidate_padding = 7,
  candidate_spacing = 1.0,
  candidate_text_vertical_bias = 0.85,
  candidate_border = 0,
  candidate_border_round = 0,
  candidate_corner_radius = 10,
  candidate_label = true,
  comment_height = 3,
  comment_vertical_bias = 0.1,
  comment_position = "OVERLAY",
  popup_bottom_margin = 68,
  popup_width = 38,
  popup_height = 50,
  popup_key_height = 52,
  enter_label_mode = 3,
  enter_labels = { -- [EnterLabel] 回车键文本
    go = "ic@web",
    done = "ic@check",
    next = "ic@keyboard_return",
    pre = "ic@keyboard_return",
    search = "ic@magnify",
    send = "ic@keyboard_return",
    default = "ic@keyboard_return"
  },
  sidebar_round_corner = -1,
  auto_caps = false,
  reset_ascii_mode_on_focus_change = false,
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

return gs
