// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '乱序17·数字行',
  rows: [
    Rows.number_row,
    {
      keys: [
        { actions: { click: { label: 'ic@magnify', text: '`' } }, style: 'lookup', width: F.width.narrow_func },
        { actions: { click: 'h', swipe: { up: '`' } }, label: [{ text: 'H P' }], label_symbol: [{ align: 'justify', text: [' ', '"'] }], popup: ['H', 'P', 'A', 'h', 'p', 'a'], style: 'e' },
        { actions: { click: 's', swipe: { up: '~' } }, label: [{ text: 'Sh' }], label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['U', 'u'], style: 'r' },
        { actions: { click: 'z', swipe: { up: '{' } }, label: [{ text: 'Zh' }], label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['V', 'v'], style: 't' },
        { actions: { click: 'b', swipe: { up: '}' } }, label: [{ text: ' B ' }], label_symbol: [{ align: 'justify', text: [' ', ':'] }], popup: ['B', 'b'], style: 'y' },
        { actions: { click: 'x', swipe: { up: '+' } }, label: [{ text: 'oXv' }], label_symbol: [{ align: 'justify', text: [' ', '?'] }], popup: ['O', 'X', 'o', 'x', '?', '¿'], style: 'u' },
        { actions: { click: 'm', swipe: { up: '=' } }, label: [{ text: 'M S' }], label_symbol: [{ align: 'justify', text: [' ', '\\'] }], popup: ['M', 'S', 'm', 's'], style: 'i' },
      ],
    },
    {
      keys: [
        { actions: { click: '@' }, style: 'slash', width: F.width.narrow_func },
        { actions: { click: 'l', swipe: { up: '×' } }, label: [{ text: ' L ' }], label_symbol: [{ align: 'justify', text: [' ', '×'] }], popup: ['L', 'l'], style: 'd' },
        { actions: { click: 'd', swipe: { up: '÷' } }, label: [{ text: ' D ' }], label_symbol: [{ align: 'justify', text: [' ', '÷'] }], popup: ['D', 'd', 'U', 'u'], style: 'f' },
        { actions: { click: 'y', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' }, up: '<' } }, label: [{ text: ' Y ' }], label_symbol: [{ align: 'justify', text: [' ', '<'] }], popup: ['Y', 'y'], style: 'g' },
        { actions: { click: 'w', swipe: { up: '=' } }, label: [{ text: 'W Z' }], label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['W', 'Z', 'E', 'w', 'z', 'e'], style: 'h' },
        { actions: { click: 'j', swipe: { up: '>' } }, label: [{ text: 'J K' }], label_symbol: [{ align: 'justify', text: [' ', '>'] }], popup: ['J', 'K', 'I', 'j', 'k', 'i'] },
        { actions: { click: 'n', swipe: { up: ';' } }, label: [{ text: 'N R' }], label_symbol: [{ align: 'justify', text: [' ', ';'] }], popup: ['N', 'R', 'n', 'r', '·', '§'], style: 'k' },
      ],
    },
    {
      keys: [
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@keyboard-caps' }], width: F.width.narrow_func },
        { actions: { click: 'c', swipe: { up: '{' } }, label: [{ text: 'Ch' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@select-all', '{'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'I', 'i'], style: 'x' },
        { actions: { click: 'q', swipe: { up: '_' } }, label: [{ text: 'Q~' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-copy', '_'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'Q', 'q'], style: 'c' },
        { actions: { click: 'g', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' }, up: '}' } }, label: [{ text: ' G ' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-paste', '}'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'G', 'g', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }], style: 'v' },
        { actions: { click: 'f', swipe: { up: '|' } }, label: [{ text: 'F C' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@content-cut', '|'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'F', 'C', 'f', 'c'], style: 'b' },
        { actions: { click: 't', swipe: { up: '~' } }, label: [{ text: ' T ' }], label_symbol: [{ align: 'justify', text: [' ', 'ic@ideogram-cjk', '~'] }], popup: [{ command: 'run', label: 'ic@ideogram-cjk', option: 'https://zi.tools/zi/%1$s' }, 'T', 't'], style: 'n' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func } },
      ],
    },
    Rows.action_row({}),
  ],
}
