{
  config,
  lib,
  pkgs,
  ...
}:

{
  home-manager = {
    enable = true;
  };

  git = import ./git.nix { inherit pkgs; };
  neovim = import ./neovim.nix { inherit pkgs; };
  starship = import ./starship.nix {
    inherit lib;
    inherit pkgs;
  };
  zsh = import ./zsh.nix {
    inherit config;
    inherit pkgs;
  };
}
