// SPDX-License-Identifier: GPL-3.0-or-later
// 候选选择与声调动作（数据驱动生成）

local CANDIDATES = [
  ['One', '〡', '1'],
  ['Two', '〢', '2'],
  ['Three', '〣', '3'],
  ['Four', '〤', '4'],
  ['Five', '〥', '5'],
  ['Six', '〦', '6'],
  ['Seven', '〧', '7'],
  ['Eight', '〨', '8'],
  ['Nine', '〩', '9'],
  ['Zero', '〸', '0'],
];

local TONES = [
  ['One', '\uF821', '6'],
  ['Two', '\uF822', '7'],
  ['Three', '\uF823', '8'],
  ['Four', '\uF824', '9'],
  ['Null', '\uF825', '0'],
];

local labelAction(text, send) = {
  label: [{ text: text, align: 'left' }],
  send: send,
};

local candidates = {
  ['SelectCand' + spec[0]]: labelAction(spec[1], spec[2])
  for spec in CANDIDATES
};

local tones = {
  ['SelectTone' + spec[0]]: labelAction(spec[1], spec[2])
  for spec in TONES
};

candidates + tones
