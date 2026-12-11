local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.lssp.base"), {
  name = "万象·李氏三拼3x5b1",
  rows = {
    [1] = safe_require("nekocat.layouts._number_row").composing_row,
    [2] = {
      keys = {
        [2] = K.simple_hint("a an ang"),
        [3] = K.simple_hint("ai ei ao"),
        [4] = K.simple_hint("o ou ong"),
        [5] = K.simple_hint("e en eng"),
        [6] = K.simple_hint("er üan")
      }
    },
    [3] = {
      keys = {
        [2] = K.simple_hint("ia ian iang"),
        [3] = K.simple_hint("i iai iao"),
        [4] = K.simple_hint("io iu iong"),
        [5] = K.simple_hint("ie in ing"),
        [6] = K.simple_hint("ü")
      }
    },
    [4] = {
      keys = {
        [2] = K.simple_hint("ua uan uang"),
        [3] = K.simple_hint("uai ui"),
        [4] = K.simple_hint("uo u"),
        [5] = K.simple_hint("∅ un ueng"),
        [6] = K.simple_hint("üe ün")
      }
    }
  }
})

return keyboard
