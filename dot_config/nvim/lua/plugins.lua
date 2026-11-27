--
-- Plugins!!
--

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

-- manual format: <leader>f in normal or visual mode
vim.keymap.set({ "n", "v" }, "<leader>f", function()
    conform.format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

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

local map = function(lhs, fn, desc) vim.keymap.set("n", lhs, fn, { desc = desc }) end
map("<leader>sf", fzf.files, "Find files")
map("<leader>sg", fzf.live_grep, "Grep project")
map("<leader>sw", fzf.grep_cword, "Grep word under cursor")
map("<leader>sb", fzf.buffers, "Buffers")
map("<leader>sh", fzf.helptags, "Help tags")
map("<leader>sr", fzf.resume, "Resume last picker")
map("<leader>sd", fzf.diagnostics_document, "Diagnostics (buffer)")
map("<leader><leader>", fzf.buffers, "Buffers")
-- needs todo-comments installed
map("<leader>st", "<cmd>TodoFzfLua<cr>", "TODO items")

-- use fzf-lua instead of netrw
-- disable netrw (anywhere in init.lua works; options.lua is a good spot)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("dir_picker", { clear = true }),
    callback = function()
        if vim.fn.argc() ~= 1 then return end
        local arg = vim.fn.argv(0)
        if vim.fn.isdirectory(arg) == 0 then return end

        vim.cmd.cd(arg) -- make the directory your cwd
        local dirbuf = vim.fn.bufnr(arg)
        vim.cmd.enew()  -- swap in a clean empty buffer
        if dirbuf > 0 then vim.api.nvim_buf_delete(dirbuf, { force = true }) end

        vim.schedule(function() require("fzf-lua").files() end)
    end,
})

--
-- git signs
--
vim.pack.add({
    "https://github.com/lewis6991/gitsigns.nvim",
})

require('gitsigns').setup()
