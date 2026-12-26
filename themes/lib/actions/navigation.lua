-- SPDX-License-Identifier: GPL-3.0-or-later
-- 键盘、方案、主题与窗口导航动作

return function(M)
  M.ThemeReload = action { label = "ic@cookie-refresh-outline", command = "set_theme", option = "$reload" }
  M.LayoutReload = action { label = "ic@cookie-refresh-outline", command = "set_layout", option = "$reload" }
  M.ReloadAll = action { label = "ic@cookie-refresh-outline", command = "reload_all" }
  M.Deploy = action { label = "ic@archive-refresh-outline", command = "apply", option = "DEPLOY" }
  M.Sync = action { label = "ic@sync", command = "apply", option = "SYNC_USER_DATA" }
  M.Restart = action { label = "ic@restart", command = "apply", option = "RESTART_RIME" }
  M.Settings = action { label = "ic@cog-outline", send = "SETTINGS" }
  M.SchemeList = action { label = "ic@list-box-outline", send = "MENU" }
  M.ThemeList = action { label = "ic@palette-swatch-outline", send = "SETTINGS", option = "theme" }
  M.ColorList = action { label = "ic@palette-outline", send = "PROG_RED" }
  M.KeyboardList = action { label = "ic@keyboard", send = "PROG_GREEN" }
  M.IMESwitch = action { label = "ic@web", send = "LANGUAGE_SWITCH" }
  M.OpenLogcat = action { label = "ic@information-outline", command = "run", option = "com.carlson.lyraime/com.osfans.trime.ui.main.LogActivity" }
  M.ZiTools = action { label = "ic@ideogram-cjk", command = "run", option = "https://zi.tools/zi/%1$s" }
  M.FlypyIX = action { label = "ic@ideogram-cjk", command = "run", option = "https://flypy.cc/ix/?q=%1$s" }

  M.FloatingSwitch = action { toggle = "_floating_keyboard", send = "SWITCH_CHARSET", states = { "停靠模式", "悬浮模式" } }
  M.ModeSwitch = action { toggle = "ascii_mode", send = "SWITCH_CHARSET", states = { "\u{F830}", "\u{F831}" } }
  M.OneHandSwitch = action { toggle = "_one_hand_mode", send = "SWITCH_CHARSET", states = { "标准键盘", "单手键盘" } }
  M.VoiceSwitch = action { toggle = "_voice_assist", send = "SWITCH_CHARSET", states = { "开始识别", "停止识别" } }
  M.HintSwitch = action { toggle = "_hide_key_hint", send = "SWITCH_CHARSET", states = { "显示助记", "隐藏助记" } }

  M.KeyboardDefault = action { label = "ic@keyboard", send = "Eisu_toggle", select = ".default" }
  M.KeyboardPrior = action { label = "ic@page-previous", send = "Eisu_toggle", select = ".prior" }
  M.KeyboardNext = action { label = "ic@page-next", send = "Eisu_toggle", select = ".next" }
  M.KeyboardCalculator = action { label = "ic@calculator-variant", send = "Eisu_toggle", select = "calculator" }
  M.KeyboardEditor = action { label = "ic@square-edit-outline", send = "Eisu_toggle", select = "editor" }
  M.KeyboardNumber = action { label = "ic@numeric", send = "Eisu_toggle", select = "number" }
  M.KeyboardSettings = action { label = "ic@cogs", send = "Eisu_toggle", select = "settings" }
  M.Keyboard45Eng = action { label = "\u{F840}", send = "Eisu_toggle", select = "english" }
  M.KeyboardT9Number = action { label = "ic@numeric", send = "Eisu_toggle", select = "t9_number" }
  M.Keyboardl17keys = action { label = "\u{F845}", send = "Eisu_toggle", select = "wanxiang_l17keys" }
  M.Keyboard7columns = action { label = "\u{F842}", send = "Eisu_toggle", select = "wanflypy_26keys" }

  local schema_actions = {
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
  for _, spec in ipairs(schema_actions) do
    M[spec[1]] = action { label = spec[2], command = "set_schema", option = spec[3] }
  end

  M.WindowMenu = action { label = "ic@tune-variant", command = "menu_keyboard" }
  M.WindowClipboard = action { label = "ic@clipboard-list-outline", command = "clipboard_window" }
  M.LiquidHistory = action { label = "ic@symbol", command = "liquid_keyboard", option = "history" }
  M.LiquidEmoji = action { label = "ic@cat", command = "liquid_keyboard", option = "emoji_smileys" }
end
