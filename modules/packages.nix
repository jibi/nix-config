{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    acpi
    bash
    brightnessctl
    curl
    gdb
    htop
    jmtpfs
    libmtp
    neovim
    psmisc
    rage
    unzip
    zsh
  ];

  users.users.jibi.packages = with pkgs; [
    adwaita-icon-theme
    alacritty
    appimage-run
    audacity
    autoconf
    automake
    bpftools
    bpftrace
    btrfs-progs
    cmake
    codex
    cpufrequtils
    diceware
    difftastic
    discord
    dnsutils
    docker-compose
    eog
    evince
    ffmpeg
    file
    firefox
    gcc
    gcc-arm-embedded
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
    python3
    qmk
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
    xmodmap
    xrandr
    xsecurelock
    zola

    mangowc
    rofi
    waybar
    wlr-randr
  ];

  programs = {
    zsh = {
      enable = true;
      enableBashCompletion = true;
    };

    gnupg.agent.enable = true;
    # Lolol
    nix-ld.enable = true;
  };

  virtualisation.docker.enable = true;

  services = {
    printing = {
      enable = true;
      drivers = [
        pkgs.samsung-unified-linux-driver
      ];
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    fwupd.enable = true;

    udisks2.enable = true;
    gvfs.enable = true;

    pcscd.enable = true;

    blueman.enable = true;

  };

  security.rtkit.enable = true;
}
