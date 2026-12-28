{ ... }: {
  flake.nixosModules.host-dieudonne-hardware = { lib, modulesPath, ... }: {
    imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

    boot = {
      extraModulePackages = [ ];
      initrd = {
        availableKernelModules = [
          "xhci_pci"
          "ahci"
          "nvme"
          "usb_storage"
          "usbhid"
          "sd_mod"
        ];
        kernelModules = [ ];
      };
      kernelModules = [ "kvm-intel" ];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/9cce46ff-4153-4469-b9b1-2b11096bea98";
        fsType = "ext4";
      };

      "/boot" = {
        device = "/dev/disk/by-uuid/FEEC-C292";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };
    };

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    swapDevices = [ ];
  };
}
