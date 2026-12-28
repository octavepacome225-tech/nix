{ self, inputs, ... }: {
  flake.nixosConfigurations.dieudonne = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      {
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        networking.hostName = "dieudonne";
        system.stateVersion = "26.11";
      }
      self.nixosModules.feature-bash
      self.nixosModules.feature-docker
      self.nixosModules.feature-intel-cpu
      self.nixosModules.host-dieudonne-hardware
      self.nixosModules.profile-server
    ];
  };
}
