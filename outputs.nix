inputs@{ nixpkgs, ... }:
let
  inherit (nixpkgs) lib;
  pkgs = nixpkgs.legacyPackages.x86_64-linux;

  myvars = import ./vars;
  mylib = import ./lib { inherit inputs lib; };

  hosts = import ./hosts { inherit inputs mylib myvars; };
  installers = import ./installers { inherit inputs mylib myvars; };

  formatter = import ./formatter { inherit inputs pkgs; };
  gitHooks = inputs.git-hooks-nix.lib.x86_64-linux.run {
    src = inputs.self.outPath;
    hooks.treefmt = {
      enable = true;
      package = formatter;
      stages = [ "pre-push" ];
    };
  };
in
{
  nixosConfigurations = hosts // installers;

  formatter.x86_64-linux = formatter;
  devShells.x86_64-linux.default = pkgs.mkShell {
    inherit (gitHooks) shellHook;
  };
}
