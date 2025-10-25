{ pkgs, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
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
  ];

  programs.zsh = {
    enable = true;
    enableBashCompletion = true;
    #autosuggestions.enable = true;
    #syntaxHighlighting.enable = true;
  };

  # Lolol
  programs.nix-ld.enable = true;
}
