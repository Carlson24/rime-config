// SPDX-License-Identifier: GPL-3.0-or-later
// 计算器动作与数学函数

local Keyboards = import 'lib/actions/keyboards.libsonnet';

local calcFunc(name, expr=null) = {
  label: name,
  popup_label: name,
  text: (if expr == null then name else expr) + '(){Left}',
};

local FUNCTIONS = [
  'avg', 'ncdf', 'sum', 'mul', 'sqrt', 'hypot',
  'mod', 'exp', 'expm1', 'erf', 'erfc', 'pow',
  'sin', 'cos', 'tan', 'asin', 'acos', 'atan',
  'atan2', 'log', 'logn', 'ceil', 'floor', 'shl', 'shr',
];

local upperFirst(name) =
  std.asciiUpper(std.substr(name, 0, 1)) + std.substr(name, 1, std.length(name) - 1);

local functionActions = {
  [upperFirst(name)]: calcFunc(name)
  for name in FUNCTIONS
};

functionActions + {
  D2R: calcFunc('d2r', 'deg2rad'),
  R2D: calcFunc('r2d', 'rad2deg'),
  Calculator: {
    label: 'ic@calculator-variant',
    sequence: [Keyboards.KeyboardCalculator, 'V'],
  },
}
