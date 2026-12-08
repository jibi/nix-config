inputs@{ nixpkgs, ... }:
let
  inherit (nixpkgs) lib;
  pkgs = nixpkgs.legacyPackages.x86_64-linux;

  myvars = import ./vars;
  mylib = import ./lib { inherit inputs lib; };

  hosts = import ./hosts { inherit inputs mylib myvars; };
  installers = import ./installers { inherit inputs mylib myvars; };

  formatter = import ./formatter { inherit inputs pkgs; };
in
{
  nixosConfigurations = hosts // installers;

  formatter.x86_64-linux = formatter;
}
