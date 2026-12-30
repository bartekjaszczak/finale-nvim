# finale-nvim

**finale** is a warm, calm dark theme for Neovim with gold at its centre. Most of the code stays in quiet greys, so the parts that matter stand out: definitions, types and the words that steer the flow.

## Features

- A definition looks different from a use: bold gold for functions, bold orange for types
- **Tree-sitter** and **LSP semantic tokens** work together: a language server adds what it knows and never makes a definition look like a call
- Covers the editor, tree-sitter and LSP groups in Neovim's documentation, and the 16 terminal colours
- Plugins: blink.cmp, copilot.lua, fugitive, gitsigns, indent-blankline, lazy.nvim, local-highlight, log-highlight, lualine, render-markdown, telescope, treesitter-context, undotree

## Usage

Made for Neovim 0.13, with [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
    "bartekjaszczak/finale-nvim",

    priority = 1000,
    config = function()
        vim.cmd.colorscheme("finale")
    end,
}
```

There is nothing to set up. To change a group, set it after the theme:

```lua
local colours = require("finale.colours")
vim.api.nvim_set_hl(0, "Comment", { fg = colours.greys[8] })
```

lualine finds the theme by itself; to name it, use `theme = "finale"`.

## Preview

![showcase](showcase/showcase.png?)

## FAQ

### Why is it called finale?

Because it's my 4th Neovim theme this year and I hope it'll be the last one. Forever.

### The theme has changed a lot, how do I bring back an older one?

Pin a tag instead of main: `0.2` has the brighter colours, `setup()` with its overrides, and more plugins; `0.1` is the original.

### Where do the colours come from?

`lua/finale/colours.lua` is generated from a palette I use for my whole desktop, so please don't edit it by hand.
