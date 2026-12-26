-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("layout_metrics")

local function item(label, click)
  return Kit.text(label, click)
end

local rows = {
  Kit.row({
    item("行首", A.Home),
    item("复制", A.Copy),
    item("全选", A.SelectAll),
    item("剪切", A.Cut),
    item("行尾", A.End) }),
  Kit.row({
    item("上页", A.Page_Up),
    item("粘贴", A.Paste),
    Kit.letter("func", { tap = A.Up }),
    item("剪贴", A.WindowClipboard),
    item("下页", A.Page_Down)
  }),
  Kit.row({
    item("符号", A.LiquidHistory),
    Kit.letter("func", { tap = A.Left }),
    item("ic@select-compare", A.Shift),
    Kit.letter("func", { tap = A.Right }),
    item("退格", A.BackSpace)
  }),
  Kit.row({
    item("表情", A.LiquidEmoji),
    item("撤销", A.Undo),
    Kit.letter("func", { tap = A.Down }),
    item("重做", A.Redo),
    item("删除", A.Delete)
  }),
  Kit.row({
    Kit.letter("num", { tap = A.KeyboardDefault, label = "返回" }),
    item("数字", A.KeyboardNumber),
    Kit.letter(nil, { tap = A.Space }),
    item("计算", A.KeyboardCalculator),
    Kit.letter("enter",
      { tap = A.Enter, font = F.size.editor_enter, label = "回车" })
  })
}

return K.keyboard {
  name = "编辑键盘",
  rows = rows
}
