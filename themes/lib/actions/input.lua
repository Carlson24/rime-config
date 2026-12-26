-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选选择与声调动作（数据驱动生成）

return function(M)
  local candidates = {
    { "One", "〡", "1" },
    { "Two", "〢", "2" },
    { "Three", "〣", "3" },
    { "Four", "〤", "4" },
    { "Five", "〥", "5" },
    { "Six", "〦", "6" },
    { "Seven", "〧", "7" },
    { "Eight", "〨", "8" },
    { "Nine", "〩", "9" },
    { "Zero", "〸", "0" }
  }
  for _, spec in ipairs(candidates) do
    M["SelectCand" .. spec[1]] = action {
      label = { { text = spec[2], align = "left" } },
      send = spec[3]
    }
  end

  local tones = {
    { "One",   "\u{F821}", "6" },
    { "Two",   "\u{F822}", "7" },
    { "Three", "\u{F823}", "8" },
    { "Four",  "\u{F824}", "9" },
    { "Null",  "\u{F825}", "0" }
  }
  for _, spec in ipairs(tones) do
    M["SelectTone" .. spec[1]] = action {
      label = { { text = spec[2], align = "left" } },
      send = spec[3]
    }
  end
end
