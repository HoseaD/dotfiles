-- lua/plugins/treesitter.lua

-- 1. Install parsers (Replaces `ensure_installed` and `auto_install`)
require("nvim-treesitter").install({
    "c",
    "comment", -- TODO:/FIXME:/NOTE: highlighting inside comments (injected by typst, lua, rust, ...)
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "bash",
    "rust",
    "latex",
    "typst",
})

-- 2. Enable Highlighting and Indentation natively
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("treesitter-startup", { clear = true }),
    pattern = "*",
    callback = function(event)
        -- Skip heavy features for buffers flagged by the BigFileGuard autocmd
        if vim.b[event.buf].is_large_file then
            return
        end

        -- Safely start treesitter highlighting; skip indentation/folding when
        -- no parser is available for this filetype
        local ok = pcall(vim.treesitter.start, event.buf)
        if not ok then
            return
        end

        -- Enable treesitter-based indentation
        vim.bo[event.buf].indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
    end,
})

-- 3. Treesitter text objects
-- The plugin's `main` branch ignores `keymaps` tables in setup(), so the
-- mappings are created explicitly below.
require("nvim-treesitter-textobjects").setup({
    select = { lookahead = true }, -- Automatically jump forward to textobj
    move = { set_jumps = true },
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

local function sel(keys, query, desc)
    vim.keymap.set({ "x", "o" }, keys, function()
        select.select_textobject(query, "textobjects")
    end, { desc = desc })
end

sel("af", "@function.outer", "Select [A]round [F]unction")
sel("if", "@function.inner", "Select [I]nside [F]unction")
sel("ac", "@class.outer", "Select [A]round [C]lass")
sel("ic", "@class.inner", "Select [I]nside [C]lass")

local function mv(keys, fn, query, desc)
    vim.keymap.set({ "n", "x", "o" }, keys, function()
        move[fn](query, "textobjects")
    end, { desc = desc })
end

mv("]m", "goto_next_start", "@function.outer", "Next function start")
mv("[m", "goto_previous_start", "@function.outer", "Previous function start")
mv("]]", "goto_next_start", "@class.outer", "Next class start")
mv("[[", "goto_previous_start", "@class.outer", "Previous class start")
