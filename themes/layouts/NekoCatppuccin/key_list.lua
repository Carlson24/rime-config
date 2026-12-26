-- SPDX-License-Identifier: GPL-3.0-or-later
-- 工具栏、候选工具栏与候选长按菜单的预设按键列表

local A = require("actions")

return key_list {
  toolbar = {
    { id = "settings", name = "键盘设置", group = "常用", icon = "ic@cogs", action = A.KeyboardSettings },
    { id = "hide_keyboard", name = "隐藏键盘", group = "常用", icon = "ic@keyboard-close", action = A.HideKeyboard },
    { id = "voice_switch", name = "语音输入", group = "常用", icon = "ic@microphone", option_icons = { "ic@microphone", "ic@stop-circle" }, action = A.VoiceSwitch },
    { id = "liquid_history", name = "常用符号", group = "液态键盘", icon = "ic@symbol", action = A.LiquidHistory },
    { id = "liquid_emoji", name = "表情符号", group = "液态键盘", icon = "ic@cat", action = A.LiquidEmoji },
    { id = "window_clipboard", name = "剪贴板", group = "常用", icon = "ic@clipboard-list-outline", action = A.WindowClipboard },
    { id = "floating_switch", name = "悬浮键盘", group = "窗口", icon = "ic@dock-window", option_icons = { "ic@dock-window", "ic@keyboard-outline" }, action = A.FloatingSwitch },
    { id = "window_menu", name = "窗口菜单", group = "窗口", icon = "ic@tune-variant", action = A.WindowMenu },
    { id = "keyboard_editor", name = "键盘编辑", group = "编辑", icon = "ic@cursor-move", action = A.KeyboardEditor },
    { id = "undo", name = "撤销", group = "编辑", icon = "ic@rotate-left", action = A.Undo },
    { id = "redo", name = "重做", group = "编辑", icon = "ic@rotate-right", action = A.Redo },
    { id = "keyboard_default", name = "默认键盘", group = "键盘切换", icon = "ic@keyboard", action = A.KeyboardDefault },
    { id = "keyboard_number", name = "数字键盘", group = "键盘切换", icon = "ic@numeric", action = A.KeyboardNumber },
    { id = "keyboard_calculator", name = "计算器键盘", group = "键盘切换", icon = "ic@calculator-variant", action = A.KeyboardCalculator },
    { id = "schema_list", name = "方案列表", group = "方案与主题", icon = "ic@list-box-outline", action = A.SchemeList },
    { id = "theme_list", name = "主题列表", group = "方案与主题", icon = "ic@palette-swatch-outline", action = A.ThemeList },
    { id = "color_list", name = "配色列表", group = "方案与主题", icon = "ic@palette-outline", action = A.ColorList },
    { id = "ime_switch", name = "切换输入法", group = "系统", icon = "ic@web", action = A.IMESwitch },
    { id = "deploy", name = "重新部署", group = "系统", icon = "ic@archive-refresh-outline", action = A.Deploy },
    { id = "sync", name = "同步用户数据", group = "系统", icon = "ic@sync", action = A.Sync },
    { id = "restart", name = "重启输入法", group = "系统", icon = "ic@restart", action = A.Restart },
    { id = "open_logcat", name = "查看日志", group = "系统", icon = "ic@information-outline", action = A.OpenLogcat },
    { id = "select_all", name = "全选", group = "编辑", icon = "ic@select-all", action = A.SelectAll },
    { id = "cut", name = "剪切", group = "编辑", icon = "ic@content-cut", action = A.Cut },
    { id = "copy", name = "复制", group = "编辑", icon = "ic@content-copy", action = A.Copy },
    { id = "paste", name = "粘贴", group = "编辑", icon = "ic@content-paste", action = A.Paste }
  },
  candidate_bar = {
    { id = "cand_up", name = "上翻", icon = "ic@arrow-up-bold", action = A.Up, default = true },
    { id = "cand_down", name = "下翻", icon = "ic@arrow-down-bold", action = A.Down, default = true },
    { id = "cand_backspace", name = "退格", icon = "ic@backspace-outline", action = A.BackSpace, default = true },
    { id = "cand_commit", name = "提交预编辑", icon = "ic@keyboard-return", action = A.CommitPreedit, default = true }
  },
  candidate_popup = {
    { id = "pin", name = "置顶", label = "置顶", action = A.CandPin },
    { id = "unpin", name = "取消置顶", label = "取消置顶", action = A.CandPin },
    { id = "move_up", name = "前移该词", label = "前移该词", action = A.CandUp },
    { id = "move_down", name = "后移该词", label = "后移该词", action = A.CandDown },
    { id = "delete", name = "删除该词", label = "删除该词", action = A.CandDelete },
    { id = "cand_top", name = "置顶候选", label = "置顶候选", action = A.CandTop },
    { id = "cand_reset", name = "重置候选", label = "重置候选", action = A.CandReset },
    { id = "copy", name = "复制", label = "复制", action = A.Copy },
    { id = "select_all", name = "全选", label = "全选", action = A.SelectAll }
  }
}
