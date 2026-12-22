local K = safe_require("nekocat.layouts._factory")

local keyboard = K.extend(safe_require("nekocat.layouts.base.18keys_num"), {
  name = "小鹤双拼·18键·数字行",
  rows = {
    [1] = safe_require("nekocat.layouts._number_row").composing_row,
    [2] = row {
      keys = {
        [1] = K.simple_hint("iu"),        -- Q
        [2] = K.simple_hint("ei e"),      -- WE
        [3] = K.simple_hint("uan ue üe"), -- RT
        [4] = K.simple_hint("un"),        -- Y
        [5] = K.simple_hint("u"),         -- U
        [6] = K.simple_hint("i o uo"),    -- IO
        [7] = K.simple_hint("ie")         -- P
      }
    },
    [3] = row {
      keys = {
        [2] = K.simple_hint("a"),          -- A
        [3] = K.simple_hint("(i)ong ai"),  -- SD
        [4] = K.simple_hint("en eng"),     -- FG
        [5] = K.simple_hint("ang"),        -- H
        [6] = K.simple_hint("an uai ing"), -- JK
        [7] = K.simple_hint("iang uang")   -- L
      }
    },
    [4] = row {
      keys = {
        [2] = K.simple_hint("ou"),       -- Z
        [3] = K.simple_hint("ia ua ao"), -- XC
        [4] = K.simple_hint("ui ü"),     -- V
        [5] = K.simple_hint("in iao"),   -- BN
        [6] = K.simple_hint("ian")       -- M
      }
    }
  }
})

return keyboard
