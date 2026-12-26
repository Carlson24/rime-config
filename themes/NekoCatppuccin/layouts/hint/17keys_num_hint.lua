-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("layouts.hint_overlay")
local composing_row = require("layouts.number_row").composing_row

return Overlay.apply(require("layouts.base.17keys_num"), {
  name = "乱序17·数字行",
  rows = {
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
  opts = { rows = { [1] = composing_row } }
})
