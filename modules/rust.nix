{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = (with pkgs-unstable; [
    rustup
  ]) ++ (with pkgs; [
    llvmPackages.clang
    pkg-config
  ]);
}
