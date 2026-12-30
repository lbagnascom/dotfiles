{
  description = "Sway NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      stylix,
      lanzaboote,
      ...
    }:
    let
      system = "x86_64-linux";
      buildHostConfig =
        hostConfigDir:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./common/configuration.nix
            (hostConfigDir + /configuration.nix)
            (hostConfigDir + /hardware-configuration.nix)
            home-manager.nixosModules.home-manager
            stylix.nixosModules.stylix
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.lauti = import ./home.nix;
              home-manager.backupFileExtension = "backup";
            }
            lanzaboote.nixosModules.lanzaboote
          ];
        };

    in
    {
      nixosConfigurations = {
        b360m = buildHostConfig ./hosts/b360m;
        thinkpad = buildHostConfig ./hosts/thinkpad;
      };
    };
}
