// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  extends: '_base_18keys_num',
  name: '小鹤双拼·18键·数字行',
  rows: [
    Rows.composing_row,
    {
      keys: [
        { hint: [{ color: 'blue', text: 'iu' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ei e' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'uan ue üe' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'un' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'u' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'i o uo' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ie' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'a' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: '(i)ong ai' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'en eng' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'an uai ing' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'iang uang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'ou' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ia ua ao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ui ü' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'in iao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ian' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
  ],
}
