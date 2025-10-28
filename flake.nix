{
  description = "A simple NixOS flake with modular setup";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit pkgs-unstable;
        };

        modules = [
          ./hardware-configuration.nix
          ./configuration.nix

          ./modules/packages.nix
          ./modules/xserver.nix
          ./modules/fonts.nix
          ./modules/bluetooth.nix

          ./modules/user-jibi.nix

          ./modules/yubikey.nix

          ./modules/rust.nix
        ];
      };
    };
}
