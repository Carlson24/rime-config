-- SPDX-License-Identifier: GPL-3.0-or-later
local K = require("lib.factory")
local F = require("layout_metrics")
local number_row = require("lib.rows")
local build_rows = require("keyboards.base._14keys")

local base_number = number_row.number_row()
local rows = {
  row {
    height = base_number.height,
    keys = insert(base_number.keys, 1, K.spacer(F.width.sidebar_small))
  }
}
for _, r in ipairs(build_rows(true)) do
  rows[#rows + 1] = r
end
rows[#rows + 1] = require("lib.rows").action_row({})

return K.keyboard {
  name = "14键·数字行·侧栏",
  key_xlit = "qwertyuiopasdfghjklzxcvbnm>qqeettuuooaaddggjjlzzccbbm",
  sidebar_mode = true,
  sidebar_layout = "keyboard",
  sidebar_width = F.width.sidebar_small,
  sidebar_text_size = F.size.sidebar_text,
  sidebar_position = "left",
  sidebar_round_corner = -1,
  sidebar_span_rows = 4,
  sidebar_show_items = 4,
  sidebar_symbols = { "，", "。", "？", "！", "、", "：", "；" },
  rows = rows
}
