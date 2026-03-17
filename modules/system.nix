{ ... }:

{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 1w";
  };

  # Auto-mount the RP2040 bootloader to /media/<user>/kb
  fileSystems."/media/jibi/kb" = {
    device = "/dev/disk/by-label/RPI-RP2";
    fsType = "vfat";
    options = [
      "noauto"
      "x-systemd.automount"
      "x-systemd.device-timeout=1"
      "uid=1000"
      "gid=100"
      "umask=022"
    ];
  };

  system.stateVersion = "25.05";
}
