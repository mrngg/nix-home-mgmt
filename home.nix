{
  config,
  lib,
  pkgs,
  username,
  homeDirectory,
  ...
}:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin isLinux;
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
    file = lib.mkIf isDarwin {
      # pinentry-mac can save the passphrase in the macOS Keychain
      ".gnupg/gpg-agent.conf".text = ''
        pinentry-program ${pkgs.pinentry_mac}/bin/pinentry-mac
      '';
    };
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

  # On macOS, only gpg-agent.conf is managed (see home.file)
  services.gpg-agent = lib.mkIf isLinux {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
  };

  # At login, load the SSH keys whose passphrases are in the macOS Keychain.
  # Add a key once with: /usr/bin/ssh-add --apple-use-keychain <key>
  # Only Apple's ssh-add has these options, not the one from Nixpkgs.
  launchd.agents.ssh-add-keychain = lib.mkIf isDarwin {
    enable = true;
    config = {
      ProgramArguments = [
        "/usr/bin/ssh-add"
        "--apple-load-keychain"
      ];
      RunAtLoad = true;
    };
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
