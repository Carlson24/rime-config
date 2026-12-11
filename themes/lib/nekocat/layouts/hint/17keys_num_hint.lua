local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.17keys_num"), {
  name = "万象·乱序17数字行",
  rows = {
    [1] = safe_require("nekocat.layouts._number_row").composing_row,
    [2] = row {
      keys = {
        [2] = K.simple_hint("a ia ua"),
        [3] = K.simple_hint("en in"),
        [4] = K.simple_hint("ang iao"),
        [5] = K.simple_hint("ao iong"),
        [6] = K.simple_hint("uai uan"),
        [7] = K.simple_hint("ie uo")
      }
    },
    [3] = row {
      keys = {
        [2] = K.simple_hint("ai ue"),
        [3] = K.simple_hint("u"),
        [4] = K.simple_hint("eng ing"),
        [5] = K.simple_hint("e"),
        [6] = K.simple_hint("i"),
        [7] = K.simple_hint("an")
      }
    },
    [4] = row {
      keys = {
        [2] = K.simple_hint("iang ui"),
        [3] = K.simple_hint("ian uang"),
        [4] = K.simple_hint("ei un"),
        [5] = K.simple_hint("iu ou"),
        [6] = K.simple_hint("er ong")
      }
    }
  }
})

return keyboard
