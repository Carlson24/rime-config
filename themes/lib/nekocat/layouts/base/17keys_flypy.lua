local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.17keys"), {
  name = "万象小鹤·9键",
  sidebar_layout = "t9_flypy"
})

return keyboard
