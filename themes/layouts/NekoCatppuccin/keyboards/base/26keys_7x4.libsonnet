// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '26键·7x4',
  offset: { symbol: { y: F.offset.main_symbol_y } },
  rows: [
    {
      keys: [
        { actions: { click: 'q', swipe: { up: '`' } }, label_symbol: [{ align: 'justify', scale: F.scale.q_symbol, text: [' ', '`'] }], popup: ['Q'] },
        { actions: { click: 'w', swipe: { down: '1', up: '~' } }, hint: [{ text: '1' }], label_symbol: [{ align: 'justify', text: [' ', '~'] }], popup: ['W'] },
        { actions: { click: 'e', swipe: { down: '2', up: '"' } }, hint: [{ text: '2' }], label_symbol: [{ align: 'justify', text: [' ', '"'] }], popup: ['E'] },
        { actions: { click: 't', swipe: { down: '3', up: '^' } }, hint: [{ text: '3' }], label_symbol: [{ align: 'justify', text: [' ', '^'] }], popup: ['T'] },
        { actions: { click: 'i', swipe: { down: '4', up: '_' } }, hint: [{ text: '4' }], label_symbol: [{ align: 'justify', text: [' ', '_'] }], popup: ['I'] },
        { actions: { click: 'o', swipe: { down: '5', up: '&' } }, hint: [{ text: '5' }], label_symbol: [{ align: 'justify', text: [' ', '&'] }], popup: ['O'] },
        { actions: { click: 'p', swipe: { up: '\\' } }, label_symbol: [{ align: 'justify', text: [' ', '\\'] }], popup: ['P'] },
      ],
    },
    {
      keys: [
        { actions: { click: 'a', swipe: { up: ':' } }, label_symbol: [{ align: 'justify', text: [' ', ':'] }], popup: ['A', '·', '§'] },
        { actions: { click: 's', swipe: { down: '6', up: '+' } }, hint: [{ text: '6' }], label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['S'] },
        { actions: { click: 'r', swipe: { down: '7', up: '-' } }, hint: [{ text: '7' }], label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['R'] },
        { actions: { click: 'y', swipe: { down: '8', up: '#' } }, hint: [{ text: '8' }], label_symbol: [{ align: 'justify', text: [' ', '#'] }], popup: ['Y'] },
        { actions: { click: 'u', swipe: { down: '9', up: '(' } }, hint: [{ text: '9' }], label_symbol: [{ align: 'justify', text: [' ', '('] }], popup: ['U'] },
        { actions: { click: 'k', swipe: { down: '0', up: ')' } }, hint: [{ text: '0' }], label_symbol: [{ align: 'justify', text: [' ', ')'] }], popup: ['K'] },
        { actions: { click: 'l', swipe: { up: ';' } }, label_symbol: [{ align: 'justify', text: [' ', ';'] }], popup: ['L'] },
      ],
    },
    {
      keys: [
        { actions: { click: 'z', swipe: { up: '!' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@page-first', '!'] }], popup: ['Z', { label: 'ic@page-first', send: 'Page_Up' }] },
        { actions: { click: 'd', swipe: { up: '*' } }, label_symbol: [{ align: 'justify', text: [' ', '*'] }], popup: ['D', '×'] },
        { actions: { click: 'f', swipe: { up: '=' } }, label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['F', '÷'] },
        { actions: { click: 'g', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' }, up: '%' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@apps', '%'] }], popup: ['G', { command: 'menu_keyboard', label: 'ic@tune-variant' }] },
        { actions: { click: 'h', swipe: { up: '<' } }, label_symbol: [{ align: 'justify', text: [' ', '<'] }], popup: ['H'] },
        { actions: { click: 'j', swipe: { up: '>' } }, label_symbol: [{ align: 'justify', text: [' ', '>'] }], popup: ['J'] },
        { actions: { click: 'm', swipe: { up: '?' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@page-last', '?'] }], popup: ['M', '¿', { label: 'ic@page-last', send: 'Page_Down' }] },
      ],
    },
    {
      keys: [
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@keyboard-caps' }] },
        { actions: { click: 'x', swipe: { up: '@' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@select-all', '@'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'X'] },
        { actions: { click: 'c', swipe: { up: '|' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-cut', '|'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'C'] },
        { actions: { click: 'v', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' }, up: '$' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-copy', '$'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'V', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }] },
        { actions: { click: 'b', swipe: { up: '{' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@content-paste', '{'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'B'] },
        { actions: { click: 'n', swipe: { up: '}' } }, label_symbol: [{ align: 'justify', text: [' ', 'ic@ideogram-cjk', '}'] }], popup: [{ command: 'run', label: 'ic@ideogram-cjk', option: 'https://zi.tools/zi/%1$s' }, 'N'] },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func } },
      ],
    },
    Rows.action_row({ mode_switch: true }),
  ],
}
