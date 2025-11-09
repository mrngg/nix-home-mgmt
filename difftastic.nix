{ pkgs }:

{
  enable = true;
  package = pkgs.difftastic;

  git = {
    enable = true;
    diffToolMode = true;
  };
}
