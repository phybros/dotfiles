--
-- mini-pairs
--
vim.pack.add({ "https://github.com/nvim-mini/mini.pairs" })
require("mini.pairs").setup()

--
-- mini-comment
--
vim.pack.add({ "https://github.com/nvim-mini/mini.comment" })
require("mini.comment").setup()

--
-- treesitter
--
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })
require("nvim-treesitter").install({ 'lua', 'c', 'cpp', 'python' })

--
-- which key????
--
vim.pack.add({ "https://github.com/folke/which-key.nvim" })
require("which-key").setup({
    delay = 350,
})

--
-- todo comments
--
vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })
require("todo-comments").setup()

--
-- conform (formatting!)
--
vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

local conform = require("conform")

conform.setup({
    formatters_by_ft = {
        c = { 'clang_format' },
        cpp = { 'clang_format' },
        lua = { "stylua" },
        python = { "ruff_format" }, -- or { "black" }
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        go = { "goimports", "gofmt" }, -- runs both, in order
        rust = { "rustfmt" },
        ["_"] = { "trim_whitespace" }, -- filetypes with no formatter listed
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback", -- use the LSP formatter if none is listed
    },
})

-- makes gq use conform too
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

--
-- fzf lua!
--
vim.pack.add({
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/nvim-tree/nvim-web-devicons", -- optional: file icons (needs a Nerd Font)
})

local fzf = require("fzf-lua")
fzf.setup({})            -- or fzf.setup({ "telescope" }) for a telescope-style layout
fzf.register_ui_select() -- use fzf-lua for vim.ui.select (code actions etc.)

--
-- git signs
--
vim.pack.add({
    "https://github.com/lewis6991/gitsigns.nvim",
})

require('gitsigns').setup()

--
-- COMPLETION!
--
vim.pack.add({
    "https://github.com/rafamadriz/friendly-snippets", -- optional: snippet collection
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
    keymap = { preset = "super-tab" }, -- <C-y> accepts; or "enter" / "super-tab"
    completion = { documentation = { auto_show = true } },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
    fuzzy = { implementation = "prefer_rust_with_warning" },
    signature = { enabled = true },
})
