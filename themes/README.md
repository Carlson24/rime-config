# LyraIME 主题

本目录包含 LyraIME/Trime 的 Lua 视觉主题、独立键盘布局包、共享 Lua 库、配套背景资源、类型文档与编辑器配置。

## 目录结构

```text
rime-config/
└── themes/
    ├── .luarc.json                    # LuaLS 配置（类型、模块路径与格式化规则）
    ├── README.md
    ├── .opencode/skills/lyraime-theme/SKILL.md  # 主题 DSL 参考与检查清单
    ├── lib/                           # 主题与布局共享运行时库
    │   ├── actions/                   # 共享动作库（basic/editing/keyboards/navigation/input/calculator）
    │   └── layout_metrics.lua         # 布局字号、宽度、偏移、行高、缩放常量
    ├── NekoCatppuccin/                # 视觉主题（目录式入口）
    │   ├── theme.lua                  # 主主题入口
    │   ├── colors/
    │   │   ├── builder.lua            # 亮暗配对、图片路径与公共默认色
    │   │   ├── palettes/              # latte / mocha 调色板
    │   │   ├── schemes.lua            # 配色方案汇总
    │   │   └── schemes/               # 各系列配色（hbhh/lzyy/xgsq/fgly/sld/zjsh/rainbow）
    │   ├── style.lua                  # GeneralStyle 全局样式
    │   ├── candidates.lua             # 候选工具栏与长按菜单样式
    │   └── toolbar.lua                # 顶部工具栏样式模板
    ├── layouts/
    │   └── NekoCatppuccin/            # 独立键盘布局包
    │       ├── layouts.lua            # 布局包入口
    │       ├── key_list.lua           # 工具栏/候选菜单预设按键列表
    │       ├── liquid_keyboards.lua   # 液态键盘分类入口
    │       ├── lib/
    │       │   ├── factory.lua        # K.keyboard/K.extend/K.key 等基础构造器
    │       │   ├── kit.lua            # Kit.letter/Kit.row/Kit.text 声明式辅助
    │       │   ├── hint_overlay.lua   # 助记布局差异覆盖
    │       │   ├── rows.lua           # 数字行、选字行与底部操作行
    │       │   ├── registry.lua       # 预设键盘注册表
    │       │   └── lssp_factory.lua   # 李氏三拼动态布局生成工厂
    │       ├── keyboards/
    │       │   ├── base/              # 基础布局
    │       │   ├── hints/             # 助记布局与 14keys_flypy 共享模块
    │       │   ├── lssp/              # 李氏三拼布局
    │       │   └── special/           # 计算器、编辑、数字、设置
    │       └── data/
    │           ├── lssp.lua           # 李氏三拼共享拼音数据
    │           └── liquid/            # 液态键盘字符集数据
    ├── backgrounds/                   # 背景与九宫格图片资源
    ├── doc/theme-dsl.lua              # DSL 权威类型/字段文档（自动生成）
    ├── fcitx5-latte/                  # 桌面端 fcitx5 主题（保留参考，与 LyraIME 运行时无关）
    ├── fcitx5-mocha/
    └── old-theme.tar.zst              # 旧主题备份归档（保留参考，不参与运行时加载）
```

## 主题与布局代码组织约定

- 视觉主题位于 `themes/<id>/`，入口为 `theme.lua`；配色构造器统一放在 `colors/builder.lua`，新增配色系列需在 `colors/schemes/` 新增模块并登记到 `colors/schemes.lua`，配色 `id` 必须唯一。
- 独立布局包位于 `themes/layouts/<id>/`，入口为 `layouts.lua`；新增键盘布局模块需在 `lib/registry.lua` 中注册，布局 `id` 必须唯一。
- 共享 Lua 库位于 `themes/lib/`；布局度量与字号常量集中在 `themes/lib/layout_metrics.lua`，布局模块优先引用命名常量。
- 配色图片路径相对 `themes/backgrounds/`（或主题目录下 `<id>/backgrounds/`）解析；`themes/backgrounds/` 为本地未跟踪素材，不随仓库提交。
- 主题与布局包的字段定义以 `doc/theme-dsl.lua` 为准；修改 LyraIME schema 后需重新生成并同步该文件。

## 运行时约束

- 当前 App 包名为 `com.carlson.lyraime`：正式输入法组件为 `com.carlson.lyraime/com.carlson.lyraime.ime.core.TrimeInputMethodService`，调试版为 `com.carlson.lyraime.debug/com.carlson.lyraime.ime.core.TrimeInputMethodService`；调试版主题目录为 `<files>/themes`（`com.carlson.lyraime.debug` 的应用专属外部目录）。
- 主题可使用单文件 `<themes>/<id>.lua` 或目录式 `<themes>/<id>/theme.lua`。
- 当前主主题 `NekoCatppuccin` 使用目录式入口 `NekoCatppuccin/theme.lua`。
- 主题模块通过主题相对路径 `require("模块路径")` 加载，搜索目录为入口所在目录及其所有子目录。
- 共享 Lua 库位于 `<themes>/lib/`，主题和布局包均可通过 `require("actions")`、`require("layout_metrics")` 等引用；运行时同时保留 `<themes>/layouts/lib/` 兼容搜索路径。共享库变更会使主题、布局包、按键列表与液态分类缓存失效。
- 键盘布局包与视觉主题独立：仓库中位于 `themes/layouts/<id>/`，运行时位于 `<files>/themes/layouts/<id>/`。
- 布局包入口为 `<themes>/layouts/<id>/layouts.lua`，返回 `layout_package { keyboards = ... }`；布局包搜索目录为包目录及其子目录。包内模块使用命名空间路径，例如 `require("lib.factory")`、`require("keyboards.base.26keys_num")`、`require("data.liquid.symbols")`。
- 主题、布局包、按键列表与液态键盘的缓存统一位于 `<files>/themes/build/`：`theme_<id>.json`、`layout_<id>.json`、`key_list_<id>.json`、`liquid_keyboards_<id>.json`。
- 按键列表与液态键盘分类不属于 `layout_package`：分别由 `<themes>/layouts/<id>/key_list.lua`、`<themes>/layouts/<id>/liquid_keyboards.lua` 独立加载并独立缓存，不写入 `layouts.lua`。
- 主题与布局包不再提供 `keyboard_height` / `keyboard_height_land`，键盘高度由 App 百分比设置提供。
- 键盘导航栏由布局包 `TextKeyboard.navbar`（默认 `false`）控制；例如“设置与导航”键盘设置 `navbar = true`。
- 布局包中的内部动态键盘通过 `TextKeyboard.dynamic_original` 指向原始布局 id；布局选择器与键盘布局顺序会按旧规则将其折叠为原始布局，只显示一次，不再列出内部动态布局。
- 布局包存在 `A.LayoutReload` / `A.ReloadAll` 动作：`LayoutReload` 使用 `command = "set_layout", option = "$reload"` 强制刷新当前布局包及关联缓存；`ReloadAll` 使用 `command = "reload_all"` 同时刷新主题与布局包，只重建一次输入视图。设置键盘“刷新”与默认弹出菜单使用 `A.ReloadAll`。
- 侧栏结构、几何、符号与圆角参数（全部 `sidebar_*`）由布局包的 `TextKeyboard` 字段提供，App 不再提供侧栏覆盖。
- 工具栏/候选栏/候选菜单的预设按键列表在 App 设置中以图形化界面选择启用项与顺序；视觉样式仍由主题提供。
- 主题 `toolbar.lua` 与 `candidates.lua` 的 `buttons` 仅作为按钮样式模板（背景、前景颜色、字号、内边距、尺寸），不再定义 `action`、长按动作或图标；动作与图标由布局包 `key_list.lua` 提供。
- 顶部工具栏默认不启用主按钮和普通按钮，需由 App 偏好 `toolbar_selected_keys` 选择；样式的 `primary_button`、`buttons` 与 `back_style` 仍由主题提供。
- 候选栏按钮可通过 `key_list.lua` 中预设的 `default = true` 标记默认启用。
- 主题 `candidates_tool` 只保留候选栏按钮样式模板与长按菜单文字样式；默认 `popup` 菜单、默认 `popup_width`、`popup_by_type` 均已迁移到 App，主题中填写这些字段会触发校验迁移提示。
- 默认候选长按菜单由 App 设置管理；默认宽度由 App 设置提供，默认为 `65dp`（可在候选长按菜单设置页调整）。用户可在 App 中自定义默认菜单、候选类型、各类型菜单和类型 `popup_width`；类型宽度为 0 或未设置时使用 App 配置的默认宽度，未匹配类型时使用默认菜单与默认宽度。
- 默认长按菜单为空时，长按候选显示仅含“忘记此词”的菜单，必须手动点击该项才会删除候选。
- 液态键盘分类定义位于布局包，App 设置可启用及排序分类；网格 `columns`、`rows`、`bottom_padding` 由 App 设置提供。
- 键盘高度由 App 设置以百分比提供（竖屏/横屏分别设置，基准为当前方向屏幕总高度），主题与布局不再提供 `keyboard_height` / `keyboard_height_land`。
- 候选栏/注释区几何与显示参数、布局包默认选择均由 App 设置提供；主题不再包含 `layout_package` 与 `liquid_keyboard`。
- 旧版本设备上位于 `<files>/layouts/` 的布局目录会在启动时迁移到 `<files>/themes/layouts/`。
- 主题根字段 `preset_keyboards` 与 `keyboard_order` 已移除；旧主题中的这些字段会触发主题校验迁移提示。
- 背景图片按相对路径查找，优先级为：`<themes>/<id>/backgrounds/<background_folder>/<value>`、`<themes>/<id>/backgrounds/<value>`、`<themes>/backgrounds/<background_folder>/<value>`、`<themes>/backgrounds/<value>`；主题自带背景可覆盖共享 `backgrounds/` 资源，`backgrounds/` 中的共享资源不能随意移动。
- `fcitx5-*` 是桌面端 fcitx5 主题，`old-theme.tar.zst` 是旧主题备份；两者仅保留在仓库中作参考，与 LyraIME 运行时无关。
- `preset_keys`、`fallback_colors`、`_key_colors.lua` 等旧结构已经移除；动作改用 `action { ... }`，颜色回退使用内置规则。
- 字段定义以 `doc/theme-dsl.lua` 为准；该文件由 LyraIME 的 `script/generate_theme_schema.py` 根据 `schema/theme-schema.json` 自动生成，修改 schema 后运行 `./gradlew :app:generateThemeSchema` 并同步本目录副本。

## 当前 DSL 速览

主题根表由 `theme { ... }` 声明：

```lua
local theme = theme {
  name = "MyTheme",
  version = "1.0",
  author = "Author",
  style = require("style"),
  appearance = {
    light = "default",
    dark = "default_dark"
  },
  palettes = {
    latte = palette(require("colors.palettes.latte")),
    mocha = palette(require("colors.palettes.mocha"))
  },
  preset_color_schemes = require("colors.schemes"),
  key_styles = {
    -- 可选：覆盖或扩展内置按键样式
  },
  candidates_tool = require("candidates"),
  tool_bar = require("toolbar")
}

return theme
```

独立布局包入口 `themes/layouts/<id>/layouts.lua`：

```lua
return layout_package {
  name = "NekoCatppuccin",
  keyboards = require("lib.registry")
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
| `key_list(t)` | 声明布局包按键列表预设 |
| `liquid_keyboards(t)` | 声明液态键盘分类列表 |
| `merge(a, b)` / `insert(t, pos, val)` | 深度合并 / 数组插入 |
| `require(name)` | 加载相对模块 |

### 主题继承

主题可通过 `extends` 继承其他主题，子主题只需声明前 20 行差异字段；平板等变体可直接作为独立主题维护，旧 `NekoCatppuccinPad.lua` 已删除。

### 布局包与按键列表

- 布局包与视觉主题分别选择、分别缓存；默认布局包由 App 设置决定。
- 布局顺序已迁移到 App 设置中管理（「主题 → 键盘布局顺序」）。
- `key_list.lua` 声明 `toolbar`、`candidate_bar`、`candidate_popup` 三个 section；推荐统一使用分组表 `{ ["组名"] = KeyPreset[] }`（兼容旧扁平数组）。`["default"]` 是保留关键字，未分组条目和 `default` 组均归一化为 `group = "默认"`，分组顺序为 `"默认"` 优先、其余按组名排序。App 设置只负责选择启用项和排序；`default = true` 可标记候选栏默认启用的预设。
- `liquid_keyboards.lua` 聚合 `data/liquid/*` 中的分类数据，支持普通字符集、符号、历史记录等分类。
- 旧主题中的 `keyboard_order`、`preset_keyboards`、`layout_package`、`liquid_keyboard` 字段会触发主题校验迁移提示。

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

共享动作库位于 `themes/lib/actions/`，各模块返回动作表，由 `init.lua` 聚合为 `require("actions")` 门面；布局包只引用 `actions`，不直接依赖模块内部加载顺序。`A.OpenLogcat` 使用当前应用组件 `com.carlson.lyraime/com.carlson.lyraime.ui.main.LogActivity`。

### 配色与内置逐键样式

- 一个 `ColorScheme` 包含 `name`、`appearance`、`pair`、`palette` 和 `colors`。
- `colors` 中除基础 66 个语义颜色角色外，还支持内置的 102 个按键/分组 id × 7 个颜色后缀（如 `q_key_back_color`、`func_hilited_key_text_color`、`colon_key_back_color`）。
- 内置样式可直接在按键上使用，例如 `key { style = "q", ... }`、`key { style = "enter", ... }`：
  - 主题显式 `key_styles[name]` 优先于内置样式；
  - 内置样式按父样式链回退（如 `q → top_row → mainkey → default`）；
  - 主题自定义 `key_styles` 可 `extends` 内置样式或其他自定义样式。
- 省略 `style` 时自动从 `actions.click` 派生样式：
  - 字母 `q`/`Q` → `q`，数字 `0`–`9` → `num0`–`num9`，小键盘 → `kp0`–`kp9`；
  - 功能键映射到 `space`、`enter`、`backspace`、`shift`、`ctrl`、`alt`、`tab`、`escape`、`delete`、方向键等内置样式；
  - 32 个可打印 ASCII 标点/符号映射到规范样式名：
    `,`→`comma`、`.`→`period`、`/`→`slash`、`;`→`semicolon`、`:`→`colon`、`'`→`apostrophe`、`"`→`quotedbl`、`[`/`]`→`bracketleft`/`bracketright`、`{`/`}`→`braceleft`/`braceright`、`\`→`backslash`、`|`→`bar`、`` ` ``→`grave`、`~`→`asciitilde`、`!`→`exclam`、`@`→`at`、`#`→`numbersign`、`$`→`dollar`、`%`→`percent`、`^`→`asciicircum`、`&`→`ampersand`、`*`→`asterisk`、`(`/`)`→`parenleft`/`parenright`、`-`→`minus`、`_`→`underscore`、`+`→`plus`、`=`→`equal`、`<`/`>`→`less`/`greater`、`?`→`question`；
  - 这些符号样式父级均为 `func`，未单独配置颜色时自动回退 `func` 颜色。
- 优先级：逐键显式独立颜色（`key_*_color` / `hilited_key_*_color` / `border.color`） > 显式 `style`（含 `style = "default"`） > 从 `actions.click` 派生样式 > `default`。
- 内置样式按父样式链回退（如 `q → top_row → mainkey → default`）；主题自定义 `key_styles` 可 `extends` 内置样式或其他自定义样式。
- 配色中的图片路径相对主题背景目录或全局 `backgrounds/` 目录查找，例如 `思无邪/纯真/灰白/zj.9.png`；主题目录下的 `<id>/backgrounds/` 优先于全局 `backgrounds/`。

### 布局构造器

新布局优先使用 `layouts/NekoCatppuccin/lib/factory.lua`、`layouts/NekoCatppuccin/lib/kit.lua`、`layouts/NekoCatppuccin/lib/rows.lua` 与 `themes/lib/layout_metrics.lua`：

```lua
local K = require("lib.factory")
local Kit = require("lib.kit")
local F = require("layout_metrics")
local Rows = require("lib.rows")

local kb = K.keyboard {
  name = "示例布局",
  rows = {
    Rows.number_row(),
    Kit.row({
      Kit.letter({ tap = "q", up = "`", label = "Q", symbol = "`", popup = { "Q" } }),
      Kit.letter({ tap = "w", up = "~", label = "W", symbol = "~", popup = { "W" } }),
      K.backspace {}
    }),
    Rows.action_row({ mode_switch = true })
  }
}
```

- `K.keyboard(t)`：填充公共键盘字段。
- `K.extend(base, t)`：基于已有布局派生变体。
- `K.key(id, opts)`：指定样式角色并合并局部覆盖。
- `K.shift` / `K.backspace` / `K.space` / `K.spacer`：常用按键构造器。
- `K.simple_hint(text)` / `K.hint_builder(base)`：简短助记与分段助记构造器。
- `Kit.letter(spec)`：紧凑声明式按键，支持 `tap`、`long`、`up`/`down`、`label`、`symbol`、`popup`、`hint`、`font`、`width` 等；省略样式时由 `click` 自动派生。需要覆盖样式时使用 `Kit.letter(style, spec)`（如 `"kp1"`）。
- `Kit.text(label, click, opts)`：简单文字标签按键。
- `Kit.row(keys, opts)`：构造一行按键。
- `lib/hint_overlay.lua` 的 `Overlay.apply(base, spec)` 使用 `hints = { [行] = { [列] = 文本 } }` 声明助记覆盖、`rows = { [行] = KeyboardRow }` 声明显式行覆盖，其余顶层字段作为键盘字段覆盖（如 `sidebar_layout`）。
- `Rows.number_row()` / `Rows.composing_row` / `Rows.action_row(opts)`：共享数字行、选字行和操作行。
- 预设布局统一在 `lib/registry.lua` 中注册，派生变体（`english`、`t9_number`、动态 `lssp_*`）也在此集中处理。
- 度量常量集中在 `themes/lib/layout_metrics.lua`（`offset` / `width` / `size` / `scale` / `height`），布局中不要写散落的数字字面量。
- 修改主题或布局 Lua 文件后可使用 LuaLS（读取 `themes/.luarc.json` 中的 `format.defaultConfig`）格式化；不要手改自动生成的 `doc/theme-dsl.lua`。

### 颜色与图片格式

- 颜色支持 `#RRGGBB`、`#AARRGGBB`、`0xRRGGBB`、`0xAARRGGBB`、颜色名或调色板 token。
- 按键或配色中的图片路径相对主题 `backgrounds/` 或全局 `backgrounds/` 查找，使用 `.9.png` 九宫格资源；主题目录下的 `<id>/backgrounds/` 优先。

## 校验

在 `themes/` 目录下运行 LuaLS 检查：

```bash
lua-language-server --check=. --checklevel=Hint --logpath=/tmp/luals
```

说明：

- `.luarc.json` 已配置 Lua 5.5、共享库与包内模块搜索路径以及格式化规则（2 空格缩进、双引号、80 列等）；`doc/theme-dsl.lua` 提供类型补全和字段文档。
- 在 `rime-config/` 下可运行轻量主题检查脚本：
  ```bash
  lua5.5 tools/theme_check.lua
  ```
  检查主题与布局包能否加载、配色/布局/按键列表/液态键盘 id 是否唯一、配色背景引用是否存在，以及 `colors/schemes/` 模块是否都登记在 `colors/schemes.lua`。
- 主题内容完整校验以 LyraIME 的 `ThemeChecker` 与 `theme_stdlib.lua` 为准。
- 修改共享库或布局包后，可在真机清除 `<files>/themes/build` 后重启 App 触发缓存重建。
