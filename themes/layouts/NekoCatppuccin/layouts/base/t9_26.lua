local K = require("layouts.factory")

local keyboard = K.extend(require("layouts.base.t9"), {
  name = "T9·26",
  key_xlit = "abcdefghijklmnopqrstuvwxyz>aaadddgggjjjmmmpppptttwwww",
  sidebar_layout = { keys = "keyboard", segment_alias = false },
  rows = {
    [1] = row {
      keys = {
        [2] = { actions = { click = "'" } },
        [3] = { actions = { click = "a" } },
        [4] = { actions = { click = "d" } }
      }
    },
    [2] = row {
      keys = {
        [2] = { actions = { click = "g" } },
        [3] = { actions = { click = "j" } },
        [4] = { actions = { click = "m" } }
      }
    },
    [3] = row {
      keys = {
        [2] = { actions = { click = "p" } },
        [3] = { actions = { click = "t" } },
        [4] = { actions = { click = "w" } }
      }
    }
  }
})

return keyboard
