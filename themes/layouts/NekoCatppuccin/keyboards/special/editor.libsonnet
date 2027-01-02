// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '编辑键盘',
  rows: [
    {
      keys: [
        { actions: { click: { label: 'ic@arrow-collapse-left', send: 'Home' } }, label: [{ text: '行首' }] },
        { actions: { click: { label: 'ic@content-copy', send: 'Control+c' } }, label: [{ text: '复制' }] },
        { actions: { click: { label: 'ic@select-all', send: 'Control+a' } }, label: [{ text: '全选' }] },
        { actions: { click: { label: 'ic@content-cut', send: 'Control+x' } }, label: [{ text: '剪切' }] },
        { actions: { click: { label: 'ic@arrow-collapse-right', send: 'End' } }, label: [{ text: '行尾' }] },
      ],
    },
    {
      keys: [
        { actions: { click: { label: 'ic@page-first', send: 'Page_Up' } }, label: [{ text: '上页' }] },
        { actions: { click: { label: 'ic@content-paste', send: 'Control+v' } }, label: [{ text: '粘贴' }] },
        { actions: { click: { label: 'ic@arrow-up-bold', repeatable: true, send: 'Up' } }, style: 'func' },
        { actions: { click: { command: 'clipboard_window', label: 'ic@clipboard-list-outline' } }, label: [{ text: '剪贴' }] },
        { actions: { click: { label: 'ic@page-last', send: 'Page_Down' } }, label: [{ text: '下页' }] },
      ],
    },
    {
      keys: [
        { actions: { click: { command: 'liquid_keyboard', label: 'ic@symbol', option: 'history' } }, label: [{ text: '符号' }] },
        { actions: { click: { label: 'ic@arrow-left-bold', repeatable: true, send: 'Left' } }, style: 'func' },
        { actions: { click: { functional: true, label: 'ic@apple-keyboard-shift', send: 'Shift_L', shift_lock: 'long' } }, label: [{ text: 'ic@select-compare' }] },
        { actions: { click: { label: 'ic@arrow-right-bold', repeatable: true, send: 'Right' } }, style: 'func' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, label: [{ text: '退格' }] },
      ],
    },
    {
      keys: [
        { actions: { click: { command: 'liquid_keyboard', label: 'ic@cat', option: 'emoji_smileys' } }, label: [{ text: '表情' }] },
        { actions: { click: { label: 'ic@rotate-left', send: 'Control+z' } }, label: [{ text: '撤销' }] },
        { actions: { click: { label: 'ic@arrow-down-bold', repeatable: true, send: 'Down' } }, style: 'func' },
        { actions: { click: { label: 'ic@rotate-right', send: 'Control+y' } }, label: [{ text: '重做' }] },
        { actions: { click: { label: 'ic@delete-forever', send: 'Delete' } }, label: [{ text: '删除' }] },
      ],
    },
    {
      keys: [
        { actions: { click: { label: 'ic@keyboard', select: '.default', send: 'Eisu_toggle' } }, label: [{ text: '返回' }], style: 'num' },
        { actions: { click: { label: 'ic@numeric', select: 'number', send: 'Eisu_toggle' } }, label: [{ text: '数字' }] },
        { actions: { click: { label: 'ic@keyboard-space', send: 'space' } } },
        { actions: { click: { label: 'ic@calculator-variant', select: 'calculator', send: 'Eisu_toggle' } }, label: [{ text: '计算' }] },
        { actions: { click: { label: 'ic@keyboard-return', send: 'Return' } }, fonts: { key: F.size.editor_enter }, label: [{ text: '回车' }] },
      ],
    },
  ],
}
