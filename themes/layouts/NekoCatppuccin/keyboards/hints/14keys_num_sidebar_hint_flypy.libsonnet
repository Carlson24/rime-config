// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  extends: '_base_14keys_num_sidebar',
  name: '小鹤双拼·14键·数字行·侧栏',
  rows: [
    { keys: [null] + Rows.composing_row.keys },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'iu ei' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'e uan' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ue üe un' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'u i' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'o uo ie' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'a ong iong' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ai en' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'eng ang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'an uai ing' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'iang uang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        null,
        { hint: [{ color: 'blue', text: 'ou ia ua' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ao ui ü' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'in iao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ian' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
  ],
  sidebar_layout: 'keyboard_flypy',
}
