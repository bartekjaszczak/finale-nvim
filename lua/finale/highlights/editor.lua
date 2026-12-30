-- Neovim's own interface: windows, menus, messages, search, diffs, diagnostics. See :help highlight-groups.
-- A group that is missing here already links to one that is set.

return function(c)
    local grey, roles, states, diff = c.greys, c.roles, c.states, c.diff
    local row, selection = states.row, { bg = states.selection.background, fg = states.selection.text }

    local groups = {
        -- Text and windows
        Normal = { fg = grey[9], bg = grey[2] },
        NormalNC = { link = "Normal" },
        WinSeparator = { fg = grey[6] },
        StatusLine = { fg = grey[9], bg = grey[1] },
        StatusLineNC = { fg = grey[8], bg = grey[1] },
        WinBar = { fg = grey[9], bold = true },
        WinBarNC = { fg = grey[8] },
        TabLine = { fg = grey[8], bg = grey[3] },
        TabLineFill = { bg = grey[1] },
        TabLineSel = { fg = grey[1], bg = roles.accent.main, bold = true },

        -- Floating windows
        NormalFloat = { fg = grey[9], bg = grey[2] },
        FloatBorder = { fg = roles.accent.dark, bg = grey[2] },
        FloatTitle = { fg = roles.accent.main, bg = grey[2], bold = true },
        FloatShadow = { bg = grey[1], blend = 80 },
        FloatShadowThrough = { bg = grey[1], blend = 100 },
        FloatFooter = { fg = grey[8], bg = grey[2] },

        -- The line and the columns
        CursorLine = { bg = grey[3] },
        CursorColumn = { link = "CursorLine" },
        ColorColumn = { bg = grey[3] },
        LineNr = { fg = grey[6] },
        CursorLineNr = { fg = roles.accent.main, bold = true },
        SignColumn = { fg = grey[8] },
        FoldColumn = { fg = grey[7] },
        Folded = { fg = grey[8], bg = grey[3] },

        -- The cursor and the selection
        Cursor = { fg = grey[1], bg = roles.accent.main },
        lCursor = { link = "Cursor" },
        TermCursor = { link = "Cursor" },
        Visual = selection,
        MatchParen = { fg = roles.accent.main, bg = grey[5], bold = true },
        SnippetTabstop = { bg = grey[4] },
        SnippetTabstopActive = { bg = grey[5] },

        -- Search
        Search = { fg = grey[10], bg = roles.accent.fill },
        CurSearch = { fg = grey[1], bg = roles.accent.main, bold = true },
        Substitute = { fg = grey[1], bg = roles.second_accent.main, bold = true },
        qfFileName = { link = "Directory" },
        qfLineNr = { fg = grey[8] },
        QuickFixLine = { fg = row.unfocused_text, bg = row.unfocused },

        -- Signs that are not in the text
        NonText = { fg = grey[6] },
        EndOfBuffer = { fg = grey[5] },
        Whitespace = { fg = grey[4] },
        SpecialKey = { fg = grey[7] },
        Conceal = { fg = grey[7] },
        Dimmed = { fg = grey[7] },

        -- Completion menu
        Pmenu = { fg = grey[9], bg = grey[2] },
        PmenuBorder = { link = "FloatBorder" },
        PmenuSel = { fg = row.selected_text, bg = row.selected },
        PmenuKind = { fg = grey[8] },
        PmenuExtra = { fg = grey[8] },
        PmenuMatch = { fg = roles.accent.main, bold = true },
        PmenuMatchSel = { fg = row.selected_text, bold = true, underline = true },
        PmenuSbar = { bg = grey[3] },
        PmenuThumb = { bg = grey[6] },
        ComplMatchIns = { fg = grey[7] },
        PreInsert = { fg = grey[7] },

        -- Messages
        MsgArea = { fg = grey[9] },
        ModeMsg = { fg = grey[10], bold = true },
        MoreMsg = { fg = roles.information.main },
        Question = { fg = roles.information.main },
        ErrorMsg = { fg = roles.error.main, bold = true },
        WarningMsg = { fg = roles.warning.main },
        StdoutMsg = { fg = grey[9] },
        OkMsg = { fg = roles.success.main },
        Title = { fg = roles.accent.main, bold = true },
        Directory = { fg = roles.accent.light },

        -- Spelling
        SpellBad = { sp = roles.error.main, underdouble = true },
        SpellCap = { sp = roles.information.main, underdouble = true },
        SpellLocal = { sp = roles.information.main, underdouble = true },
        SpellRare = { sp = roles.information.main, underdouble = true },

        -- Diffs: two files side by side, then one after the other
        DiffAdd = { bg = diff.added.line },
        DiffChange = { bg = diff.changed.line },
        DiffDelete = { fg = diff.removed.sign, bg = diff.removed.line },
        DiffText = { fg = diff.changed.words_text, bg = diff.changed.words },
        Added = { fg = diff.added.sign },
        Changed = { fg = roles.information.main },
        Removed = { fg = diff.removed.sign },
        diffFile = { fg = grey[10], bold = true },
        diffOldFile = { link = "Removed" },
        diffNewFile = { link = "Added" },
        diffLine = { fg = roles.second_accent.main },
        diffIndexLine = { fg = grey[7] },

        -- The language server
        LspReferenceText = { bg = grey[5] },
        LspReferenceWrite = { bg = grey[5], underline = true },
        LspSignatureActiveParameter = { fg = roles.accent.main, bold = true, underline = true },
        LspInlayHint = { fg = grey[7] },
        LspCodeLens = { fg = grey[7] },

        -- The built-in debugger (:help terminal-debug)
        debugPC = { bg = roles.information.tint },
        debugBreakpoint = { fg = grey[1], bg = roles.error.main },

        DiagnosticUnnecessary = { sp = grey[7], undercurl = true },
        DiagnosticDeprecated = { strikethrough = true },
    }

    for name, role in pairs({ Error = "error", Warn = "warning", Info = "information", Hint = "hint", Ok = "success" }) do
        local colour = roles[role]
        local front = role == "hint" and colour.light or colour.main
        groups["Diagnostic" .. name] = { fg = front }
        groups["DiagnosticUnderline" .. name] = { sp = front, undercurl = true }
        groups["DiagnosticVirtualText" .. name] = { fg = colour.light, bg = colour.tint }
        groups["DiagnosticVirtualLines" .. name] = { fg = colour.light, bg = colour.tint }
    end

    return groups
end
