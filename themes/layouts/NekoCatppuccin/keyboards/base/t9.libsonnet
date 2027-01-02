// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  name: 'T9',
  author: 'Carlson24(鹤衔春雪)',
  ascii_mode: false,
  key_xlit: 'abcdefghijklmnopqrstuvwxyz>22233344455566677778889999',
  label_transform: 'NONE',
  sidebar_layout: { keys: 'keyboard', segment_alias: true },
  sidebar_mode: true,
  sidebar_position: 'left',
  sidebar_round_corner: -1,
  sidebar_show_items: 4,
  sidebar_span_rows: 3,
  sidebar_symbols: ['，', '。', '？', '！', '、', '：', '；'],
  sidebar_width: F.width.sidebar,
  offset: { hint: { y: F.offset.func_hint_y } },
  rows: [
    {
      keys: [
        { spacer: true, width: F.width.t9_spacer },
        { actions: { click: '1', swipe: { up: '`' } }, hint: [{ text: '1' }], label: [{ text: '分词' }], label_symbol: [{ align: 'justify', text: [' ', '`'] }], style: 'kp1' },
        { actions: { click: '2', swipe: { up: '#' } }, hint: [{ text: '2' }], label: [{ text: 'ABC' }], label_symbol: [{ align: 'justify', text: [' ', '#'] }], popup: ['a', 'b', 'c', 'A', 'B', 'C'], style: 'kp2' },
        { actions: { click: '3', swipe: { up: '@' } }, hint: [{ text: '3' }], label: [{ text: 'DEF' }], label_symbol: [{ align: 'justify', text: [' ', '@'] }], popup: ['d', 'e', 'f', 'D', 'E', 'F'], style: 'kp3' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func }, width: F.width.wide_func },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.t9_spacer },
        { actions: { click: '4', swipe: { up: '$' } }, hint: [{ text: '4' }], label: [{ text: 'GHI' }], label_symbol: [{ align: 'justify', text: [' ', '$'] }], popup: ['g', 'h', 'i', 'G', 'H', 'I'], style: 'kp4' },
        { actions: { click: '5', swipe: { up: '%' } }, hint: [{ text: '5' }], label: [{ text: 'JKL' }], label_symbol: [{ align: 'justify', text: [' ', '%'] }], popup: ['j', 'k', 'l', 'J', 'K', 'L'], style: 'kp5' },
        { actions: { click: '6', swipe: { up: '&' } }, hint: [{ text: '6' }], label: [{ text: 'MNO' }], label_symbol: [{ align: 'justify', text: [' ', '&'] }], popup: ['m', 'n', 'o', 'M', 'N', 'O'], style: 'kp6' },
        { actions: { click: { command: 'sidebar_clear', label: 'ic@close-octagon-outline' } }, fonts: { key: F.size.func }, style: 'clear', width: F.width.wide_func },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.t9_spacer },
        { actions: { click: '7', swipe: { up: '+' } }, hint: [{ text: '7' }], label: [{ text: 'PQRS' }], label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['p', 'q', 'r', 's', 'P', 'Q', 'R', 'S'], style: 'kp7' },
        { actions: { click: '8', swipe: { up: '-' } }, hint: [{ text: '8' }], label: [{ text: 'TUV' }], label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['t', 'u', 'v', 'T', 'U', 'V'], style: 'kp8' },
        { actions: { click: '9', swipe: { up: '=' } }, hint: [{ text: '9' }], label: [{ text: 'WXYZ' }], label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['w', 'x', 'y', 'z', 'W', 'X', 'Y', 'Z'], style: 'kp9' },
        { actions: { click: '@' }, fonts: { key: F.size.func }, style: 'func', width: F.width.wide_func },
      ],
    },
    {
      keys: [
        { actions: { click: { label: 'ic@numeric', select: 't9_number', send: 'Eisu_toggle' }, state: { has_menu: { label: 'ic@keyboard-tab', repeatable: true, send: 'Tab' } } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@calculator-variant' }], popup: [{ label: 'ic@calculator-variant', sequence: [{ label: 'ic@calculator-variant', select: 'calculator', send: 'Eisu_toggle' }, 'V'] }, { command: 'reload_all', label: 'ic@cookie-refresh-outline' }, { command: 'apply', label: 'ic@archive-refresh-outline', option: 'DEPLOY' }], style: 'num', width: F.width.wide_func },
        { actions: { click: '/', swipe: { down: { label: 'ic@list-box-outline', send: 'MENU' }, up: '[' } }, fonts: { key: F.size.func }, hint: [{ text: 'ic@list-box-outline' }], label_symbol: [{ align: 'justify', text: [' ', '['] }], width: F.width.t9_side },
        { actions: { click: { label: 'ic@keyboard-space', send: 'space' }, long_click: { label: 'ic@microphone', send: 'VOICE_ASSIST' }, swipe: { down: { command: 'liquid_keyboard', label: 'ic@cat', option: 'emoji_smileys' } } }, fonts: { key: F.size.space }, hint: [{ text: '◕ ‿ ◕' }], label: [{ text: 'schema_name' }], offset: { text: { y: F.offset.space_text_y } } },
        { actions: { click: { label: '', select: 'english', send: 'Eisu_toggle' }, long_click: { label: 'ic@keyboard', send: 'PROG_GREEN' }, swipe: { down: { label: 'ic@web', send: 'LANGUAGE_SWITCH' }, up: ']' } }, fonts: { key: F.size.func }, hint: [{ text: 'ic@web' }], label_symbol: [{ align: 'justify', text: [' ', ']'] }], style: 'switch', width: F.width.t9_side },
        { actions: { click: { label: 'ic@keyboard-return', send: 'Return' }, long_click: { label: 'ic@palette-outline', send: 'PROG_RED' } }, fonts: { key: F.size.func }, label: [{ text: 'enter_labels' }], width: F.width.wide_func },
      ],
    },
  ],
}
