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
      #enable = true;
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

  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchDocked = "ignore";
    HandleLidSwitchExternalPower  = "suspend";
  };

  programs.xss-lock.enable = true;
  programs.xss-lock.lockerCommand = "${pkgs.xsecurelock}/bin/xsecurelock";

  environment.variables = {
    MOZ_USE_XINPUT2 = "1";
    GTK_SOUND_THEME = "none";
  };
}
