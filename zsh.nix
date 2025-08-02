{ config, pkgs }:

{
  enable = true;
  autosuggestion.enable = true;
  enableCompletion = true;
  history.extended = true;
  dotDir = "${config.home.homeDirectory}/.config/zsh";
  initContent = (builtins.readFile ./zsh/init.sh);
  shellAliases = (import ./aliases.nix).shell;
  defaultKeymap = "emacs";
  history = {
    size = 10000;
    path = "${config.home.homeDirectory}/.zsh_history";
  };
  plugins = [ ];
}
