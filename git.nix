{ pkgs }:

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
    };
    init.defaultBranch = "main";

    credential.helper = "osxkeychain";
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
    key = "A1F366E5288FDE94";
  };
}
