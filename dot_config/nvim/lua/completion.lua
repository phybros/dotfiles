--
-- COMPLETION!
--
vim.pack.add({
  "https://github.com/rafamadriz/friendly-snippets", -- optional: snippet collection
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
  keymap = { preset = "super-tab" },       -- <C-y> accepts; or "enter" / "super-tab"
  completion = { documentation = { auto_show = true } },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
  signature = { enabled = true },
})

