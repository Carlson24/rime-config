local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.t9"), {
  name = "万象小鹤·9键",
  sidebar_layout = { keys = "keyboard_flypy", segment_alias = true }
})

return keyboard
