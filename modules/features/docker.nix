{ ... }: {
  flake.nixosModules.feature-docker = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.docker ];
    virtualisation.docker.enable = true;
  };
}
