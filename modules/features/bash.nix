{ ... }: {
  flake.nixosModules.feature-bash = { ... }: {
    programs.bash.shellAliases = {
      cherino = "sudo nixos-rebuild switch --upgrade";
      cln = "sudo nix-collect-garbage -d && sudo nix-store --optimise";
      config = "sudo vim /etc/nixos/configuration.nix";
      kei = "sudo nixos-rebuild switch";
      nb = "(cd ~/code/nix && sudo nixos-rebuild boot --flake --option max-jobs $(($(nproc) / 2)) --option cores 1)";
      nf = "(cd ~/code/nix && nix flake update)";
      np = "(cd ~/code/nix && git pull origin)";
      ns = "(cd ~/code/nix && sudo nixos-rebuild switch --flake --option max-jobs $(($(nproc) / 2)) --option cores 1)";
      nt = "(cd ~/code/nix && sudo nixos-rebuild test --flake --option max-jobs $(($(nproc) / 2)) --option cores 1)";
    };
  };
}
