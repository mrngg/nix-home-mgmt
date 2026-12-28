# Possible improvements

Not applied yet.

## Check before the next `nix flake update`
As of 2026-12-28, newer `nixos-unstable` revisions had these build failures on Apple Silicon:

- `television`: https://github.com/NixOS/nixpkgs/issues/608286
- `lldb` 23, also needed by `vscode-lldb-adapter`: https://github.com/NixOS/nixpkgs/issues/608145 (fix: https://github.com/NixOS/nixpkgs/pull/567008)
- `nixd`: reported failing against LLVM 23, not seen here yet

## Cleanups
- **Neovim:** `nvim-dap` has no adapters or keymaps. Plain `nvim-treesitter` is listed alongside `nvim-treesitter.withPlugins`; it was added as part of a fix, so test before removing it.
- **`stateVersion`:** it needn't follow releases. Bump it only after reading the Home Manager release notes, and don't revert it now.
- **`apple-sdk_27` in `home.packages`:** SDKs normally take effect through a dev shell or stdenv. Check whether anything uses it.
- **Program modules:** `bat`, `eza`, `gpg` and `services.gpg-agent` could replace bare packages, making the `pinentry_mac` setup declarative.
- **Aliases:** `code` and `pm` point to `codium` and `podman`, which this config doesn't install.
- **Structure:** turn the `import ./x.nix { inherit pkgs; }` files into modules loaded with `imports`.
