{ pkgs }:

{
  enable = true;
  package = pkgs.gitMinimal;
  userName = "mrngg";
  userEmail = "23391588+mrngg@users.noreply.github.com";

  signing = {
    key = "A1F366E5288FDE94";
  };

  extraConfig = {
    core = {
      editor = "nvim";
    };
    init.defaultBranch = "main";

    commit.gpgsign = "true";
    credential.helper = "osxkeychain";
    protocol.keybase.allow = "always";

    pull.rebase = "false";
  };

  difftastic = {
    enable = true;
  };
}

