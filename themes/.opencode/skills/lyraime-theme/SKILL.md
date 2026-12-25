---
name: lyraime-theme
description: LyraIME/Trime 键盘主题 Lua DSL 的中文参考与检查清单。编写或调试主题文件（theme.lua、布局模块、配色方案、动作、按键样式、液态键盘、keyboard_order）时使用。字段级权威细节以 doc/theme-dsl.lua 为准。
---

<!-- @format -->

# LyraIME 键盘主题 DSL

中文导航与检查清单，覆盖 `themes/` 目录下 LyraIME 当前结构化主题工作流。

## 权威参考（先读这里）

字段级细节（类型、默认值、回退链、完整字段表）以以下文件为准：

- **`doc/theme-dsl.lua`**：当前仓库中的唯一 DSL 类型/字段文档副本；来源为 LyraIME `script/generate_theme_schema.py` 生成的 `doc/theme-dsl.lua`。
- **`.luarc.json`**：LuaLS 配置。Lua 5.5，忽略 `old-backup`，`runtime.path` 指向 `NekoCatppuccin/` 模块目录。
- **LyraIME 侧源码**：`schema/theme-schema.json`、`app/src/main/builtin-assets/theme/theme_stdlib.lua`、`app/src/main/java/com/osfans/trime/data/theme/`。

不要在正文中臆造字段名；遇到未覆盖的字段或行为，回到 `doc/theme-dsl.lua` 查原文。

## 工作流

```text
主题文件 (theme.lua 或 <id>.lua)
  → Lua 5.5 沙箱执行 + theme_stdlib 校验
  → JSON 序列化
  → ThemeActionResolver 展开 action_defs
  → Kotlin Theme 数据类
  → 运行时 ThemeManager / ColorManager / KeyboardWindow
```

- 主题根表通过顶层 `theme { ... }` 声明，并以 `return theme` 结尾。
- 目录式主题入口为 `<themes>/<id>/theme.lua`；单文件主题为 `<themes>/<id>.lua`。
- 主题模块通过相对路径 `require("模块路径")` 加载；`safe_require` 是兼容别名。搜索路径包含主题入口目录及其所有子目录。

## 目录结构

```text
themes/
├── .luarc.json
├── README.md
├── NekoCatppuccin/
│   ├── theme.lua                  # 主主题入口
│   ├── keyboard_order.lua         # 布局排序（独立文件）
│   ├── actions/                   # 动作定义模块
│   ├── colors/
│   │   ├── builder.lua            # 亮暗配对、图片默认路径与默认色
│   │   ├── palettes/              # latte / mocha
│   │   ├── schemes.lua            # 配色方案汇总
│   │   └── schemes/               # 各系列配色
│   ├── layouts/
│   │   ├── factory.lua            # K.keyboard / K.extend / K.key 等
│   │   ├── kit.lua                # Kit.letter / Kit.row / Kit.text
│   │   ├── hint_overlay.lua       # 助记差异覆盖
│   │   ├── number_row.lua / action_row.lua
│   │   ├── presets.lua            # 预设键盘注册
│   │   ├── base/ hint/ lssp/ special/
│   ├── style/
│   │   ├── general.lua            # GeneralStyle
│   │   └── metrics.lua            # offset / width / size / height
│   └── ui/
│       ├── candidates.lua / toolbar.lua
│       ├── liquid.lua
│       └── liquid/                # 字符集数据模块
├── NekoCatppuccinPad.lua           # extends = "NekoCatppuccin"
├── backgrounds/
├── doc/theme-dsl.lua
├── fcitx5-latte/ / fcitx5-mocha/   # 桌面端 fcitx5 主题（与 LyraIME 无关）
└── old-theme.tar.zst               # 旧主题备份
```

## 全局 DSL 函数速查

| 函数 | 用途 |
| --- | --- |
| `theme(t)` | 声明根主题表 |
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
| `liquid(t)` | 声明液态键盘 |
| `merge(a, b)` | 深度合并两表；同键均为表则递归合并 |
| `insert(t, pos, val)` | 在数组指定位置插入（1 索引） |
| `require(name)` | 加载主题相对模块（`safe_require` 为兼容别名） |

## 根主题 Theme

```lua
return theme {
  name = "主题名",
  version = "5.6",
  author = "作者",
  extends = "BaseTheme",          -- 可选：字符串或字符串列表
  style = style { ... },
  appearance = { light = "default", dark = "default_dark" },
  palettes = {
    latte = palette(require("colors.palettes.latte")),
    mocha = palette(require("colors.palettes.mocha"))
  },
  preset_color_schemes = require("colors.schemes"),
  key_styles = { ... },           -- 可选：覆盖或扩展内置按键样式
  keyboard_order = require("keyboard_order"), -- 可选：布局顺序
  candidates_tool = require("ui.candidates"),
  tool_bar = require("ui.toolbar"),
  preset_keyboards = require("layouts.presets"),
  liquid_keyboard = require("ui.liquid")
}
```

要点：

- `extends` 支持字符串或字符串列表；子主题只写差异字段，深度合并时数组整体替换。
- `Theme` 的其它字段（`name/version/author` 等）均可省略，但 `preset_keyboards`、`preset_color_schemes` 通常需要提供。
- `appearance` 指定默认亮/暗配色方案 id。
- 不支持旧字段 `preset_keys`、`fallback_colors`；它们会直接校验失败。

## 动作 `action { ... }`

动作定义与布局分离，用 Lua 变量引用：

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
- `command` / `option`：功能命令及参数（如 `set_theme`、`apply`、`set_schema`、`sidebar_clear`、`liquid_keyboard`）。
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
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("style.metrics")

local kb = K.keyboard {
  name = "26键",
  ascii_mode = false,
  rows = {
    require("layouts.number_row").number_row(),
    Kit.row({
      Kit.letter("q", { tap = "q", up = "`", symbol = "`", popup = { "Q" } }),
      Kit.letter("w", { tap = "w", up = "~", symbol = "~", popup = { "W" } }),
      K.backspace {}
    })
  }
}
```

`TextKey` 常用字段：

- `style`：内置按键样式 id（如 `q`、`func`、`enter`、`num0`）或主题自定义 `key_styles` 名称。
- `label` / `ascii_label` / `label_symbol` / `hint`：`LabelSpec`（字符串、`LabelSegment` 或分段数组）。
- `actions`：动作分组（见上节）。
- `offset`、`round_corner`、`shadow`、`fonts`、`border`：按键级覆盖。
- `width`、`spacer`、`popup`、`dynamic`、`send_bindings`，以及 `key_text_color` / `key_back_color` / `hilited_*` 等颜色覆盖字段。

`TextKeyboard` 常用字段：

- `name`、`keyboard_height`、`keyboard_height_land`、`horizontal_gap`、`vertical_gap`
- `ascii_mode`、`label_transform`、`lock`、`navbar`
- `key_xlit`、`dynamic_mode`、`dynamic_original`
- `sidebar_mode`、`sidebar_layout`、`sidebar_width`、`sidebar_position`、`sidebar_span_rows`、`sidebar_show_items`、`sidebar_text_size`、`sidebar_symbols`
- `rows`（`KeyboardRow` 数组，行内 `height` / `split` / `keys`）

常用复用写法：

```lua
local base = require("layouts.base.26keys_num")
local variant = K.extend(base, { name = "变体", ascii_mode = true })
```

- `merge` / `insert` 均为纯函数。
- `layouts/hint_overlay.lua` 用于助记布局只覆盖差异 `hint` 数据，保留基础布局字段。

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
- 图片路径相对 `backgrounds/` 目录；颜色支持 `#RRGGBB`、`#AARRGGBB`、`0xRRGGBB`、`0xAARRGGBB`、颜色名或调色板 token。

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

样式在按键上直接引用：

```lua
key { style = "q", actions = { click = "q" } }
key { style = "func", actions = { click = "Escape" } }
key { style = "enter", actions = { click = "Return" } }
```

解析规则：

1. 主题显式定义的 `key_styles[name]` 优先；
2. 未显式定义时使用内置样式（`ThemeBuiltinKeyStyles`）；
3. 缺失的角色沿样式父链回退（如 `q → top_row → mainkey → default`）；
4. 主题自定义 `key_styles` 可 `extends` 内置样式或自定义样式，并支持循环检测；
5. 内置样式的 `off_*` / `on_*` 角色仅在方案定义了 `{id}_off_key_*` / `{id}_on_key_*` 时生效，否则继承父级。

`KeyStyle` 字段：`extends`、`back`、`text`、`symbol`、`border`、`pressed_back`、`pressed_text`、`pressed_symbol`、`off_back`、`off_text`、`off_symbol`、`on_back`、`on_text`、`on_symbol`。

查询具体内置 id、角色后缀和回退链，直接查看 `doc/theme-dsl.lua` 中 `SchemeColors` 的逐键字段注释。

## 布局排序 `keyboard_order`

主题根表可配置 `keyboard_order`：

```lua
keyboard_order = require("keyboard_order")
```

`keyboard_order.lua` 返回布局 id 数组：

```lua
return {
  "default",
  "english",
  "wanflypy",
  "wanlssp"
}
```

规则：

- 配置中的布局按数组顺序优先排列；未列出的布局按默认顺序追加在末尾。
- 排序全局生效：选择布局对话框、`.prior` / `.next` 切换和智能匹配遍历顺序都会使用该顺序。
- 重复 id、空 id 和未知布局 id 会在校验阶段报错；运行时也会忽略异常项。
- 建议只列可见布局；动态生成布局未列出时自动追加，不影响使用。

## NekoCatppuccin 共享模块

### `layouts/factory.lua`

| 构造器 | 用途 |
| --- | --- |
| `K.keyboard(t)` | 声明键盘并填充作者、`ascii_mode`、`label_transform`、`lock` 等公共字段 |
| `K.extend(base, t)` | 基于已有键盘派生变体 |
| `K.key(id, opts)` | 指定样式角色并合并局部覆盖 |
| `K.shift(opts)` / `K.backspace(opts)` / `K.space(opts)` | 常用功能键 |
| `K.text(label, click, opts)` | 纯文字标签键 |
| `K.spacer(width)` | 空白占位键 |
| `K.simple_hint(text)` | 蓝色简单助记 |
| `K.hint_builder(offset)` | 复杂助记构造函数 |

### `layouts/kit.lua`

`Kit.letter(style, spec)` 使用紧凑规格：

```lua
Kit.letter("q", {
  tap = "q",
  long = "Q",
  up = "`",
  down = "1",
  label = "q",
  symbol = "`",
  popup = { "Q" },
  hint = "1",
  font = 20,
  width = 0.1
})
```

支持 `tap` / `long` / `double` / `up` / `down` / `left` / `right` / `actions` / `state` / `label` / `symbol` / `popup` / `hint` / `font` / `fonts` / `offset` / `width` 等字段；`Kit.row(keys, opts)` 生成行，`Kit.text(label, click, opts)` 生成文本键。

### `colors/builder.lua`

- `B.pair(light, dark)`：生成一对亮/暗方案并自动建立 `pair` 引用；省略 `palette` 时亮色默认 `latte`、暗色默认 `mocha`。
- `B.single(spec)`：生成单个方案。
- builder 只提供公共默认值；不要给方案添加原方案没有的逐键图片角色，避免引用不存在的背景资源。

### `style/metrics.lua`

集中管理 `F.offset`、`F.width`、`F.size`、`F.height` 常量，布局中避免散落数字字面量。

## 校验流程

1. 在 `themes/` 下运行 LuaLS：
   ```bash
   lua-language-server --check=. --checklevel=Hint --logpath=/tmp/luals
   ```
   目标为 0 条诊断。
2. 用 Lua 5.5 检查语法（如 `luac5.5 -p NekoCatppuccin/**/*.lua`）。
3. 在 LyraIME 侧使用 `ThemeChecker` 或导入主题校验：
   - Lua 沙箱会执行 `theme_stdlib.lua` 校验；
   - Kotlin `ThemeSchemaValidator` 校验合并后的 JSON；
   - `ThemeActionResolver` 展开 `action_defs` 并检查 `$ref`；
   - `keyboard_order` 的重复/未知 id 在合并后检查。
4. 旧脚本 `rime-config/tools/theme_check.lua` 是重构前工具，已不适用于当前目录式主题，不要以它作为校验依据。

## 检查清单

1. 主题入口为 `<id>.lua` 或 `<id>/theme.lua`，顶层 `theme { ... }` 并 `return theme`。
2. 模块使用主题相对 `require("...")`，不使用已失效的 `nekocat.*` 旧路径。
3. 按键动作用 `actions = { click = ... }`，动作定义用 `action { ... }`；不要使用 `preset_keys` / `pk`。
4. 不写 `fallback_colors`、`lazy_double_click`、`light_scheme`、`dark_scheme` 等旧字段；用 `pair` + `appearance` 和内置回退。
5. 配色角色/按键样式字段名与 `doc/theme-dsl.lua` 一致；优先使用 `style = "q"` / `"func"` 等内置样式。
6. 配色中的图片路径必须存在于 `backgrounds/` 下对应位置。
7. 修改 `keyboard_order.lua` 后确认其中布局 id 均存在于 `presets.lua`。
8. 修改后运行 LuaLS、Lua 5.5 加载校验与 LyraIME 主题检查。
