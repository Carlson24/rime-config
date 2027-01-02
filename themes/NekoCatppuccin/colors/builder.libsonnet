// SPDX-License-Identifier: GPL-3.0-or-later
// 配色方案构造器：统一背景图片路径、亮暗配对与公共默认颜色

local get(o, k) = if std.isObject(o) && std.objectHas(o, k) then o[k] else null;

local IMAGE_ROLES = {
  candidate_background: 'ztl.9.png',
  key_back_color: 'zj.9.png',
  hilited_key_back_color: 'zjh.9.png',
  off_key_back_color: 'gn.9.png',
  hilited_off_key_back_color: 'zjh.9.png',
  clipboard_entry_back_color: 'zj.9.png',
  hilited_clipboard_entry_back_color: 'zjh.9.png',
  clipboard_category_back_color: 'zj.9.png',
  clipboard_category_selected_back_color: 'zjh.9.png',
  sidebar_back_color: 'zj.9.png',
  liquid_keyboard_background: 'zj.9.png',
  func_key_back_color: 'gn.9.png',
};

local LITERAL_DEFAULTS = {
  hilited_candidate_back_color: '0x00',
  label_color: '#2E81FF',
  hilited_label_color: '#2E81FF',
};

local IMAGE_SUFFIXES = ['.9.png', '.png', '.webp', '.jpg', '.gif', '.svg'];

local endsWith(value, suffix) =
  local lv = std.length(value);
  local ls = std.length(suffix);
  lv >= ls && std.substr(value, lv - ls, ls) == suffix;

local isImageName(value) =
  local lower = std.asciiLower(value);
  std.length(std.filter(function(suffix) endsWith(lower, suffix), IMAGE_SUFFIXES)) > 0;

local resolveImage(dir, value) =
  if std.isString(value) && isImageName(value) && std.length(std.split(value, '/')) == 1 then
    dir + value
  else
    value;

local imageDefaults(dir) = {
  [role]: dir + IMAGE_ROLES[role]
  for role in std.objectFields(IMAGE_ROLES)
};

local fillDefault(colors, role, value) =
  if value != null && !std.objectHas(colors, role) then
    colors + { [role]: value }
  else
    colors;

local build(spec, appearance, pair) =
  local dir = if get(spec, 'dir') != null then spec.dir else '';
  local specColors = if get(spec, 'colors') != null then spec.colors else {};
  local overrideColors = {
    [role]: resolveImage(dir, specColors[role])
    for role in std.objectFields(specColors)
  };
  local baseColors = imageDefaults(dir) + LITERAL_DEFAULTS + overrideColors;
  local colors = fillDefault(
    fillDefault(
      fillDefault(
        fillDefault(
          fillDefault(
            fillDefault(baseColors, 'candidate_text_color', get(baseColors, 'text_color')),
            'key_symbol_color',
            get(baseColors, 'key_text_color')
          ),
          'hilited_comment_text_color',
          get(baseColors, 'hilited_candidate_text_color')
        ),
        'comment_text_color',
        get(baseColors, 'hilited_text_color')
      ),
      'popup_back_color',
      get(baseColors, 'back_color')
    ),
    'liquid_keyboard_divider_color',
    get(baseColors, 'back_color')
  );
  {
    name: if get(spec, 'name') != null then spec.name else '',
    appearance: if get(spec, 'appearance') != null then spec.appearance else appearance,
    pair:
      if get(spec, 'pair') != null then spec.pair
      else if pair != null then pair
      else '',
    palette:
      if get(spec, 'palette') != null then spec.palette
      else if appearance == 'dark' then 'mocha'
      else 'latte',
    colors: colors,
  };

{
  pair(light, dark):: [
    { id: light.id, spec: build(light, 'light', dark.id) },
    { id: dark.id, spec: build(dark, 'dark', light.id) },
  ],

  single(spec):: [
    { id: spec.id, spec: build(spec, if get(spec, 'appearance') != null then spec.appearance else 'light', if get(spec, 'pair') != null then spec.pair else '') },
  ],
}
