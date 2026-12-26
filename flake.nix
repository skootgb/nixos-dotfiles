{
  description = "NixyOS :>";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland.url = "github:hyprwm/Hyprland";

    rose-pine-hyprcursor = {
      url = "github:ndom91/rose-pine-hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprlang.follows = "hyprland/hyprlang";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
    let
    mkHost = name: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/${name}/configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users = {
              "skoot" = import ./hosts/${name}/home.nix;
            };
            backupFileExtension = "backup";
          };
        }
      ];
    };
  in
  {
    nixosConfigurations = {
      NOSC2 = mkHost "NOSC2";
      NOSC = mkHost "NOSC";
    };
  };
}

