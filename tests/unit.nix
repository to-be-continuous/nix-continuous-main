{ inputs, lib }:
let
  myLib = import ../lib { inherit lib; };
  defaultCfg = inputs.self.nixosConfigurations."default-host".config;

  evalWith =
    extraModule:
    (inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        inputs.sops-nix.nixosModules.sops
        ../modules/common
        ../hosts/default-host
        extraModule
      ];
    }).config;
in
{
  testDefaultHostZeroWarnings = {
    expr = defaultCfg.warnings;
    expected = [ ];
  };

  testDefaultHostFirewallEnabled = {
    expr = defaultCfg.networking.firewall.enable;
    expected = true;
  };

  testDefaultHostAllAssertionsPass = {
    expr = myLib.failingAssertions defaultCfg;
    expected = [ ];
  };

  testDefaultHostNoGraphicalStack = {
    expr = {
      xserver = defaultCfg.services.xserver.enable;
      displayManager = defaultCfg.services.displayManager.enable;
      sessions = defaultCfg.services.displayManager.sessionPackages;
      fontconfig = defaultCfg.fonts.fontconfig.enable;
    };
    expected = {
      xserver = false;
      displayManager = false;
      sessions = [ ];
      fontconfig = false;
    };
  };

  testDefaultHostMinimalBaseline = {
    expr = {
      documentation = defaultCfg.documentation.enable;
      defaultPackages = defaultCfg.environment.defaultPackages;
      nano = defaultCfg.programs.nano.enable;
      networkManager = defaultCfg.networking.networkmanager.enable;
      nixChannel = defaultCfg.nix.channel.enable;
      nixosRebuild = defaultCfg.system.tools.nixos-rebuild.enable;
    };
    expected = {
      documentation = false;
      defaultPackages = [ ];
      nano = false;
      networkManager = false;
      nixChannel = false;
      nixosRebuild = true;
    };
  };

  testDefaultHostHardenedSshDefaults = {
    expr = {
      enable = defaultCfg.services.openssh.enable;
      permitRootLogin = defaultCfg.services.openssh.settings.PermitRootLogin;
      passwordAuthentication = defaultCfg.services.openssh.settings.PasswordAuthentication;
    };
    expected = {
      enable = false;
      permitRootLogin = "no";
      passwordAuthentication = false;
    };
  };

  testRejectsNixOSWarnings = {
    expr = lib.length (
      myLib.failingAssertions (evalWith {
        warnings = [ "intentional test warning" ];
      })
    );
    expected = 1;
  };

  testRejectsPlaintextUserPassword = {
    expr = lib.length (
      myLib.failingAssertions (evalWith {
        users.users.insecure = {
          isNormalUser = true;
          password = "plaintext-forbidden"; # gitleaks:allow
        };
      })
    );
    expected = 1;
  };

  testRejectsSshPermitRootLogin = {
    expr = lib.length (
      myLib.failingAssertions (evalWith {
        services.openssh = {
          enable = true;
          settings.PermitRootLogin = "yes";
        };
      })
    );
    expected = 1;
  };
}
