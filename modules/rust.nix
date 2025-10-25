{ pkgs, unstable, ... }:

{
  environment.systemPackages = (with unstable; [
    rustup
  ]) ++ (with pkgs; [
    llvmPackages.clang
    pkg-config
  ]);
}
