{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;

    settings = {
      General = {
        # Show battery level of connected devices (if supported)
        Experimental = true;
        # Faster reconnections at slightly higher power cost
        FastConnectable = true;
      };
      Policy = {
        # Automatically enable new controllers
        AutoEnable = true;
      };
    };
  };

  services.blueman.enable = true;
}
