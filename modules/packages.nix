{ pkgs, claude-code, ... }:

{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [ claude-code.overlays.default ];

  environment.systemPackages = with pkgs; [
    acpi
    bash
    pkgs.claude-code
    brightnessctl
    curl
    dnsmasq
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
    aerc
    alacritty
    appimage-run
    audacity
    autoconf
    automake
    bpftools
    bpftrace
    btrfs-progs
    ccache
    cmake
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
    gitFull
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
    marker
    nautilus
    networkmanagerapplet
    nixfmt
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
    virt-manager.enable = true;
  };

  virtualisation = {
    docker.enable = true;
    libvirtd = {
      enable = true;
      qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
    };
  };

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
