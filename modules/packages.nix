{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    acpi
    bash
    brightnessctl
    curl
    gdb
    htop
    neovim
    psmisc
    rage
    unzip
    zsh
  ];

  users.users.jibi.packages = with pkgs; [
    adwaita-icon-theme
    alacritty
    autoconf
    automake
    cmake
    discord
    eog
    evince
    ffmpeg
    firefox
    gedit
    gemini-cli
    git
    gnumake
    google-chrome
    hsetroot
    jujutsu
    libreoffice
    libtool
    linuxHeaders
    llvmPackages.clang
    nmap
    networkmanagerapplet
    pass
    pavucontrol
    pkg-config
    pkgs.nodejs
    redshift
    ruby
    rustup
    vlc
    xbindkeys
    xorg.xmodmap
    xorg.xrandr
    xsecurelock
  ];

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
