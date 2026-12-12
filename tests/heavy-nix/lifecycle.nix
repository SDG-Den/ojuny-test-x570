{ self, inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      lib = inputs.nixpkgs.lib;
      fixture = self.nixosConfigurations.fixture;

      mkGeneration =
        {
          marker,
          user,
          service,
        }:
        (fixture.extendModules {
          modules = [
            {
              environment.etc."ojuny-generation".text = marker;
              users.users.${user} = {
                isNormalUser = true;
              };
              systemd.services.${service} = {
                wantedBy = [ "multi-user.target" ];
                serviceConfig = {
                  Type = "oneshot";
                  RemainAfterExit = true;
                  ExecStart = "${pkgs.coreutils}/bin/true";
                };
              };
            }
          ];
        }).config.system.build.toplevel;

      older = mkGeneration {
        marker = "older";
        user = "older-user";
        service = "ojuny-older";
      };
      newer = mkGeneration {
        marker = "newer";
        user = "newer-user";
        service = "ojuny-newer";
      };

      machine =
        { lib, ... }:
        {
          imports = [ self.modules.nixos.host-imports ];

          services.simple-nix-update-gui.flakeUri = lib.mkDefault "path:.";
          networking.hostName = lib.mkDefault "ojuny-fixture";
          networking.usePredictableInterfaceNames = lib.mkForce false;
          nixpkgs.config = lib.mkForce { };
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
          environment.systemPackages = [
            pkgs.nix
            pkgs.coreutils
          ];
        };

      mkTest =
        name: testScript:
        pkgs.testers.nixosTest {
          inherit name;
          nodes.machine = machine;
          inherit testScript;
        };
    in
    {
      checks = {
        # INVENTORY: lifecycle.4.1
        lifecycle-4-1 = mkTest "ojuny-lifecycle-4-1" ''
          start_all()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${older}")
          machine.succeed("${older}/bin/switch-to-configuration switch")
          machine.wait_for_unit("multi-user.target")
          assert machine.succeed("readlink -f /run/current-system").strip() == "${older}"
          machine.succeed("test -e /nix/var/nix/profiles/system-1-link")
          machine.reboot()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("test -e /run/current-system")
        '';

        # INVENTORY: lifecycle.4.2
        lifecycle-4-2 = mkTest "ojuny-lifecycle-4-2" ''
          start_all()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${older}")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${newer}")
          assert machine.succeed("nix-env -p /nix/var/nix/profiles/system --list-generations | grep -cE '^[[:space:]]*[0-9]+'").strip() == "2"
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --switch-generation 1")
          machine.succeed("${older}/bin/switch-to-configuration switch")
          assert machine.succeed("readlink -f /run/current-system").strip() == "${older}"
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --switch-generation 2")
          machine.succeed("${newer}/bin/switch-to-configuration switch")
          assert machine.succeed("readlink -f /run/current-system").strip() == "${newer}"
        '';

        # INVENTORY: lifecycle.4.3
        lifecycle-4-3 = mkTest "ojuny-lifecycle-4-3" ''
          start_all()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${older}")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${newer}")
          for generation, target in [("1", "${older}"), ("2", "${newer}"), ("1", "${older}"), ("2", "${newer}")]:
              machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --switch-generation {generation}")
              machine.succeed(f"{target}/bin/switch-to-configuration switch")
              assert machine.succeed("readlink -f /run/current-system").strip() == target
              machine.succeed("systemctl is-active multi-user.target")
        '';

        # INVENTORY: lifecycle.4.4
        lifecycle-4-4 = mkTest "ojuny-lifecycle-4-4" ''
          start_all()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${older}")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${newer}")
          machine.succeed("${newer}/bin/switch-to-configuration switch")
          assert machine.succeed("readlink -f /run/current-system").strip() == "${newer}"
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --rollback")
          machine.succeed("${older}/bin/switch-to-configuration switch")
          assert machine.succeed("readlink -f /run/current-system").strip() == "${older}"
          machine.succeed("systemctl is-active multi-user.target")
        '';

        # INVENTORY: lifecycle.4.5
        lifecycle-4-5 = mkTest "ojuny-lifecycle-4-5" ''
          start_all()
          machine.wait_for_unit("multi-user.target")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${older}")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${newer}")
          machine.succeed("${newer}/bin/switch-to-configuration switch")
          machine.succeed("getent passwd newer-user")
          machine.fail("getent passwd older-user")
          machine.succeed("nix-env -p /nix/var/nix/profiles/system --switch-generation 1")
          machine.succeed("${older}/bin/switch-to-configuration switch")
          machine.succeed("getent passwd older-user")
          machine.fail("getent passwd newer-user")
          machine.succeed("systemctl is-active ojuny-older.service")
        '';

        # INVENTORY: lifecycle.4.6
        lifecycle-4-6 =
          assert fixture.config.boot.loader.systemd-boot.configurationLimit == 50;
          mkTest "ojuny-lifecycle-4-6" ''
            start_all()
            machine.wait_for_unit("multi-user.target")
            for generation in range(1, 61):
                machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set ${newer}")
            machine.succeed("nix-env -p /nix/var/nix/profiles/system --delete-generations +50")
            generations = machine.succeed("nix-env -p /nix/var/nix/profiles/system --list-generations | grep -cE '^[[:space:]]*[0-9]+'").strip()
            assert generations == "50", generations
          '';
      };
    };
}
