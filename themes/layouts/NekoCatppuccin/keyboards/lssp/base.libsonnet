// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '李氏三拼·3x5b1',
  rows: [
    Rows.number_row,
    {
      keys: [
        { actions: { click: { label: 'ic@magnify', text: '`' } }, fonts: { key: F.size.lssp_func }, style: 'lookup', width: F.width.narrow_func },
        { actions: { click: 'q', swipe: { up: '"' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'b ' }], label_symbol: [{ align: 'justify', text: ['B/A', ' ', '"'] }], popup: ['B', 'A', 'b', 'a'], style: 'e' },
        { actions: { click: 'w', swipe: { up: '+' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'p ' }], label_symbol: [{ align: 'justify', text: ['P/E', ' ', '+'] }], popup: ['P', 'E', 'p', 'e'], style: 'r' },
        { actions: { click: 'e', swipe: { down: { label: 'ic@square-edit-outline', select: 'editor', send: 'Eisu_toggle' }, up: '-' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'm ' }], label_symbol: [{ align: 'justify', text: ['M/O', ' ', '-'] }], popup: ['M', 'O', 'm', 'o'], style: 't' },
        { actions: { click: 'r', swipe: { up: ':' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'r f' }], label_symbol: [{ align: 'justify', text: ['R/F', ' ', ':'] }], popup: ['R', 'F', 'r', 'f'], style: 'y' },
        { actions: { click: 't', swipe: { up: '\\' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'ẑ z' }], label_symbol: [{ align: 'justify', text: ['V/Z', ' ', '\\'] }], popup: ['V', 'Z', 'v', 'z'], style: 'u' },
        { actions: { click: { label: 'ic@arrow-up-bold', repeatable: true, send: 'Up' } }, fonts: { key: F.size.lssp_func }, width: F.width.narrow_func },
      ],
    },
    {
      keys: [
        { actions: { click: '@' }, fonts: { key: F.size.lssp_func }, style: 'slash', width: F.width.narrow_func },
        { actions: { click: 'a', swipe: { down: 'H', up: '<' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'd' }], label_symbol: [{ align: 'justify', color: ['text', 'mauve', 'text'], text: ['D', '一', '<'] }], popup: ['D', 'd'], style: 'd' },
        { actions: { click: 's', swipe: { down: 'S', up: '=' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 't' }], label_symbol: [{ align: 'justify', color: ['text', 'mauve', 'text'], text: ['T', '丨', '='] }], popup: ['T', 't'], style: 'f' },
        { actions: { click: 'd', swipe: { down: 'P', up: '>' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'n' }], label_symbol: [{ align: 'justify', color: ['text', 'mauve', 'text'], text: ['N', '丿', '>'] }], popup: ['N', 'n', { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' }], style: 'g' },
        { actions: { click: 'f', swipe: { down: 'N', up: '?' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'l' }], label_symbol: [{ align: 'justify', color: ['text', 'mauve', 'text'], text: ['L', '丶', '?'] }], popup: ['L', 'l'], style: 'h' },
        { actions: { click: 'g', swipe: { down: 'Z', up: ';' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'ĉ c' }], label_symbol: [{ align: 'justify', color: ['text', 'mauve', 'text'], text: ['I/C', '𠃋', ';'] }], popup: ['I', 'C', 'i', 'c', '·', '§'], style: 'j' },
        { actions: { click: { label: 'ic@arrow-down-bold', repeatable: true, send: 'Down' } }, fonts: { key: F.size.lssp_func }, width: F.width.narrow_func },
      ],
    },
    {
      keys: [
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' }, double_click: { functional: true, label: 'ic@apple-keyboard-caps', send: 'Shift_L', shift_lock: 'click' } }, fonts: { key: F.size.lssp_func }, label_symbol: [{ text: 'ic@keyboard-caps' }], width: F.width.narrow_func },
        { actions: { click: 'z', swipe: { up: '{' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'g j' }], label_symbol: [{ align: 'justify', text: ['G/J', 'ic@select-all', '{'] }], popup: [{ label: 'ic@select-all', send: 'Control+a' }, 'G', 'J', 'g', 'j'], style: 'x' },
        { actions: { click: 'x', swipe: { up: '_' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'k q' }], label_symbol: [{ align: 'justify', text: ['K/Q', 'ic@content-copy', '_'] }], popup: [{ label: 'ic@content-copy', send: 'Control+c' }, 'K', 'Q', 'k', 'q'], style: 'c' },
        { actions: { click: 'c', swipe: { down: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' }, up: '}' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'h x' }], label_symbol: [{ align: 'justify', text: ['H/X', 'ic@content-paste', '}'] }], popup: [{ label: 'ic@content-paste', send: 'Control+v' }, 'H', 'X', 'h', 'x'], style: 'v' },
        { actions: { click: 'v', swipe: { up: '|' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'w y' }], label_symbol: [{ align: 'justify', text: ['W/Y', 'ic@content-cut', '|'] }], popup: [{ label: 'ic@content-cut', send: 'Control+x' }, 'W', 'Y', 'w', 'y'], style: 'b' },
        { actions: { click: 'b', swipe: { up: '~' } }, fonts: { key: F.size.lssp_key }, label: [{ text: 'ŝ s' }], label_symbol: [{ align: 'justify', text: ['U/S', 'ic@ideogram-cjk', '~'] }], popup: [{ command: 'run', label: 'ic@ideogram-cjk', option: 'https://zi.tools/zi/%1$s' }, 'U', 'S', 'u', 's'], style: 'n' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.lssp_func }, width: F.width.narrow_func },
      ],
    },
    Rows.action_row({}),
  ],
}
