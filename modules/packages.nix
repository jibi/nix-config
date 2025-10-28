{ pkgs, pkgs-unstable, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    acpi
    brightnessctl
    curl
    neovim
    zsh
    htop
    gdb
    psmisc
    rage
    unzip
  ];

  users.users.jibi.packages = (with pkgs; [
    adwaita-icon-theme
    alacritty
    discord
    eog
    evince
    firefox
    gedit
    git
    google-chrome
    hsetroot
    lua5_1
    luarocks
    networkmanagerapplet
    pass
    pavucontrol
    pkgs.nodejs
    redshift
    vlc
    xbindkeys
    xorg.xmodmap
    xorg.xrandr
    xsecurelock
    libreoffice

    gnumake
    autoconf
    automake
    libtool
    cmake
    linuxHeaders
  ]) ++ (with pkgs-unstable; [
    gemini-cli
  ]);

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
