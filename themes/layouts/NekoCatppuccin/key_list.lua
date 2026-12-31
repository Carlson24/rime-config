-- SPDX-License-Identifier: GPL-3.0-or-later
-- 工具栏、候选工具栏与候选长按菜单的预设按键列表

local A = require("actions")

return key_list {
  toolbar = {
    ["编辑"] = {
      { id = "undo", name = "撤销", icon = "ic@rotate-left", action = A.Undo },
      { id = "redo", name = "重做", icon = "ic@rotate-right", action = A.Redo },
      { id = "keyboard_editor", name = "键盘编辑", icon = "ic@cursor-move", action = A.KeyboardEditor }
    },
    ["切换"] = {
      { id = "settings", name = "键盘设置", icon = "ic@cogs", action = A.KeyboardSettings },
      {
        id = "voice_switch",
        name = "语音输入",
        icon = "ic@microphone",
        option_icons = { "ic@microphone", "ic@stop-circle" },
        action = A.VoiceSwitch
      },
      { id = "liquid_history", name = "常用符号", icon = "ic@symbol", action = A.LiquidHistory },
      { id = "liquid_emoji", name = "表情符号", icon = "ic@cat", action = A.LiquidEmoji },
      {
        id = "window_clipboard",
        name = "剪贴板",
        icon = "ic@clipboard-list-outline",
        action = A.WindowClipboard
      },
      {
        id = "floating_switch",
        name = "悬浮键盘",
        icon = "ic@dock-window",
        option_icons = { "ic@dock-window", "ic@keyboard-outline" },
        action = A.FloatingSwitch
      },
      { id = "keyboard_default", name = "默认键盘", icon = "ic@keyboard", action = A.KeyboardDefault },
      { id = "keyboard_number", name = "数字键盘", icon = "ic@numeric", action = A.KeyboardNumber },
      {
        id = "keyboard_calculator",
        name = "计算器键盘",
        icon = "ic@calculator-variant",
        action = A.KeyboardCalculator
      }
    },
    ["功能"] = {
      { id = "schema_list", name = "方案列表", icon = "ic@list-box-outline", action = A.SchemeList },
      { id = "theme_list", name = "主题列表", icon = "ic@palette-swatch-outline", action = A.ThemeList },
      { id = "color_list", name = "配色列表", icon = "ic@palette-outline", action = A.ColorList },
      {
        id = "open_logcat",
        name = "查看日志",
        icon = "ic@information-outline",
        action = A.OpenLogcat
      },
      { id = "ime_switch", name = "切换输入法", icon = "ic@web", action = A.IMESwitch },
      { id = "hide_keyboard", name = "隐藏键盘", icon = "ic@keyboard-close", action = A.HideKeyboard },
      { id = "window_menu", name = "窗口菜单", icon = "ic@tune-variant", action = A.WindowMenu }
    }
  },
  candidate_bar = {
    ["默认"] = {
      {
        id = "cand_up",
        name = "上翻",
        icon = "ic@arrow-up-bold",
        action = A.Up,
        default = true
      },
      {
        id = "cand_down",
        name = "下翻",
        icon = "ic@arrow-down-bold",
        action = A.Down,
        default = true
      },
      {
        id = "cand_backspace",
        name = "退格",
        icon = "ic@backspace-outline",
        action = A.BackSpace,
        default = true
      },
      {
        id = "cand_commit",
        name = "提交预编辑",
        icon = "ic@keyboard-return",
        action = A.CommitPreedit,
        default = true
      }
    }
  },
  candidate_popup = {
    ["通用"] = {
      { id = "delete", name = "删除该词", label = "删除该词", action = A.CandDelete }
    },
    ["魔然"] = {
      { id = "pin", name = "置顶", label = "置顶", action = A.CandPin },
      { id = "unpin", name = "取消置顶", label = "取消置顶", action = A.CandPin },
      { id = "move_up", name = "前移该词", label = "前移该词", action = A.CandUp },
      { id = "move_down", name = "后移该词", label = "后移该词", action = A.CandDown }
    },
    ["万象"] = {
      { id = "cand_top", name = "置顶候选", label = "置顶候选", action = A.CandTop },
      { id = "cand_reset", name = "重置候选", label = "重置候选", action = A.CandReset },
      { id = "cand_left", name = "左移候选", label = "左移候选", action = A.CandLeft },
      { id = "cand_right", name = "右移候选", label = "右移候选", action = A.CandRight }
    }
  }
}
