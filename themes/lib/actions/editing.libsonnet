// SPDX-License-Identifier: GPL-3.0-or-later
// 编辑、候选词操作、标点序列与状态清理动作

local Basic = import 'lib/actions/basic.libsonnet';
local A = {
  SidebarClear: { label: 'ic@close-octagon-outline', command: 'sidebar_clear' },
  DynamicClear: { label: 'ic@close-octagon-outline', command: 'dynamic_clear' },
  ReverseLookup: { label: 'ic@magnify', text: '`' },
  AddDict: { label: 'ic@pen-plus', text: '``' },
  CommitPreedit: { label: 'ic@marker', send: 'Control+Return' },
  VariantReplace: { label: 'ic@swap-vertical-circle-outline', send: 'Shift+v' },
  CandDelete: { label: 'ic@delete-forever', send: 'Control+Delete' },
  CandLeft: { label: 'ic@pan-left', send: 'Control+j' },
  CandRight: { label: 'ic@pan-right', send: 'Control+k' },
  CandReset: { label: 'ic@lock-reset', send: 'Control+l' },
  CandTop: { label: 'ic@pin', send: 'Control+p' },
  CandPin: { label: 'ic@pin', send: 'Control+t' },
  CandUp: { label: 'ic@pan-up', send: 'Control+equal' },
  CandDown: { label: 'ic@pan-down', send: 'Control+plus' },
  Semicolon: { label: 'ic@numeric-2-box-outline', send: ';' },
  Slash: { label: '/', commit: '/' },
  Period: { label: '.', commit: '.' },
  Colon: { label: ':', commit: ':' },
  ParenCommit: { commit: '()' },
  Paren: { label: '( )', sequence: [A.ParenCommit, Basic.Left] },
  BracketCommit: { commit: '[]' },
  Bracket: { label: '[ ]', sequence: [A.BracketCommit, Basic.Left] },
  Formula: { label: '算式', sequence: [Basic.End, 'space'] },
};

A
