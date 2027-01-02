// SPDX-License-Identifier: GPL-3.0-or-later
{
  extends: '_base_26keys_num',
  ascii_mode: true,
  name: '英文',
  rows: [
    null,
    null,
    null,
    null,
    {
      keys: [
        null,
        null,
        null,
        null,
        null,
        {
          actions: {
            click: {
              label: 'ic@keyboard',
              select: '.default',
              send: 'Eisu_toggle',
            },
          },
        },
      ],
    },
  ],
}
