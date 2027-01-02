// SPDX-License-Identifier: GPL-3.0-or-later
// 预设键盘注册表：基础布局作为内部 templates，派生布局以紧凑 extends 补丁输出。

local baseTemplates = {
  _base_14keys_num: import 'layouts/NekoCatppuccin/keyboards/base/14keys_num.libsonnet',
  _base_14keys_num_sidebar: import 'layouts/NekoCatppuccin/keyboards/base/14keys_num_sidebar.libsonnet',
  _base_17keys_num: import 'layouts/NekoCatppuccin/keyboards/base/17keys_num.libsonnet',
  _base_18keys_num: import 'layouts/NekoCatppuccin/keyboards/base/18keys_num.libsonnet',
  _base_26keys_7x4: import 'layouts/NekoCatppuccin/keyboards/base/26keys_7x4.libsonnet',
  _base_26keys_num: import 'layouts/NekoCatppuccin/keyboards/base/26keys_num.libsonnet',
  _base_t9: import 'layouts/NekoCatppuccin/keyboards/base/t9.libsonnet',
  _base_lssp: import 'layouts/NekoCatppuccin/keyboards/lssp/base.libsonnet',
};

local staticLayouts = {
  default: { extends: '_base_26keys_num' },
  wanxiang_pro: { extends: '_base_26keys_num' },
  wanxiang_t9: { extends: '_base_t9' },

  calculator: import 'layouts/NekoCatppuccin/keyboards/special/calculator.libsonnet',
  editor: import 'layouts/NekoCatppuccin/keyboards/special/editor.libsonnet',
  number: import 'layouts/NekoCatppuccin/keyboards/special/number.libsonnet',
  settings: import 'layouts/NekoCatppuccin/keyboards/special/settings.libsonnet',
  t9_number: import 'layouts/NekoCatppuccin/keyboards/special/number_t9.libsonnet',

  english: import 'layouts/NekoCatppuccin/keyboards/base/english.libsonnet',
  wanxiang_t9_26: import 'layouts/NekoCatppuccin/keyboards/base/t9_26.libsonnet',
  wanflypy_9keys: import 'layouts/NekoCatppuccin/keyboards/base/t9_flypy.libsonnet',

  wanflypy: import 'layouts/NekoCatppuccin/keyboards/hints/26keys_num_hint_flypy.libsonnet',
  wanflypy_18keys: import 'layouts/NekoCatppuccin/keyboards/hints/18keys_num_hint_flypy.libsonnet',
  wanflypy_14keys: import 'layouts/NekoCatppuccin/keyboards/hints/14keys_num_sidebar_hint_flypy.libsonnet',
  wanflypy_26keys: import 'layouts/NekoCatppuccin/keyboards/hints/26keys_7x4_hint_flypy.libsonnet',
  wanflypy_r14keys: import 'layouts/NekoCatppuccin/keyboards/hints/14keys_num_hint_flypy.libsonnet',
  wanxiang_tiger: import 'layouts/NekoCatppuccin/keyboards/hints/26keys_num_hint_tiger.libsonnet',
  wanxiang_l17keys: import 'layouts/NekoCatppuccin/keyboards/hints/17keys_num_hint.libsonnet',

  triple_pinyin_lssp: import 'layouts/NekoCatppuccin/keyboards/lssp/hint.libsonnet',
  wanlssp: import 'layouts/NekoCatppuccin/keyboards/lssp/dynamic_first.libsonnet',
};

local dynamic = import 'layouts/NekoCatppuccin/lib/lssp_factory.libsonnet';

{
  templates: baseTemplates + dynamic.templates,
  keyboards: staticLayouts + dynamic.keyboards,
}
