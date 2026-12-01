{ inputs, pkgs }:
inputs.treefmt-nix.lib.mkWrapper pkgs {
  imports = [ inputs.pedantix.treefmtModules.default ];
  projectRootFile = "flake.nix";

  programs = {
    pedantix = {
      enable = true;
      configFile = "${./pedantix.toml}";
      excludes = [
        "flake.nix"
        "**/hardware-configuration.nix"
      ];
    };
  };
}
