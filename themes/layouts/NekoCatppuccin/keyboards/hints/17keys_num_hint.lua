-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("lib.hint_overlay")
local Rows = require("lib.rows")
local composing_row = Rows.composing_row

return Overlay.apply(require("keyboards.base.17keys_num"), {
  name = "乱序17·数字行",
  hints = {
    [2] = {
      [2] = "a ia ua",
      [3] = "en in",
      [4] = "ang iao",
      [5] = "ao iong",
      [6] = "uai uan",
      [7] = "ie uo"
    },
    [3] = {
      [2] = "ai ue",
      [3] = "u",
      [4] = "eng ing",
      [5] = "e",
      [6] = "i",
      [7] = "an"
    },
    [4] = {
      [2] = "iang ui",
      [3] = "ian uang",
      [4] = "ei un",
      [5] = "iu ou",
      [6] = "er ong"
    }
  },
  rows = { [1] = composing_row }
})
