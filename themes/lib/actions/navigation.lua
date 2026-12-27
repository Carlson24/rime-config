-- SPDX-License-Identifier: GPL-3.0-or-later
-- 应用命令、主题/布局刷新、方案切换、外部入口与窗口动作

local APP_PACKAGE = "com.carlson.lyraime"

local function app_component(class_name)
  return APP_PACKAGE .. "/" .. class_name
end

local A = {}

-- 主题、布局包与应用维护
A.ThemeReload = action { label = "ic@cookie-refresh-outline", command = "set_theme", option = "$reload" }
A.LayoutReload = action { label = "ic@cookie-refresh-outline", command = "set_layout", option = "$reload" }
A.ReloadAll = action { label = "ic@cookie-refresh-outline", command = "reload_all" }
A.Deploy = action { label = "ic@archive-refresh-outline", command = "apply", option = "DEPLOY" }
A.Sync = action { label = "ic@sync", command = "apply", option = "SYNC_USER_DATA" }
A.Restart = action { label = "ic@restart", command = "apply", option = "RESTART_RIME" }

-- 设置与选择器
A.Settings = action { label = "ic@cog-outline", send = "SETTINGS" }
A.SchemeList = action { label = "ic@list-box-outline", send = "MENU" }
A.ThemeList = action { label = "ic@palette-swatch-outline", send = "SETTINGS", option = "theme" }
A.ColorList = action { label = "ic@palette-outline", send = "PROG_RED" }
A.KeyboardList = action { label = "ic@keyboard", send = "PROG_GREEN" }
A.IMESwitch = action { label = "ic@web", send = "LANGUAGE_SWITCH" }

-- 外部入口
A.OpenLogcat = action {
  label = "ic@information-outline",
  command = "run",
  option = app_component(APP_PACKAGE .. ".ui.main.LogActivity")
}
A.ZiTools = action {
  label = "ic@ideogram-cjk",
  command = "run",
  option = "https://zi.tools/zi/%1$s"
}
A.FlypyIX = action {
  label = "ic@ideogram-cjk",
  command = "run",
  option = "https://flypy.cc/ix/?q=%1$s"
}

-- 方案切换
local SCHEMA_ACTIONS = {
  { "SchemaEnglish",     "\u{F840}", "wanxiang_english" },
  { "Schemaflypy",       "\u{F842}", "wanflypy" },
  { "Schemaflypy18keys", "\u{F844}", "wanflypy_18keys" },
  { "Schemaflypy14keys", "\u{F846}", "wanflypy_14keys" },
  { "Schemaflypy9keys",  "\u{F849}", "wanflypy_9keys" },
  { "Schemal17keys",     "\u{F845}", "wanxiang_l17keys" },
  { "Schemawanlssp",     "\u{F847}", "wanlssp" },
  { "Schemalssp",        "\u{F847}", "triple_pinyin_lssp" },
  { "Schema9keys",       "\u{F849}", "wanxiang_t9" }
}
for _, spec in ipairs(SCHEMA_ACTIONS) do
  A[spec[1]] = action { label = spec[2], command = "set_schema", option = spec[3] }
end

-- 窗口与液态键盘
A.WindowMenu = action { label = "ic@tune-variant", command = "menu_keyboard" }
A.WindowClipboard = action { label = "ic@clipboard-list-outline", command = "clipboard_window" }
A.LiquidHistory = action { label = "ic@symbol", command = "liquid_keyboard", option = "history" }
A.LiquidEmoji = action { label = "ic@cat", command = "liquid_keyboard", option = "emoji_smileys" }

return A
