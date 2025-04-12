{
  config,
  lib,
  pkgs,
  ...
}:

{
  nixpkgs = {
    config = {
      allowUnfree = true;
      allowUnfreePredicate = (_: true);
    };
  };

  home = {
    username = "mrng";
    homeDirectory = "/Users/mrng";
    stateVersion = "24.11";
    packages = import ./packages.nix { inherit pkgs; };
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
}
