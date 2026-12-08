{ inputs, pkgs }:
inputs.treefmt-nix.lib.mkWrapper pkgs {
  imports = [ inputs.pedantix.treefmtModules.default ];
  projectRootFile = "flake.nix";

  programs = {
    statix.enable = true;
    pedantix = {
      enable = true;
      configFile = "${./pedantix.toml}";
    };
  };

  settings = {
    global.excludes = [
      "flake.nix"
      "**/hardware-configuration.nix"
    ];
    formatter = {
      statix.priority = 1;
      pedantix.priority = 2;
    };
  };
}
