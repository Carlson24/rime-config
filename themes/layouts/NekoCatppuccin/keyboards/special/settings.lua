-- SPDX-License-Identifier: GPL-3.0-or-later
local A = require("actions")
local K = require("lib.factory")
local Kit = require("lib.kit")
local F = require("layout_metrics")

local base = key {
  fonts = { key = F.size.settings, symbol = F.size.settings_icon },
  border = { color = "0x00" },
  key_back_color = "0x00"
}

local function setting(click, label)
  return key(merge(base, key {
    actions = { click = click },
    hint = { { text = label } }
  }))
end

local function setting_row(items)
  local keys = { K.spacer(F.width.settings_spacer) }
  for _, entry in ipairs(items) do
    keys[#keys + 1] = setting(entry[1], entry[2])
  end
  keys[#keys + 1] = K.spacer(F.width.settings_spacer)
  return Kit.row(keys, { height = F.height.settings_row })
end

local rows = {
  setting_row({
    { A.SchemeList, "方案" },
    { A.ThemeList, "主题" },
    { A.ColorList, "配色" },
    { A.WindowMenu, "开关" },
    { A.Settings, "设置" }
  }),
  setting_row({
    { A.Deploy, "部署" },
    { A.Sync, "同步" },
    { A.ReloadAll, "刷新" },
    { A.Restart, "重启" },
    { A.OpenLogcat, "日志" }
  }),
  setting_row({
    { A.Schemaflypy, "万象小鹤" },
    { A.Schemawanlssp, "李氏三拼" },
    { A.Schemaflypy18keys, "小鹤18键" },
    { A.Schemaflypy14keys, "小鹤14键" },
    { A.Schemaflypy9keys, "小鹤9键" }
  })
}

return K.keyboard {
  name = "设置与导航",
  navbar = true,
  rows = rows
}
