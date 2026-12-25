{ lib, modulesPath, ... }: {
  imports = [ "${modulesPath}/profiles/minimal.nix" ];

  # No graphical stack, desktop environment, or window manager.
  services = {
    xserver.enable = lib.mkDefault false;
    displayManager.enable = lib.mkDefault false;
    printing.enable = lib.mkDefault false;
    pipewire.enable = lib.mkDefault false;
    pulseaudio.enable = lib.mkDefault false;
    fwupd.enable = lib.mkDefault false;
  };

  fonts.fontconfig.enable = lib.mkDefault false;
  hardware.bluetooth.enable = lib.mkDefault false;
  appstream.enable = lib.mkDefault false;

  security = {
    polkit.enable = lib.mkDefault false;
    rtkit.enable = lib.mkDefault false;
  };

  # Strip unnecessary default editor, container support, and installer-only tools.
  programs.nano.enable = lib.mkDefault false;
  boot.enableContainers = lib.mkDefault false;

  system.tools = {
    nixos-build-vms.enable = lib.mkDefault false;
    nixos-enter.enable = lib.mkDefault false;
    nixos-generate-config.enable = lib.mkDefault false;
    nixos-install.enable = lib.mkDefault false;
    nixos-option.enable = lib.mkDefault false;
  };
}
