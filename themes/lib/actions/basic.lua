-- SPDX-License-Identifier: GPL-3.0-or-later
-- 基础按键动作：修饰键、方向键、编辑命令与系统按键

local A = {}

A.Escape = action { label = "ic@keyboard-esc", send = "Escape" }
A.Home = action { label = "ic@arrow-collapse-left", send = "Home" }
A.End = action { label = "ic@arrow-collapse-right", send = "End" }
A.Page_Up = action { label = "ic@page-first", send = "Page_Up" }
A.Page_Down = action { label = "ic@page-last", send = "Page_Down" }
A.Delete = action { label = "ic@delete-forever", send = "Delete" }
A.BackSpace = action { label = "ic@backspace-outline", repeatable = true, send = "BackSpace" }
A.Tab = action { label = "ic@keyboard-tab", repeatable = true, send = "Tab" }
A.Enter = action { label = "ic@keyboard-return", send = "Return" }
A.Space = action { label = "ic@keyboard-space", send = "space" }

A.Shift = action { label = "ic@apple-keyboard-shift", functional = true, send = "Shift_L", shift_lock = "long" }
A.CapsLock = action { label = "ic@apple-keyboard-caps", functional = true, send = "Shift_L", shift_lock = "click" }
A.Ctrl = action { label = "ic@apple-keyboard-command", send = "Control_L" }
A.Alt = action { label = "ic@apple-keyboard-option", send = "Alt_L" }

A.Down = action { label = "ic@arrow-down-bold", repeatable = true, send = "Down" }
A.Left = action { label = "ic@arrow-left-bold", repeatable = true, send = "Left" }
A.Right = action { label = "ic@arrow-right-bold", repeatable = true, send = "Right" }
A.Up = action { label = "ic@arrow-up-bold", repeatable = true, send = "Up" }
A.AltLeft = action { label = "ic@arrow-left-bold-outline", repeatable = true, send = "Left" }
A.AltRight = action { label = "ic@arrow-right-bold-outline", repeatable = true, send = "Right" }

A.Clear = action { label = "ic@close-octagon-outline", send = "Escape" }
A.VoiceAssist = action { label = "ic@microphone", send = "VOICE_ASSIST" }
A.HideKeyboard = action { label = "ic@keyboard-close", send = "BACK" }
A.SlideCursor = action { slide_cursor = true }

A.SelectAll = action { label = "ic@select-all", send = "Control+a" }
A.Cut = action { label = "ic@content-cut", send = "Control+x" }
A.Copy = action { label = "ic@content-copy", send = "Control+c" }
A.Paste = action { label = "ic@content-paste", send = "Control+v" }
A.Undo = action { label = "ic@rotate-left", send = "Control+z" }
A.Redo = action { label = "ic@rotate-right", send = "Control+y" }

return A
