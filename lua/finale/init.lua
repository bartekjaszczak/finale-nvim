local M = {}

--- clangd marks every variable outside a function as global, constants too, and a highlight group cannot ask for two
--- modifiers at once. So constants get their own group here, on top of the ones Neovim sets.
local function mark_global_constants()
    vim.api.nvim_create_autocmd("LspTokenUpdate", {
        group = vim.api.nvim_create_augroup("finale", { clear = true }),
        callback = function(event)
            if vim.g.colors_name ~= "finale" then
                return
            end
            local token = event.data.token
            local modifiers = token.modifiers
            if token.type == "variable" and modifiers.readonly and (modifiers.globalScope or modifiers.fileScope) then
                vim.lsp.semantic_tokens.highlight_token(
                    token,
                    event.buf,
                    event.data.client_id,
                    "@constant",
                    { priority = 128 }
                )
            end
        end,
    })
end

function M.load()
    vim.cmd("highlight clear")
    vim.o.termguicolors = true
    vim.g.colors_name = "finale"

    local colours = require("finale.colours")
    for _, part in ipairs({ "editor", "syntax", "plugins" }) do
        for group, look in pairs(require("finale.highlights." .. part)(colours)) do
            vim.api.nvim_set_hl(0, group, look)
        end
    end
    for slot, colour in pairs(colours.terminal) do
        vim.g["terminal_color_" .. slot] = colour
    end

    mark_global_constants()
end

return M
