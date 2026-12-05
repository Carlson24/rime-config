local K = safe_require("nekocat.layouts._factory")
local F = safe_require("nekocat.style.font_offset")

local settings = key {
  key_text_size = F.size.settings,
  symbol_text_size = 11,
  key_border_color = "0x00",
  key_back_color = "0x00"
}

local function setting(click, label)
  return key(merge(settings, key {
    click = click,
    hint = { { text = label } }
  }))
end

local keyboard = K.keyboard {
  name = "设置与导航",
  navbar = true,
  rows = {
    row {
      height = F.height.settings_row,
      keys = {
        K.spacer(F.width.settings_spacer),
        setting("SchemeList", "方案"),
        setting("ThemeList", "主题"),
        setting("ColorList", "配色"),
        setting("WindowMenu", "开关"),
        setting("Settings", "设置"),
        K.spacer(F.width.settings_spacer)
      }
    },
    row {
      height = F.height.settings_row,
      keys = {
        K.spacer(F.width.settings_spacer),
        setting("Deploy", "部署"),
        setting("Sync", "同步"),
        setting("ThemeReload", "刷新"),
        setting("Restart", "重启"),
        setting("OpenLogcat", "日志"),
        K.spacer(F.width.settings_spacer)
      }
    },
    row {
      height = F.height.settings_row,
      keys = {
        K.spacer(F.width.settings_spacer),
        setting("Schemaflypy", "小鹤"),
        setting("Keyboard7columns", "小鹤7列"),
        setting("Schemaflypy18keys", "小鹤18键"),
        setting("Schemaflypy14keys", "小鹤14键"),
        setting("Schemaflypy9keys", "小鹤9键"),
        K.spacer(F.width.settings_spacer)
      }
    }
  }
}

return keyboard
