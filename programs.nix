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

  difftastic = import ./difftastic.nix { inherit pkgs; };
  git = import ./git.nix { inherit lib pkgs; };
  neovim = import ./neovim.nix { inherit lib pkgs; };
  starship = import ./starship.nix {
    inherit lib;
    inherit pkgs;
  };
  television = import ./television.nix { };
  yazi = import ./yazi.nix { };
  zellij = import ./zellij.nix { };
  zsh = import ./zsh.nix {
    inherit config;
    inherit lib;
    inherit pkgs;
  };
}
