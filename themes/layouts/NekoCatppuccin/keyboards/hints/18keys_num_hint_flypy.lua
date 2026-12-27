-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("lib.hint_overlay")
local Rows = require("lib.rows")
local composing_row = Rows.composing_row

return Overlay.apply(require("keyboards.base.18keys_num"), {
  name = "小鹤双拼·18键·数字行",
  hints = {
    [2] = {
      [1] = "iu",
      [2] = "ei e",
      [3] = "uan ue üe",
      [4] = "un",
      [5] = "u",
      [6] = "i o uo",
      [7] = "ie"
    },
    [3] = {
      [2] = "a",
      [3] = "(i)ong ai",
      [4] = "en eng",
      [5] = "ang",
      [6] = "an uai ing",
      [7] = "iang uang"
    },
    [4] = {
      [2] = "ou",
      [3] = "ia ua ao",
      [4] = "ui ü",
      [5] = "in iao",
      [6] = "ian"
    }
  },
  rows = { [1] = composing_row }
})
