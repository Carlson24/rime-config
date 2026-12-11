-- SPDX-License-Identifier: GPL-3.0-or-later
-- 共享数字行 (0-9)，5 个基础键盘布局共用
-- 共享选字/声调行，7 个 hint 布局共用

local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local NUMS = {
  { "1", "!", "①" }, { "2", "@", "②" }, { "3", "#", "③" }, { "4", "$", "④" }, { "5", "%", "⑤" },
  { "6", "^", "⑥" }, { "7", "&", "⑦" }, { "8", "*", "⑧" }, { "9", "(", "⑨" }, { "0", ")", "⓪" }
}

local function num_key(digit, symbol, down)
  return K.key("num" .. digit, {
    click = digit,
    label = { { align = "left" } },
    label_symbol = { { text = symbol, align = "right" } },
    long_click = symbol,
    swipe_up = symbol,
    hint = { { text = "ic@numeric-" .. digit .. "-circle-outline", align = "right" } },
    swipe_down = down,
    key_text_offset_x = F.offset.num_text_x,
    key_symbol_offset_x = F.offset.num_symbol_x,
    key_symbol_offset_y = F.offset.num_symbol_y,
    key_hint_offset_x = F.offset.num_hint_x,
    key_hint_offset_y = F.offset.num_hint_y
  })
end

return {
  number_row = function()
    local keys = {}
    for i, n in ipairs(NUMS) do
      keys[i] = num_key(n[1], n[2], n[3])
    end
    return row {
      height = F.height.number_row,
      keys = keys
    }
  end,

  composing_row = (function()
    local names = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Zero" }
    local keys = {}
    for i, name in ipairs(names) do
      keys[i] = key { composing = "SelectCand" .. name }
    end
    return row { keys = keys }
  end)()
}
