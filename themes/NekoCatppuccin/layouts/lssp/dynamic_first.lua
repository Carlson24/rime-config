-- SPDX-License-Identifier: GPL-3.0-or-later
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("style.metrics")

local offset = {
  offset = { symbol = { y = F.offset.lssp_symbol_y }, hint = { y = F.offset.lssp_hint_y } }
}

local function dynamic_key(name)
  return Kit.letter(nil, merge({ dynamic = name }, offset))
end

local function dynamic_row(names)
  local keys = {}
  for i, name in ipairs(names) do
    keys[i + 1] = dynamic_key(name)
  end
  return row { keys = keys }
end

return K.extend(require("layouts.lssp.hint"), {
  name = "李氏三拼·3x5b1·动态键盘",
  dynamic_mode = true,
  dynamic_original = "wanlssp",
  rows = {
    [2] = dynamic_row({
      "lssp_two_b1_bzy",
      "lssp_two_b1_pcy",
      "lssp_two_b1_msy",
      "lssp_two_b1_rf",
      "lssp_two_b1_zhz"
    }),
    [3] = dynamic_row({
      "lssp_two_b1_d",
      "lssp_two_b1_t",
      "lssp_two_b1_n",
      "lssp_two_b1_l",
      "lssp_two_b1_chc"
    }),
    [4] = dynamic_row({
      "lssp_two_b1_gj",
      "lssp_two_b1_kq",
      "lssp_two_b1_hx",
      "lssp_two_b1_wy",
      "lssp_two_b1_shs"
    })
  }
})
