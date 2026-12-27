-- SPDX-License-Identifier: GPL-3.0-or-later
-- 候选选择与声调动作（数据驱动生成）

local CANDIDATES = {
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

local TONES = {
  { "One",   "\u{F821}", "6" },
  { "Two",   "\u{F822}", "7" },
  { "Three", "\u{F823}", "8" },
  { "Four",  "\u{F824}", "9" },
  { "Null",  "\u{F825}", "0" }
}

local function label_action(text, send)
  return action {
    label = { { text = text, align = "left" } },
    send = send
  }
end

local A = {}
for _, spec in ipairs(CANDIDATES) do
  A["SelectCand" .. spec[1]] = label_action(spec[2], spec[3])
end
for _, spec in ipairs(TONES) do
  A["SelectTone" .. spec[1]] = label_action(spec[2], spec[3])
end

return A
