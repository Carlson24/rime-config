-- SPDX-License-Identifier: GPL-3.0-or-later
local Overlay = require("layouts.hint_overlay")
local composing_row = require("layouts.number_row").composing_row

return Overlay.apply(require("layouts.lssp.base"), {
  name = "李氏三拼·3x5b1",
  rows = {
    [2] = {
      [2] = "a an ang",
      [3] = "ai ei ao",
      [4] = "o ou ong",
      [5] = "e en eng",
      [6] = "er üan"
    },
    [3] = {
      [2] = "ia ian iang",
      [3] = "i iai iao",
      [4] = "io iu iong",
      [5] = "ie in ing",
      [6] = "ü"
    },
    [4] = {
      [2] = "ua uan uang",
      [3] = "uai ui",
      [4] = "uo u",
      [5] = "∅ un ueng",
      [6] = "üe ün"
    }
  },
  opts = { rows = { [1] = composing_row } }
})
