-- SPDX-License-Identifier: GPL-3.0-or-later
local K = require("lib.factory")

local keyboard = K.extend(require("keyboards.base.t9"), {
  name = "小鹤双拼·T9",
  sidebar_layout = { keys = "keyboard_flypy", segment_alias = true }
})

return keyboard
