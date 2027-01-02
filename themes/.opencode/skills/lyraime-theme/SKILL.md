---
name: lyraime-theme
description: LyraIME/Trime 键盘主题 Jsonnet DSL 参考与检查清单。编写或调试 theme.jsonnet、布局包、配色、按键列表、液态键盘时使用。字段级细节以 LyraIME 的 schema/theme-schema.json 与 doc/theme-defaults.md 为准。
---

# LyraIME 键盘主题（Jsonnet）

主题与布局包由 LyraIME 的 `jsonnet_theme_jni` 求值，求值结果直接是符合 `schema/theme-schema.json` 的 JSON 对象；不存在 Lua 沙箱、隐式归一化或动作去重。

## 入口文件

- 视觉主题：`NekoCatppuccin/theme.jsonnet`；单文件主题为 `<themes>/<id>.jsonnet`。
- 布局包：`layouts/<id>/layouts.jsonnet`。
- 按键列表：`layouts/<id>/key_list.jsonnet`。
- 液态键盘：`layouts/<id>/liquid_keyboards.jsonnet`。
- 可复用模块使用 `.libsonnet`。
- import 路径相对于 `themes/` 根目录；`import 'lyra.libsonnet'` 提供 `scheme()`、`merge()`、`insert()` 辅助函数。

## 视觉主题

主题根对象字段见 `schema/theme-schema.json`（`Theme`），不要写 `preset_keyboards`、`keyboard_order`、`layout_package`、`liquid_keyboard`、`preset_keys`、`fallback_colors` 等已移除字段。

配色方案直接写规范结构：

```jsonnet
local lyra = import 'lyra.libsonnet';

preset_color_schemes: [
  lyra.scheme('default', {
    name: '灰白',
    appearance: 'light',
    pair: 'default_dark',
    palette: 'latte',
    colors: {
      back_color: '#FDFDFD',
      text_color: '#535353',
    },
  }),
],
```

颜色角色允许自定义逐键扩展，例如 `q_key_back_color`、`func_hilited_key_back_color`。图片路径相对 `backgrounds/` 解析。

## 布局包与继承

`layouts/<id>/layouts.jsonnet` 返回：

```jsonnet
{
  name: 'NekoCatppuccin',
  templates: {
    internal_template: {
      extends: 'base_layout',
      rows: [null, { keys: [null, { label: [{ text: 'x' }] }] }],
    },
  },
  keyboards: {
    base_layout: { /* TextKeyboard */ },
    child_layout: {
      extends: 'internal_template',
      name: '子布局',
      rows: [null, { keys: [null, { label: [{ text: 'y' }] }] }],
    },
  },
}
```

继承规则（由 `LayoutPackageLoader` 展开）：

- 对象字段递归合并；数组按下标合并，`null` 保留基类对应项，尾部 `null` 裁剪；
- `templates` 仅用于继承，展开后不进入布局列表；
- 键对象常用字段：`style`、`actions`、`label`/`ascii_label`/`label_symbol`/`hint`、`width`、`spacer`、`popup`、`dynamic`、`offset`、`fonts`、`border`、逐键颜色覆盖；
- `dynamic` 指向另一个布局 id，`.original` 表示返回原布局；
- `dynamic_original` 用于把内部动态布局从布局选择列表里隐藏；
- `key_list.jsonnet` 三段 `toolbar`、`candidate_bar`、`candidate_popup` 使用扁平 `KeyPreset[]`，每项自带 `group` 和唯一 `id`；
- `liquid_keyboards.jsonnet` 直接返回分类数组，分类 `id` 必须唯一非空。

NekoCatppuccin 的 `keyboards/base/` 基础布局作为内部 `templates`（`_base_*`），助记/变体布局以紧凑 `extends` 补丁继承这些模板。数字行、选字行与底部 actions 行由 `lib/rows.libsonnet` 共享，尺寸、宽度、偏移、字号与缩放引用 `lib/layout_metrics.libsonnet`，不要在各布局中重复内联；三拼动态第二/第三码布局由 `lib/lssp_factory.libsonnet` 读取 `data/lssp.libsonnet` 生成补丁并继承 `wanlssp`，不要手工展开成完整键盘。

## 字段文档

- 字段结构：LyraIME `schema/theme-schema.json`
- 字段说明与默认值：LyraIME `doc/theme-defaults.md`

## 检查清单

1. 入口文件名和扩展名正确（`.jsonnet` / `.libsonnet`）。
2. 运行 LyraIME `./gradlew :app:test`，并用 `jsonnet -J themes -J <LyraIME>/app/src/main/builtin-assets/theme <入口文件>` 检查求值。
3. 修改 `data/lssp.libsonnet` 或 `lssp_factory.libsonnet` 后确认动态布局补丁仍能被 `extends` 正确展开。
4. 布局包修改后清除设备 `<files>/themes/build/layout_NekoCatppuccin.json` 缓存再重载。
