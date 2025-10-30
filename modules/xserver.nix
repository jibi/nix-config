{ pkgs, ...}:

{
  services = {
    xserver = {
      enable = true;

      xkb = {
        layout = "us";
        variant = "";
      };

      displayManager = {
        sessionCommands = ''
          xrdb ~/.Xresources
          xmodmap ~/.Xmodmap
          xbindkeys

          nm-applet &
          hsetroot &
          '';
      };

      windowManager.awesome.enable = true;
    };

    libinput = {
      enable = true;
      touchpad = {
        tapping = false;
      };
    };


    displayManager = {
      gdm.enable = true;

      autoLogin = {
        enable = true;
        user = "jibi";
      };
    };
  };


# Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  services.logind = {
    lidSwitch = "suspend";
    lidSwitchDocked = "ignore";
    lidSwitchExternalPower = "suspend";
  };

  systemd.services.lock-before-sleep = {
    description = "Lock the screen before sleep";
    before = [ "sleep.target" ];
    wantedBy = [ "sleep.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.xsecurelock}/bin/xsecurelock";
      Environment = "DISPLAY=:0";
    };
  };

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      dejavu_fonts          # DejaVu Sans / Serif / Mono
      liberation_ttf        # Liberation family (metric-compatible with Arial, etc.)
      noto-fonts            # Unicode coverage
      noto-fonts-cjk-sans   # Chinese, Japanese, Korean
      noto-fonts-color-emoji # Emoji support
      fira-code             # Great monospace programming font
      font-awesome          # Icons for some applications

      corefonts  # Microsoft TrueType Core Fonts
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "DejaVu Serif" ];
        sansSerif = [ "DejaVu Sans" ];
        monospace = [ "DejaVu Sans Mono" ];
      };
    };
  };
}
