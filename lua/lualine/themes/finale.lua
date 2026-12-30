local c = require("finale.colours")

local function mode(colour)
    return { a = { fg = c.greys[1], bg = colour, gui = "bold" } }
end

local theme = {
    normal = mode(c.roles.accent.main),
    insert = mode(c.hues.green.main),
    visual = mode(c.hues.violet.main),
    command = mode(c.hues.blue.main),
    replace = mode(c.hues.red.main),
    terminal = mode(c.hues.orange.main),
    inactive = {
        a = { fg = c.greys[8], bg = c.greys[3] },
        b = { fg = c.greys[8], bg = c.greys[1] },
        c = { fg = c.greys[8], bg = c.greys[1] },
    },
}
theme.normal.b = { fg = c.greys[9], bg = c.greys[4] }
theme.normal.c = { fg = c.greys[9], bg = c.greys[1] }

return theme
