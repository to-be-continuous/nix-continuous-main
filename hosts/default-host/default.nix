{ lib, ... }: {
  networking.hostName = "default-host";

  boot.loader.systemd-boot.enable = lib.mkDefault true;

  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
}
