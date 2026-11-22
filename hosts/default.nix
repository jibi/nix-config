{
  inputs,
  mylib,
  myvars,
}:
let
  inherit (inputs) nixpkgs jetpack;

  specialArgs = inputs // {
    inherit
      mylib
      myvars
      ;
  };

  mkHost =
    {
      name,
      system,
      nixpkgsInput ? nixpkgs,
    }:
    nixpkgsInput.lib.nixosSystem {
      inherit system specialArgs;
      modules = [
        ../modules/system
        ../modules/home
        ./${name}
      ];
    };
in
{
  xps = mkHost {
    name = "xps";
    system = "x86_64-linux";
  };

  rpi = mkHost {
    name = "rpi";
    system = "aarch64-linux";
  };

  jetson = mkHost {
    name = "jetson";
    system = "aarch64-linux";
    nixpkgsInput = jetpack.inputs.nixpkgs;
  };
}
