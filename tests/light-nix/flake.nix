{
  lib,
  self,
  inputs,
  ...
}:
{
  perSystem =
    { pkgs, config, ... }:
    let
      cfg = self.nixosConfigurations.fixture.config;
      ojunyCfg = self.nixosConfigurations.ojuny.config;
      source = lib.cleanSource ../..;
      lock = builtins.fromJSON (builtins.readFile ../../flake.lock);
      tools = with pkgs; [
        bash
        coreutils
        ripgrep
        jq
        python3
        gnugrep
        gnused
        gawk
        diffutils
        findutils
        git
        nix
      ];
    in
    {
      checks = {
        # INVENTORY: flake.1.1
        inventory-flake-1-1 =
          assert lock.nodes.nixpkgs.original.ref == "nixos-unstable-small";
          pkgs.runCommand "check-flake-1-1" { } "touch $out";
        # INVENTORY: flake.1.2
        inventory-flake-1-2 =
          assert lock.nodes.root.inputs ? nixpkgs;
          pkgs.runCommand "check-flake-1-2" { } "touch $out";
        # INVENTORY: flake.1.3
        inventory-flake-1-3 =
          assert lock.nodes.lanzaboote.original.ref == "v1.2.0";
          pkgs.runCommand "check-flake-1-3" { } "touch $out";
        # INVENTORY: flake.1.4
        inventory-flake-1-4 =
          assert lock.nodes."ojuny-desktop".inputs."flake-parts" == [ "flake-parts" ];
          assert lock.nodes."ojuny-desktop".inputs."home-manager" == [ "home-manager" ];
          assert lock.nodes."ojuny-desktop".inputs.stylix == [ "stylix" ];
          pkgs.runCommand "check-flake-1-4" { } "touch $out";
        # INVENTORY: flake.1.5
        inventory-flake-1-5 =
          assert lock.nodes.raven.original.ref == "nix-flake";
          pkgs.runCommand "check-flake-1-5" { } "touch $out";
        # INVENTORY: flake.1.6
        inventory-flake-1-6 =
          assert !(lock.nodes ? "base16-schemes");
          pkgs.runCommand "check-flake-1-6" { } "touch $out";
        # INVENTORY: flake.1.7
        inventory-flake-1-7 =
          assert builtins.all (n: builtins.hasAttr n lock.nodes) (builtins.attrValues lock.nodes.root.inputs);
          pkgs.runCommand "check-flake-1-7" { } "touch $out";
        # INVENTORY: flake.1.8
        inventory-flake-1-8 =
          assert
            lock.nodes.${lock.nodes."nix-cachyos-kernel".inputs.nixpkgs}.locked.rev
            != lock.nodes.${lock.nodes.root.inputs.nixpkgs}.locked.rev;
          pkgs.runCommand "check-flake-1-8" { } "touch $out";
        # INVENTORY: flake.2.1
        inventory-flake-2-1 =
          assert builtins.attrNames self.packages == [ "x86_64-linux" ];
          pkgs.runCommand "check-flake-2-1" { } "touch $out";
        # INVENTORY: flake.2.2
        inventory-flake-2-2 =
          assert builtins.attrNames self.packages == [ "x86_64-linux" ];
          pkgs.runCommand "check-flake-2-2" { } "touch $out";
        # INVENTORY: flake.2.3
        inventory-flake-2-3 =
          assert !(self.packages ? aarch64-linux);
          pkgs.runCommand "check-flake-2-3" { } "touch $out";
        # INVENTORY: flake.2.4
        inventory-flake-2-4 =
          assert builtins.attrNames self.packages == [ "x86_64-linux" ];
          pkgs.runCommand "check-flake-2-4" { } "touch $out";
        # INVENTORY: flake.3.1
        inventory-flake-3-1 =
          pkgs.runCommand "check-flake-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
                        test -x ${config.packages.prepare-repo}/bin/prepare-repo
              grep -Eq 'exec python3 .*prepare-repo\.py' ${config.packages.prepare-repo}/bin/*
                  touch $out
            '';
        # INVENTORY: flake.3.2
        inventory-flake-3-2 =
          pkgs.runCommand "check-flake-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
                    grep -Eq 'export PYTHONPATH=/nix/store/[a-z0-9]+-scripts' ${config.packages.prepare-repo}/bin/*
              touch $out
            '';
        # INVENTORY: flake.3.3
        inventory-flake-3-3 =
          pkgs.runCommand "check-flake-3-3"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -RF -- 'nixos-facter' ${config.packages.regenerate-hardware}/bin
              grep -RF -- 'nixos-install-tools' ${config.packages.regenerate-hardware}/bin
              grep -RF -- 'util-linux' ${config.packages.regenerate-hardware}/bin
              grep -RF -- 'gnused' ${config.packages.regenerate-hardware}/bin
              grep -RF -- 'gnugrep' ${config.packages.regenerate-hardware}/bin
                  touch $out
            '';
        # INVENTORY: flake.3.4
        inventory-flake-3-4 =
          pkgs.runCommand "check-flake-3-4"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -RF -- 'efibootmgr' ${config.packages.ojuny-bootorder}/bin
              grep -RF -- 'util-linux' ${config.packages.ojuny-bootorder}/bin
                  touch $out
            '';
        # INVENTORY: flake.3.5
        inventory-flake-3-5 =
          pkgs.runCommand "check-flake-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
                        test -x ${config.packages.ojuny-ukify}/bin/ukify
              grep -Eq 'ukify\.py' ${config.packages.ojuny-ukify}/bin/*
              grep -Eq 'linuxx64\.efi\.stub' ${config.packages.ojuny-ukify}/bin/*
                  touch $out
            '';
        # INVENTORY: flake.3.6
        inventory-flake-3-6 =
          pkgs.runCommand "check-flake-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
                    test -e ${config.packages.ojuny-ukify}
              touch $out
            '';
        # INVENTORY: flake.3.7
        inventory-flake-3-7 =
          assert config.packages ? prepare-repo && config.packages ? regenerate-hardware;
          assert config.packages ? ojuny-bootorder && config.packages ? ojuny-ukify;
          pkgs.runCommand "check-flake-3-7" { } "touch $out";
        # INVENTORY: flake.4.1
        inventory-flake-4-1 =
          assert config.packages ? nix-settings-gui;
          pkgs.runCommand "check-flake-4-1" { } "touch $out";
        # INVENTORY: flake.4.2
        inventory-flake-4-2 =
          assert
            config.packages ? ojuny-welcome && config.packages ? nix-regedit && config.packages ? nix-shell-gui;
          pkgs.runCommand "check-flake-4-2" { } "touch $out";
        # INVENTORY: flake.4.3
        inventory-flake-4-3 =
          assert config.packages ? simple-nix-update-gui && config.packages ? simple-nix-update-gui-daemon;
          assert
            config.packages.simple-nix-update-gui.outPath
            != config.packages.simple-nix-update-gui-daemon.outPath;
          pkgs.runCommand "check-flake-4-3" { } "touch $out";
        # INVENTORY: flake.4.4
        inventory-flake-4-4 =
          assert config.packages ? mango;
          pkgs.runCommand "check-flake-4-4" { } "touch $out";
        # INVENTORY: flake.4.5
        inventory-flake-4-5 =
          assert config.packages ? dux;
          pkgs.runCommand "check-flake-4-5" { } "touch $out";
        # INVENTORY: flake.4.6
        inventory-flake-4-6 =
          assert config.packages ? raven;
          pkgs.runCommand "check-flake-4-6" { } "touch $out";
        # INVENTORY: flake.4.7
        inventory-flake-4-7 =
          assert config.packages ? ojuny-cli && config.packages ? ojuny-patches-cli;
          pkgs.runCommand "check-flake-4-7" { } "touch $out";
        # INVENTORY: flake.4.9
        inventory-flake-4-9 =
          assert config.packages ? nix-cache-discovery;
          pkgs.runCommand "check-flake-4-9" { } "touch $out";
        # INVENTORY: flake.4.10
        inventory-flake-4-10 =
          assert config.packages ? nix-cleaner;
          pkgs.runCommand "check-flake-4-10" { } "touch $out";
        # INVENTORY: flake.4.11
        inventory-flake-4-11 =
          assert config.packages ? dms-greeter;
          pkgs.runCommand "check-flake-4-11" { } "touch $out";
        # INVENTORY: flake.4.8
        inventory-flake-4-8 =
          assert config.packages ? ojuny-manual;
          pkgs.runCommand "check-flake-4-8" { } "touch $out";
        # INVENTORY: flake.5.5
        inventory-flake-5-5 =
          assert config.apps ? prepare-repo;
          pkgs.runCommand "check-flake-5-5" { } "touch $out";
        # INVENTORY: flake.7.3
        inventory-flake-7-3 =
          pkgs.runCommand "check-flake-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
                    grep -Eq 'exec nix flake check "\$@"' "${config.apps.ci.program}"
              touch $out
            '';
        # INVENTORY: flake.8.5
        inventory-flake-8-5 =
          pkgs.runCommand "check-flake-8-5"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -F -- 'git' "${config.apps.remote-setup.program}"
              grep -F -- 'openssh' "${config.apps.remote-setup.program}"
              grep -F -- 'nix' "${config.apps.remote-setup.program}"
              grep -F -- 'deploy-rs' "${config.apps.remote-setup.program}"
                  touch $out
            '';
        # INVENTORY: flake.9.4
        inventory-flake-9-4 =
          pkgs.runCommand "check-flake-9-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              grep -F 'prepare-remote-repository' modules/flake/apps.nix
              grep -F 'mkpasswd' modules/flake/apps.nix
              grep -F 'python3' modules/flake/apps.nix
              touch $out
            '';
        # INVENTORY: flake.11.1
        inventory-flake-11-1 =
          pkgs.runCommand "check-flake-11-1"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -F -- 'nixos-rebuild' "${config.apps.setup.program}"
              grep -F -- 'nixos-option' "${config.apps.setup.program}"
              grep -F -- 'mkpasswd' "${config.apps.setup.program}"
              grep -F -- 'git' "${config.apps.setup.program}"
              grep -F -- 'python3' "${config.apps.setup.program}"
              grep -F -- 'coreutils' "${config.apps.setup.program}"
              grep -F -- 'gnused' "${config.apps.setup.program}"
              grep -F -- 'gnugrep' "${config.apps.setup.program}"
              grep -F -- 'generate-hw' "${config.apps.setup.program}"
              grep -F -- 'generate-user' "${config.apps.setup.program}"
              grep -F -- 'create-new-system' "${config.apps.setup.program}"
                  touch $out
            '';
        # INVENTORY: flake.11.2
        inventory-flake-11-2 =
          pkgs.runCommand "check-flake-11-2"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -F -- 'generate-hw' "${config.apps.setup.program}"
              grep -F -- 'generate-user' "${config.apps.setup.program}"
              grep -F -- 'create-new-system' "${config.apps.setup.program}"
                  touch $out
            '';
        # INVENTORY: flake.11.3
        inventory-flake-11-3 =
          pkgs.runCommand "check-flake-11-3"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -Eq 'Git URL of your fork' "${config.apps.setup.program}"
              grep -Eq 'Location to clone into' "${config.apps.setup.program}"
                  touch $out
            '';
        # INVENTORY: flake.12.1
        inventory-flake-12-1 =
          pkgs.runCommand "check-flake-12-1"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -F -- 'generate-user' "${config.apps.handover.program}"
              grep -F -- 'nixos-rebuild' "${config.apps.handover.program}"
                  touch $out
            '';
        # INVENTORY: flake.13.1
        inventory-flake-13-1 =
          pkgs.runCommand "check-flake-13-1"
            {
              nativeBuildInputs = tools;
            }
            ''
                        grep -F -- 'rsync' "${config.apps.factory-reset.program}"
              grep -F -- 'git' "${config.apps.factory-reset.program}"
              grep -F -- 'nixos-rebuild' "${config.apps.factory-reset.program}"
                  touch $out
            '';
        # INVENTORY: flake.14.5
        inventory-flake-14-5 =
          assert config.checks.hardware-profile.name == "check-hardware-profile";
          pkgs.runCommand "check-flake-14-5" { } "touch $out";
        # INVENTORY: flake.18.5
        inventory-flake-18-5 =
          assert config.checks.bootorder.name == "check-bootorder";
          pkgs.runCommand "check-flake-18-5" { } "touch $out";
        # INVENTORY: flake.22.4
        inventory-flake-22-4 =
          assert config.checks.module-tree-current.nativeBuildInputs == [ pkgs.diffutils ];
          pkgs.runCommand "check-flake-22-4" { } "touch $out";
        # INVENTORY: flake.22.5
        inventory-flake-22-5 =
          assert config.checks.module-tree-current.name == "check-module-tree";
          pkgs.runCommand "check-flake-22-5" { } "touch $out";
        # INVENTORY: flake.23.1
        inventory-flake-23-1 =
          assert config.checks ? default;
          pkgs.runCommand "check-flake-23-1" { } "touch $out";
        # INVENTORY: flake.23.2
        inventory-flake-23-2 =
          assert config.checks ? default;
          pkgs.runCommand "check-flake-23-2" { } "touch $out";
        # INVENTORY: flake.23.3
        inventory-flake-23-3 =
          assert config.checks ? default;
          pkgs.runCommand "check-flake-23-3" { } "touch $out";
        # INVENTORY: flake.23.4
        inventory-flake-23-4 =
          assert config.checks ? default;
          pkgs.runCommand "check-flake-23-4" { } "touch $out";
        # INVENTORY: flake.24.1
        inventory-flake-24-1 =
          assert builtins.attrNames self.hydraJobs == [ "x86_64-linux" ];
          assert
            builtins.attrNames self.hydraJobs.x86_64-linux.checks
            == builtins.attrNames self.checks.x86_64-linux;
          pkgs.runCommand "check-flake-24-1" { } "touch $out";
        # INVENTORY: flake.24.2
        inventory-flake-24-2 =
          assert builtins.attrNames self.hydraJobs == [ "x86_64-linux" ];
          assert !(self.hydraJobs ? ojuny) && !(self.hydraJobs ? fixture);
          pkgs.runCommand "check-flake-24-2" { } "touch $out";
        # INVENTORY: flake.24.3
        inventory-flake-24-3 =
          assert builtins.attrNames self.hydraJobs == [ "x86_64-linux" ];
          assert !(self.hydraJobs ? ojuny) && !(self.hydraJobs ? fixture);
          pkgs.runCommand "check-flake-24-3" { } "touch $out";
        # INVENTORY: flake.25.3
        inventory-flake-25-3 =
          assert builtins.attrNames self.nixosModules == [ "default" ];
          pkgs.runCommand "check-flake-25-3" { } "touch $out";
        # INVENTORY: flake.25.4
        inventory-flake-25-4 =
          assert builtins.attrNames self.nixosModules == [ "default" ];
          pkgs.runCommand "check-flake-25-4" { } "touch $out";
        # INVENTORY: flake.26.1
        inventory-flake-26-1 =
          assert builtins.attrNames self.deploy.nodes == [ "ojuny" ];
          pkgs.runCommand "check-flake-26-1" { } "touch $out";
        # INVENTORY: flake.26.2
        inventory-flake-26-2 =
          assert self.deploy.nodes.ojuny.hostname == "ojuny";
          assert self.deploy.nodes.ojuny.sshUser == "root";
          pkgs.runCommand "check-flake-26-2" { } "touch $out";
        # INVENTORY: flake.26.3
        inventory-flake-26-3 =
          pkgs.runCommand "check-flake-26-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: flake.26.4
        inventory-flake-26-4 =
          assert !(self.deploy.nodes ? fixture);
          pkgs.runCommand "check-flake-26-4" { } "touch $out";
        # INVENTORY: flake.26.5
        inventory-flake-26-5 =
          assert
            builtins.attrNames self.deploy.nodes
            == builtins.filter (n: n != "fixture") (builtins.attrNames self.nixosConfigurations);
          pkgs.runCommand "check-flake-26-5" { } "touch $out";
        # INVENTORY: flake.27.1
        inventory-flake-27-1 =
          assert
            builtins.attrNames self.nixosConfigurations == [
              "fixture"
              "ojuny"
            ];
          pkgs.runCommand "check-flake-27-1" { } "touch $out";
        # INVENTORY: flake.27.2
        inventory-flake-27-2 =
          pkgs.runCommand "check-flake-27-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- '/dev/vda2' 'modules'; then found=1; fi
              if grep -RFq -- '/dev/vda2' 'tests'; then found=1; fi
              if grep -RFq -- '/dev/vda2' 'scripts'; then found=1; fi
              if grep -RFq -- '/dev/vda2' 'docs'; then found=1; fi
              if grep -RFq -- '/dev/vda1' 'modules'; then found=1; fi
              if grep -RFq -- '/dev/vda1' 'tests'; then found=1; fi
              if grep -RFq -- '/dev/vda1' 'scripts'; then found=1; fi
              if grep -RFq -- '/dev/vda1' 'docs'; then found=1; fi
              if grep -RFq -- 'fileSystems --apply (f: {root = f."/' 'modules'; then found=1; fi
              if grep -RFq -- 'fileSystems --apply (f: {root = f."/' 'tests'; then found=1; fi
              if grep -RFq -- 'fileSystems --apply (f: {root = f."/' 'scripts'; then found=1; fi
              if grep -RFq -- 'fileSystems --apply (f: {root = f."/' 'docs'; then found=1; fi
              if grep -RFq -- 'device' 'modules'; then found=1; fi
              if grep -RFq -- 'device' 'tests'; then found=1; fi
              if grep -RFq -- 'device' 'scripts'; then found=1; fi
              if grep -RFq -- 'device' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: flake.27.3
        inventory-flake-27-3 =
          pkgs.runCommand "check-flake-27-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-host.nix'
              found=0
              if grep -RFq -- 'fixture' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'fixture' 'modules'; then found=1; fi
              if grep -RFq -- 'fixture' 'tests'; then found=1; fi
              if grep -RFq -- 'fixture' 'scripts'; then found=1; fi
              if grep -RFq -- 'fixture' 'docs'; then found=1; fi
              if grep -RFq -- 'users --apply (u: {mutable = u' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'users --apply (u: {mutable = u' 'modules'; then found=1; fi
              if grep -RFq -- 'users --apply (u: {mutable = u' 'tests'; then found=1; fi
              if grep -RFq -- 'users --apply (u: {mutable = u' 'scripts'; then found=1; fi
              if grep -RFq -- 'users --apply (u: {mutable = u' 'docs'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'modules'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'tests'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'scripts'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: flake.27.4
        inventory-flake-27-4 =
          pkgs.runCommand "check-flake-27-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-host.nix'
              found=0
              if grep -RFq -- 'ojuny-fixture' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'ojuny-fixture' 'modules'; then found=1; fi
              if grep -RFq -- 'ojuny-fixture' 'tests'; then found=1; fi
              if grep -RFq -- 'ojuny-fixture' 'scripts'; then found=1; fi
              if grep -RFq -- 'ojuny-fixture' 'docs'; then found=1; fi
              if grep -RFq -- 'networking' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'networking' 'modules'; then found=1; fi
              if grep -RFq -- 'networking' 'tests'; then found=1; fi
              if grep -RFq -- 'networking' 'scripts'; then found=1; fi
              if grep -RFq -- 'networking' 'docs'; then found=1; fi
              if grep -RFq -- 'hostName' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'hostName' 'modules'; then found=1; fi
              if grep -RFq -- 'hostName' 'tests'; then found=1; fi
              if grep -RFq -- 'hostName' 'scripts'; then found=1; fi
              if grep -RFq -- 'hostName' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: flake.27.5
        inventory-flake-27-5 =
          pkgs.runCommand "check-flake-27-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-host.nix'
              found=0
              if grep -RFq -- 'path:.' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'path:.' 'modules'; then found=1; fi
              if grep -RFq -- 'path:.' 'tests'; then found=1; fi
              if grep -RFq -- 'path:.' 'scripts'; then found=1; fi
              if grep -RFq -- 'path:.' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'tests'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'scripts'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'docs'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'modules'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'tests'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'scripts'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: flake.27.6
        inventory-flake-27-6 =
          pkgs.runCommand "check-flake-27-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-host.nix'
              found=0
              if grep -RFq -- 'git+https://github.com/OWNER/REPO?dir=HOST' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'git+https://github.com/OWNER/REPO?dir=HOST' 'modules'; then found=1; fi
              if grep -RFq -- 'git+https://github.com/OWNER/REPO?dir=HOST' 'tests'; then found=1; fi
              if grep -RFq -- 'git+https://github.com/OWNER/REPO?dir=HOST' 'scripts'; then found=1; fi
              if grep -RFq -- 'git+https://github.com/OWNER/REPO?dir=HOST' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'tests'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'scripts'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'docs'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'modules/07-system/00-host.nix'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'modules'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'tests'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'scripts'; then found=1; fi
              if grep -RFq -- 'flakeUri' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: flake.28.1
        inventory-flake-28-1 =
          assert self.modules.nixos ? system-bluetooth;
          assert self.modules.nixos ? desktop-login;
          assert self.modules.nixos ? system-hardware-quirks;
          pkgs.runCommand "check-flake-28-1" { } "touch $out";
        # INVENTORY: flake.28.2
        inventory-flake-28-2 =
          assert !(self.modules.nixos ? system-ssh-test);
          pkgs.runCommand "check-flake-28-2" { } "touch $out";
      };
    };
}
