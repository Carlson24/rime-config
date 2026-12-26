-- SPDX-License-Identifier: GPL-3.0-or-later
-- 编辑、候选词操作与标点序列动作

return function(M)
  M.SidebarClear = action { label = "ic@close-octagon-outline", command = "sidebar_clear" }
  M.DynamicClear = action { label = "ic@close-octagon-outline", command = "dynamic_clear" }
  M.ReverseLookup = action { label = "ic@magnify", text = "`" }
  M.AddDict = action { label = "ic@pen-plus", text = "``" }
  M.CommitPreedit = action { label = "ic@marker", send = "Control+Return" }
  M.VariantReplace = action { label = "ic@swap-vertical-circle-outline", send = "Shift+v" }

  M.CandDelete = action { label = "ic@delete-forever", send = "Control+Delete" }
  M.CandLeft = action { label = "ic@pan-left", send = "Control+j" }
  M.CandRight = action { label = "ic@pan-right", send = "Control+k" }
  M.CandReset = action { label = "ic@lock-reset", send = "Control+l" }
  M.CandTop = action { label = "ic@pin", send = "Control+p" }
  M.CandPin = action { label = "ic@pin", send = "Control+t" }
  M.CandUp = action { label = "ic@pan-up", send = "Control+equal" }
  M.CandDown = action { label = "ic@pan-down", send = "Control+plus" }

  M.Semicolon = action { label = "ic@numeric-2-box-outline", send = ";" }
  M.Slash = action { label = "/", commit = "/" }
  M.Period = action { label = ".", commit = "." }
  M.Colon = action { label = ":", commit = ":" }
  M.ParenCommit = action { commit = "()" }
  M.Paren = action { label = "( )", sequence = { M.ParenCommit, M.Left } }
  M.BracketCommit = action { commit = "[]" }
  M.Bracket = action { label = "[ ]", sequence = { M.BracketCommit, M.Left } }
  M.Formula = action { label = "算式", sequence = { M.End, "space" } }
end
