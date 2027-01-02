// SPDX-License-Identifier: GPL-3.0-or-later
// 基础按键动作：修饰键、方向键、编辑命令与系统按键

local A = {
  Escape: { label: 'ic@keyboard-esc', send: 'Escape' },
  Home: { label: 'ic@arrow-collapse-left', send: 'Home' },
  End: { label: 'ic@arrow-collapse-right', send: 'End' },
  Page_Up: { label: 'ic@page-first', send: 'Page_Up' },
  Page_Down: { label: 'ic@page-last', send: 'Page_Down' },
  Delete: { label: 'ic@delete-forever', send: 'Delete' },
  BackSpace: { label: 'ic@backspace-outline', repeatable: true, send: 'BackSpace' },
  Tab: { label: 'ic@keyboard-tab', repeatable: true, send: 'Tab' },
  Enter: { label: 'ic@keyboard-return', send: 'Return' },
  Space: { label: 'ic@keyboard-space', send: 'space' },
  Shift: { label: 'ic@apple-keyboard-shift', functional: true, send: 'Shift_L', shift_lock: 'long' },
  CapsLock: { label: 'ic@apple-keyboard-caps', functional: true, send: 'Shift_L', shift_lock: 'click' },
  Ctrl: { label: 'ic@apple-keyboard-command', send: 'Control_L' },
  Alt: { label: 'ic@apple-keyboard-option', send: 'Alt_L' },
  Down: { label: 'ic@arrow-down-bold', repeatable: true, send: 'Down' },
  Left: { label: 'ic@arrow-left-bold', repeatable: true, send: 'Left' },
  Right: { label: 'ic@arrow-right-bold', repeatable: true, send: 'Right' },
  Up: { label: 'ic@arrow-up-bold', repeatable: true, send: 'Up' },
  AltLeft: { label: 'ic@arrow-left-bold-outline', repeatable: true, send: 'Left' },
  AltRight: { label: 'ic@arrow-right-bold-outline', repeatable: true, send: 'Right' },
  Clear: { label: 'ic@close-octagon-outline', send: 'Escape' },
  VoiceAssist: { label: 'ic@microphone', send: 'VOICE_ASSIST' },
  HideKeyboard: { label: 'ic@keyboard-close', send: 'BACK' },
  SlideCursor: { slide_cursor: true },
  SelectAll: { label: 'ic@select-all', send: 'Control+a' },
  Cut: { label: 'ic@content-cut', send: 'Control+x' },
  Copy: { label: 'ic@content-copy', send: 'Control+c' },
  Paste: { label: 'ic@content-paste', send: 'Control+v' },
  Undo: { label: 'ic@rotate-left', send: 'Control+z' },
  Redo: { label: 'ic@rotate-right', send: 'Control+y' },
};

A
