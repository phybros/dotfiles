--
-- LSP
--

-- lsp for lua!
vim.lsp.config['lua_ls'] = {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
    settings = {
        Lua = {
            -- neovim uses LuaJIT
            runtime = { version = 'LuaJIT' },
            workspace = {
                checkThirdParty = false,
                -- teach lua_ls about the `vim` global and its API
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
}
vim.lsp.enable('lua_ls')

-- clang for c and c++
vim.lsp.config['clangd'] = {
    cmd = {
        'clangd',
        '--background-index',               -- Index the whole project in the background
        '--clang-tidy',                     -- Extra lint diagnostics
        '--header-insertion=iwyu',          -- Auto-add #includes for completed symbols
        '--completion-style=detailed',      -- One entry per overload
        '--function-arg-placeholders=true', -- Complete args as snippet placeholders
        '--fallback-style=llvm',
    },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
    root_markers = {
        'compile_commands.json',
        'compile_flags.txt',
        '.clangd',
        '.clang-format',
        '.git',
    },
    capabilities = {
        textDocument = {
            completion = { editsNearCursor = true },
        },
    },
}
vim.lsp.enable('clangd')
--
-- gopls for go
vim.lsp.config['gopls'] = {
    cmd = { 'gopls' },
    filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
    -- go.work first so multi-module workspaces share one root
    root_markers = { 'go.work', 'go.mod', '.git' },
    settings = {
        gopls = {
            gofumpt = true,            -- Stricter gofmt (built into gopls)
            staticcheck = true,        -- Extra lint diagnostics
            usePlaceholders = true,    -- Complete args as snippet placeholders
            completeUnimported = true, -- Complete from packages not yet imported
            analyses = {
                unusedparams = true,
                unusedwrite = true,
                nilness = true,
                shadow = true,
            },
            hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
            },
            codelenses = {
                generate = true,
                test = true,
                tidy = true,
                upgrade_dependency = true,
            },
        },
    },
}
vim.lsp.enable('gopls')

-- go: organize imports, then format, on save
vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = '*.go',
    callback = function(args)
        local client = vim.lsp.get_clients({ bufnr = args.buf, name = 'gopls' })[1]
        if not client then return end

        local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
        params.context = { only = { 'source.organizeImports' }, diagnostics = {} }

        local res = client:request_sync('textDocument/codeAction', params, 1000, args.buf)
        for _, action in ipairs((res and res.result) or {}) do
            if action.edit then
                vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
            end
        end

        vim.lsp.buf.format({ bufnr = args.buf, async = false })
    end,
})
