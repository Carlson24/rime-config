-- SPDX-License-Identifier: GPL-3.0-or-later
-- T9 26 键布局：复用基础 T9 结构并替换前三行字母映射

local K = require("lib.factory")
local Kit = require("lib.kit")

local keyboard = K.extend(require("keyboards.base.t9"), {
  name = "T9·26",
  key_xlit = "abcdefghijklmnopqrstuvwxyz>aaadddgggjjjmmmpppptttwwww",
  sidebar_layout = { keys = "keyboard", segment_alias = false },
  rows = {
    [1] = row {
      keys = {
        [2] = Kit.letter({ tap = "'" }),
        [3] = Kit.letter({ tap = "a" }),
        [4] = Kit.letter({ tap = "d" })
      }
    },
    [2] = row {
      keys = {
        [2] = Kit.letter({ tap = "g" }),
        [3] = Kit.letter({ tap = "j" }),
        [4] = Kit.letter({ tap = "m" })
      }
    },
    [3] = row {
      keys = {
        [2] = Kit.letter({ tap = "p" }),
        [3] = Kit.letter({ tap = "t" }),
        [4] = Kit.letter({ tap = "w" })
      }
    }
  }
})

return keyboard
