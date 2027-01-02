// SPDX-License-Identifier: GPL-3.0-or-later
// 共享行构造：数字行、选字行与底部 actions 行。

local A = import 'lib/actions.libsonnet';
local F = import 'lib/layout_metrics.libsonnet';

local NUMBERS = [
  ['1', '!', '①'],
  ['2', '@', '②'],
  ['3', '#', '③'],
  ['4', '$', '④'],
  ['5', '%', '⑤'],
  ['6', '^', '⑥'],
  ['7', '&', '⑦'],
  ['8', '*', '⑧'],
  ['9', '(', '⑨'],
  ['0', ')', '⓪'],
];

local CANDIDATE_NAMES = [
  'One',
  'Two',
  'Three',
  'Four',
  'Five',
  'Six',
  'Seven',
  'Eight',
  'Nine',
  'Zero',
];

local numberKey(digit, symbol, stateAction) = {
  actions: {
    click: digit,
    long_click: symbol,
    swipe: { up: symbol, down: stateAction },
  },
  hint: [{ text: 'ic@numeric-' + digit + '-circle-outline', align: 'right' }],
  label: [{ align: 'left' }],
  label_symbol: [{ text: symbol, align: 'right' }],
  offset: {
    hint: { x: F.offset.num_hint_x, y: F.offset.num_hint_y },
    symbol: { x: F.offset.num_symbol_x, y: F.offset.num_symbol_y },
    text: { x: F.offset.num_text_x },
  },
};

local numberRow = {
  height: F.height.number_row,
  keys: [
    numberKey(spec[0], spec[1], spec[2])
    for spec in NUMBERS
  ],
};

local composingRow = {
  keys: [
    {
      actions: {
        state: {
          composing: A['SelectCand' + name],
        },
      },
    }
    for name in CANDIDATE_NAMES
  ],
};

local get(o, k) = if std.isObject(o) && std.objectHas(o, k) then o[k] else null;

local actionRow(opts={}) = {
  keys: [
    {
      actions: {
        click: A.KeyboardNumber,
        state: { has_menu: A.Tab },
      },
      fonts: { key: F.size.func },
      label_symbol: [{ text: 'ic@calculator-variant' }],
      popup: [A.Calculator, A.LiquidEmoji, A.ReloadAll, A.Deploy],
      style: 'num',
      width: F.width.wide_func,
    },
    {
      actions: {
        click: '/',
        long_click: '/',
        state: { has_menu: A.Semicolon },
        swipe: { up: "'", down: A.HintSwitch },
      },
      hint: [{ text: 'ic@lightbulb-outline' }],
      label_symbol: [{ text: "'", scale: F.scale.switch_symbol }],
      offset: { hint: { y: F.offset.func_hint_y } },
      style: 'switch',
      width: F.width.narrow_func,
    },
    {
      actions: {
        click: ',',
        long_click: '[',
        swipe: { up: '[', down: A.ThemeList },
      },
      fonts: { key: F.size.func },
      hint: [{ text: 'ic@palette-swatch-outline' }],
      label: [{ text: '，' }],
      offset: { hint: { y: F.offset.func_hint_y }, text: { y: F.offset.comma_text_y } },
      width: F.width.action_key,
    },
    {
      actions: {
        click: A.Space,
        long_click: A.VoiceAssist,
        swipe: { down: A.LiquidEmoji },
      },
      fonts: { key: F.size.space },
      hint: [{ text: '◕ ‿ ◕' }],
      label: [{ text: 'schema_name' }],
      offset: { hint: { y: F.offset.func_hint_y }, text: { y: F.offset.space_text_y } },
    },
    {
      actions: {
        click: '.',
        long_click: ']',
        swipe: { up: ']', down: A.SchemeList },
      },
      fonts: { key: F.size.func },
      hint: [{ text: 'ic@list-box-outline' }],
      label: [{ text: '。' }],
      offset: { hint: { y: F.offset.func_hint_y }, text: { y: F.offset.period_text_y } },
      width: F.width.action_key,
    },
    {
      actions: {
        click: if get(opts, 'mode_switch') == true then A.ModeSwitch else A.Keyboard45Eng,
        long_click: A.KeyboardList,
        state: { has_menu: A.Escape },
        swipe: { down: A.IMESwitch },
      },
      hint: [{ text: 'ic@web' }],
      label_symbol: [{ text: 'ic@keyboard-settings-outline' }],
      offset: { hint: { y: F.offset.func_hint_y }, text: { y: F.offset.switch_text_y } },
      style: 'switch',
      width: F.width.narrow_func,
    },
    {
      actions: {
        click: A.Enter,
        long_click: A.ColorList,
      },
      fonts: { key: F.size.func },
      label: [{ text: 'enter_labels' }],
      width: F.width.wide_func,
    },
  ],
};

{
  number_row: numberRow,
  composing_row: composingRow,
  action_row(opts={}):: actionRow(opts),
}
