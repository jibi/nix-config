{ pkgs, ... }:

{
  hardware.gpgSmartcards.enable = true;
  services.pcscd.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-curses;
  };

  #programs.ssh.startAgent = false;
}
