{
  mango,
  mylib,
  nix-score,
  ...
}:
{
  imports =
    map mylib.defaultModule [
      "bisca"
      "checklist"
      "nix-secrets"
    ]
    ++ [
      mango.nixosModules.mango
      nix-score.nixosModules.playgroundHost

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
