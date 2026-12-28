{ ... }: {
  flake.nixosModules.feature-user-admin = { pkgs, ... }: {
    users.users.admin = {
      description = "octave";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      isNormalUser = true;
      packages = [ ];
    };
  };
}
