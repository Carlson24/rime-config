# LyraIME 主题

本目录包含 LyraIME/Trime 的 Lua 主题、配套背景资源、类型文档与编辑器配置。

## 目录结构

```text
rime-config/
├── themes/
│   ├── .luarc.json                # LuaLS 配置
│   ├── README.md
│   ├── NekoCatppuccin/
│   │   ├── theme.lua              # 主主题入口（目录式主题）
│   │   ├── colors/
│   │   │   ├── builder.lua        # 亮暗配对、图片路径与公共默认色
│   │   │   ├── palettes/          # latte / mocha 调色板
│   │   │   ├── schemes.lua        # 配色方案汇总
│   │   │   └── schemes/           # 各系列配色（hbhh/lzyy/xgsq/fgly/sld/zjsh/rainbow）
│   │   ├── style/
│   │   │   └── general.lua        # GeneralStyle 全局样式
│   │   └── ui/
│   │       ├── candidates.lua     # 候选工具栏
│   │       ├── toolbar.lua        # 工具栏
│   │       └── liquid.lua         # 液态键盘网格默认值
│   ├── NekoCatppuccinPad.lua      # 平板变体（extends = "NekoCatppuccin"）
│   ├── backgrounds/               # 背景与九宫格图片资源
│   ├── doc/theme-dsl.lua          # DSL 权威类型/字段文档
│   ├── fcitx5-latte/              # 桌面端 fcitx5 主题（与 LyraIME 无关）
│   ├── fcitx5-mocha/
│   └── old-theme.tar.zst          # 旧主题备份归档
└── layouts/
    ├── NekoCatppuccin/
    │   ├── layouts.lua            # 独立键盘布局包入口
    │   ├── key_list.lua           # 工具栏/候选菜单预设按键列表（独立加载）
    │   ├── liquid_keyboards.lua   # 液态键盘分类入口（独立加载）
    │   └── layouts/
    │       ├── factory.lua        # K.keyboard/K.extend/K.key 等基础构造器
    │       ├── kit.lua            # 声明式按键与行构造辅助
    │       ├── hint_overlay.lua   # 助记布局差异覆盖
    │       ├── number_row.lua     # 共享数字行/选字行
    │       ├── action_row.lua     # 共享底部操作行
    │       ├── liquid/            # 液态键盘分类与字符集数据
    │       ├── presets.lua        # 预设键盘注册表
    │       ├── base/              # 基础布局
    │       ├── hint/              # 助记布局
    │       ├── lssp/              # 李氏三拼动态布局
    │       └── special/           # 计算器、编辑、数字、设置
    └── lib/
        ├── actions/               # 共享动作模块（basic/editing/navigation/input/calculator）
        └── layout_metrics.lua     # 布局字号、宽度、偏移、行高
```

## 运行时约束

- 主题可以使用单文件 `<themes>/<id>.lua`，也可以使用目录式 `<themes>/<id>/theme.lua`。
- 当前主主题 `NekoCatppuccin` 使用目录式入口 `NekoCatppuccin/theme.lua`。
- 主题模块通过主题相对路径 `require("模块路径")` 加载，搜索目录为入口所在目录及其所有子目录；`safe_require` 是兼容别名。
- 键盘布局已与视觉主题分离为独立布局包：仓库中使用同级 `themes/` 与 `layouts/` 文件夹；设备运行时分别为 `<files>/themes/` 与 `<files>/layouts/`。
- 布局包入口为 `<layouts>/<id>/layouts.lua`，返回 `layout_package { keyboards = ... }`；布局包搜索目录为包目录及其子目录，并可加载 `<layouts>/lib/` 下的共享模块（仓库中即 `layouts/lib/`）。
- 主题与布局分别缓存：主题缓存位于 `<files>/themes/build/<id>.json`，布局包缓存位于 `<files>/layouts/build/<id>.json`；共享 `layouts/lib/` 变更会同时使相关主题与布局缓存失效。
- 按键列表与液态键盘分类不属于 `layout_package`：分别由 `<layouts>/<id>/key_list.lua`、`<layouts>/<id>/liquid_keyboards.lua` 独立加载并独立缓存，不会写入 `layouts.lua`。
- 工具栏/候选栏/候选菜单的预设按键列表在 App 设置中以图形化界面选择启用项与顺序；视觉样式仍由主题提供。
- 液态键盘分类定义位于布局包，App 设置可启用及排序分类；主题 `liquid_keyboard` 只保留 `columns`、`rows`、`bottom_padding`。
- 主题通过可选字段 `layout_package` 指定默认布局包 id；留空时使用主题 id，仍不存在时回退到内置布局包 `catppuccin`。
- 旧版本设备上嵌套在 `<files>/themes/layouts`、`<files>/themes/lib` 的目录需分别移动到同级 `<files>/layouts`、`<files>/layouts/lib`；应用只读取新路径。
- 主题根字段 `preset_keyboards` 已移除；旧主题中的该字段会触发主题校验迁移提示。
- `backgrounds/` 中的资源由配色方案按相对路径引用，不能随意移动。
- `fcitx5-*` 是桌面端 fcitx5 主题，与 LyraIME 运行时无关。
- `preset_keys`、`fallback_colors`、`_key_colors.lua` 等旧结构已经移除；动作改用 `action { ... }`，颜色回退使用内置规则。
- 字段定义以 `doc/theme-dsl.lua` 为准；该文件由 LyraIME 的 `script/generate_theme_schema.py` 生成。

## 当前 DSL 速览

主题根表由 `theme { ... }` 声明：

```lua
local theme = theme {
  name = "MyTheme",
  version = "1.0",
  author = "Author",
  style = require("style.general"),
  appearance = {
    light = "default",
    dark = "default_dark"
  },
  palettes = {
    latte = palette(require("colors.palettes.latte"))
  },
  preset_color_schemes = require("colors.schemes"),
  key_styles = {
    -- 可选：覆盖或扩展内置按键样式
  },
  layout_package = "NekoCatppuccin",
  candidates_tool = require("ui.candidates"),
  tool_bar = require("ui.toolbar"),
  liquid_keyboard = require("ui.liquid")
}

return theme
```

独立布局包入口 `layouts/<id>/layouts.lua`：

```lua
return layout_package {
  name = "NekoCatppuccin",
  keyboards = require("layouts.presets")
}
```

常用全局构造器：

| 函数 | 用途 |
| --- | --- |
| `theme(t)` | 声明主题根表 |
| `layout_package(t)` | 声明独立键盘布局包根表 |
| `style(t)` | 声明全局样式 |
| `action(t)` | 声明动作（ActionSpec） |
| `keyboard(t)` / `row(t)` / `key(t)` | 声明键盘、行、按键 |
| `scheme(id, t)` / `palette(t)` | 声明配色方案、调色板 |
| `key_styles(t)` | 声明按键颜色样式 |
| `toolbar(t)` / `btn(t)` / `bg(t)` / `fg(t)` | 声明工具栏 |
| `liquid(t)` | 声明液态键盘 |
| `merge(a, b)` / `insert(t, pos, val)` | 深度合并 / 数组插入 |
| `require(name)` | 加载主题相对模块 |

### 主题继承

`NekoCatppuccinPad.lua` 仅通过 `extends` 继承主主题：

```lua
return theme {
  name = "NekoCatppuccinPad",
  extends = "NekoCatppuccin",
  layout_package = "NekoCatppuccin",
  style = {
    keyboard_height = 285,
    keyboard_height_land = 150
  }
}
```

### 布局排序

布局顺序已迁移到 App 设置中管理（「主题 → 键盘布局顺序」），布局集合来自独立布局包，可在「主题 → 键盘布局包」中单独选择。旧主题中的 `keyboard_order`、`preset_keyboards` 字段会触发主题校验迁移提示。

### 动作

按键行为使用 `actions` 分组，动作通过 `action { ... }` 声明：

```lua
local A = {
  Shift = action {
    label = "ic@apple-keyboard-shift",
    send = "Shift_L",
    functional = true,
    shift_lock = "long"
  },
  Space = action { send = "space" }
}

local k = keyboard {
  rows = {
    row {
      keys = {
        key {
          style = "q",
          actions = { click = "q", long_click = "Q" },
          label = { { text = "q" } }
        },
        key {
          style = "shift",
          actions = { click = A.Shift, double_click = "CapsLock" }
        }
      }
    }
  }
}
```

`KeyActions` 支持 `click`、`long_click`、`double_click`、`combo`、`extra`、`swipe.{up,down,left,right}`、`state.{composing,has_menu,paging,ascii}`。`ActionSpec` 支持 `send`、`command`、`option`、`select`、`toggle`、`commit`、`text`、`sequence`、`label`、`states` 等字段，详见 `doc/theme-dsl.lua`。

### 配色与内置逐键样式

- 一个 `ColorScheme` 包含 `name`、`appearance`、`pair`、`palette` 和 `colors`。
- `colors` 中除基础 66 个语义颜色角色外，还支持内置的 74 个按键/分组 id × 7 个颜色后缀（如 `q_key_back_color`、`func_hilited_key_text_color`）。
- 内置样式可直接在按键上使用，例如 `key { style = "q", ... }`、`key { style = "enter", ... }`：
  - 主题显式 `key_styles[name]` 优先于内置样式；
  - 内置样式按父样式链回退（如 `q → top_row → mainkey → default`）；
  - 主题自定义 `key_styles` 可 `extends` 内置样式或其他自定义样式。
- 配色中的图片路径相对 `backgrounds/` 目录，例如 `思无邪/纯真/灰白/zj.9.png`。

### 布局构造器

新布局优先使用 `layouts/factory.lua` 和 `layouts/kit.lua`：

```lua
local K = require("layouts.factory")
local Kit = require("layouts.kit")
local F = require("style.metrics")

local kb = K.keyboard {
  name = "示例布局",
  rows = {
    Kit.row({
      Kit.letter("q", { tap = "q", label = "Q", popup = { "Q" } }),
      Kit.letter("w", { tap = "w", label = "W", popup = { "W" } }),
      K.backspace {}
    })
  }
}
```

- `K.keyboard(t)`：填充公共键盘字段。
- `K.extend(base, t)`：基于已有布局派生变体。
- `K.key(id, opts)`：按键样式 + 局部覆盖。
- `K.shift` / `K.backspace` / `K.space` / `K.text` / `K.spacer`：常用按键。
- `Kit.letter(style, spec)`：紧凑声明式按键，支持 `tap`、`long`、`up`/`down`、`label`、`symbol`、`popup`、`hint`、`font`、`width` 等。
- `Kit.row(keys, opts)`：构造一行按键。
- 度量常量集中在 `style/metrics.lua`（`offset` / `width` / `size` / `height`），布局中不要写散落的数字字面量。

### 颜色与图片格式

- 颜色支持 `#RRGGBB`、`#AARRGGBB`、`0xRRGGBB`、`0xAARRGGBB`、颜色名或调色板 token。
- 按键或配色中的图片路径相对 `backgrounds/`，使用 `.9.png` 九宫格资源。

## 校验

在 `themes/` 目录下运行 LuaLS 检查：

```bash
lua-language-server --check=. --checklevel=Hint --logpath=/tmp/luals
```

说明：

- `.luarc.json` 已配置 Lua 5.5，并忽略旧备份目录；`doc/theme-dsl.lua` 提供类型补全和字段文档。
- 旧脚本 `rime-config/tools/theme_check.lua` 是重构前的检查器，已不适用于当前目录式主题。
- 主题内容完整校验以 LyraIME 的 `ThemeChecker` 与 `theme_stdlib.lua` 为准。
