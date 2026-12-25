{ lib, ... }: {
  networking = {
    firewall.enable = lib.mkDefault true;
    networkmanager.enable = lib.mkDefault false;
    useDHCP = lib.mkDefault true;
  };

  services.openssh = {
    enable = lib.mkDefault false;
    settings = {
      PermitRootLogin = lib.mkDefault "no";
      PasswordAuthentication = lib.mkDefault false;
      KbdInteractiveAuthentication = lib.mkDefault false;
    };
  };
}
