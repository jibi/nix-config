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
    autoconf
    automake
    cmake
    discord
    eog
    evince
    firefox
    gedit
    git
    gnumake
    google-chrome
    hsetroot
    libreoffice
    libtool
    linuxHeaders
    llvmPackages.clang
    networkmanagerapplet
    pass
    pavucontrol
    pkg-config
    pkgs.nodejs
    redshift
    vlc
    xbindkeys
    xorg.xmodmap
    xorg.xrandr
    xsecurelock
  ]) ++ (with pkgs-unstable; [
    gemini-cli
    rustup
  ]);

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
