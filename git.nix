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

    pull.rebase = false;
  };

  signing = {
    format = "openpgp";
    signByDefault = true;
    key = "A1F366E5288FDE94";
  };
}
