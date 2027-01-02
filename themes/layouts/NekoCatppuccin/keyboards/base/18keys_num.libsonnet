// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  key_xlit: 'qwertyuiopasdfghjklzxcvbnm>qwwrryuiipassffhjjlzxxvbbm',
  label_transform: 'NONE',
  name: '18键·数字行',
  rows: [
    Rows.number_row,
    {
      keys: [
        { actions: { click: 'q', swipe: { up: '`' } }, label: [{ text: ' Q ' }], label_symbol: [{ align: 'justify', text: [' ', '`'] }], popup: ['Q', 'q'], style: 'w' },
        { actions: { click: 'w', swipe: { up: '"' } }, label: [{ text: 'W E' }], label_symbol: [{ align: 'justify', text: [' ', '"'] }], popup: ['W', 'E', 'w', 'e'], style: 'e' },
        { actions: { click: 'r', swipe: { up: '+' } }, label: [{ text: 'R T' }], label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['R', 'T', 'r', 't'] },
        { actions: { click: 'y', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' }, up: '-' } }, label: [{ text: ' Y ' }], label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['Y', 'y'], style: 't' },
        { actions: { click: 'u', swipe: { up: ':' } }, label: [{ text: ' U ' }], label_symbol: [{ align: 'justify', text: [' ', ':'] }], popup: ['U', 'u'], style: 'y' },
        { actions: { click: 'i', swipe: { up: '?' } }, label: [{ text: 'I O' }], label_symbol: [{ align: 'justify', text: [' ', '?'] }], popup: ['I', 'O', 'i', 'o', '?', '¿'], style: 'u' },
        { actions: { click: 'p', swipe: { up: '\\' } }, label: [{ text: ' P ' }], label_symbol: [{ align: 'justify', text: [' ', '\\'] }], popup: ['P', 'p'] },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.main_spacer },
        { actions: { click: 'a', swipe: { up: '×' } }, label: [{ text: ' A ' }], label_symbol: [{ align: 'justify', text: [' ', '×'] }], popup: ['A', 'a'], style: 's' },
        { actions: { click: 's', swipe: { up: '÷' } }, label: [{ text: 'S D' }], label_symbol: [{ align: 'justify', text: [' ', '÷'] }], popup: ['S', 'D', 's', 'd'], style: 'd' },
        { actions: { click: 'f', swipe: { up: '<' } }, label: [{ text: 'F G' }], label_symbol: [{ align: 'justify', text: [' ', '<'] }], popup: ['F', 'G', 'f', 'g'] },
        { actions: { click: 'h', swipe: { up: '=' } }, label: [{ text: ' H ' }], label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['H', 'h'] },
        { actions: { click: 'j', swipe: { up: '>' } }, label: [{ text: 'J K' }], label_symbol: [{ align: 'justify', text: [' ', '>'] }], popup: ['J', 'K', 'j', 'k'] },
        { actions: { click: 'l', swipe: { up: "'" } }, label: [{ text: ' L ' }], label_symbol: [{ align: 'justify', text: [' ', "'"] }], popup: ['L', 'l', '·', '§'], style: 'k' },
        { spacer: true, width: F.width.main_spacer },
      ],
    },
    {
      keys: [
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@keyboard-caps' }], width: F.width.wide_func },
        { actions: { click: 'z', swipe: { up: '{' } }, label: [{ text: ' Z ' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@select-all', '{'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'Z', 'z'], style: 'x' },
        { actions: { click: 'x', swipe: { up: '_' } }, label: [{ text: 'X C' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-copy', '_'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'X', 'C', 'x', 'c'], style: 'c' },
        { actions: { click: 'v', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' }, up: '}' } }, label: [{ text: ' V ' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-paste', '}'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'V', 'v', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }] },
        { actions: { click: 'b', swipe: { up: '|' } }, label: [{ text: 'B N' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-cut', '|'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'B', 'N', 'b', 'n'] },
        { actions: { click: 'm', swipe: { up: '~' } }, label: [{ text: ' M ' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@ideogram-cjk', '~'] }], popup: [{ command: 'run', label: 'ic@ideogram-cjk', option: 'https://zi.tools/zi/%1$s' }, 'M', 'm'], style: 'n' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func }, width: F.width.wide_func },
      ],
    },
    Rows.action_row({}),
  ],
}
