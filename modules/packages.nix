{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    cowsay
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

    wlr-randr
    libmtp
    jmtpfs

    mangowc
    waybar
    rofi
  ];

  users.users.jibi.packages = with pkgs; [
    adwaita-icon-theme
    alacritty
    appimage-run
    audacity
    autoconf
    automake
    btrfs-progs
    bpftrace
    bpftools
    cmake
    codex
    cpufrequtils
    diceware
    difftastic
    discord
    dnsutils
    docker-compose
    eog
    gcc
    evince
    ffmpeg
    file
    firefox
    gedit
    gimp
    git
    gnumake
    google-chrome
    gparted
    hsetroot
    imagemagick
    jq
    jujutsu
    libreoffice
    libtool
    linuxHeaders
    llvmPackages.clang
    marktext
    nautilus
    networkmanagerapplet
    nmap
    pass
    pavucontrol
    pciutils
    pkg-config
    pkgs.nodejs
    pulseaudio
    qpdf
    redshift
    ruby
    rustup
    scrot
    sqlite
    tcpdump
    thunar
    vlc
    websocat
    wireshark
    xbindkeys
    xorg.xmodmap
    xorg.xrandr
    xsecurelock
    zola

    qmk
    python3
    gcc-arm-embedded

  ];

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
  };

  # Lolol
  programs.nix-ld.enable = true;

  virtualisation.docker.enable = true;

  services.udisks2.enable = true;
  services.gvfs.enable = true;           
}
