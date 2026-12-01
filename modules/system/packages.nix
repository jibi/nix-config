{
  config,
  lib,
  pkgs,
  ...
}:
let
  isDesktop = config.modules.desktop.enable;

in
{
  options = {
    modules = {
      duckstation = {
        enable = lib.mkEnableOption "DuckStation";
        package = lib.mkOption {
          type = lib.types.package;
          default = pkgs.duckstation.override {
            inherit (config.modules.duckstation) qtScaleFactor;
          };
        };
        qtScaleFactor = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
      };
      virtualisation.enable = lib.mkEnableOption "virtualisation (docker, libvirtd)";
    };
  };

  config = {
    nixpkgs.config.allowUnfree = true;

    environment.systemPackages =
      (with pkgs; [
        bash
        curl
        dnsmasq
        file
        htop
        jq
        neovim
        nmap
        pciutils
        psmisc
        ripgrep
        tcpdump
        usbutils
        unzip
        zsh
        ghostty.terminfo
      ])
      ++ lib.optionals isDesktop (
        with pkgs;
        [
          gdb
          wireshark
        ]
      );

    programs = {
      gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
        pinentryPackage = pkgs.pinentry-curses;
      };
    };

    virtualisation = lib.mkIf config.modules.virtualisation.enable {
      docker.enable = true;
      libvirtd = {
        enable = true;
        qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
      };
    };

    services = {
      checklist.enable = isDesktop;
      usbmuxd.enable = isDesktop;
      fwupd.enable = isDesktop;
      pcscd.enable = true;
    };
  };
}
