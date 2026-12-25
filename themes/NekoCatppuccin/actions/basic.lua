-- SPDX-License-Identifier: GPL-3.0-or-later
-- 基础按键动作：输入、方向、修饰键与常用编辑命令

return function(M)
  M.Escape = action { label = "ic@keyboard-esc", send = "Escape" }
  M.Home = action { label = "ic@arrow-collapse-left", send = "Home" }
  M.End = action { label = "ic@arrow-collapse-right", send = "End" }
  M.Page_Up = action { label = "ic@page-first", send = "Page_Up" }
  M.Page_Down = action { label = "ic@page-last", send = "Page_Down" }
  M.Delete = action { label = "ic@delete-forever", send = "Delete" }
  M.BackSpace = action { label = "ic@backspace-outline", repeatable = true, send = "BackSpace" }
  M.Tab = action { label = "ic@keyboard-tab", repeatable = true, send = "Tab" }
  M.Enter = action { label = "ic@keyboard-return", send = "Return" }
  M.Shift = action { label = "ic@apple-keyboard-shift", functional = true, send = "Shift_L", shift_lock = "long" }
  M.CapsLock = action { label = "ic@apple-keyboard-caps", functional = true, send = "Shift_L", shift_lock = "click" }
  M.Ctrl = action { label = "ic@apple-keyboard-command", send = "Control_L" }
  M.Alt = action { label = "ic@apple-keyboard-option", send = "Alt_L" }
  M.Space = action { label = "ic@keyboard-space", send = "space" }
  M.Down = action { label = "ic@arrow-down-bold", repeatable = true, send = "Down" }
  M.Left = action { label = "ic@arrow-left-bold", repeatable = true, send = "Left" }
  M.Right = action { label = "ic@arrow-right-bold", repeatable = true, send = "Right" }
  M.Up = action { label = "ic@arrow-up-bold", repeatable = true, send = "Up" }
  M.Clear = action { label = "ic@close-octagon-outline", send = "Escape" }
  M.VoiceAssist = action { label = "ic@microphone", send = "VOICE_ASSIST" }
  M.HideKeyboard = action { label = "ic@keyboard-close", send = "BACK" }
  M.SlideCursor = action { slide_cursor = true }
  M.AltLeft = action { label = "ic@arrow-left-bold-outline", repeatable = true, send = "Up" }
  M.AltRight = action { label = "ic@arrow-right-bold-outline", repeatable = true, send = "Down" }
  M.SelectAll = action { label = "ic@select-all", send = "Control+a" }
  M.Cut = action { label = "ic@content-cut", send = "Control+x" }
  M.Copy = action { label = "ic@content-copy", send = "Control+c" }
  M.Paste = action { label = "ic@content-paste", send = "Control+v" }
  M.Undo = action { label = "ic@rotate-left", send = "Control+z" }
  M.Redo = action { label = "ic@rotate-right", send = "Control+y" }
end
