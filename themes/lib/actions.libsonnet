// SPDX-License-Identifier: GPL-3.0-or-later
// 动作门面：聚合各领域动作模块并导出 A

local basic = import 'lib/actions/basic.libsonnet';
local editing = import 'lib/actions/editing.libsonnet';
local keyboards = import 'lib/actions/keyboards.libsonnet';
local navigation = import 'lib/actions/navigation.libsonnet';
local input = import 'lib/actions/input.libsonnet';
local calculator = import 'lib/actions/calculator.libsonnet';

basic + editing + keyboards + navigation + input + calculator
