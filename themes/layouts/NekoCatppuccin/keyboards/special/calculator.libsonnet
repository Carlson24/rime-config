// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '计算器',
  offset: { symbol: { y: F.offset.calc_symbol_y }, text: { y: F.offset.calc_text_y } },
  rows: [
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: { label: 'avg', popup_label: 'avg', text: 'avg(){Left}' }, long_click: { label: 'ncdf', popup_label: 'ncdf', text: 'ncdf(){Left}' } }, label: [{ text: 'avg' }], label_symbol: [{ text: 'ncdf' }] },
        { actions: { click: { label: 'sum', popup_label: 'sum', text: 'sum(){Left}' }, long_click: { label: 'mul', popup_label: 'mul', text: 'mul(){Left}' } }, label: [{ text: 'sum' }], label_symbol: [{ text: 'mul' }] },
        { actions: { click: { label: 'sin', popup_label: 'sin', text: 'sin(){Left}' }, long_click: { label: 'asin', popup_label: 'asin', text: 'asin(){Left}' } }, label: [{ text: 'sin' }], label_symbol: [{ text: 'asin' }] },
        { actions: { click: { label: 'cos', popup_label: 'cos', text: 'cos(){Left}' }, long_click: { label: 'acos', popup_label: 'acos', text: 'acos(){Left}' } }, label: [{ text: 'cos' }], label_symbol: [{ text: 'acos' }] },
        { actions: { click: { label: 'tan', popup_label: 'tan', text: 'tan(){Left}' } }, label: [{ text: 'tan' }], label_symbol: [{ text: 'atan' }], popup: [{ label: 'atan', popup_label: 'atan', text: 'atan(){Left}' }, { label: 'atan2', popup_label: 'atan2', text: 'atan2(){Left}' }] },
        { actions: { click: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' } }, fonts: { key: F.size.calc } },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: { label: 'log', popup_label: 'log', text: 'log(){Left}' }, long_click: { label: 'logn', popup_label: 'logn', text: 'logn(){Left}' } }, label: [{ text: 'log' }], label_symbol: [{ text: 'logn' }] },
        { actions: { click: { label: 'exp', popup_label: 'exp', text: 'exp(){Left}' }, long_click: { label: 'expm1', popup_label: 'expm1', text: 'expm1(){Left}' } }, label: [{ text: 'exp' }], label_symbol: [{ text: 'expm1' }] },
        { actions: { click: { label: 'sqrt', popup_label: 'sqrt', text: 'sqrt(){Left}' }, long_click: { label: 'hypot', popup_label: 'hypot', text: 'hypot(){Left}' } }, label: [{ text: 'sqrt' }], label_symbol: [{ text: 'hypot' }] },
        { actions: { click: { label: 'erf', popup_label: 'erf', text: 'erf(){Left}' }, long_click: { label: 'erfc', popup_label: 'erfc', text: 'erfc(){Left}' } }, label: [{ text: 'erf' }], label_symbol: [{ text: 'erfc' }] },
        { actions: { click: '^', long_click: { label: 'pow', popup_label: 'pow', text: 'pow(){Left}' } }, label_symbol: [{ text: 'pow' }], offset: { text: { y: F.offset.calc_pow_text_y } } },
        { actions: { click: '/', long_click: { label: 'mod', popup_label: 'mod', text: 'mod(){Left}' } }, label_symbol: [{ text: 'mod' }] },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: '(', long_click: { label: 'ceil', popup_label: 'ceil', text: 'ceil(){Left}' } }, label_symbol: [{ text: 'ceil' }] },
        { actions: { click: ')', long_click: { label: 'floor', popup_label: 'floor', text: 'floor(){Left}' } }, label_symbol: [{ text: 'floor' }] },
        { actions: { click: '7' } },
        { actions: { click: '8' } },
        { actions: { click: '9' } },
        { actions: { click: '*', long_click: '×' } },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: { label: 'ic@arrow-left-bold', repeatable: true, send: 'Left' }, long_click: { label: 'd2r', popup_label: 'd2r', text: 'deg2rad(){Left}' } }, label_symbol: [{ text: 'd2r' }] },
        { actions: { click: { label: 'ic@arrow-right-bold', repeatable: true, send: 'Right' }, long_click: { label: 'r2d', popup_label: 'r2d', text: 'rad2deg(){Left}' } }, label_symbol: [{ text: 'r2d' }] },
        { actions: { click: '4' } },
        { actions: { click: '5' }, style: 'kp5' },
        { actions: { click: '6' } },
        { actions: { click: '-' } },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: '=' }, label_symbol: [{ text: '<<>>' }], popup: [{ label: 'shl', popup_label: 'shl', text: 'shl(){Left}' }, { label: 'shr', popup_label: 'shr', text: 'shr(){Left}' }] },
        { actions: { click: 'pi', long_click: 'exp(1)' }, label: [{ text: 'π' }], label_symbol: [{ text: 'e' }] },
        { actions: { click: '1' } },
        { actions: { click: '2' } },
        { actions: { click: '3' } },
        { actions: { click: '+' } },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
    {
      keys: [
        { spacer: true, width: F.width.calc_spacer },
        { actions: { click: { label: 'ic@keyboard', select: '.default', send: 'Eisu_toggle' } }, ascii_label: [{ text: '返回' }], label: [{ text: '返回' }], style: 'num' },
        { actions: { click: { label: '算式', sequence: [{ label: 'ic@arrow-collapse-right', send: 'End' }, 'space'] } }, ascii_label: [{ text: '算式' }], label: [{ text: '算式' }], style: 'func' },
        { actions: { click: ',' } },
        { actions: { click: '0' } },
        { actions: { click: '.' } },
        { actions: { click: { label: 'ic@keyboard-return', send: 'Return' } }, fonts: { key: F.size.calc } },
        { spacer: true, width: F.width.calc_spacer },
      ],
    },
  ],
}
