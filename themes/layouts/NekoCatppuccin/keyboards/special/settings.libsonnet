// SPDX-License-Identifier: GPL-3.0-or-later
local F = import 'lib/layout_metrics.libsonnet';

{
  ascii_mode: false,
  author: 'Carlson24(鹤衔春雪)',
  label_transform: 'NONE',
  name: '设置与导航',
  navbar: true,
  rows: [
    {
      height: F.height.settings_row,
      keys: [
        { spacer: true, width: F.width.settings_spacer },
        { actions: { click: { label: 'ic@list-box-outline', send: 'MENU' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '方案' }], key_back_color: '0x00' },
        { actions: { click: { label: 'ic@palette-swatch-outline', option: 'theme', send: 'SETTINGS' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '主题' }], key_back_color: '0x00' },
        { actions: { click: { label: 'ic@palette-outline', send: 'PROG_RED' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '配色' }], key_back_color: '0x00' },
        { actions: { click: { command: 'menu_keyboard', label: 'ic@tune-variant' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '开关' }], key_back_color: '0x00' },
        { actions: { click: { label: 'ic@cog-outline', send: 'SETTINGS' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '设置' }], key_back_color: '0x00' },
        { spacer: true, width: F.width.settings_spacer },
      ],
    },
    {
      height: F.height.settings_row,
      keys: [
        { spacer: true, width: F.width.settings_spacer },
        { actions: { click: { command: 'apply', label: 'ic@archive-refresh-outline', option: 'DEPLOY' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '部署' }], key_back_color: '0x00' },
        { actions: { click: { command: 'apply', label: 'ic@sync', option: 'SYNC_USER_DATA' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '同步' }], key_back_color: '0x00' },
        { actions: { click: { command: 'reload_all', label: 'ic@cookie-refresh-outline' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '刷新' }], key_back_color: '0x00' },
        { actions: { click: { command: 'apply', label: 'ic@restart', option: 'RESTART_RIME' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '重启' }], key_back_color: '0x00' },
        { actions: { click: { command: 'run', label: 'ic@information-outline', option: 'com.carlson.lyraime/com.carlson.lyraime.ui.main.LogActivity' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '日志' }], key_back_color: '0x00' },
        { spacer: true, width: F.width.settings_spacer },
      ],
    },
    {
      height: F.height.settings_row,
      keys: [
        { spacer: true, width: F.width.settings_spacer },
        { actions: { click: { command: 'set_schema', label: '', option: 'wanflypy' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '万象小鹤' }], key_back_color: '0x00' },
        { actions: { click: { command: 'set_schema', label: '', option: 'wanlssp' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '李氏三拼' }], key_back_color: '0x00' },
        { actions: { click: { command: 'set_schema', label: '', option: 'wanflypy_18keys' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '小鹤18键' }], key_back_color: '0x00' },
        { actions: { click: { command: 'set_schema', label: '', option: 'wanflypy_14keys' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '小鹤14键' }], key_back_color: '0x00' },
        { actions: { click: { command: 'set_schema', label: '', option: 'wanflypy_9keys' } }, border: { color: '0x00' }, fonts: { key: F.size.settings, symbol: F.size.settings_icon }, hint: [{ text: '小鹤9键' }], key_back_color: '0x00' },
        { spacer: true, width: F.width.settings_spacer },
      ],
    },
  ],
}
