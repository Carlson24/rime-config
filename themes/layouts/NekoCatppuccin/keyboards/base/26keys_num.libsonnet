// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '26键·数字行',
  offset: { symbol: { y: F.offset.main_symbol_y } },
  rows: [
    Rows.number_row,
    {
      keys: [
        { actions: { click: 'q', swipe: { up: '`' } }, label_symbol: [{ align: 'justify', scale: F.scale.q_symbol, text: [' ', '`'] }], popup: ['Q'] },
        { actions: { click: 'w', swipe: { up: '~' } }, label_symbol: [{ align: 'justify', text: [' ', '~'] }], popup: ['W'] },
        { actions: { click: 'e', swipe: { up: '+' } }, label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['E'] },
        { actions: { click: 'r', swipe: { up: '-' } }, label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['R'] },
        { actions: { click: 't', swipe: { up: '"' } }, label_symbol: [{ align: 'justify', text: [' ', '"'] }], popup: ['T'] },
        { actions: { click: 'y', swipe: { up: '<' } }, label_symbol: [{ align: 'justify', text: [' ', '<'] }], popup: ['Y'] },
        { actions: { click: 'u', swipe: { up: '=' } }, label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['U'] },
        { actions: { click: 'i', swipe: { up: '>' } }, label_symbol: [{ align: 'justify', text: [' ', '>'] }], popup: ['I'] },
        { actions: { click: 'o', swipe: { up: '_' } }, label_symbol: [{ align: 'justify', text: [' ', '_'] }], popup: ['O'] },
        { actions: { click: 'p', swipe: { up: '\\' } }, label_symbol: [{ align: 'justify', text: [' ', '\\'] }], popup: ['P'] },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.main_spacer },
        { actions: { click: 'a', swipe: { up: '?' } }, label_symbol: [{ align: 'justify', text: [' ', '?'] }], popup: ['A', '?', '¿'] },
        { actions: { click: 's', swipe: { up: '×' } }, label_symbol: [{ align: 'justify', text: [' ', '×'] }], popup: ['S'] },
        { actions: { click: 'd', swipe: { up: '÷' } }, label_symbol: [{ align: 'justify', text: [' ', '÷'] }], popup: ['D'] },
        { actions: { click: 'f', swipe: { up: '{' } }, label_symbol: [{ align: 'justify', text: [' ', '{'] }], popup: ['F'] },
        { actions: { click: 'g', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' } } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@apps'] }], popup: ['G', { command: 'menu_keyboard', label: 'ic@tune-variant' }] },
        { actions: { click: 'h', swipe: { up: '}' } }, label_symbol: [{ align: 'justify', text: [' ', '}'] }], popup: ['H'] },
        { actions: { click: 'j', swipe: { up: '|' } }, label_symbol: [{ align: 'justify', text: [' ', '|'] }], popup: ['J'] },
        { actions: { click: 'k', swipe: { up: ':' } }, label_symbol: [{ align: 'justify', text: [' ', ':'] }], popup: ['K', '·', '§'] },
        { actions: { click: 'l', swipe: { up: ';' } }, label_symbol: [{ align: 'justify', text: [' ', ';'] }], popup: ['L'] },
        { spacer: true, width: F.width.main_spacer },
      ],
    },
    {
      keys: [
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@keyboard-caps' }], width: F.width.wide_func },
        { actions: { click: 'z' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@select-all'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'Z'] },
        { actions: { click: 'x' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-cut'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'X'] },
        { actions: { click: 'c' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-copy'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'C'] },
        { actions: { click: 'v', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' } } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-paste'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'V', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }] },
        { actions: { click: 'b' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@ideogram-cjk'] }], popup: [{ command: 'run', label: 'ic@ideogram-cjk', option: 'https://zi.tools/zi/%1$s' }, 'B'] },
        { actions: { click: 'n' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@page-first'] }], popup: [{ label: 'ic@page-first', send: 'Page_Up' }, 'N'] },
        { actions: { click: 'm' }, label_symbol: [{ align: 'justify', text: [' ', 'ic@page-last'] }], popup: [{ label: 'ic@page-last', send: 'Page_Down' }, 'M'] },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func }, width: F.width.wide_func },
      ],
    },
    Rows.action_row({ mode_switch: true }),
  ],
}
