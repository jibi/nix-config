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
    psmisc
    pavucontrol
    pkgs.nodejs
    rage
    redshift
    unzip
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
    gdb
    linuxHeaders
  ];

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
