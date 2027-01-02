// SPDX-License-Identifier: GPL-3.0-or-later
{
  extends: '_base_t9',
  key_xlit: 'abcdefghijklmnopqrstuvwxyz>aaadddgggjjjmmmpppptttwwww',
  name: 'T9·26',
  rows: [
    {
      keys: [
        null,
        { actions: { click: "'" } },
        { actions: { click: 'a' } },
        { actions: { click: 'd' } },
      ],
    },
    {
      keys: [
        null,
        { actions: { click: 'g' } },
        { actions: { click: 'j' } },
        { actions: { click: 'm' } },
      ],
    },
    {
      keys: [
        null,
        { actions: { click: 'p' } },
        { actions: { click: 't' } },
        { actions: { click: 'w' } },
      ],
    },
  ],
  sidebar_layout: {
    segment_alias: false,
  },
}
