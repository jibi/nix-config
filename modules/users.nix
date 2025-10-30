{ pkgs, ... }:

{
  users.users.jibi = {
    isNormalUser = true;
    description = "Gilberto Bertin";
    extraGroups = [ "video" "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };

}
