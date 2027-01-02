// SPDX-License-Identifier: GPL-3.0-or-later
// NekoCatppuccin 独立键盘布局包

local registry = import 'layouts/NekoCatppuccin/lib/registry.libsonnet';

{
  name: 'NekoCatppuccin',
  templates: registry.templates,
  keyboards: registry.keyboards,
}
