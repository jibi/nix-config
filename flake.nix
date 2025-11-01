{
  description = "Jibi's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.nixos-xps = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./hardware-configuration.nix
        ./configuration.nix

        ./modules/hardware.nix
        ./modules/xserver.nix
        ./modules/packages.nix
        ./modules/users.nix

        ({ ... }: { specialisation.cuda.configuration = import ./modules/cuda.nix; })
      ];
    };
  };
}

