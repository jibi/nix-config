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
      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hardware-configuration.nix
          ./configuration.nix

          (import ./modules/packages.nix { inherit pkgs unstable; })
          ./modules/xserver.nix
          ./modules/fonts.nix
          ./modules/bluetooth.nix

          ./modules/user-jibi.nix

          ./modules/yubikey.nix

          (import ./modules/rust.nix { inherit pkgs unstable; })
        ];
      };
    };
}
