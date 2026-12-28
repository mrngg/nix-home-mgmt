{
  config,
  lib,
  pkgs,
  username,
  homeDirectory,
  ...
}:

let
  inherit (pkgs.stdenv.hostPlatform) isLinux;
in
{
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  home = {
    # Set in flake.nix
    inherit username homeDirectory;
    stateVersion = "26.05";
    packages = import ./packages.nix { inherit lib pkgs; };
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

  # For distributions other than NixOS
  targets.genericLinux = lib.mkIf isLinux {
    enable = true;
    # No graphical programs are installed
    gpu.enable = false;
  };

  # On macOS, gpg-agent is not managed here
  services.gpg-agent = lib.mkIf isLinux {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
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
