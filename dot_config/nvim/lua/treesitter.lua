---
--- Treesitter
---
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'lua', 'c', 'go' },  -- your filetypes
  callback = function() vim.treesitter.start() end,
})

