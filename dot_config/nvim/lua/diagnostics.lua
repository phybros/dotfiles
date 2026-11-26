vim.o.updatetime = 250  -- default is 4000ms, which feels sluggish

vim.api.nvim_create_autocmd("CursorHold", {
  group = vim.api.nvim_create_augroup("diagnostic_hover", { clear = true }),
  callback = function()
    vim.diagnostic.open_float(nil, {
      focus = false,
      scope = "cursor",  -- only when the cursor is on the diagnostic itself; use "line" for anywhere on the line
      close_events = { "CursorMoved", "InsertEnter", "BufLeave" },
    })
  end,
})

vim.diagnostic.config({
  float = {
    border = "rounded",      -- or set vim.o.winborder = "rounded" globally (0.11+)
    source = "if_many",      -- show which LSP the diagnostic came from
    header = "",             -- drop the "Diagnostics:" title
    prefix = function(d, i, total)
      return " ", "DiagnosticSign" .. vim.diagnostic.severity[d.severity]:sub(1,1)
        .. vim.diagnostic.severity[d.severity]:sub(2):lower()
    end,
    scope = "cursor",
    max_width = 80,
  },
})

