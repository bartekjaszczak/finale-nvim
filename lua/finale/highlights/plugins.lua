-- Plugins. Most of their groups link to Neovim's own by themselves; these are the ones that need more.

return function(c)
    local code, grey, roles, states, diff = c.code, c.greys, c.roles, c.states, c.diff

    local groups = {
        -- blink.cmp
        BlinkCmpMenuBorder = { link = "FloatBorder" },
        BlinkCmpDocBorder = { link = "FloatBorder" },
        BlinkCmpDocSeparator = { link = "FloatBorder" },
        BlinkCmpDocCursorLine = { link = "CursorLine" },
        BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
        BlinkCmpLabelMatch = { link = "PmenuMatch" },
        BlinkCmpLabelDeprecated = { fg = grey[7], strikethrough = true },

        -- copilot.lua
        CopilotSuggestion = { fg = grey[7] },
        CopilotAnnotation = { fg = grey[7] },

        -- gitsigns.nvim; the previews are one file after the other, so a changed word is an added or a removed one
        GitSignsAdd = { link = "Added" },
        GitSignsChange = { link = "Changed" },
        GitSignsDelete = { link = "Removed" },
        GitSignsAddPreview = { bg = diff.added.line },
        GitSignsDeletePreview = { bg = diff.removed.line },
        GitSignsDeleteVirtLn = { bg = diff.removed.line },
        GitSignsAddInline = { fg = diff.added.words_text, bg = diff.added.words },
        GitSignsDeleteInline = { fg = diff.removed.words_text, bg = diff.removed.words },
        GitSignsChangeInline = { link = "DiffText" },
        GitSignsCurrentLineBlame = { fg = grey[7] },

        -- indent-blankline.nvim
        IblIndent = { fg = grey[4] },
        IblWhitespace = { fg = grey[4] },
        IblScope = { fg = grey[7] },

        -- lazy.nvim
        LazyButton = { fg = grey[9], bg = states.plain_button.hovered },
        LazyButtonActive = { fg = states.main_button.text, bg = states.main_button.background, bold = true },
        LazyH1 = { fg = states.main_button.text, bg = states.main_button.background, bold = true },
        LazySpecial = { fg = roles.accent.main },
        LazyDimmed = { fg = grey[7] },
        LazyProp = { fg = grey[7] },

        -- local-highlight.nvim: the word under the cursor, elsewhere in the file
        LocalHighlight = { bg = grey[5] },

        -- render-markdown.nvim
        RenderMarkdownCode = { bg = grey[3] },
        RenderMarkdownCodeInline = { fg = c.hues.gold.light, bg = grey[3] },
        RenderMarkdownBullet = { link = "@markup.list" },
        RenderMarkdownDash = { fg = grey[6] },
        RenderMarkdownTableHead = { fg = grey[6] },
        RenderMarkdownTableRow = { fg = grey[6] },

        -- telescope.nvim
        TelescopeBorder = { link = "FloatBorder" },
        TelescopeTitle = { link = "FloatTitle" },
        TelescopeSelection = { link = "PmenuSel" },
        TelescopeMatching = { link = "PmenuMatch" },
        TelescopeMultiSelection = { fg = roles.second_accent.main },
        TelescopePromptPrefix = { fg = roles.accent.main },
        TelescopePreviewLine = { fg = states.row.unfocused_text, bg = states.row.unfocused },

        -- nvim-treesitter-context
        TreesitterContext = { bg = grey[3] },
        TreesitterContextLineNumber = { fg = grey[7], bg = grey[3] },

        -- undotree
        UndotreeNode = { fg = grey[8] },
        UndotreeNodeCurrent = { fg = roles.accent.main, bold = true },
        UndotreeCurrent = { fg = roles.accent.main, bold = true },
        UndotreeNext = { fg = roles.information.main },
        UndotreeHead = { fg = roles.success.main },
        UndotreeBranch = { fg = grey[6] },
        UndotreeSeq = { fg = grey[9] },
        UndotreeTimeStamp = { fg = grey[7] },
        UndotreeSavedSmall = { fg = roles.success.main },
        UndotreeSavedBig = { fg = roles.success.main, bold = true },

        -- vim-fugitive
        fugitiveHeader = { fg = grey[8] },
        fugitiveHeading = { link = "Title" },
        fugitiveUntrackedHeading = { fg = roles.information.main, bold = true },
        fugitiveUnstagedHeading = { fg = roles.warning.main, bold = true },
        fugitiveStagedHeading = { fg = roles.success.main, bold = true },
        fugitiveSymbolicRef = { fg = roles.accent.main },
        fugitiveHash = { fg = roles.second_accent.main },

        -- log-highlight.nvim
        LogGreen = { fg = roles.success.main },
        LogBlue = { fg = roles.information.main },
    }

    local kinds = {
        type = { "Class", "Struct", "Interface", "Enum", "TypeParameter" },
        function_call = { "Function", "Method", "Constructor" },
        enum_value = { "EnumMember" },
        constant = { "Constant", "Value", "Unit" },
        keyword = { "Keyword", "Module", "Operator" },
        macro = { "Snippet" },
    }
    for group, names in pairs(kinds) do
        for _, name in ipairs(names) do
            groups["BlinkCmpKind" .. name] = { fg = code[group].fg }
        end
    end

    return groups
end
