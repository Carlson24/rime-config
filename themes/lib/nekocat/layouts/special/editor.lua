local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local function item(label, click)
  return key { label = { { text = label } }, click = click }
end

local keyboard = K.keyboard {
  name = "编辑键盘",
  rows = {
    row {
      keys = {
        item("行首", "Home"),
        item("复制", "Copy"),
        item("全选", "SelectAll"),
        item("剪切", "Cut"),
        item("行尾", "End")
      }
    },
    row {
      keys = {
        item("上页", "Page_Up"),
        item("粘贴", "Paste"),
        K.key("func", { click = "Up" }),
        item("剪贴", "WindowClipboard"),
        item("下页", "Page_Down")
      }
    },
    row {
      keys = {
        item("符号", "LiquidHistory"),
        K.key("func", { click = "Left" }),
        item("ic@select-compare", "Shift"),
        K.key("func", { click = "Right" }),
        item("退格", "BackSpace")
      }
    },
    row {
      keys = {
        item("表情", "LiquidEmoji"),
        item("撤销", "Undo"),
        K.key("func", { click = "Down" }),
        item("重做", "Redo"),
        item("删除", "Delete")
      }
    },
    row {
      keys = {
        K.key("num", { label = { { text = "返回" } }, click = "KeyboardDefault" }),
        item("数字", "KeyboardNumber"),
        key { click = "Space" },
        item("计算", "KeyboardCalculator"),
        K.key("enter", { label = { { text = "回车" } }, click = "Enter", key_text_size = F.size.editor_enter })
      }
    }
  }
}

return keyboard
