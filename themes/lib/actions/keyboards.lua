-- SPDX-License-Identifier: GPL-3.0-or-later
-- 键盘切换与开关动作

local A = {}

A.FloatingSwitch = action {
  toggle = "_floating_keyboard",
  send = "SWITCH_CHARSET",
  states = { "停靠模式", "悬浮模式" }
}
A.ModeSwitch = action {
  toggle = "ascii_mode",
  send = "SWITCH_CHARSET",
  states = { "\u{F830}", "\u{F831}" }
}
A.OneHandSwitch = action {
  toggle = "_one_hand_mode",
  send = "SWITCH_CHARSET",
  states = { "标准键盘", "单手键盘" }
}
A.VoiceSwitch = action {
  toggle = "_voice_assist",
  send = "SWITCH_CHARSET",
  states = { "开始识别", "停止识别" }
}
A.HintSwitch = action {
  toggle = "_hide_key_hint",
  send = "SWITCH_CHARSET",
  states = { "显示助记", "隐藏助记" }
}

A.KeyboardDefault = action { label = "ic@keyboard", send = "Eisu_toggle", select = ".default" }
A.KeyboardPrior = action { label = "ic@page-previous", send = "Eisu_toggle", select = ".prior" }
A.KeyboardNext = action { label = "ic@page-next", send = "Eisu_toggle", select = ".next" }
A.KeyboardCalculator = action { label = "ic@calculator-variant", send = "Eisu_toggle", select = "calculator" }
A.KeyboardEditor = action { label = "ic@square-edit-outline", send = "Eisu_toggle", select = "editor" }
A.KeyboardNumber = action { label = "ic@numeric", send = "Eisu_toggle", select = "number" }
A.KeyboardSettings = action { label = "ic@cogs", send = "Eisu_toggle", select = "settings" }
A.Keyboard45Eng = action { label = "\u{F840}", send = "Eisu_toggle", select = "english" }
A.KeyboardT9Number = action { label = "ic@numeric", send = "Eisu_toggle", select = "t9_number" }
A.Keyboard7columns = action { label = "\u{F842}", send = "Eisu_toggle", select = "wanflypy_26keys" }
A.Keyboard17keys = action { label = "\u{F845}", send = "Eisu_toggle", select = "wanxiang_l17keys" }
A.Keyboardl17keys = A.Keyboard17keys

return A
