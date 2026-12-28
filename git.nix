{ lib, pkgs }:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin isLinux;
in
{
  enable = true;
  package = pkgs.git;

  settings = {
    user = {
      name = "mrngg";
      email = "23391588+mrngg@users.noreply.github.com";
    };

    core = {
      editor = "nvim";
    }
    // lib.optionalAttrs isLinux {
      # Use the distribution's ssh instead of the one built into the Nix package (see packages.nix)
      sshCommand = "ssh";
    };
    init.defaultBranch = "main";

    credential.helper = if isDarwin then "osxkeychain" else "cache";
    protocol.keybase.allow = "always";

    fetch.prune = true;
    merge.conflictStyle = "zdiff3";
    pull.rebase = false;
    push.autoSetupRemote = true;
    rerere.enabled = true;
  };

  signing = {
    format = "openpgp";
    signByDefault = true;
    # TODO: replace null with the ID of the Linux key.
    # Until then, GnuPG picks the secret key that matches user.name and user.email.
    key = if isDarwin then "A1F366E5288FDE94" else null;
  };
}
