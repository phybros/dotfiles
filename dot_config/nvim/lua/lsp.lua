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
