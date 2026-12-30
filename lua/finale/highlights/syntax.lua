-- Code: which part gets which group of the palette's `code` table. See :help group-name, :help treesitter-highlight-groups
-- and :help lsp-semantic-highlight.

return function(c)
    local code, grey, hues, roles = c.code, c.greys, c.hues, c.roles
    local link = { fg = roles.second_accent.main, underline = true }

    local groups = {
        -- The old groups, for files without a treesitter parser
        Comment = code.comment,
        SpecialComment = code.doc_comment,
        Constant = code.constant,
        String = code.string,
        Character = code.string,
        Number = code.number,
        Boolean = code.boolean,
        Identifier = code.variable,
        Function = code.function_call,
        Statement = code.keyword,
        Conditional = code.flow,
        Repeat = code.flow,
        Exception = code.flow,
        Operator = code.operator,
        PreProc = code.preprocessor,
        Macro = code.macro,
        Type = code.type,
        StorageClass = code.keyword,
        Structure = code.keyword,
        Typedef = code.keyword,
        Special = code.operator,
        SpecialChar = code.escape,
        Delimiter = code.operator,
        Tag = code.type,
        Underlined = link,
        Ignore = { fg = grey[4] },
        Error = { fg = roles.error.main },
        Todo = { fg = roles.information.main, bold = true },

        -- Treesitter
        ["@variable"] = code.variable,
        ["@variable.builtin"] = code.self,
        ["@variable.parameter"] = code.parameter,
        ["@variable.parameter.builtin"] = code.parameter,
        ["@variable.member"] = code.field,
        ["@property"] = code.field,
        ["@constant"] = code.constant,
        ["@constant.builtin"] = code.boolean,
        ["@constant.macro"] = code.macro,
        ["@constant.enum_value"] = code.enum_value, -- from queries/
        ["@module"] = code.namespace,
        ["@module.builtin"] = code.namespace,
        ["@label"] = code.keyword,

        ["@string.documentation"] = code.doc_comment,
        ["@string.escape"] = code.escape,
        ["@string.regexp"] = code.string,
        ["@string.special"] = code.string,
        ["@string.special.url"] = link,

        ["@type.definition"] = code.type_definition, -- partly from queries/
        ["@type.builtin"] = code.builtin_type,
        ["@attribute"] = code.attribute,
        ["@attribute.builtin"] = code.attribute,

        ["@function"] = code.function_definition,
        ["@function.call"] = code.function_call,
        ["@function.builtin"] = code.function_call,
        ["@function.method.call"] = code.method_call,
        ["@function.macro"] = code.macro,
        ["@constructor"] = code.function_call,
        ["@constructor.lua"] = code.operator, -- the braces of a table

        ["@keyword.conditional"] = code.flow,
        ["@keyword.repeat"] = code.flow,
        ["@keyword.exception"] = code.flow,
        ["@keyword.return"] = code.way_out,
        -- from queries/; without `nocombine` the bold of the capture below it would stay
        ["@keyword.closing"] = { fg = code.keyword.fg, nocombine = true },
        ["@punctuation.special"] = code.operator,

        ["@comment.documentation"] = code.doc_comment,
        ["@keyword.luadoc"] = code.doc_comment, -- @param, @return
        ["@keyword.return.luadoc"] = code.doc_comment,
        ["@comment.error"] = { fg = roles.error.main, bold = true },
        ["@comment.warning"] = { fg = roles.warning.main, bold = true },
        ["@comment.todo"] = { fg = roles.information.main, bold = true },
        ["@comment.note"] = { fg = roles.success.main, bold = true },

        ["@tag"] = code.type,
        ["@tag.builtin"] = code.type,
        ["@tag.attribute"] = code.parameter,
        ["@tag.delimiter"] = code.operator,

        -- Text: markdown, help pages
        ["@markup.link"] = link,
        ["@markup.link.label"] = { fg = roles.second_accent.main },
        ["@markup.raw"] = { fg = hues.gold.light },
        ["@markup.raw.block"] = {},
        ["@markup.quote"] = { fg = grey[8], italic = true },
        ["@markup.math"] = code.number,
        ["@markup.list"] = { fg = roles.accent.main },
        ["@markup.list.checked"] = { fg = roles.success.main },
        ["@markup.list.unchecked"] = { fg = grey[8] },

        -- The language server wins over treesitter, so only what it knows better is set here. An empty group lets treesitter
        -- show through: the server calls `return` and `let` both a keyword, and cannot tell a constant from a variable.
        ["@lsp.type.variable"] = {},
        ["@lsp.type.keyword"] = {},
        ["@lsp.type.comment"] = {},
        ["@lsp.type.string"] = {},
        ["@lsp.type.number"] = {},
        ["@lsp.type.operator"] = {},
        ["@lsp.type.modifier"] = {},
        ["@lsp.type.function"] = code.function_call,
        ["@lsp.type.method"] = code.method_call,
        ["@lsp.typemod.function.declaration"] = code.function_definition,
        ["@lsp.typemod.method.declaration"] = code.function_definition,
        ["@lsp.type.enumMember"] = code.enum_value,
        ["@lsp.type.macro"] = code.macro,
        ["@lsp.type.typeParameter"] = code.type,
        ["@lsp.type.builtinType"] = code.builtin_type,
        ["@lsp.type.selfTypeKeyword"] = code.type,
        ["@lsp.type.const"] = code.constant,
        ["@lsp.type.static"] = code.global_variable,
        ["@lsp.type.lifetime"] = code.keyword,
        ["@lsp.type.escapeSequence"] = code.escape,
        ["@lsp.type.formatSpecifier"] = code.escape,
        ["@lsp.type.invalidEscapeSequence"] = { fg = roles.error.main },
        ["@lsp.type.unresolvedReference"] = { sp = roles.error.main, undercurl = true },
        ["@lsp.type.constParameter"] = code.parameter,
        ["@lsp.typemod.variable.globalScope"] = code.global_variable,
        ["@lsp.typemod.variable.fileScope"] = code.global_variable,
        ["@lsp.mod.attribute"] = code.attribute, -- everything inside #[...]
        ["@lsp.typemod.variable.mutable"] = { underline = true }, -- not `self` or the methods that change it
        ["@lsp.mod.abstract"] = { italic = true },
        ["@lsp.mod.virtual"] = { italic = true },
    }

    for _, kind in ipairs({ "class", "struct", "enum", "interface", "type", "typeAlias", "union", "trait", "concept" }) do
        groups["@lsp.type." .. kind] = code.type
        groups["@lsp.typemod." .. kind .. ".declaration"] = code.type_definition
    end
    -- Where a server knows less than the queries: rust-analyzer does not mark X in `impl X` as a declaration, lua_ls does not
    -- mark functions at all, and basedpyright calls `int` a class like any other and a method with @property a property.
    for language, kinds in pairs({
        rust = { "struct", "enum", "union", "typeAlias" },
        lua = { "function", "method" },
        python = { "class", "property" },
    }) do
        for _, kind in ipairs(kinds) do
            groups["@lsp.type." .. kind .. "." .. language] = {}
        end
    end
    for _, kind in ipairs({
        "attribute",
        "attributeBracket",
        "builtinAttribute",
        "derive",
        "deriveHelper",
        "toolModule",
    }) do
        groups["@lsp.type." .. kind] = code.attribute
    end
    for _, kind in ipairs({ "macroBang", "procMacro" }) do
        groups["@lsp.type." .. kind] = code.macro
    end

    local headings = { hues.gold.main, hues.orange.main, hues.gold.light, hues.orange.light, grey[10], grey[8] }
    for level, colour in ipairs(headings) do
        groups["@markup.heading." .. level] = { fg = colour, bold = true }
        groups["markdownH" .. level] = { fg = colour, bold = true }
        groups["markdownH" .. level .. "Delimiter"] = { fg = colour, bold = true }
    end
    groups.markdownUrl = link
    groups.markdownLinkText = { fg = roles.second_accent.main }
    groups.markdownCode = { link = "@markup.raw" }
    groups.markdownCodeBlock = { link = "@markup.raw.block" }

    return groups
end
