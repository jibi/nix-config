{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    acpi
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
    firefox
    gedit
    gemini-cli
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
