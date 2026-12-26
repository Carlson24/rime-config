-- SPDX-License-Identifier: GPL-3.0-or-later
local K = require("lib.factory")
local number_row = require("lib.rows")
local build_rows = require("keyboards.base._14keys")

local rows = { number_row.number_row() }
for _, r in ipairs(build_rows(false)) do
  rows[#rows + 1] = r
end
rows[#rows + 1] = require("lib.rows").action_row({})

return K.keyboard {
  name = "14键·数字行",
  key_xlit = "qwertyuiopasdfghjklzxcvbnm>qqeettuuooaaddggjjlzzccbbm",
  rows = rows
}
