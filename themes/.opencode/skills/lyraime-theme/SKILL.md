---
name: lyraime-theme
description: LyraIME/Trime 键盘主题 Lua DSL 的中文参考与检查清单。编写或调试主题文件（theme.lua、布局模块、配色方案、动作、按键样式、按键列表、液态键盘）时使用。字段级权威细节以 doc/theme-dsl.lua 为准。
---

<!-- @format -->

# LyraIME 键盘主题 DSL

中文导航与检查清单，覆盖 `rime-config/themes/` 下 LyraIME 当前结构化主题与布局包工作流。

## 权威参考（先读这里）

字段级细节（类型、默认值、回退链、完整字段表）以以下文件为准：

- **`doc/theme-dsl.lua`**：DSL 类型/字段文档副本，由 LyraIME `script/generate_theme_schema.py` 根据 `schema/theme-schema.json` 生成；修改 schema 后同步本文件。
- **`.luarc.json`**：LuaLS 配置。Lua 5.5，`runtime.path` 覆盖 `themes/lib`、`NekoCatppuccin/` 与布局包目录；`format.defaultConfig` 规定 2 空格缩进、双引号、80 列等格式化规则。
- **LyraIME 侧源码**：`schema/theme-schema.json`、`app/src/main/builtin-assets/theme/theme_stdlib.lua`、`app/src/main/java/com/carlson/lyraime/data/theme/`。

不要在正文中臆造字段名；遇到未覆盖的字段或行为，回到 `doc/theme-dsl.lua` 查原文。

## 工作流

```text
视觉主题 (theme.lua 或 <id>.lua)
  → Lua 5.5 沙箱执行 + theme_stdlib 校验
  → JSON 序列化
  → ThemeActionResolver 展开 action_defs
  → Kotlin Theme 数据类
  → 运行时 ThemeManager / ColorManager / KeyboardWindow

布局包 (layouts/<id>/layouts.lua)
  → Lua 沙箱执行
  → LayoutPackage JSON
  → LayoutPackageLoader 解码
  → ThemeManager 加载键盘布局

独立数据
  key_list.lua          → KeyListLoader
  liquid_keyboards.lua  → LiquidKeyboardLoader
```

- 主题根表通过顶层 `theme { ... }` 声明，并以 `return theme` 结尾。
- 布局包根表通过顶层 `layout_package { ... }` 声明，并以 `return layout_package { ... }` 结尾。
- 目录式主题入口为 `<themes>/<id>/theme.lua`；单文件主题为 `<themes>/<id>.lua`。
- 主题与布局包模块通过相对模块路径 `require("模块路径")` 加载；搜索路径包含入口目录及所有子目录，并追加共享 `<themes>/lib/`（以及兼容的 `<themes>/layouts/lib/`）。

## 目录结构

```text
themes/
├── .luarc.json
├── README.md
├── lib/
│   ├── actions/                     # 共享动作库
│   │   ├── init.lua                 # 聚合各模块并导出 A
│   │   ├── basic.lua                # 基础按键/编辑命令
│   │   ├── editing.lua              # 标点、候选项与状态清理
│   │   ├── keyboards.lua            # 键盘切换与开关
│   │   ├── navigation.lua           # 应用命令、方案与外部入口
│   │   ├── input.lua                # 候选与声调选择
│   │   └── calculator.lua           # 计算器数学函数
│   └── layout_metrics.lua           # offset / width / size / scale / height
├── NekoCatppuccin/                  # 视觉主题
│   ├── theme.lua
│   ├── colors/
│   │   ├── builder.lua
│   │   ├── palettes/{latte,mocha}.lua
│   │   └── schemes.lua
│   ├── colors/schemes/*.lua
│   ├── style.lua
│   ├── candidates.lua
│   └── toolbar.lua
├── layouts/
│   └── NekoCatppuccin/              # 独立布局包
│       ├── layouts.lua              # 入口
│       ├── key_list.lua             # 预设按键列表入口
│       ├── liquid_keyboards.lua     # 液态分类入口
│       ├── lib/
│       │   ├── factory.lua          # K.keyboard / K.extend / K.key
│       │   ├── kit.lua              # Kit.letter / Kit.row / Kit.text
│       │   ├── hint_overlay.lua     # 助记布局覆盖
│       │   ├── rows.lua             # number_row / composing_row / action_row
│       │   ├── registry.lua         # 预设布局注册表
│       │   └── lssp_factory.lua     # 李氏三拼动态布局工厂
│       ├── keyboards/
│       │   ├── base/                # 基础布局
│       │   ├── hints/               # 助记布局与 14keys_flypy 共享模块
│       │   ├── lssp/                # 李氏三拼布局
│       │   └── special/             # 计算器、编辑、数字、设置
│       └── data/
│           ├── lssp.lua
│           └── liquid/{symbols,emoji,scripts}.lua
├── backgrounds/                     # 本地未跟踪背景素材
├── doc/theme-dsl.lua
├── .opencode/skills/lyraime-theme/SKILL.md
├── fcitx5-latte/ / fcitx5-mocha/   # 桌面端 fcitx5 主题（保留参考，与 LyraIME 运行时无关）
└── old-theme.tar.zst                # 旧主题备份归档（保留参考，不参与运行时加载）
```

## 全局 DSL 函数速查

| 函数 | 用途 |
| --- | --- |
| `theme(t)` | 声明主题根表 |
| `layout_package(t)` | 声明独立布局包根表 |
| `style(t)` | 声明全局样式 `GeneralStyle` |
| `keyboard(t)` | 声明键盘布局 `TextKeyboard` |
| `row(t)` | 声明键盘行 `KeyboardRow` |
| `key(t)` | 声明按键 `TextKey` |
| `action(t)` | 声明动作 `ActionSpec` |
| `scheme(id, t)` | 声明配色方案 `ColorScheme` |
| `palette(t)` | 声明调色板 |
| `key_styles(t)` | 声明按键颜色样式表 |
| `toolbar(t)` | 声明工具栏 |
| `btn(t)` / `bg(t)` / `fg(t)` | 声明工具栏按钮、按钮背景、按钮前景 |
| `key_list(t)` | 声明布局包按键列表预设 |
| `liquid_keyboards(t)` | 声明液态键盘分类列表 |
| `merge(a, b)` | 深度合并两表；同键均为表则递归合并 |
| `insert(t, pos, val)` | 在数组指定位置插入（1 索引） |
| `require(name)` | 加载相对模块 |

## 根主题 Theme

```lua
return theme {
  name = "主题名",
  version = "5.6",
  author = "作者",
  extends = "BaseTheme",          -- 可选：字符串或字符串列表
  style = require("style"),
  appearance = { light = "default", dark = "default_dark" },
  palettes = {
    latte = palette(require("colors.palettes.latte")),
    mocha = palette(require("colors.palettes.mocha"))
  },
  preset_color_schemes = require("colors.schemes"),
  key_styles = { ... },           -- 可选：覆盖或扩展内置按键样式
  candidates_tool = require("candidates"),
  tool_bar = require("toolbar")
}
```

要点：

- `extends` 支持字符串或字符串列表；子主题只写差异字段，深度合并时数组整体替换。
- `Theme` 的其它字段（`name/version/author` 等）均可省略，但 `preset_color_schemes` 通常需要提供。
- `appearance` 指定默认亮/暗配色方案 id。
- 已移除的根字段（会由主题校验给出迁移提示）：`preset_keyboards`、`keyboard_order`、`layout_package`、`liquid_keyboard`、`preset_keys`、`fallback_colors`。
- 侧栏、候选/注释几何、液态网格、键盘高度百分比、布局包选择均由 App 设置提供，不要写入主题或布局包。
- 主题 `toolbar.lua` 与 `candidates.lua` 的 `buttons` 只作为按钮样式模板，不再填写 `action`、`long_press_action` 或图标；动作与图标由布局包 `key_list.lua` 提供。
- 顶部工具栏默认不启用主按钮和普通按钮（App 偏好为空时不显示按钮）；`primary_button`、`buttons`、`back_style` 仅提供主题视觉样式。
- 候选栏默认按钮由 `key_list.candidate_bar` 预设的 `default = true` 决定。
- 主题 `candidates_tool` 只保留视觉样式；默认菜单 `popup`、默认 `popup_width`、`popup_by_type` 均已迁移到 App，主题中填写会触发校验迁移提示。
- App 中可自定义默认菜单、候选类型、各类型菜单及 `popup_width`；默认宽度由 App 设置提供（默认 `65dp`），类型宽度未设置（0）时回退该默认宽度，候选类型未匹配时使用默认菜单与默认宽度。
- 默认菜单为空时，候选长按显示“忘记此词”兜底项，需用户手动点击后才删除候选。

## 动作 `action { ... }`

动作定义与布局分离，放在共享库 `themes/lib/actions/`；布局包通过 `require("actions")` 引用。每个动作模块直接返回 `{ [名称] = ActionSpec }` 表，由 `init.lua` 按顺序聚合导出，不再使用 `return function(M)` 的副作用注入写法。主题 `toolbar.lua` 与 `candidates.lua` 均不再引用动作。

```lua
local A = {}

A.Shift = action {
  label = "ic@apple-keyboard-shift",
  send = "Shift_L",
  functional = true,
  shift_lock = "long"
}

A.Space = action { label = "ic@keyboard-space", send = "space" }
A.Calculator = action {
  label = "ic@calculator-variant",
  sequence = { "V", A.Shift }
}
```

`ActionSpec` 常用字段：

- `send`：发送键码，支持 `"Control+a"` 形式。
- `command` / `option`：功能命令及参数（如 `set_theme`、`set_layout`、`reload_all`、`apply`、`set_schema`、`sidebar_clear`、`liquid_keyboard`）；`set_layout` 的 `option = "$reload"` 强制刷新当前布局包、`key_list` 与液态键盘缓存，`option` 为布局包 id 或名称时切换布局包；`reload_all`（动作 `A.ReloadAll`）同时刷新主题与布局包缓存并只重建一次输入视图。
- 外部入口动作 `A.OpenLogcat` 使用 `command = "run"` 与当前应用组件 `com.carlson.lyraime/com.carlson.lyraime.ui.main.LogActivity`；应用包名已迁移到 `com.carlson.lyraime`。
- `select`：键盘切换目标（如 `".default"`、`".prior"`、`".next"` 或自定义键盘 id）。
- `toggle`：Rime 开关切换目标；`states = { "关标签", "开标签" }`。
- `commit` / `text`：直接上屏 / 模拟输入文本。
- `sequence`：多步动作序列，元素为字符串或嵌套 `ActionSpec`。
- `label` / `ascii_label` / `popup_label` / `preview`：展示文本。
- `shift_lock`、`sticky`、`repeatable`、`slide_cursor`、`slide_delete`、`functional`：行为属性。

按键上的动作必须放在 `actions` 中（不能直接把 `click` 写在 `key` 顶层）：

```lua
key {
  style = "q",
  actions = {
    click = "q",
    long_click = "Q",
    swipe = { up = "1", down = A.Space },
    state = { has_menu = A.Shift }
  },
  label = { { text = "q" } }
}
```

`KeyActions` 字段：`click`、`long_click`、`double_click`、`combo`、`extra`；`swipe` 支持 `up/down/left/right`；`state` 支持 `composing/has_menu/paging/ascii`。

## 键盘布局 keyboard / row / key

```lua
local K = require("lib.factory")
local Kit = require("lib.kit")
local Rows = require("lib.rows")
local F = require("layout_metrics")

local kb = K.keyboard {
  name = "26键",
  ascii_mode = false,
  rows = {
    Rows.number_row(),
    Kit.row({
      Kit.letter({ tap = "q", up = "`", symbol = "`", popup = { "Q" } }),
      Kit.letter({ tap = "w", up = "~", symbol = "~", popup = { "W" } }),
      K.backspace {}
    }),
    Rows.action_row({ mode_switch = true })
  }
}
```

`TextKey` 常用字段：

- `style`：内置按键样式 id（如 `q`、`func`、`enter`、`num0`、`colon`）或主题自定义 `key_styles` 名称；省略或留空时从 `actions.click` 自动派生（如 `click = "q"` → `q`、`click = ","` → `comma`），显式 `style = "default"` 可强制默认样式。
- `label` / `ascii_label` / `label_symbol` / `hint`：`LabelSpec`（字符串、`LabelSegment` 或分段数组）。
- `actions`：动作分组（见上节）。
- `offset`、`round_corner`、`shadow`、`fonts`、`border`：按键级覆盖。
- `width`、`spacer`、`popup`、`dynamic`、`send_bindings`，以及 `key_text_color` / `key_back_color` / `key_symbol_color` / `hilited_key_*` / `border.color` 等颜色覆盖字段；优先级为逐键独立颜色 > 显式样式 > 派生样式。

`TextKeyboard` 常用字段：

- `name`、`author`、`horizontal_gap`、`vertical_gap`
- `ascii_mode`、`label_transform`、`navbar`
- `key_xlit`、`auto_height_index`
- `dynamic_original`：动态键盘的原始布局 id；填写后该布局视为内部动态布局，布局选择器与键盘布局顺序只展示并保留该原始布局 id（如 LSSP 动态布局继承 `wanlssp`）。
- `sidebar_mode`、`sidebar_layout`、`sidebar_layout_config`、`sidebar_width`、`sidebar_position`、`sidebar_span_rows`、`sidebar_show_items`、`sidebar_text_size`、`sidebar_symbols`、`sidebar_round_corner`
- `rows`（`KeyboardRow` 数组，行内 `height` / `split` / `keys`）

常用复用写法：

```lua
local base = require("keyboards.base.26keys_num")
local variant = K.extend(base, { name = "变体", ascii_mode = true })
```

- `merge` / `insert` 均为纯函数。
- `lib/hint_overlay.lua` 的 `Overlay.apply(base, spec)` 中：`hints = { [行] = { [列] = 文本 } }` 覆盖差异助记键；`rows = { [行] = KeyboardRow }` 覆盖显式行；`name` / `label_transform` 及 `sidebar_layout` 等其它顶层字段作为键盘字段覆盖。
- 预设布局统一在 `lib/registry.lua` 注册；新增布局需同步更新该注册表。
- 度量常量集中在 `themes/lib/layout_metrics.lua`，不要在布局中散落数字字面量。
- 共享构造器分层：`lib/factory.lua` 提供 `K.keyboard/extend/key/shift/backspace/space/spacer/simple_hint/hint_builder`；`lib/kit.lua` 提供 `Kit.letter/text/row`；`lib/rows.lua` 提供 `Rows.number_row/composing_row/action_row`。
- 修改 Lua 文件后按 `themes/.luarc.json` 的 `format.defaultConfig` 使用 LuaLS 格式化（2 空格缩进、双引号、80 列等）。

## 独立布局包 `layout_package`

`themes/layouts/<id>/layouts.lua`：

```lua
return layout_package {
  name = "NekoCatppuccin",
  keyboards = require("lib.registry")
}
```

约束：

- 包 id 对应目录名，入口固定为 `layouts.lua`。
- `keyboards` 是 `布局 id → TextKeyboard` 映射，由 `lib/registry.lua` 组装。
- `key_list.lua` 与 `liquid_keyboards.lua` 独立于 `layouts.lua` 加载，不要写入 `keyboards` 字段。
- 布局包 id、布局 id 与 App 偏好、工具栏按键列表引用关联，重命名需同步 App 设置与文档。

## 按键列表 `key_list`

`themes/layouts/<id>/key_list.lua`：

```lua
local A = require("actions")

return key_list {
  toolbar = {
    ["常用"] = {
      { id = "settings", name = "键盘设置", icon = "ic@cogs", action = A.KeyboardSettings }
    }
  },
  candidate_bar = {
    ["default"] = {
      { id = "cand_up", name = "上翻", icon = "ic@arrow-up-bold", action = A.Up, default = true }
    }
  },
  candidate_popup = {
    ["编辑"] = {
      { id = "pin", name = "置顶", label = "置顶", action = A.CandPin }
    }
  }
}
```

- `toolbar` / `candidate_bar` / `candidate_popup` 三个 section 都支持两种写法：
  - 新分组表：`{ ["组名"] = { KeyPreset, ... }, ... }`
  - 旧扁平数组：`{ { id = ..., group = "组名", ... }, ... }`
- 新格式中 `["default"]` 为保留关键字，表示默认分组；归一化为 `group = "默认"`。
- 未分组条目（旧的空 `group`、缺失 `group` 或新格式空键）归入 `"默认"` 组。
- 分组顺序固定为 `"默认"` 组优先，其余组按组名排序；组内保持数组顺序。
- 组名表的值必须是 `KeyPreset` 数组；归一化后仍输出扁平 `KeyPreset[]`，并写入每项的 `group`。
- 每组预设按键 `id` 必须唯一且非空。
- `default = true` 标记候选栏默认启用的预设。
- App 设置只选择启用项与顺序，不在其中修改图标或样式。
- 视觉工具栏样式仍由主题 `toolbar` / `candidates_tool` 提供。

## 工具栏与候选栏样式

主题 `toolbar.lua` / `candidates.lua` 只保留视觉样式：

```lua
return toolbar {
  back_style = "ic@chevron-triple-left",
  primary_button = btn {
    background = bg { type = "circle", normal = "none", highlight = "hilited_candidate_button_color" },
    foreground = fg { normal = "text_color", font_size = 18, padding = 2 }
  },
  buttons = {
    btn { foreground = fg { normal = "text_color", font_size = 18, padding = 2 } }
  }
}
```

- `buttons` 是按钮样式模板列表，不包含动作或图标。
- 顶部工具栏默认空，实际按钮来自 App 选择与 `key_list.toolbar`；样式模板由主题提供。
- 候选栏按钮来自 App 选择或 `key_list.candidate_bar` 的 `default = true` 预设，样式模板由主题 `candidates_tool.buttons` 提供。
- 候选长按菜单默认项、按类型区分的菜单与宽度由 App 设置保存并在运行时匹配；主题只提供菜单文字样式。
- 默认菜单为空时运行时显示“忘记此词”，手动点击后才删除候选。

## 液态键盘分类 `liquid_keyboards`

`themes/layouts/<id>/liquid_keyboards.lua`：

```lua
local GROUPS = {
  require("data.liquid.symbols"),
  require("data.liquid.emoji"),
  require("data.liquid.scripts")
}

local keyboards = {}
for _, group in ipairs(GROUPS) do
  for _, kb in ipairs(group) do
    keyboards[#keyboards + 1] = kb
  end
end

return liquid_keyboards(keyboards)
```

- 分类 id 必须唯一且非空。
- 网格 `columns`、`rows`、`bottom_padding` 由 App 设置提供，不写入分类或主题。
- 字符集数据模块放在 `data/liquid/`。

## 配色方案 ColorScheme

```lua
scheme("default", {
  name = "亮色",
  appearance = "light",
  pair = "default_dark",
  palette = "latte",
  colors = {
    back_color = "#FDFDFD",
    text_color = "#535353",
    key_back_color = "思无邪/纯真/灰白/zj.9.png",
    q_key_back_color = "思无邪/纯真/灰白/q.9.png" -- 可选逐键覆盖
  }
})
```

- `scheme(id, t)` 的 `id` 为第一参数，`t` 支持 `name`、`appearance`（`light`/`dark`）、`pair`、`palette`、`colors`。
- `colors` 的基础角色以 `SchemeColors` 为准；`text_color`、`back_color` 必须有值，其余角色通过内置回退链解析。
- `palette` 指定当前方案使用的调色板名（如 `latte`/`mocha`），调色板 token 可用于 LabelSegment 的颜色或颜色角色。
- 图片路径按 `<id>/backgrounds/<background_folder>/<value>`、`<id>/backgrounds/<value>`、`backgrounds/<background_folder>/<value>`、`backgrounds/<value>` 的顺序查找；颜色支持 `#RRGGBB`、`#AARRGGBB`、`0xRRGGBB`、`0xAARRGGBB`、颜色名或调色板 token。
- `colors/builder.lua` 提供 `B.pair(light, dark)` 与 `B.single(spec)`，只补公共默认值；不要给方案添加原方案没有的逐键图片角色，避免引用不存在的背景资源。

### 内置按键样式与逐键配色

LyraIME 内置 74 个常见按键/分组样式，每个样式拥有 7 个颜色角色后缀：

```text
key_back_color, key_text_color, key_symbol_color, key_border_color,
hilited_key_back_color, hilited_key_text_color, hilited_key_symbol_color
```

例如：

```lua
colors = {
  q_key_back_color = "#FF0000",          -- q 键独立背景
  func_hilited_key_back_color = "#00FF00" -- func 分组高亮背景
}
```

样式可以显式声明，也可以从 `actions.click` 自动派生：

```lua
key { actions = { click = "q" } }                         -- 自动使用 q 样式
key { style = "w", actions = { click = "q" } }            -- 显式 style 优先，使用 w
key { style = "default", actions = { click = "q" } }      -- 显式 default，不派生
key { actions = { click = "," } }                         -- ASCII 符号 "," → comma 样式
key { actions = { click = "q" }, key_back_color = "#66ccff" }
-- key_back_color 覆盖背景，其余角色仍使用 q 样式
```

自动派生规则：

- 字母 `q`/`Q` → `q`；数字 `0`–`9` → `num0`–`num9`；小键盘 → `kp0`–`kp9`。
- 功能键/方向键映射到同名内置样式（如 `space`、`enter`、`backspace`、`shift`、`ctrl`、`alt`、`tab`、`escape`、`delete`、`up`/`down`/`left`/`right` 等）。
- 32 个可打印 ASCII 符号映射到规范名：`,`→`comma`、`.`→`period`、`/`→`slash`、`;`→`semicolon`、`:`→`colon`、`'`→`apostrophe`、`"`→`quotedbl`、`[`/`]`→`bracketleft`/`bracketright`、`{`/`}`→`braceleft`/`braceright`、`\`→`backslash`、`|`→`bar`、`` ` ``→`grave`、`~`→`asciitilde`、`!`→`exclam`、`@`→`at`、`#`→`numbersign`、`$`→`dollar`、`%`→`percent`、`^`→`asciicircum`、`&`→`ampersand`、`*`→`asterisk`、`(`/`)`→`parenleft`/`parenright`、`-`→`minus`、`_`→`underscore`、`+`→`plus`、`=`→`equal`、`<`/`>`→`less`/`greater`、`?`→`question`。
- 全部 ASCII 符号样式父级为 `func`，各自拥有 7 个颜色角色（如 `colon_key_back_color`、`colon_hilited_key_text_color`），未配置时回退 `func` 颜色。
- 带修饰键的 `send` 取最终按键（如 `Control+Return` → `enter`）；仅含 `command` / `select` 的动作不派生，回退 `default`。
- `style` 为空或省略时才派生；未知动作回退 `default`。
- 明确优先级：逐键独立颜色 > 显式 `style`（含 `default`） > 从 `click` 派生样式 > `default`。

样式解析规则：

1. 主题显式定义的 `key_styles[name]` 优先于内置样式；
2. 未显式定义时使用内置样式（`ThemeBuiltinKeyStyles`）；
3. 缺失的角色沿样式父链回退（如 `q → top_row → mainkey → default`，`colon → func → default`）；
4. 主题自定义 `key_styles` 可 `extends` 内置样式或自定义样式，并支持循环检测；
5. 内置样式的 `off_*` / `on_*` 角色仅在方案定义了 `{id}_off_key_*` / `{id}_on_key_*` 时生效，否则继承父级。

`KeyStyle` 字段：`extends`、`back`、`text`、`symbol`、`border`、`pressed_back`、`pressed_text`、`pressed_symbol`、`off_back`、`off_text`、`off_symbol`、`on_back`、`on_text`、`on_symbol`。

查询具体内置 id、角色后缀和回退链，直接查看 `doc/theme-dsl.lua` 中 `SchemeColors` 的逐键字段注释。

## 助记与动态布局

- 助记布局通过 `lib/hint_overlay.lua` 的 `Overlay.apply(base, spec)` 叠加 `hints`（助记文本）与 `rows`（显式行）数据；只声明差异按键，其余字段沿用基础布局。`sidebar_layout` 等键盘字段可直接写在顶层 spec 中。
- 14 键小鹤助记共享模块在 `keyboards/hints/14keys_flypy.lua`，普通版与侧栏版共用。
- 李氏三拼共享数据在 `data/lssp.lua`，动态布局生成逻辑在 `lib/lssp_factory.lua`；动态键盘模块位于 `keyboards/lssp/`。
- 动态布局 id 由 `lib/registry.lua` 统一注册，供 App 的布局列表与布局切换使用。

## 校验流程

1. 在 `themes/` 下运行 LuaLS（会加载 `.luarc.json` 的类型路径、全局定义与格式化配置）：
   ```bash
   lua-language-server --check=. --checklevel=Hint --logpath=/tmp/luals
   ```
   目标为 0 条诊断。
2. 用 Lua 5.5 检查语法（如 `luac5.5 -p` 遍历所有 `.lua`）。
3. 在 LyraIME 侧运行：
   ```bash
   ./gradlew :app:checkThemeSchema :app:test
   ```
   - Lua 沙箱会执行 `theme_stdlib.lua` 校验；
   - Kotlin `ThemeSchemaValidator` 校验合并后的 JSON；
   - `ThemeActionResolver` 展开 `action_defs` 并检查 `$ref`；
   - 布局包、按键列表、液态键盘各自独立解码与校验。
4. 真机/模拟器清除缓存或重新同步主题后，确认主题、布局包、按键列表、液态分类加载无错误。
5. 在 `rime-config/` 下运行轻量主题检查：
   ```bash
   lua5.5 tools/theme_check.lua
   ```
   检查主题与布局包加载、配色/布局/按键列表/液态键盘 id 唯一性、背景图片引用以及 `colors/schemes/` 模块登记情况。

## 代码组织约定

- 新增配色系列：在 `NekoCatppuccin/colors/schemes/` 新建模块，并登记到 `colors/schemes.lua`；`Builder.pair` / `Builder.single` 负责补全公共默认色与图片路径。
- 新增键盘布局：在 `layouts/NekoCatppuccin/keyboards/` 新建模块，并登记到 `lib/registry.lua`；注册时 `id` 必须唯一且非空。
- 布局字号、宽度、偏移与行高集中在 `themes/lib/layout_metrics.lua`，不要在布局文件中散落数字字面量。
- 配色背景引用必须指向存在的本地 `backgrounds/` 文件；`themes/backgrounds/` 为未跟踪素材，不随仓库提交。
- 修改主题或布局代码后运行 `lua-language-server --check=. --checklevel=Hint` 与 `lua5.5 tools/theme_check.lua`。

## 检查清单

1. 主题入口为 `<id>.lua` 或 `<id>/theme.lua`，顶层 `theme { ... }` 并 `return theme`；布局入口保留现有公开 id（当前主题/布局包均为 `NekoCatppuccin`）。
2. 布局包入口为 `layouts/<id>/layouts.lua`，顶层 `layout_package { ... }` 并 `return layout_package { ... }`。
3. 模块使用相对 `require("...")`：主题内为 `style`/`candidates`/`toolbar`/`colors.*`，布局包内为 `lib.*`/`keyboards.*`/`data.*`，共享为 `actions`/`layout_metrics`。
4. 按键动作用 `actions = { click = ... }`，动作定义用 `action { ... }`；不要使用 `preset_keys` / `pk`。
5. 不写 `keyboard_order`、`preset_keyboards`、`layout_package`、`liquid_keyboard`、`keyboard_height`、`fallback_colors`、`lazy_double_click`、`light_scheme`、`dark_scheme` 等已移除字段。
6. 配色角色/按键样式字段名与 `doc/theme-dsl.lua` 一致；优先使用 `style = "q"` / `"func"` 等内置样式。
7. 配色中的图片路径必须存在于 `<id>/backgrounds/` 或全局 `backgrounds/` 下对应位置。
8. 修改 `key_list.lua` 后确认各组 `id` 唯一且非空；确认需要默认启用的候选栏按钮标有 `default = true`；修改 `liquid_keyboards.lua` 后确认分类 `id` 唯一且非空。
9. 修改 `lib/registry.lua` 后确认所有布局 id 唯一，且 App 设置的布局引用仍然有效。
10. 修改共享库 `themes/lib/` 或布局包后清除对应缓存，或依赖 App 的共享库修改时间检测自动失效缓存。
11. 主题 `toolbar.lua` / `candidates.lua` 的按钮样式模板不要填写 `action`、`long_press_action` 或图标；动作与图标只放在 `key_list.lua`。
