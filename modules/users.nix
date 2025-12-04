{ pkgs, ... }:

{
  users.users.jibi = {
    isNormalUser = true;
    description = "Gilberto Bertin";
    extraGroups = [ "video" "networkmanager" "wheel" "docker" ];
    shell = pkgs.zsh;
  };

}
