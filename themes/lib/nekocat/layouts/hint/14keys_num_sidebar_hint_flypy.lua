local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local composing_row = safe_require("nekocat.layouts._number_row").composing_row
local composing_row_with_spacer = row {
  keys = insert(composing_row.keys, 1, K.spacer(F.width.sidebar_small))
}

local keyboard = K.extend(safe_require("nekocat.layouts.base.14keys_num_sidebar"), {
  name = "小鹤双拼·14键·数字行·侧栏",
  sidebar_layout = "keyboard_flypy",
  rows = {
    [1] = composing_row_with_spacer,
    [2] = row {
      keys = {
        [2] = K.simple_hint("iu ei"),
        [3] = K.simple_hint("e uan"),
        [4] = K.simple_hint("ue üe un"),
        [5] = K.simple_hint("u i"),
        [6] = K.simple_hint("o uo ie")
      }
    },
    [3] = row {
      keys = {
        [2] = K.simple_hint("a ong iong"),
        [3] = K.simple_hint("ai en"),
        [4] = K.simple_hint("eng ang"),
        [5] = K.simple_hint("an uai ing"),
        [6] = K.simple_hint("iang uang")
      }
    },
    [4] = row {
      keys = {
        [3] = K.simple_hint("ou ia ua"),
        [4] = K.simple_hint("ao ui ü"),
        [5] = K.simple_hint("in iao"),
        [6] = K.simple_hint("ian")
      }
    }
  }
})

return keyboard
