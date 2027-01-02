// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  extends: '_base_26keys_7x4',
  label_transform: 'UPPERCASE',
  name: '小鹤音形·26键·7x4',
  rows: [
    {
      keys: [
        { hint: [{ align: 'justify', color: 'rosewater', text: [' ', '', '\n'] }, { align: 'justify', color: ['overlay2', 'overlay2', 'overlay0'], text: ['犭', '求', '丘\n'] }, { color: 'blue', text: 'iu' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '亠', '文\n'] }, { align: 'justify', color: 'overlay2', text: [' ', '夂', '攵\n'] }, { align: 'justify', color: ['key_text_color', 'blue'], text: ['1', 'ei'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'rosewater', text: [' ', '彐', '山\n'] }, { align: 'justify', color: 'overlay2', text: ['', '阝', '卩\n'] }, { align: 'justify', bold: [false, true, false], color: ['key_text_color', 'red', 'blue'], text: ['2', '', 'e'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '田\n' }, { color: 'overlay0', text: '土\n' }, { align: 'justify', color: ['key_text_color', 'blue', 'blue'], text: ['3', 'ue', 'üe'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '虫\n' }, { align: 'justify', color: 'overlay2', text: ['彳', '亍\n'] }, { align: 'justify', bold: [false, true, false], color: ['key_text_color', 'red', 'blue'], text: ['4', 'ĉ', 'i'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'teal', text: '日\n' }, { align: 'justify', color: 'overlay2', text: ['月', '目\n'] }, { align: 'justify', bold: [false, true, false, false], color: ['key_text_color', 'red', 'blue', 'blue'], text: ['5', '', 'o', 'uo'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'lavender', text: '丿\n' }, { align: 'justify', color: 'rosewater', text: ['礻', '衤\n'] }, { color: 'blue', text: 'ie' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
      ],
    },
    {
      keys: [
        { hint: [{ color: 'lavender', text: '一\n' }, { align: 'justify', color: ['rosewater', 'overlay0'], text: ['鱼', '凹\n'] }, { align: 'justify', bold: [true, false, false], color: ['red', 'blue', 'blue'], text: ['', 'a', 'er'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '纟', '厶\n'] }, { align: 'justify', color: 'overlay2', text: [' ', '龴', '罒\n'] }, { color: 'key_text_color', text: '6' }, { color: 'blue', text: ' ong iong' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '亻\n' }, { color: 'overlay0', text: '刃\n' }, { color: 'key_text_color', text: '7' }, { color: 'blue', text: '  uan üan' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '𧘇', '讠\n'] }, { align: 'justify', color: 'overlay2', text: ['⺷', '⺶', '羊\n'] }, { align: 'justify', color: ['key_text_color', 'blue', 'blue'], text: ['8', 'un', 'ün'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '饣', '龵\n'] }, { align: 'justify', color: 'overlay2', text: ['𠂇', '氺', '石\n'] }, { align: 'justify', bold: [false, true, false], color: ['key_text_color', 'red', 'blue'], text: ['9', 'ŝ', 'u'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'teal', text: [' ', '匚', '冂\n'] }, { align: 'justify', color: ['teal', 'teal', 'overlay2'], text: ['凵', '囗', '㠯\n'] }, { color: 'key_text_color', text: '0' }, { color: 'blue', text: '  uai ing' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: ['overlay2', 'lavender', 'overlay2'], text: [' ', '丨', '耂\n'] }, { align: 'justify', color: 'overlay2', text: [' ', '立', '龙\n'] }, { align: 'justify', color: 'blue', text: ['iang', 'uang'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
      ],
    },
    {
      keys: [
        { hint: [{ color: 'teal', text: '廴\n' }, { align: 'justify', color: ['teal', 'overlay2'], text: ['辶', '⻊\n'] }, { color: 'blue', text: 'ou' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: ['overlay2', 'lavender', 'overlay2'], text: [' ', '丶', '⺈\n'] }, { align: 'justify', color: 'overlay2', text: ['冫', '氵', '刂\n'] }, { align: 'justify', color: 'blue', text: ['ai', 'iai'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '', '\n'] }, { align: 'justify', color: 'overlay2', text: ['龶', '扌', '缶\n'] }, { color: 'blue', text: 'en' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '', '艮\n'] }, { align: 'justify', color: 'overlay2', text: ['鬼', '革', '骨\n'] }, { color: 'blue', text: 'eng' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: 'overlay2', text: [' ', '灬', '虍\n'] }, { align: 'justify', color: 'overlay2', text: [' ', '', '黑\n'] }, { color: 'blue', text: 'ang' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '龹\n' }, { align: 'justify', color: 'overlay2', text: ['钅', '金\n'] }, { color: 'blue', text: 'an' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '朩\n' }, { color: 'overlay0', text: '木\n' }, { color: 'blue', text: 'ian' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
      ],
    },
    {
      keys: [
        null,
        { hint: [{ align: 'justify', color: ['overlay2', 'rosewater', 'overlay2'], text: [' ', '乂', '忄\n'] }, { align: 'justify', color: 'overlay2', text: ['⺍', '⺌', '⺗\n'] }, { align: 'justify', color: 'blue', text: ['ia', 'ua'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'overlay2', text: '艹\n' }, { color: 'overlay2', text: '廾\n' }, { color: 'blue', text: 'ao' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'lavender', text: '乛\n' }, { align: 'justify', color: 'overlay2', text: ['⺮', '豸\n'] }, { align: 'justify', bold: [true, false, false], color: ['red', 'blue', 'blue'], text: ['ẑ', 'ui', 'ü'] }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ align: 'justify', color: ['overlay2', 'rosewater', 'overlay2'], text: [' ', '勹', '冖\n'] }, { align: 'justify', color: 'overlay2', text: ['宀', '丷', '', '疒\n'] }, { color: 'blue', text: 'in' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } } },
        { hint: [{ color: 'lavender', text: '乀\n' }, { align: 'justify', color: 'overlay2', text: ['⺧', '牜\n'] }, { color: 'blue', text: 'iao' }], label: [{ align: 'left', valign: 'top' }], offset: { hint: { y: F.offset.auxhint_hint_y }, text: { y: F.offset.auxhint_text_y } }, popup: [{ option: 'https://flypy.cc/ix/?q=%1$s' }] },
      ],
    },
  ],
}
