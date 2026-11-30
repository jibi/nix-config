inputs@{ nixpkgs, ... }:
let
  lib = nixpkgs.lib;

  myvars = import ./vars;
  mylib = import ./lib { inherit lib inputs; };

  hosts = import ./hosts { inherit inputs mylib myvars; };
  installers = import ./installers { inherit inputs mylib myvars; };
in
{
  nixosConfigurations = hosts // installers;
  formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
}
