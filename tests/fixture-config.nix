{ lib, ... }: {
  services.simple-nix-update-gui.flakeUri = lib.mkDefault "path:.";
  networking.hostName = lib.mkDefault "ojuny-fixture";
  ojuny.kernel = lib.mkForce "lts";
  fileSystems = lib.mkForce {
    "/" = {
      device = "/dev/vda1";
      fsType = "ext4";
    };
    "/boot" = {
      device = "/dev/vda2";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
  };
  swapDevices = lib.mkForce [ ];
  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_net"
    "virtio_console"
  ];
  users.mutableUsers = lib.mkForce true;
  users.users.user.hashedPassword = lib.mkForce null;
  users.users.user.initialPassword = lib.mkForce "fixture";
}
