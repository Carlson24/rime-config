local K = require("layouts.factory")

local keyboard = K.extend(require("layouts.base.t9"), {
  name = "小鹤双拼·T9",
  sidebar_layout = { keys = "keyboard_flypy", segment_alias = true }
})

return keyboard
