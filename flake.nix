{
  description = "Sway NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    nixpkgs-2611.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-2611,
      home-manager,
      stylix,
      ...
    }:
    let
      system = "x86_64-linux";
      nixpkgs-2611-overlay = final: _prev: {
        pkgs2611 = import nixpkgs-2611 {
          inherit system;
          config = final.config;
        };
      };
      buildHostConfig =
        hostConfigDir:
        nixpkgs.lib.nixosSystem {
          inherit system;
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
              nixpkgs.overlays = [ nixpkgs-2611-overlay ];
            }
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
