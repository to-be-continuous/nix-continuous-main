{ lib, ... }: {
  # Replace this skeleton with hardware-configuration.nix generated on target hardware.
  # Target architecture is declared per host via `mkHost` in `flake.nix`.
  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  swapDevices = lib.mkDefault [ ];
}
