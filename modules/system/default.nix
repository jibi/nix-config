{ mango, mylib, ... }:

{
  imports =
    map mylib.defaultModule [
      "bisca"
      "checklist"
      "nix-secrets"
    ]
    ++ [
      mango.nixosModules.mango

      ./nix.nix
      ./locale.nix
      ./boot.nix
      ./systemd.nix
      ./networking.nix
      ./users.nix
      ./packages.nix
      ./overlays.nix
      ./desktop.nix
      ./storage.nix
      ./hardware.nix
      ./fingerprint.nix
      ./nvidia.nix
    ];
}
