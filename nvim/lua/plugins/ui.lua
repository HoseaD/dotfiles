-------------------------------------------------------------------------------
-- 1. STATUSLINE (With Custom Word Count)
-------------------------------------------------------------------------------
local statusline = require("mini.statusline")

local prose_filetypes = {
    tex = true,
    plaintex = true,
    typst = true,
    markdown = true,
    text = true,
    gitcommit = true,
    jjdescription = true,
}

statusline.setup({
    content = {
        active = function()
            local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
            local git = statusline.section_git({ trunc_width = 40 })
            local diff = statusline.section_diff({ trunc_width = 75 })
            local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
            local lsp = statusline.section_lsp({ trunc_width = 75 })
            local filename = statusline.section_filename({ trunc_width = 140 })
            local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
            local location = statusline.section_location({ trunc_width = 75 })
            local search = statusline.section_searchcount({ trunc_width = 75 })

            -- Word count, only for prose: wordcount() scans the whole buffer on
            -- every redraw, which is wasteful (and slow) for code files
            local word_count = ""
            if prose_filetypes[vim.bo.filetype] then
                local wc = vim.fn.wordcount()
                local mode = vim.fn.mode()
                if (mode == "v" or mode == "V" or mode == "\22") and wc.visual_words then
                    word_count = wc.visual_words == 1 and "1 word" or wc.visual_words .. " words"
                else
                    word_count = wc.words .. " words"
                end
            end

            -- Construct the actual statusline
            return statusline.combine_groups({
                { hl = mode_hl, strings = { mode } },
                { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp } },
                "%<", -- Mark general truncate point
                { hl = "MiniStatuslineFilename", strings = { filename } },
                "%=", -- End left alignment

                -- Injecting the word count right before the file info
                { hl = "MiniStatuslineFileinfo", strings = { word_count } },
                { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
                { hl = mode_hl, strings = { search, location } },
            })
        end,
    },
})

-------------------------------------------------------------------------------
-- 2. INDENT SCOPE
-------------------------------------------------------------------------------
require("mini.indentscope").setup({
    symbol = "│",
    options = { try_as_border = true },
})

-- Disable indentscope for certain filetypes so it doesn't draw lines in file explorers
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "neo-tree", "lazygit", "fidget", "mason" },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

-------------------------------------------------------------------------------
-- 3. AUTO PAIRS
-------------------------------------------------------------------------------
require("mini.pairs").setup({})

-------------------------------------------------------------------------------
-- 4. NOTIFICATIONS
-------------------------------------------------------------------------------
require("notify").setup({})
vim.notify = require("notify")

-------------------------------------------------------------------------------
-- 5. UI DRESSING
-------------------------------------------------------------------------------
require("dressing").setup({
    input = {
        insert_only = false,
        border = "rounded",
    },
    select = {
        -- Automatically routes vim.ui.select through your mini.pick interface!
        backend = { "mini.pick", "builtin" },
    },
})
