{
  description = "Home Manager configuration of mrng";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      inherit (nixpkgs) lib;

      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];

      homeRoot = system: if lib.hasSuffix "-darwin" system then "/Users" else "/home";

      mkHome =
        {
          system,
          username ? "mrng",
          homeDirectory ? "${homeRoot system}/${username}",
        }:
        home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system};
          modules = [ ./home.nix ];
          extraSpecialArgs = { inherit username homeDirectory; };
        };
    in
    {
      formatter = lib.genAttrs systems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);

      # The names are only labels, used as `--flake .#<name>`.
      # Set username or homeDirectory on machines that differ from the defaults in mkHome:
      #   work = {
      #     system = "x86_64-linux";
      #     username = "alice";
      #     homeDirectory = "/data/alice";
      #   };
      homeConfigurations = lib.mapAttrs (_: mkHome) {
        default-aarch64-darwin.system = "aarch64-darwin";
        default-aarch64-linux.system = "aarch64-linux";
        default-x86_64-linux.system = "x86_64-linux";
      };

      # Without a name, home-manager looks for the username.
      # Point it at the default configuration for the current system.
      legacyPackages = lib.genAttrs systems (system: {
        homeConfigurations.mrng = self.homeConfigurations."default-${system}";
      });
    };
}
