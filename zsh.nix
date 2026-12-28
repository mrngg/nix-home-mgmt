{ config, pkgs }:

{
  enable = true;
  autosuggestion.enable = true;
  enableCompletion = true;
  # -C skips rechecking the cache; home.nix clears it on every switch
  completionInit = "autoload -U compinit && compinit -C";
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
