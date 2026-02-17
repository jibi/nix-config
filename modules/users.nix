{ pkgs, ... }:

{
  users.users.jibi = {
    isNormalUser = true;
    description = "Gilberto Bertin";
    extraGroups = [ "video" "networkmanager" "wheel" "docker" "plugdev" ];
    shell = pkgs.zsh;
  };

  programs.gnupg.agent = {
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-curses;
  };
}
