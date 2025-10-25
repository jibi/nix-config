{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    acpi
    brightnessctl
    curl
    neovim
    zsh
  ];

  users.users.jibi.packages = with pkgs; [
    alacritty
    eog
    evince
    firefox
    gedit
    git
    hsetroot
    lua5_1
    luarocks
    networkmanagerapplet
    pavucontrol
    pkgs.nodejs
    unzip
    vlc
    xbindkeys
    xorg.xmodmap
    xorg.xrandr
    xsecurelock

    adwaita-icon-theme
  ];

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
