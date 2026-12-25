{ lib, ... }: {
  boot = {
    loader = {
      systemd-boot.enable = lib.mkDefault true;
      efi.canTouchEfiVariables = lib.mkDefault true;
    };
    tmp.cleanOnBoot = lib.mkDefault true;
  };

  time.timeZone = lib.mkDefault "UTC";
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
  console.keyMap = lib.mkDefault "us";

  services.journald.settings.Journal.SystemMaxUse = lib.mkDefault "100M";

  # Keep mutableUsers enabled in the base skeleton until host accounts
  # and sops-nix hashedPasswordFile entries are declared.
  users.mutableUsers = lib.mkDefault true;
  security.sudo.wheelNeedsPassword = lib.mkDefault true;
}
