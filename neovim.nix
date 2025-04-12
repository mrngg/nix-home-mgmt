{ pkgs }:

{
  enable = true;

  extraPackages = with pkgs; [
    lua-language-server
    xclip
  ];

  extraLuaConfig = ''
    ${builtins.readFile ./nvim/options.lua}
  '';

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
    {
      plugin = (
        nvim-treesitter.withPlugins (p: [
          p.tree-sitter-c
          p.tree-sitter-cpp
          p.tree-sitter-objc
          p.tree-sitter-swift
          p.tree-sitter-bash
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
