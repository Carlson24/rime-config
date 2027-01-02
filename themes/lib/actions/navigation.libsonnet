// SPDX-License-Identifier: GPL-3.0-or-later
// 应用命令、主题/布局刷新、方案切换、外部入口与窗口动作

local APP_PACKAGE = 'com.carlson.lyraime';

local appComponent(class_name) = APP_PACKAGE + '/' + class_name;

local SCHEMA_ACTIONS = [
  ['SchemaEnglish', '\uF840', 'wanxiang_english'],
  ['Schemaflypy', '\uF842', 'wanflypy'],
  ['Schemaflypy18keys', '\uF844', 'wanflypy_18keys'],
  ['Schemaflypy14keys', '\uF846', 'wanflypy_14keys'],
  ['Schemaflypy9keys', '\uF849', 'wanflypy_9keys'],
  ['Schemal17keys', '\uF845', 'wanxiang_l17keys'],
  ['Schemawanlssp', '\uF847', 'wanlssp'],
  ['Schemalssp', '\uF847', 'triple_pinyin_lssp'],
  ['Schema9keys', '\uF849', 'wanxiang_t9'],
];

local schemaActions = {
  [spec[0]]: {
    label: spec[1],
    command: 'set_schema',
    option: spec[2],
  }
  for spec in SCHEMA_ACTIONS
};

{
  ThemeReload: { label: 'ic@cookie-refresh-outline', command: 'set_theme', option: '$reload' },
  LayoutReload: { label: 'ic@cookie-refresh-outline', command: 'set_layout', option: '$reload' },
  ReloadAll: { label: 'ic@cookie-refresh-outline', command: 'reload_all' },
  Deploy: { label: 'ic@archive-refresh-outline', command: 'apply', option: 'DEPLOY' },
  Sync: { label: 'ic@sync', command: 'apply', option: 'SYNC_USER_DATA' },
  Restart: { label: 'ic@restart', command: 'apply', option: 'RESTART_RIME' },

  Settings: { label: 'ic@cog-outline', send: 'SETTINGS' },
  SchemeList: { label: 'ic@list-box-outline', send: 'MENU' },
  ThemeList: { label: 'ic@palette-swatch-outline', send: 'SETTINGS', option: 'theme' },
  ColorList: { label: 'ic@palette-outline', send: 'PROG_RED' },
  KeyboardList: { label: 'ic@keyboard', send: 'PROG_GREEN' },
  IMESwitch: { label: 'ic@web', send: 'LANGUAGE_SWITCH' },

  OpenLogcat: {
    label: 'ic@information-outline',
    command: 'run',
    option: appComponent(APP_PACKAGE + '.ui.main.LogActivity'),
  },
  ZiTools: {
    label: 'ic@ideogram-cjk',
    command: 'run',
    option: 'https://zi.tools/zi/%1$s',
  },
  FlypyIX: {
    label: 'ic@ideogram-cjk',
    command: 'run',
    option: 'https://flypy.cc/ix/?q=%1$s',
  },

  WindowMenu: { label: 'ic@tune-variant', command: 'menu_keyboard' },
  WindowClipboard: { label: 'ic@clipboard-list-outline', command: 'clipboard_window' },
  LiquidHistory: { label: 'ic@symbol', command: 'liquid_keyboard', option: 'history' },
  LiquidEmoji: { label: 'ic@cat', command: 'liquid_keyboard', option: 'emoji_smileys' },
} + schemaActions
