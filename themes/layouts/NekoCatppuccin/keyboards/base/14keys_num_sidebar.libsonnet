// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  key_xlit: 'qwertyuiopasdfghjklzxcvbnm>qqeettuuooaaddggjjlzzccbbm',
  label_transform: 'NONE',
  name: '14键·数字行·侧栏',
  sidebar_layout: 'keyboard',
  sidebar_mode: true,
  sidebar_position: 'left',
  sidebar_round_corner: -1,
  sidebar_show_items: 4,
  sidebar_span_rows: 4,
  sidebar_symbols: ['，', '。', '？', '！', '、', '：', '；'],
  sidebar_text_size: F.size.sidebar_text,
  sidebar_width: F.width.sidebar_small,
  rows: [
    { height: F.height.number_row, keys: [{ spacer: true, width: F.width.sidebar_small }] + Rows.number_row.keys },
    {
      keys: [
        { spacer: true, width: F.width.narrow_func },
        { actions: { click: 'q', swipe: { up: '"' } }, label: [{ text: 'Q W' }], label_symbol: [{ align: 'justify', text: [' ', '"'] }], popup: ['Q', 'W', 'q', 'w'], style: 'e' },
        { actions: { click: 'e', swipe: { up: '+' } }, label: [{ text: 'E R' }], label_symbol: [{ align: 'justify', text: [' ', '+'] }], popup: ['E', 'R', 'e', 'r'], style: 'r' },
        { actions: { click: 't', swipe: { up: '-' } }, label: [{ text: 'T Y' }], label_symbol: [{ align: 'justify', text: [' ', '-'] }], popup: ['T', 'Y', 't', 'y'] },
        { actions: { click: 'u', swipe: { up: ':' } }, label: [{ text: 'U I' }], label_symbol: [{ align: 'justify', text: [' ', ':'] }], popup: ['U', 'I', 'u', 'i'], style: 'y' },
        { actions: { click: 'o', swipe: { up: '\\' } }, label: [{ text: 'O P' }], label_symbol: [{ align: 'justify', text: [' ', '\\'] }], popup: ['O', 'P', 'o', 'p'], style: 'u' },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.narrow_func },
        { actions: { click: 'a', swipe: { up: '<' } }, label: [{ text: 'A S' }], label_symbol: [{ align: 'justify', text: [' ', '<'] }], popup: ['A', 'S', 'a', 's'] },
        { actions: { click: 'd', swipe: { up: '=' } }, label: [{ text: 'D F' }], label_symbol: [{ align: 'justify', text: [' ', '='] }], popup: ['D', 'F', 'd', 'f'], style: 'f' },
        { actions: { click: 'g', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' }, up: '>' } }, label: [{ text: 'G H' }], label_symbol: [{ align: 'justify', text: [' ', '>'] }], popup: ['G', 'H', 'g', 'h'] },
        { actions: { click: 'j', swipe: { up: '?' } }, label: [{ text: 'J K' }], label_symbol: [{ align: 'justify', text: [' ', '?'] }], popup: ['J', 'K', 'j', 'k', '?', '¿'], style: 'h' },
        { actions: { click: 'l', swipe: { up: ';' } }, label: [{ text: ' L ' }], label_symbol: [{ align: 'justify', text: [' ', ';'] }], popup: ['L', 'l', '·', '§'] },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.narrow_func },
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.func }, label_symbol: [{ text: 'ic@keyboard-caps' }], width: F.width.sidebar_func },
        { actions: { click: 'z', swipe: { up: '{' } }, label: [{ text: 'Z X' }], label_symbol: [{ align: 'justify', text: ['{', 'ic@select-all'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'Z', 'X', 'z', 'x'], style: 'x' },
        { actions: { click: 'c', swipe: { up: '_' } }, label: [{ text: 'C V' }], label_symbol: [{ align: 'justify', text: ['_', 'ic@content-copy'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'C', 'V', 'c', 'v'] },
        { actions: { click: 'b', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' }, up: '}' } }, label: [{ text: 'B N' }], label_symbol: [{ align: 'justify', text: ['}', 'ic@content-paste'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'B', 'N', 'b', 'n'], style: 'v' },
        { actions: { click: 'm', swipe: { up: '|' } }, label: [{ text: ' M ' }], label_symbol: [{ align: 'justify', text: ['~', 'ic@content-cut'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'M', 'm', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }] },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func }, width: F.width.sidebar_func },
      ],
    },
    Rows.action_row({}),
  ],
}
