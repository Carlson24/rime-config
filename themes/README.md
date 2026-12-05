# LyraIME 主题

本目录包含 LyraIME/Trime 的 Lua 主题、配套资源与共享模块。

## 目录结构

```text
themes/
├── NekoCatppuccin.lua       # 手机主题根文件
├── NekoCatppuccinPad.lua    # 平板主题根文件
├── README.md
├── fonts/                   # 自定义字体
├── backgrounds/             # 背景图
├── fcitx5-latte/            # 桌面端 fcitx5 主题
├── fcitx5-mocha/
├── doc/theme-dsl.lua        # DSL 权威类型/字段文档
└── lib/nekocat/
    ├── colors/              # 调色板、配色方案、逐键配色
    │   ├── _key_colors.lua
    │   ├── latte.lua
    │   ├── mocha.lua
    │   ├── schemes.lua
    │   └── swx/             # 思无邪系列配色
    ├── layouts/
    │   ├── _action_row.lua  # 共享操作行
    │   ├── _factory.lua     # 共享按键/键盘构造器
    │   ├── _number_row.lua  # 共享数字行
    │   ├── base/            # 基础布局
    │   ├── hint/            # 助记布局
    │   ├── special/         # 计算器、编辑、数字、设置
    │   └── lssp/            # 李氏三拼动态布局
    ├── presets/
    │   ├── keys.lua         # preset_keys
    │   └── keyboards.lua    # preset_keyboards
    ├── style/
    │   ├── general.lua      # GeneralStyle
    │   └── font_offset.lua  # 字号、宽度、偏移、行高
    └── ui/
        ├── candidates_tool.lua
        ├── candidates_windows.lua
        ├── liquid_keyboard.lua
        ├── preedit.lua
        ├── sync_input.lua
        └── toolbar.lua
```

## 运行时约束

- 主题根文件必须直接放在 `themes/` 顶层。
- `fonts/` 中的字体由主题按纯文件名引用，不能随意移动。
- `backgrounds/` 由配色方案按相对路径引用，不能随意移动。
- `lib/` 是 `safe_require` 的模块搜索根；模块可以放在子目录中。
- `fcitx5-*` 是桌面端 fcitx5 主题，与 LyraIME 运行时无关。

## 新增主题

1. 在 `themes/` 顶层创建 `MyTheme.lua`。
2. 顶层调用 `theme { ... }` 并 `return theme`。
3. 通过 `safe_require("nekocat.xxx")` 引用共享模块。
4. 用 `lua5.5 tools/theme_check.lua` 做基础校验。

## 新增键盘布局

优先使用 `lib/nekocat/layouts/_factory.lua`：

```lua
local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local keyboard = K.keyboard {
  name = "我的布局",
  rows = {
    row { keys = {
      K.key("q", { click = "q", label = "Q" }),
      K.shift { width = F.width.wide_func },
      K.backspace {}
    } }
  }
}
```

基于已有布局派生变体：

```lua
local keyboard = K.extend(safe_require("nekocat.layouts.base.47keys"), {
  name = "我的变体",
  rows = { ... }
})
```

## 度量常量

所有按键度量集中在 `lib/nekocat/style/font_offset.lua`：

- `offset`：`key_{text,symbol,hint}_offset_{x,y}` 的语义常量
- `width`：按键、占位、侧栏宽度
- `size`：布局专用字号
- `height`：行高
- `auxhint` / `auxhint_7` / `lsspdynamic`：预组合按键片段

布局中不要直接写数字 offset 字面量。

## 校验

在仓库根目录运行：

```bash
lua5.5 tools/theme_check.lua
```

检查内容：

- 两个主题可加载
- 键盘、配色、预设键数量
- 样式高度
- `safe_require` 目标存在
- 旧 offset 字段与布局中的数字 offset 字面量
