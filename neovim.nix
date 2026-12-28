{ lib, pkgs }:

{
  enable = true;
  withRuby = false;
  withPython3 = false;

  extraPackages = with pkgs; [
    # Language servers, enabled in nvim/plugins/lsp.lua
    bash-language-server
    gopls
    lua-language-server
    nixd
    pyright
    typescript-language-server

    # Used by the language servers
    nixfmt
    shellcheck
  ];

  initLua = ''
    ${builtins.readFile ./nvim/options.lua}
    ${builtins.readFile ./nvim/keymaps.lua}
  ''
  + lib.optionalString pkgs.stdenv.hostPlatform.isLinux (
    builtins.readFile ./nvim/clipboard-osc52.lua
  );

  plugins = with pkgs.vimPlugins; [
    # Aesthetic
    {
      plugin = catppuccin-nvim;
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/catppuccin.lua}";
    }
    nvim-web-devicons
    {
      plugin = lualine-nvim;
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/lualine.lua}";
    }

    # Treesitter
    nvim-treesitter
    {
      plugin = (
        nvim-treesitter.withPlugins (p: [
          p.tree-sitter-c
          p.tree-sitter-cpp
          p.tree-sitter-objc
          p.tree-sitter-swift
          p.tree-sitter-bash
          p.tree-sitter-zsh
          p.tree-sitter-rust
          p.tree-sitter-go
          p.tree-sitter-python
          p.tree-sitter-javascript
          p.tree-sitter-typescript
          p.tree-sitter-nix
          p.tree-sitter-lua
          p.tree-sitter-vim
          p.tree-sitter-json
          p.tree-sitter-yaml
          p.tree-sitter-toml
          p.tree-sitter-hcl
        ])
      );
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/treesitter.lua}";
    }

    # LSP
    {
      plugin = nvim-lspconfig;
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/lsp.lua}";
    }

    # NvimTree
    {
      plugin = nvim-tree-lua;
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/nvim-tree.lua}";
    }

    # Debugger
    nvim-dap

    # Rust
    rustaceanvim

    # Telescope
    plenary-nvim
    {
      plugin = telescope-nvim;
      type = "lua";
      config = "${builtins.readFile ./nvim/plugins/telescope.lua}";
    }
    telescope-fzf-native-nvim

    # which-key
    which-key-nvim

  ];
}
