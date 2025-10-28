{
  services = {
    xserver = {
      enable = true;

      xkb = {
        layout = "us";
        variant = "";
      };

      displayManager = {
        gdm.enable = true;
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


    displayManager.autoLogin = {
      enable = true;
      user = "jibi";
    };
  };


  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
}
