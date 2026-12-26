-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("lib.hint_overlay")
local data = require("keyboards.hints.14keys_flypy")(true)

return Overlay.apply(require("keyboards.base.14keys_num_sidebar"), {
  name = "小鹤双拼·14键·数字行·侧栏",
  rows = data.hints,
  opts = {
    sidebar_layout = "keyboard_flypy",
    rows = { [1] = data.first_row }
  }
})
