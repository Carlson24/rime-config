// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  extends: '_base_17keys_num',
  rows: [
    Rows.composing_row,
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'a ia ua' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'en in' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ang iao' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ao iong' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'uai uan' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ie uo' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'ai ue' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'u' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'eng ing' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'e' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'i' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'an' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ color: 'blue', text: 'iang ui' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ian uang' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'ei un' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'iu ou' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
        { hint: [{ color: 'blue', text: 'er ong' }], offset: { hint: { y: F.offset.auxhint_hint_y } } },
      ],
    },
  ],
}
