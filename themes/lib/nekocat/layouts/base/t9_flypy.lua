local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.t9"), {
  name = "T9·小鹤双拼",
  sidebar_layout = { keys = "keyboard_flypy", segment_alias = true }
})

return keyboard
