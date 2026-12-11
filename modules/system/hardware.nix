{
  config,
  lib,
  pkgs,
  ...
}:

lib.mkIf config.modules.desktop.enable {
  services = {
    logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchDocked = "ignore";
      HandleLidSwitchExternalPower = "suspend";
    };
    udev.packages = [ pkgs.vial ];
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;

      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
        Policy.AutoEnable = true;
      };
    };

    gpgSmartcards.enable = true;
  };
}
