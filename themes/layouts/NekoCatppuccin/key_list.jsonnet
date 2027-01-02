// SPDX-License-Identifier: GPL-3.0-or-later
// 工具栏、候选工具栏与候选长按菜单的预设按键列表

local A = import "lib/actions.libsonnet";

{
  toolbar: [
    {
      id: "settings",
      name: "键盘设置",
      icon: "ic@cogs",
      action: A.KeyboardSettings,
      group: "切换"
    },
    {
      id: "voice_switch",
      name: "语音输入",
      icon: "ic@microphone",
      option_icons: ["ic@microphone", "ic@stop-circle"],
      action: A.VoiceSwitch,
      group: "切换"
    },
    {
      id: "liquid_history",
      name: "常用符号",
      icon: "ic@symbol",
      action: A.LiquidHistory,
      group: "切换"
    },
    {
      id: "liquid_emoji",
      name: "表情符号",
      icon: "ic@cat",
      action: A.LiquidEmoji,
      group: "切换"
    },
    {
      id: "window_clipboard",
      name: "剪贴板",
      icon: "ic@clipboard-list-outline",
      action: A.WindowClipboard,
      group: "切换"
    },
    {
      id: "floating_switch",
      name: "悬浮键盘",
      icon: "ic@dock-window",
      option_icons: ["ic@dock-window", "ic@keyboard-outline"],
      action: A.FloatingSwitch,
      group: "切换"
    },
    {
      id: "keyboard_default",
      name: "默认键盘",
      icon: "ic@keyboard",
      action: A.KeyboardDefault,
      group: "切换"
    },
    {
      id: "keyboard_number",
      name: "数字键盘",
      icon: "ic@numeric",
      action: A.KeyboardNumber,
      group: "切换"
    },
    {
      id: "keyboard_calculator",
      name: "计算器键盘",
      icon: "ic@calculator-variant",
      action: A.KeyboardCalculator,
      group: "切换"
    },
    {
      id: "schema_list",
      name: "方案列表",
      icon: "ic@list-box-outline",
      action: A.SchemeList,
      group: "功能"
    },
    {
      id: "theme_list",
      name: "主题列表",
      icon: "ic@palette-swatch-outline",
      action: A.ThemeList,
      group: "功能"
    },
    {
      id: "color_list",
      name: "配色列表",
      icon: "ic@palette-outline",
      action: A.ColorList,
      group: "功能"
    },
    {
      id: "open_logcat",
      name: "查看日志",
      icon: "ic@information-outline",
      action: A.OpenLogcat,
      group: "功能"
    },
    {
      id: "ime_switch",
      name: "切换输入法",
      icon: "ic@web",
      action: A.IMESwitch,
      group: "功能"
    },
    {
      id: "hide_keyboard",
      name: "隐藏键盘",
      icon: "ic@keyboard-close",
      action: A.HideKeyboard,
      group: "功能"
    },
    {
      id: "window_menu",
      name: "窗口菜单",
      icon: "ic@tune-variant",
      action: A.WindowMenu,
      group: "功能"
    },
    {
      id: "undo",
      name: "撤销",
      icon: "ic@rotate-left",
      action: A.Undo,
      group: "编辑"
    },
    {
      id: "redo",
      name: "重做",
      icon: "ic@rotate-right",
      action: A.Redo,
      group: "编辑"
    },
    {
      id: "keyboard_editor",
      name: "键盘编辑",
      icon: "ic@cursor-move",
      action: A.KeyboardEditor,
      group: "编辑"
    }
  ],
  candidate_bar: [
    {
      id: "cand_up",
      name: "上翻",
      icon: "ic@arrow-up-bold",
      action: A.Up,
      default: true,
      group: "默认"
    },
    {
      id: "cand_down",
      name: "下翻",
      icon: "ic@arrow-down-bold",
      action: A.Down,
      default: true,
      group: "默认"
    },
    {
      id: "cand_backspace",
      name: "退格",
      icon: "ic@backspace-outline",
      action: A.BackSpace,
      default: true,
      group: "默认"
    },
    {
      id: "cand_commit",
      name: "提交预编辑",
      icon: "ic@keyboard-return",
      action: A.CommitPreedit,
      default: true,
      group: "默认"
    }
  ],
  candidate_popup: [
    {
      id: "cand_top",
      name: "置顶候选",
      label: "置顶候选",
      action: A.CandTop,
      group: "万象"
    },
    {
      id: "cand_reset",
      name: "重置候选",
      label: "重置候选",
      action: A.CandReset,
      group: "万象"
    },
    {
      id: "cand_left",
      name: "左移候选",
      label: "左移候选",
      action: A.CandLeft,
      group: "万象"
    },
    {
      id: "cand_right",
      name: "右移候选",
      label: "右移候选",
      action: A.CandRight,
      group: "万象"
    },
    {
      id: "delete",
      name: "删除该词",
      label: "删除该词",
      action: A.CandDelete,
      group: "通用"
    },
    {
      id: "pin",
      name: "置顶",
      label: "置顶",
      action: A.CandPin,
      group: "魔然"
    },
    {
      id: "unpin",
      name: "取消置顶",
      label: "取消置顶",
      action: A.CandPin,
      group: "魔然"
    },
    {
      id: "move_up",
      name: "前移该词",
      label: "前移该词",
      action: A.CandUp,
      group: "魔然"
    },
    {
      id: "move_down",
      name: "后移该词",
      label: "后移该词",
      action: A.CandDown,
      group: "魔然"
    }
  ]
}
