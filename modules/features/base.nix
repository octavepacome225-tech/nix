{ ... }: {
  flake.nixosModules.feature-base = { pkgs, ... }: {
    boot = {
      consoleLogLevel = 3;
      kernel.sysctl."vm.swappiness" = 190;
      kernelParams = [
        "boot.shell_on_fail"
        "quiet"
      ];
      loader.efi.canTouchEfiVariables = true;
      tmp = {
        tmpfsSize = "4G";
        useTmpfs = true;
      };
    };

    console.keyMap = "fr";

    environment.systemPackages = with pkgs; [
      curl
      git
      htop
      vim
      wget
    ];

    hardware.enableRedistributableFirmware = true;

    i18n = {
      defaultLocale = "fr_FR.UTF-8";
      extraLocaleSettings = {
        LC_ADDRESS = "nl_NL.UTF-8";
        LC_IDENTIFICATION = "nl_NL.UTF-8";
        LC_MEASUREMENT = "nl_NL.UTF-8";
        LC_MONETARY = "nl_NL.UTF-8";
        LC_NAME = "nl_NL.UTF-8";
        LC_NUMERIC = "nl_NL.UTF-8";
        LC_PAPER = "nl_NL.UTF-8";
        LC_TELEPHONE = "nl_NL.UTF-8";
        LC_TIME = "nl_NL.UTF-8";
      };
    };

    networking = {
      firewall.enable = true;
      networkmanager.enable = true;
    };

    nix = {
      gc = {
        automatic = true;
        dates = [ "weekly" ];
        options = "--delete-older-than 7d";
      };
      settings.experimental-features = [
        "flakes"
        "nix-command"
      ];
    };

    nixpkgs.config.allowUnfree = true;

    services.openssh = {
      enable = true;
      openFirewall = true;
    };

    time.timeZone = "Europe/Amsterdam";

    zramSwap = {
      enable = true;
      memoryPercent = 100;
    };
  };
}
