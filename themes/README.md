# LyraIME Jsonnet 主题

本目录包含 LyraIME 的 Jsonnet 视觉主题、独立键盘布局包、共享动作库与配套背景资源。主题不再使用 Lua 运行时。

## 目录结构

```text
themes/
├── NekoCatppuccin/                  # 视觉主题
│   ├── theme.jsonnet                # 主题入口
│   ├── style.libsonnet              # GeneralStyle
│   ├── toolbar.libsonnet            # 顶部工具栏视觉样式
│   ├── candidates.libsonnet         # 候选栏与长按菜单视觉样式
│   └── colors/
│       ├── builder.libsonnet        # 亮暗配对、默认色与背景图片路径
│       ├── palettes/                # latte / mocha 调色板
│       ├── schemes.libsonnet        # 配色汇总入口
│       └── schemes/                 # 各系列配色
├── layouts/
│   └── NekoCatppuccin/              # 独立键盘布局包
│       ├── layouts.jsonnet          # 布局包入口（templates + keyboards）
│       ├── key_list.jsonnet         # 预设按键列表
│       ├── liquid_keyboards.jsonnet # 液态键盘分类
│       ├── data/                    # lssp / liquid 数据
│       ├── keyboards/               # 静态键盘布局数据
│       └── lib/
│           ├── registry.libsonnet   # 静态布局注册与动态补丁汇总
│           └── lssp_factory.libsonnet # 动态三拼布局的紧凑补丁生成
├── lib/
│   ├── actions.libsonnet            # key_list / 布局共用的动作库
│   ├── layout_metrics.libsonnet     # 字号、宽度、偏移、缩放与行高度量常量
│   └── rows.libsonnet               # 共享数字行、选字行与底部 actions 行
└── backgrounds/                     # 背景与九宫格图片资源
```

## 文件与 import 约定

- 入口文件使用 `.jsonnet`：`theme.jsonnet`、`layouts.jsonnet`、`key_list.jsonnet`、`liquid_keyboards.jsonnet`。
- 被 import 的模块使用 `.libsonnet`。
- import 路径统一相对于 `themes/` 根目录，例如：
  - `import 'NekoCatppuccin/colors/builder.libsonnet'`
  - `import 'layouts/NekoCatppuccin/data/lssp.libsonnet'`
  - `import 'lib/actions.libsonnet'`
  - `import 'lyra.libsonnet'`（LyraIME 内置辅助库：`scheme`、`merge`、`insert`）
- 主题根对象直接使用 JSON Schema 的规范字段，不再存在隐式归一化函数。

## 布局包与键盘继承

`layouts/NekoCatppuccin/layouts.jsonnet` 返回：

```jsonnet
{
  name: 'NekoCatppuccin',
  templates: { /* 内部模板，展开后不会出现在布局列表中 */ },
  keyboards: { /* 布局 id -> 键盘定义 */ },
}
```

键盘定义可以声明 `extends`（字符串或字符串数组），由 App 的 `LayoutPackageLoader` 在读取后展开：

- 对象字段递归深度合并；
- 数组按下标合并，`null` 表示保留基类对应项，尾部多余 `null` 会被裁剪；
- `templates` 只参与继承解析，不进入最终布局列表；
- 展开结果再经过 schema 校验与 Kotlin 模型解码。

`keyboards/base/` 下的基础布局作为内部 `templates`（`_base_14keys_num`、`_base_26keys_num`、`_base_t9`、`_base_lssp` 等）加载，只在 App 展开阶段参与继承，不会出现在布局列表中。数字行、选字行与底部 actions 行统一由 `lib/rows.libsonnet` 构造，尺寸、宽度、偏移与字号引用 `lib/layout_metrics.libsonnet`；助记/变体布局（`hints/`、`t9_26`、`t9_flypy`、`english` 等）以紧凑 `extends` 补丁声明差异；李氏三拼动态第二/第三码键盘通过 `lib/lssp_factory.libsonnet` 读取 `data/lssp.libsonnet` 生成补丁，并继承 `wanlssp` 与内部模板。特殊键盘（计算器、编辑器、数字、设置）直接保存完整规范数据。

## 校验

在 LyraIME 仓库中：

```bash
./gradlew :app:test
./gradlew :app:checkThemeSchema
```

本仓库中可用 Jsonnet 直接求值检查语法：

```bash
jsonnet -J themes -J <LyraIME>/app/src/main/builtin-assets/theme themes/NekoCatppuccin/theme.jsonnet > /dev/null
jsonnet -J themes -J <LyraIME>/app/src/main/builtin-assets/theme themes/layouts/NekoCatppuccin/layouts.jsonnet > /dev/null
```

真机调试时，将主题目录放到：

```text
Android/data/com.carlson.lyraime.debug/files/themes/
```

并在设置中选择主题 `NekoCatppuccin` 与布局包 `NekoCatppuccin`。
