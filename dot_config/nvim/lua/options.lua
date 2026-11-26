require('vim._core.ui2').enable()

local o = vim.opt

-- Line Numbers
o.number = true         -- Show absolute line numbers
o.relativenumber = true -- Show relative line numbers for easier jumping

-- Tabs & Indentation
o.tabstop = 4        -- Number of spaces a <Tab> counts for
o.shiftwidth = 4     -- Size of an indent
o.expandtab = true   -- Use spaces instead of tabs
o.smartindent = true -- Insert indents automatically

-- Search
o.ignorecase = true -- Ignore case when searching
o.smartcase = true  -- Override ignorecase if search contains uppercase
o.hlsearch = false  -- Don't highlight all matches after searching

-- Appearance
o.termguicolors = true -- Enable 24-bit RGB colors
o.signcolumn = "yes"   -- Always show the sign column to prevent text shifting
o.cursorline = true    -- Highlight the current line
o.wrap = false         -- Disable line wrapping

-- Behavior
o.clipboard = "unnamedplus" -- Sync with system clipboard
o.mouse = "a"               -- Enable mouse support in all modes
o.scrolloff = 8             -- Keep at least 8 lines above/below the cursor
o.splitright = true         -- Open vertical splits to the right
o.splitbelow = true         -- Open horizontal splits below
o.undofile = true           -- Save undo history to a file

-- highlight whatever got yanked for a sec
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
    callback = function()
        vim.hl.on_yank({ timeout = 200 })
    end,
})
