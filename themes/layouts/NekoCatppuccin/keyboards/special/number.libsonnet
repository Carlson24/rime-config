// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: 'T9数字',
  rows: [
    {
      keys: [
        { actions: { click: '+', long_click: '%' }, style: 'func' },
        { actions: { click: '7' }, style: 'kp1' },
        { actions: { click: '8' }, style: 'kp2' },
        { actions: { click: '9' }, style: 'kp3' },
        { actions: { click: '*', long_click: '×' }, style: 'func' },
      ],
    },
    {
      keys: [
        { actions: { click: '-', long_click: { commit: ':', label: ':' } }, style: 'func' },
        { actions: { click: '4' }, style: 'kp4' },
        { actions: { click: '5' }, style: 'kp5' },
        { actions: { click: '6' }, style: 'kp6' },
        { actions: { click: { commit: '/', label: '/' }, long_click: '÷' }, style: 'func' },
      ],
    },
    {
      keys: [
        { actions: { click: { label: '( )', sequence: [{ commit: '()' }, { label: 'ic@arrow-left-bold', repeatable: true, send: 'Left' }] }, long_click: { label: '[ ]', sequence: [{ commit: '[]' }, { label: 'ic@arrow-left-bold', repeatable: true, send: 'Left' }] } }, style: 'func' },
        { actions: { click: '1' }, style: 'kp7' },
        { actions: { click: '2' }, style: 'kp8' },
        { actions: { click: '3' }, style: 'kp9' },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.func } },
      ],
    },
    {
      keys: [
        { actions: { click: { label: 'ic@keyboard', select: '.default', send: 'Eisu_toggle' } }, ascii_label: [{ text: '返回' }], label: [{ text: '返回' }], style: 'num' },
        { actions: { click: { label: 'ic@keyboard-space', send: 'space' }, long_click: 'N' }, fonts: { key: F.size.func }, label_symbol: [{ text: '日期' }], style: 'func' },
        { actions: { click: '0', long_click: 'X' }, style: 'kp0' },
        { actions: { click: '.', long_click: 'S' }, label_symbol: [{ text: '金额' }], style: 'func' },
        { actions: { click: { label: 'ic@keyboard-return', send: 'Return' } }, fonts: { key: F.size.func } },
      ],
    },
  ],
}
