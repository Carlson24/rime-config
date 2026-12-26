-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("layouts.hint_overlay")
local data = require("layouts.hint._14keys_flypy")(false)

return Overlay.apply(require("layouts.base.14keys_num"), {
  name = "小鹤双拼·14键·数字行",
  rows = data.hints,
  opts = { rows = { [1] = data.first_row } }
})
