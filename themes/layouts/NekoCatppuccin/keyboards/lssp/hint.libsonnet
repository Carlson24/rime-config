// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  extends: '_base_lssp',
  rows: [
    Rows.composing_row,
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'a an ang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ai ei ao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'o ou ong' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'e en eng' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'er üan' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'ia ian iang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'i iai iao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'io iu iong' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ie in ing' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ü' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'ua uan uang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'uai ui' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'uo u' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: '∅ un ueng' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'üe ün' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
  ],
}
