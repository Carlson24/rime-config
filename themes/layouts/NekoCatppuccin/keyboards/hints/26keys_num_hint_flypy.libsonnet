// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';
local Rows = import 'lib/rows.libsonnet';

{
  extends: '_base_26keys_num',
  label_transform: 'UPPERCASE',
  name: '小鹤音形·26键·数字行',
  rows: [
    Rows.composing_row,
    {
      keys: [
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'rosewater', text: ['', '\n'] }, { align: 'justify', color: ['overlay2', 'overlay2', 'overlay0'], text: ['犭', '求', '丘\n'] }, { color: 'blue', text: 'iu' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['亠', '文\n'] }, { align: 'justify', color: 'overlay2', text: ['夂', '攵\n'] }, { color: 'blue', text: 'ei' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'rosewater', text: ['彐', '山\n'] }, { align: 'justify', color: 'overlay2', text: ['', '阝', '卩\n'] }, { align: 'justify', bold: [true, false], color: ['red', 'blue'], text: ['', 'e'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '亻\n' }, { color: 'overlay0', text: '刃\n' }, { color: 'blue', text: '[uü]an' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '田\n' }, { color: 'overlay0', text: '土\n' }, { color: 'blue', text: '[uü]e' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['𧘇', '讠\n'] }, { align: 'justify', color: 'overlay2', text: ['⺷', '⺶', '羊\n'] }, { color: 'blue', text: '[uü]n' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['饣', '龵\n'] }, { align: 'justify', color: 'overlay2', text: ['𠂇', '氺', '石\n'] }, { align: 'justify', bold: [true, false], color: ['red', 'blue'], text: ['ŝ', 'u'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '虫\n' }, { align: 'justify', color: 'overlay2', text: ['彳', '亍\n'] }, { align: 'justify', bold: [true, false], color: ['red', 'blue'], text: ['ĉ', 'i'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'teal', text: '日\n' }, { align: 'justify', color: 'overlay2', text: ['月', '目\n'] }, { align: 'justify', bold: [true, false, false], color: ['red', 'blue'], text: ['', 'u?o'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'lavender', text: '丿\n' }, { align: 'justify', color: 'rosewater', text: ['礻', '衤\n'] }, { color: 'blue', text: 'ie' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
      ],
    },
    {
      keys: [
        null,
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'lavender', text: '一\n' }, { align: 'justify', color: ['rosewater', 'overlay0'], text: ['鱼', '凹\n'] }, { align: 'justify', bold: [true, false, false], color: ['red', 'blue', 'blue'], text: ['', 'a', 'er'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['纟', '厶\n'] }, { align: 'justify', color: 'overlay2', text: ['龴', '罒\n'] }, { color: 'blue', text: 'i?ong' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: ['lavender', 'overlay2'], text: ['丶', '⺈\n'] }, { align: 'justify', color: 'overlay2', text: ['冫', '氵', '刂\n'] }, { color: 'blue', text: 'i?ai' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['', '\n'] }, { align: 'justify', color: 'overlay2', text: ['龶', '扌', '缶\n'] }, { color: 'blue', text: 'en' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['', '艮\n'] }, { align: 'justify', color: 'overlay2', text: ['鬼', '革', '骨\n'] }, { color: 'blue', text: 'eng' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'overlay2', text: ['灬', '虍\n'] }, { align: 'justify', color: 'overlay2', text: ['', '黑\n'] }, { color: 'blue', text: 'ang' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '龹\n' }, { align: 'justify', color: 'overlay2', text: ['钅', '金\n'] }, { color: 'blue', text: 'an' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: 'teal', text: ['匚', '冂\n'] }, { align: 'justify', color: ['teal', 'teal', 'overlay2'], text: ['凵', '囗', '㠯\n'] }, { color: 'blue', text: 'uai ing' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: ['lavender', 'overlay2'], text: ['丨', '耂\n'] }, { align: 'justify', color: 'overlay2', text: ['立', '龙\n'] }, { color: 'blue', text: '[iu]ang' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
      ],
    },
    {
      keys: [
        null,
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'teal', text: '廴\n' }, { align: 'justify', color: ['teal', 'overlay2'], text: ['辶', '⻊\n'] }, { color: 'blue', text: 'ou' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: ['rosewater', 'overlay2'], text: ['乂', '忄\n'] }, { align: 'justify', color: 'overlay2', text: ['⺍', '⺌', '⺗\n'] }, { color: 'blue', text: '[iu]a' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '艹\n' }, { color: 'overlay2', text: '廾\n' }, { color: 'blue', text: 'ao' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'lavender', text: '乛\n' }, { align: 'justify', color: 'overlay2', text: ['⺮', '豸\n'] }, { align: 'justify', bold: [true, false, false], color: ['red', 'blue', 'blue'], text: ['ẑ', 'ui', 'ü'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ align: 'justify', color: ['rosewater', 'overlay2', 'overlay2'], text: ['勹', '冖', '宀\n'] }, { align: 'justify', color: 'overlay2', text: ['丷', '', '疒\n'] }, { color: 'blue', text: 'in' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'lavender', text: '乀\n' }, { align: 'justify', color: 'overlay2', text: ['⺧', '牜\n'] }, { color: 'blue', text: 'iao' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
        { fonts: { key: F.size.auxhint }, hint: [{ color: 'overlay2', text: '朩\n' }, { color: 'overlay0', text: '木\n' }, { color: 'blue', text: 'ian' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { x: F.offset.auxhint_text_x, y: F.offset.auxhint_text_y } } },
      ],
    },
  ],
}
