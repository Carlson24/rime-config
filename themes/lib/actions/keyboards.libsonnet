// SPDX-License-Identifier: GPL-3.0-or-later
// 键盘切换与开关动作

local A = {
  FloatingSwitch: {
    toggle: "_floating_keyboard",
    send: "SWITCH_CHARSET",
    states: ["停靠模式", "悬浮模式"]
  },
  ModeSwitch: {
    toggle: "ascii_mode",
    send: "SWITCH_CHARSET",
    states: ["", ""]
  },
  OneHandSwitch: {
    toggle: "_one_hand_mode",
    send: "SWITCH_CHARSET",
    states: ["标准键盘", "单手键盘"]
  },
  VoiceSwitch: {
    toggle: "_voice_assist",
    send: "SWITCH_CHARSET",
    states: ["开始识别", "停止识别"]
  },
  HintSwitch: {
    toggle: "_hide_key_hint",
    send: "SWITCH_CHARSET",
    states: ["显示助记", "隐藏助记"]
  },
  KeyboardDefault: {
    label: "ic@keyboard",
    send: "Eisu_toggle",
    select: ".default"
  },
  KeyboardPrior: {
    label: "ic@page-previous",
    send: "Eisu_toggle",
    select: ".prior"
  },
  KeyboardNext: {
    label: "ic@page-next",
    send: "Eisu_toggle",
    select: ".next"
  },
  KeyboardCalculator: {
    label: "ic@calculator-variant",
    send: "Eisu_toggle",
    select: "calculator"
  },
  KeyboardEditor: {
    label: "ic@square-edit-outline",
    send: "Eisu_toggle",
    select: "editor"
  },
  KeyboardNumber: {
    label: "ic@numeric",
    send: "Eisu_toggle",
    select: "number"
  },
  KeyboardSettings: {
    label: "ic@cogs",
    send: "Eisu_toggle",
    select: "settings"
  },
  Keyboard45Eng: {
    label: "",
    send: "Eisu_toggle",
    select: "english"
  },
  KeyboardT9Number: {
    label: "ic@numeric",
    send: "Eisu_toggle",
    select: "t9_number"
  },
  Keyboard7columns: {
    label: "",
    send: "Eisu_toggle",
    select: "wanflypy_26keys"
  },
  Keyboard17keys: {
    label: "",
    send: "Eisu_toggle",
    select: "wanxiang_l17keys"
  },
  Keyboardl17keys: A.Keyboard17keys
};

A
