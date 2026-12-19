local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.t9"), {
  name = "T9布局(26)",
  key_xlit = "abcdefghijklmnopqrstuvwxyz>aaadddgggjjjmmmpppptttwwww",
  sidebar_layout = { keys = "keyboard", segment_alias = false },
  rows = {
    [1] = row {
      keys = {
        [2] = { click = "'" },
        [3] = { click = "a" },
        [4] = { click = "d" }
      }
    },
    [2] = row {
      keys = {
        [2] = { click = "g" },
        [3] = { click = "j" },
        [4] = { click = "m" }
      }
    },
    [3] = row {
      keys = {
        [2] = { click = "p" },
        [3] = { click = "t" },
        [4] = { click = "w" }
      }
    }
  }
})

return keyboard
