local fzf = require("fzf-lua")
local conform = require("conform")

--
-- lsp keybinds
-- TODO: probably should add more here :D
--
vim.keymap.set('n', '<Leader>gd', fzf.lsp_definitions, { desc = '[g]o to [d]efinition' })
vim.keymap.set('n', '<Leader>gr', fzf.lsp_references, { desc = 'show all [r]eferences' })

--
-- fzf keymaps
--
local map = function(lhs, fn, desc) vim.keymap.set("n", lhs, fn, { desc = desc }) end
map("<leader>sf", fzf.files, "Find [f]iles")
map("<leader>sg", fzf.live_grep, "[G]rep project")
map("<leader>sw", fzf.grep_cword, "Grep [w]ord under cursor")
map("<leader>sb", fzf.buffers, "[B]uffers")
map("<leader>sh", fzf.helptags, "[H]elp tags")
map("<leader>sr", fzf.resume, "[R]esume last picker")
map("<leader>sd", fzf.diagnostics_document, "[D]iagnostics (buffer)")
map("<leader><leader>", fzf.buffers, "Buffers")
-- needs todo-comments installed
map("<leader>st", "<cmd>TodoFzfLua<cr>", "[T]ODO items")

--
-- formatting the buffer manually
--
vim.keymap.set({ "n", "v" }, "<leader>f", function()
    conform.format({ async = true, lsp_format = "fallback" })
end, { desc = "[F]ormat buffer" })
