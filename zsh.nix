{ config, pkgs }:

{
  enable = true;
  autosuggestion.enable = true;
  enableCompletion = true;
  history.extended = true;
  dotDir = ".config/zsh";
  initContent = (builtins.readFile ./zsh/init.sh);
  shellAliases = (import ./aliases.nix).shell;
  defaultKeymap = "emacs";
  history = {
    size = 10000;
    path = "${config.xdg.dataHome}/zsh/history";
  };
  plugins = [ ];
}
