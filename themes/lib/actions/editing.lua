-- SPDX-License-Identifier: GPL-3.0-or-later
-- 编辑、候选词操作、标点序列与状态清理动作

local Basic = require("actions.basic")

local A = {}

A.SidebarClear = action { label = "ic@close-octagon-outline", command = "sidebar_clear" }
A.DynamicClear = action { label = "ic@close-octagon-outline", command = "dynamic_clear" }
A.ReverseLookup = action { label = "ic@magnify", text = "`" }
A.AddDict = action { label = "ic@pen-plus", text = "``" }
A.CommitPreedit = action { label = "ic@marker", send = "Control+Return" }
A.VariantReplace = action { label = "ic@swap-vertical-circle-outline", send = "Shift+v" }

A.CandDelete = action { label = "ic@delete-forever", send = "Control+Delete" }
A.CandLeft = action { label = "ic@pan-left", send = "Control+j" }
A.CandRight = action { label = "ic@pan-right", send = "Control+k" }
A.CandReset = action { label = "ic@lock-reset", send = "Control+l" }
A.CandTop = action { label = "ic@pin", send = "Control+p" }
A.CandPin = action { label = "ic@pin", send = "Control+t" }
A.CandUp = action { label = "ic@pan-up", send = "Control+equal" }
A.CandDown = action { label = "ic@pan-down", send = "Control+plus" }

A.Semicolon = action { label = "ic@numeric-2-box-outline", send = ";" }
A.Slash = action { label = "/", commit = "/" }
A.Period = action { label = ".", commit = "." }
A.Colon = action { label = ":", commit = ":" }
A.ParenCommit = action { commit = "()" }
A.Paren = action { label = "( )", sequence = { A.ParenCommit, Basic.Left } }
A.BracketCommit = action { commit = "[]" }
A.Bracket = action { label = "[ ]", sequence = { A.BracketCommit, Basic.Left } }
A.Formula = action { label = "算式", sequence = { Basic.End, "space" } }

return A
