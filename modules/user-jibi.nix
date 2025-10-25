{ pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.jibi = {
    isNormalUser = true;
    description = "Gilberto Bertin";
    extraGroups = [ "video" "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };
}
