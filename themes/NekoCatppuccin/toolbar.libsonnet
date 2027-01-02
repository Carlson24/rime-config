// SPDX-License-Identifier: GPL-3.0-or-later
// 工具栏视觉样式：动作与图标由布局包的 key_list 预设提供

local BUTTON_FONT_SIZE = 18;
local BUTTON_PADDING = 2;
local PRIMARY_CORNER_RADIUS = 10;
local PRIMARY_VERTICAL_INSET = 4;

{
  back_style: "ic@chevron-triple-left",
  primary_button: {
    background: {
      type: "circle",
      corner_radius: PRIMARY_CORNER_RADIUS,
      highlight: "hilited_candidate_button_color",
      normal: "none",
      vertical_inset: PRIMARY_VERTICAL_INSET,
      horizontal_inset: 0
    },
    foreground: {
      normal: "text_color",
      font_size: BUTTON_FONT_SIZE,
      padding: BUTTON_PADDING
    }
  },
  buttons: [
    {
      foreground: {
        normal: "text_color",
        font_size: BUTTON_FONT_SIZE,
        padding: BUTTON_PADDING
      }
    }
  ]
}
