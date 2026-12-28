--
-- lsp.lua
--
-- Rust is handled by rustaceanvim; do not enable rust_analyzer here
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

vim.lsp.config('nixd', {
  settings = {
    nixd = {
      formatting = { command = { 'nixfmt' } },
    },
  },
})

vim.lsp.enable({
  'bashls',
  'gopls',
  'lua_ls',
  'nixd',
  'pyright',
  'ts_ls',
})
