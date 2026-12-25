{ lib, ... }: {
  imports = [
    ./assertions.nix
    ./minimal.nix
    ./networking.nix
    ./nix.nix
    ./sops.nix
    ./system.nix
  ];

  system.stateVersion = lib.mkDefault "26.11";
}
