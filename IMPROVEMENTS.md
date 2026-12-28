# Possible improvements

Cleanups noted during a review on 2026-12-28. None are applied yet.

- **Duplicate packages:** `yazi`, `zellij`, `zsh` and `difftastic` are in `packages.nix` and also enabled as programs.
- **Unused in Neovim:**
  - `xclip` (macOS uses `pbcopy`)
  - catppuccin integrations for `cmp`, `gitsigns` and `mini`, which aren't installed
  - `nvim-dap` has no adapters or keymaps
  - plain `nvim-treesitter` is listed alongside `nvim-treesitter.withPlugins`
- **Redundant settings:**
  - `commit.gpgsign` duplicates `signing.signByDefault`
  - `allowUnfreePredicate` duplicates `allowUnfree`
  - `core.editor` duplicates `EDITOR`
  - `"true"` / `"false"` strings in `git.nix` could be booleans
- **`stateVersion`:** it needn't follow releases. Bump it only after reading the Home Manager release notes, and don't revert it now.
- **`apple-sdk_27` in `home.packages`:** SDKs normally take effect through a dev shell or stdenv. Check whether anything uses it.
- **Program modules:** `bat`, `eza`, `gpg` and `services.gpg-agent` could replace bare packages, making the `pinentry_mac` setup declarative.
- **Aliases:** `code` and `pm` point to `codium` and `podman`, which this config doesn't install.
- **Structure:** turn the `import ./x.nix { inherit pkgs; }` files into modules loaded with `imports`.
- **Automation:** run a flake check and a format check in CI, so breakage from `nix flake update` shows up early.
- **README:** document the bootstrap, switch and rollback commands.
