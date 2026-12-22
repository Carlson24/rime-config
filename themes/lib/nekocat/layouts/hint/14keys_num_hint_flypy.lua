local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.14keys_num"), {
  name = "小鹤双拼·14键·数字行",
  rows = {
    [1] = safe_require("nekocat.layouts._number_row").composing_row,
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
        [2] = K.simple_hint("ou ia ua"),
        [3] = K.simple_hint("ao ui ü"),
        [4] = K.simple_hint("in iao"),
        [5] = K.simple_hint("ian")
      }
    }
  }
})

return keyboard
