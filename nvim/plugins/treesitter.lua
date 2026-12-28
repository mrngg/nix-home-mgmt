--
-- treesitter.lua
--
-- Parsers are installed by Nix (see neovim.nix)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
  callback = function(args)
    -- Fails when there is no parser for the filetype; keep the defaults then
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
