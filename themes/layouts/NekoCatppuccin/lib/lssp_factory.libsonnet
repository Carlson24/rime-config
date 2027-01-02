// SPDX-License-Identifier: GPL-3.0-or-later
// LSSP 动态键盘裁剪补丁：通过布局包的 extends 继承 wanlssp，仅输出差异字段。
// 具体内容由 App 的 LayoutPackageLoader 展开为完整键盘。

local DATA = import 'layouts/NekoCatppuccin/data/lssp.libsonnet';
local F = import 'lib/layout_metrics.libsonnet';

local DEFAULT_ROWS = [
  ['default_aanang', 'default_aieiao', 'default_oouong', 'default_eeneng', 'default_ervan'],
  ['default_iaianiang', 'default_iaiiiao', 'default_ioiuiong', 'default_ieining', 'default_v'],
  ['default_uauanuang', 'default_uaiui', 'default_uou', 'default_unueng', 'default_vevn'],
];

local templateKey(fontSize, dynamic, text) = {
  fonts: { key: fontSize },
  label: [{ text: text }],
  dynamic: dynamic,
};

local buildSecondRow(cells) = {
  keys: [null] + [
    if cell == false then
      { label: [{ color: 'overlay1' }] }
    else
      {
        dynamic: 'lssp_three_b1_' + cell.d,
        label: [{ text: cell.t }],
      }
    for cell in cells
  ],
};

local buildThirdRow(cells) = {
  keys: [null] + [
    if cell == false then
      { label: [{ color: 'overlay1' }] }
    else
      { label: [{ text: cell }] }
    for cell in cells
  ],
};

{
  templates: {
    _lssp_second_template: {
      extends: 'wanlssp',
      rows: [
        null,
        { keys: [null] + [templateKey(F.size.lssp_template, 'lssp_three_b1_' + k, '∅') for k in DEFAULT_ROWS[0]] },
        { keys: [null] + [templateKey(F.size.lssp_template, 'lssp_three_b1_' + k, '∅') for k in DEFAULT_ROWS[1]] },
        { keys: [null] + [templateKey(F.size.lssp_template, 'lssp_three_b1_' + k, '∅') for k in DEFAULT_ROWS[2]] },
        null,
      ],
    },
    _lssp_third_template: {
      extends: 'wanlssp',
      rows: [
        null,
        { keys: [null] + [templateKey(F.size.lssp_original, '.original', '∅') for _ in DEFAULT_ROWS[0]] },
        { keys: [null] + [templateKey(F.size.lssp_original, '.original', '∅') for _ in DEFAULT_ROWS[0]] },
        { keys: [null] + [templateKey(F.size.lssp_original, '.original', '∅') for _ in DEFAULT_ROWS[0]] },
        null,
      ],
    },
  },

  keyboards: {
    ['lssp_two_b1_' + key]: {
      extends: '_lssp_second_template',
      name: '李氏三拼·3x5b1动态第二码' + key,
      rows: [
        null,
        buildSecondRow(DATA.SECOND_CODE_DATA[key][0]),
        buildSecondRow(DATA.SECOND_CODE_DATA[key][1]),
        buildSecondRow(DATA.SECOND_CODE_DATA[key][2]),
        null,
      ],
    }
    for key in std.objectFields(DATA.SECOND_CODE_DATA)
  } + {
    ['lssp_three_b1_' + key]: {
      extends: '_lssp_third_template',
      name: '李氏三拼·3x5b1动态第三码' + key,
      rows: [
        null,
        buildThirdRow(DATA.TONE_DATA[key][0]),
        buildThirdRow(DATA.TONE_DATA[key][1]),
        buildThirdRow(DATA.TONE_DATA[key][2]),
        null,
      ],
    }
    for key in std.objectFields(DATA.TONE_DATA)
  },
}
