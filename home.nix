{
  config,
  lib,
  pkgs,
  ...
}:

{
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  home = {
    username = "mrng";
    homeDirectory = "/Users/mrng";
    stateVersion = "26.05";
    packages = import ./packages.nix { inherit pkgs; };
    file = { };
    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  programs = import ./programs.nix {
    inherit config;
    inherit lib;
    inherit pkgs;
  };

  # Rebuild the zsh completion cache after a switch (see completionInit in zsh.nix)
  home.activation.clearZcompdump = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run rm -f "${config.programs.zsh.dotDir}/.zcompdump"
  '';

  # Permanently deletes generations older than 30 days.
  # Remove this block on Determinate Nix, which collects garbage itself.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  news.display = "silent";
}
