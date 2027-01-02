// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  extends: 'triple_pinyin_lssp',
  dynamic_original: 'wanlssp',
  name: '李氏三拼·3x5b1·动态键盘',
  rows: [
    null,
    {
      keys: [
        null,
        { dynamic: 'lssp_two_b1_bzy', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_pcy', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_msy', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_rf', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_zhz', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
      ],
    },
    {
      keys: [
        null,
        { dynamic: 'lssp_two_b1_d', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_t', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_n', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_l', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_chc', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
      ],
    },
    {
      keys: [
        null,
        { dynamic: 'lssp_two_b1_gj', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_kq', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_hx', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_wy', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
        { dynamic: 'lssp_two_b1_shs', offset: { hint: { y: F.offset.lssp_hint_y }, symbol: { y: F.offset.lssp_symbol_y } } },
      ],
    },
  ],
}
