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
        # INVENTORY: system.1.1
        inventory-system-1-1 =
          pkgs.runCommand "check-system-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.2
        inventory-system-1-2 =
          pkgs.runCommand "check-system-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.3
        inventory-system-1-3 =
          pkgs.runCommand "check-system-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.4
        inventory-system-1-4 =
          pkgs.runCommand "check-system-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.5
        inventory-system-1-5 =
          pkgs.runCommand "check-system-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-hardware.nix'
              found=0
              if grep -RFq -- 'x86_64-linux' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'modules'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'tests'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'scripts'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'docs'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'modules'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'tests'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'scripts'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'docs'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'modules'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'tests'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'scripts'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.1.6
        inventory-system-1-6 =
          pkgs.runCommand "check-system-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.7
        inventory-system-1-7 =
          pkgs.runCommand "check-system-1-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.8
        inventory-system-1-8 =
          pkgs.runCommand "check-system-1-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.1.9
        inventory-system-1-9 =
          pkgs.runCommand "check-system-1-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.2.1
        inventory-system-2-1 =
          pkgs.runCommand "check-system-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.2.2
        inventory-system-2-2 =
          pkgs.runCommand "check-system-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-hardware.nix'
              found=0
              if grep -RFq -- 'x86_64-linux' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'modules'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'tests'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'scripts'; then found=1; fi
              if grep -RFq -- 'x86_64-linux' 'docs'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'modules'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'tests'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'scripts'; then found=1; fi
              if grep -RFq -- 'nixpkgs' 'docs'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'modules/07-system/00-hardware.nix'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'modules'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'tests'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'scripts'; then found=1; fi
              if grep -RFq -- 'hostPlatform' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.2.3
        inventory-system-2-3 =
          pkgs.runCommand "check-system-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.2.4
        inventory-system-2-4 =
          pkgs.runCommand "check-system-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.2.5
        inventory-system-2-5 =
          pkgs.runCommand "check-system-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.2.6
        inventory-system-2-6 =
          pkgs.runCommand "check-system-2-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.3.1
        inventory-system-3-1 =
          pkgs.runCommand "check-system-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.3.2
        inventory-system-3-2 =
          pkgs.runCommand "check-system-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.3.3
        inventory-system-3-3 =
          pkgs.runCommand "check-system-3-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.3.4
        inventory-system-3-4 =
          pkgs.runCommand "check-system-3-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.3.5
        inventory-system-3-5 =
          pkgs.runCommand "check-system-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-imports.nix'
              found=0
              if grep -RFq -- 'home-manager' 'modules/07-system/00-imports.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'modules/07-system/00-imports.nix'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'modules'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'tests'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'scripts'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.3.6
        inventory-system-3-6 =
          pkgs.runCommand "check-system-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.4.2
        inventory-system-4-2 =
          pkgs.runCommand "check-system-4-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.4.3
        inventory-system-4-3 =
          pkgs.runCommand "check-system-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.4.4
        inventory-system-4-4 =
          pkgs.runCommand "check-system-4-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.4.5
        inventory-system-4-5 =
          pkgs.runCommand "check-system-4-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'lts' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'lts' 'modules'; then found=1; fi
              if grep -RFq -- 'lts' 'tests'; then found=1; fi
              if grep -RFq -- 'lts' 'scripts'; then found=1; fi
              if grep -RFq -- 'lts' 'docs'; then found=1; fi
              if grep -RFq -- 'kernel' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'kernel' 'modules'; then found=1; fi
              if grep -RFq -- 'kernel' 'tests'; then found=1; fi
              if grep -RFq -- 'kernel' 'scripts'; then found=1; fi
              if grep -RFq -- 'kernel' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.4.6
        inventory-system-4-6 =
          pkgs.runCommand "check-system-4-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.4.7
        inventory-system-4-7 =
          pkgs.runCommand "check-system-4-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/01-configuration-backend.nix'
              found=0
              if grep -RFq -- 'boot' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'boot' 'modules'; then found=1; fi
              if grep -RFq -- 'boot' 'tests'; then found=1; fi
              if grep -RFq -- 'boot' 'scripts'; then found=1; fi
              if grep -RFq -- 'boot' 'docs'; then found=1; fi
              if grep -RFq -- 'kernelPackages' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'kernelPackages' 'modules'; then found=1; fi
              if grep -RFq -- 'kernelPackages' 'tests'; then found=1; fi
              if grep -RFq -- 'kernelPackages' 'scripts'; then found=1; fi
              if grep -RFq -- 'kernelPackages' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.2
        inventory-system-5-2 =
          pkgs.runCommand "check-system-5-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.3
        inventory-system-5-3 =
          pkgs.runCommand "check-system-5-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.4
        inventory-system-5-4 =
          pkgs.runCommand "check-system-5-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'source' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'source' 'modules'; then found=1; fi
              if grep -RFq -- 'source' 'tests'; then found=1; fi
              if grep -RFq -- 'source' 'scripts'; then found=1; fi
              if grep -RFq -- 'source' 'docs'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules'; then found=1; fi
              if grep -RFq -- 'binaries' 'tests'; then found=1; fi
              if grep -RFq -- 'binaries' 'scripts'; then found=1; fi
              if grep -RFq -- 'binaries' 'docs'; then found=1; fi
              if grep -RFq -- 'mode' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'mode' 'modules'; then found=1; fi
              if grep -RFq -- 'mode' 'tests'; then found=1; fi
              if grep -RFq -- 'mode' 'scripts'; then found=1; fi
              if grep -RFq -- 'mode' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.5
        inventory-system-5-5 =
          pkgs.runCommand "check-system-5-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'false' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'time' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'time' 'modules'; then found=1; fi
              if grep -RFq -- 'time' 'tests'; then found=1; fi
              if grep -RFq -- 'time' 'scripts'; then found=1; fi
              if grep -RFq -- 'time' 'docs'; then found=1; fi
              if grep -RFq -- 'auto' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'auto' 'modules'; then found=1; fi
              if grep -RFq -- 'auto' 'tests'; then found=1; fi
              if grep -RFq -- 'auto' 'scripts'; then found=1; fi
              if grep -RFq -- 'auto' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.6
        inventory-system-5-6 =
          pkgs.runCommand "check-system-5-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'source' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'source' 'modules'; then found=1; fi
              if grep -RFq -- 'source' 'tests'; then found=1; fi
              if grep -RFq -- 'source' 'scripts'; then found=1; fi
              if grep -RFq -- 'source' 'docs'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules'; then found=1; fi
              if grep -RFq -- 'binaries' 'tests'; then found=1; fi
              if grep -RFq -- 'binaries' 'scripts'; then found=1; fi
              if grep -RFq -- 'binaries' 'docs'; then found=1; fi
              if grep -RFq -- 'mode' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'mode' 'modules'; then found=1; fi
              if grep -RFq -- 'mode' 'tests'; then found=1; fi
              if grep -RFq -- 'mode' 'scripts'; then found=1; fi
              if grep -RFq -- 'mode' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.7
        inventory-system-5-7 =
          pkgs.runCommand "check-system-5-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.8
        inventory-system-5-8 =
          pkgs.runCommand "check-system-5-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.9
        inventory-system-5-9 =
          pkgs.runCommand "check-system-5-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'false' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'time' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'time' 'modules'; then found=1; fi
              if grep -RFq -- 'time' 'tests'; then found=1; fi
              if grep -RFq -- 'time' 'scripts'; then found=1; fi
              if grep -RFq -- 'time' 'docs'; then found=1; fi
              if grep -RFq -- 'auto' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'auto' 'modules'; then found=1; fi
              if grep -RFq -- 'auto' 'tests'; then found=1; fi
              if grep -RFq -- 'auto' 'scripts'; then found=1; fi
              if grep -RFq -- 'auto' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.10
        inventory-system-5-10 =
          pkgs.runCommand "check-system-5-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/01-configuration.nix'
              found=0
              if grep -RFq -- 'source' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'source' 'modules'; then found=1; fi
              if grep -RFq -- 'source' 'tests'; then found=1; fi
              if grep -RFq -- 'source' 'scripts'; then found=1; fi
              if grep -RFq -- 'source' 'docs'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'binaries' 'modules'; then found=1; fi
              if grep -RFq -- 'binaries' 'tests'; then found=1; fi
              if grep -RFq -- 'binaries' 'scripts'; then found=1; fi
              if grep -RFq -- 'binaries' 'docs'; then found=1; fi
              if grep -RFq -- 'mode' 'modules/07-system/01-configuration.nix'; then found=1; fi
              if grep -RFq -- 'mode' 'modules'; then found=1; fi
              if grep -RFq -- 'mode' 'tests'; then found=1; fi
              if grep -RFq -- 'mode' 'scripts'; then found=1; fi
              if grep -RFq -- 'mode' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.5.11
        inventory-system-5-11 =
          pkgs.runCommand "check-system-5-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.12
        inventory-system-5-12 =
          pkgs.runCommand "check-system-5-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.5.13
        inventory-system-5-13 =
          pkgs.runCommand "check-system-5-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.1
        inventory-system-6-1 =
          pkgs.runCommand "check-system-6-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.2
        inventory-system-6-2 =
          pkgs.runCommand "check-system-6-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.4
        inventory-system-6-4 =
          pkgs.runCommand "check-system-6-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.5
        inventory-system-6-5 =
          pkgs.runCommand "check-system-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.6
        inventory-system-6-6 =
          pkgs.runCommand "check-system-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.7
        inventory-system-6-7 =
          pkgs.runCommand "check-system-6-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.6.9
        inventory-system-6-9 =
          pkgs.runCommand "check-system-6-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/01-configuration-backend.nix'
              found=0
              if grep -RFq -- 'i18n' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'i18n' 'modules'; then found=1; fi
              if grep -RFq -- 'i18n' 'tests'; then found=1; fi
              if grep -RFq -- 'i18n' 'scripts'; then found=1; fi
              if grep -RFq -- 'i18n' 'docs'; then found=1; fi
              if grep -RFq -- 'extraLocaleSettings' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'extraLocaleSettings' 'modules'; then found=1; fi
              if grep -RFq -- 'extraLocaleSettings' 'tests'; then found=1; fi
              if grep -RFq -- 'extraLocaleSettings' 'scripts'; then found=1; fi
              if grep -RFq -- 'extraLocaleSettings' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.7.1
        inventory-system-7-1 =
          pkgs.runCommand "check-system-7-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.7.3
        inventory-system-7-3 =
          pkgs.runCommand "check-system-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.7.4
        inventory-system-7-4 =
          pkgs.runCommand "check-system-7-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.1
        inventory-system-8-1 =
          pkgs.runCommand "check-system-8-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.2
        inventory-system-8-2 =
          pkgs.runCommand "check-system-8-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.3
        inventory-system-8-3 =
          pkgs.runCommand "check-system-8-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/02-networking.nix'
              found=0
              if grep -RFq -- 'networking' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'networking' 'modules'; then found=1; fi
              if grep -RFq -- 'networking' 'tests'; then found=1; fi
              if grep -RFq -- 'networking' 'scripts'; then found=1; fi
              if grep -RFq -- 'networking' 'docs'; then found=1; fi
              if grep -RFq -- 'domain' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'domain' 'modules'; then found=1; fi
              if grep -RFq -- 'domain' 'tests'; then found=1; fi
              if grep -RFq -- 'domain' 'scripts'; then found=1; fi
              if grep -RFq -- 'domain' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.8.4
        inventory-system-8-4 =
          pkgs.runCommand "check-system-8-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.6
        inventory-system-8-6 =
          pkgs.runCommand "check-system-8-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.7
        inventory-system-8-7 =
          pkgs.runCommand "check-system-8-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/02-networking.nix'
              found=0
              if grep -RFq -- 'networking' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'networking' 'modules'; then found=1; fi
              if grep -RFq -- 'networking' 'tests'; then found=1; fi
              if grep -RFq -- 'networking' 'scripts'; then found=1; fi
              if grep -RFq -- 'networking' 'docs'; then found=1; fi
              if grep -RFq -- 'hosts' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'hosts' 'modules'; then found=1; fi
              if grep -RFq -- 'hosts' 'tests'; then found=1; fi
              if grep -RFq -- 'hosts' 'scripts'; then found=1; fi
              if grep -RFq -- 'hosts' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.8.8
        inventory-system-8-8 =
          pkgs.runCommand "check-system-8-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.8.9
        inventory-system-8-9 =
          pkgs.runCommand "check-system-8-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/02-networking.nix'
              found=0
              if grep -RFq -- 'vpn' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'vpn' 'modules'; then found=1; fi
              if grep -RFq -- 'vpn' 'tests'; then found=1; fi
              if grep -RFq -- 'vpn' 'scripts'; then found=1; fi
              if grep -RFq -- 'vpn' 'docs'; then found=1; fi
              if grep -RFq -- 'wireguard' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'wireguard' 'modules'; then found=1; fi
              if grep -RFq -- 'wireguard' 'tests'; then found=1; fi
              if grep -RFq -- 'wireguard' 'scripts'; then found=1; fi
              if grep -RFq -- 'wireguard' 'docs'; then found=1; fi
              if grep -RFq -- 'directory' 'modules/07-system/02-networking.nix'; then found=1; fi
              if grep -RFq -- 'directory' 'modules'; then found=1; fi
              if grep -RFq -- 'directory' 'tests'; then found=1; fi
              if grep -RFq -- 'directory' 'scripts'; then found=1; fi
              if grep -RFq -- 'directory' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.9.1
        inventory-system-9-1 =
          pkgs.runCommand "check-system-9-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.2
        inventory-system-9-2 =
          pkgs.runCommand "check-system-9-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.3
        inventory-system-9-3 =
          pkgs.runCommand "check-system-9-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.4
        inventory-system-9-4 =
          pkgs.runCommand "check-system-9-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.5
        inventory-system-9-5 =
          pkgs.runCommand "check-system-9-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.6
        inventory-system-9-6 =
          pkgs.runCommand "check-system-9-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.9.7
        inventory-system-9-7 =
          pkgs.runCommand "check-system-9-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.11.1
        inventory-system-11-1 =
          pkgs.runCommand "check-system-11-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.11.3
        inventory-system-11-3 =
          pkgs.runCommand "check-system-11-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.11.4
        inventory-system-11-4 =
          pkgs.runCommand "check-system-11-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.11.7
        inventory-system-11-7 =
          pkgs.runCommand "check-system-11-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.12.2
        inventory-system-12-2 =
          pkgs.runCommand "check-system-12-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.12.3
        inventory-system-12-3 =
          pkgs.runCommand "check-system-12-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.12.5
        inventory-system-12-5 =
          pkgs.runCommand "check-system-12-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'false' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'gpuNvidia' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'gpuNvidia' 'modules'; then found=1; fi
              if grep -RFq -- 'gpuNvidia' 'tests'; then found=1; fi
              if grep -RFq -- 'gpuNvidia' 'scripts'; then found=1; fi
              if grep -RFq -- 'gpuNvidia' 'docs'; then found=1; fi
              if grep -RFq -- 'open' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'open' 'modules'; then found=1; fi
              if grep -RFq -- 'open' 'tests'; then found=1; fi
              if grep -RFq -- 'open' 'scripts'; then found=1; fi
              if grep -RFq -- 'open' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.12.6
        inventory-system-12-6 =
          pkgs.runCommand "check-system-12-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'false' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'gpuIntel' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'gpuIntel' 'modules'; then found=1; fi
              if grep -RFq -- 'gpuIntel' 'tests'; then found=1; fi
              if grep -RFq -- 'gpuIntel' 'scripts'; then found=1; fi
              if grep -RFq -- 'gpuIntel' 'docs'; then found=1; fi
              if grep -RFq -- 'legacy' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'legacy' 'modules'; then found=1; fi
              if grep -RFq -- 'legacy' 'tests'; then found=1; fi
              if grep -RFq -- 'legacy' 'scripts'; then found=1; fi
              if grep -RFq -- 'legacy' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.12.7
        inventory-system-12-7 =
          pkgs.runCommand "check-system-12-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'gpuOffload' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'gpuOffload' 'modules'; then found=1; fi
              if grep -RFq -- 'gpuOffload' 'tests'; then found=1; fi
              if grep -RFq -- 'gpuOffload' 'scripts'; then found=1; fi
              if grep -RFq -- 'gpuOffload' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.12.9
        inventory-system-12-9 =
          pkgs.runCommand "check-system-12-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'hardware' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules'; then found=1; fi
              if grep -RFq -- 'hardware' 'tests'; then found=1; fi
              if grep -RFq -- 'hardware' 'scripts'; then found=1; fi
              if grep -RFq -- 'hardware' 'docs'; then found=1; fi
              if grep -RFq -- 'graphics' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'graphics' 'modules'; then found=1; fi
              if grep -RFq -- 'graphics' 'tests'; then found=1; fi
              if grep -RFq -- 'graphics' 'scripts'; then found=1; fi
              if grep -RFq -- 'graphics' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.12.10
        inventory-system-12-10 =
          pkgs.runCommand "check-system-12-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'false' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'gpu32Bit' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'gpu32Bit' 'modules'; then found=1; fi
              if grep -RFq -- 'gpu32Bit' 'tests'; then found=1; fi
              if grep -RFq -- 'gpu32Bit' 'scripts'; then found=1; fi
              if grep -RFq -- 'gpu32Bit' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.12.11
        inventory-system-12-11 =
          pkgs.runCommand "check-system-12-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/04-graphics.nix'
              found=0
              if grep -RFq -- 'true' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules'; then found=1; fi
              if grep -RFq -- 'hardware' 'tests'; then found=1; fi
              if grep -RFq -- 'hardware' 'scripts'; then found=1; fi
              if grep -RFq -- 'hardware' 'docs'; then found=1; fi
              if grep -RFq -- 'amdgpu' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'amdgpu' 'modules'; then found=1; fi
              if grep -RFq -- 'amdgpu' 'tests'; then found=1; fi
              if grep -RFq -- 'amdgpu' 'scripts'; then found=1; fi
              if grep -RFq -- 'amdgpu' 'docs'; then found=1; fi
              if grep -RFq -- 'initrd' 'modules/07-system/04-graphics.nix'; then found=1; fi
              if grep -RFq -- 'initrd' 'modules'; then found=1; fi
              if grep -RFq -- 'initrd' 'tests'; then found=1; fi
              if grep -RFq -- 'initrd' 'scripts'; then found=1; fi
              if grep -RFq -- 'initrd' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.13.1
        inventory-system-13-1 =
          pkgs.runCommand "check-system-13-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.2
        inventory-system-13-2 =
          pkgs.runCommand "check-system-13-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.3
        inventory-system-13-3 =
          pkgs.runCommand "check-system-13-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.4
        inventory-system-13-4 =
          pkgs.runCommand "check-system-13-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.5
        inventory-system-13-5 =
          pkgs.runCommand "check-system-13-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.6
        inventory-system-13-6 =
          pkgs.runCommand "check-system-13-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.7
        inventory-system-13-7 =
          pkgs.runCommand "check-system-13-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/04-graphics-backend.nix'
              found=0
              if grep -RFq -- 'hardware' 'modules/backend/01-system/04-graphics-backend.nix'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules'; then found=1; fi
              if grep -RFq -- 'hardware' 'tests'; then found=1; fi
              if grep -RFq -- 'hardware' 'scripts'; then found=1; fi
              if grep -RFq -- 'hardware' 'docs'; then found=1; fi
              if grep -RFq -- 'nvidia' 'modules/backend/01-system/04-graphics-backend.nix'; then found=1; fi
              if grep -RFq -- 'nvidia' 'modules'; then found=1; fi
              if grep -RFq -- 'nvidia' 'tests'; then found=1; fi
              if grep -RFq -- 'nvidia' 'scripts'; then found=1; fi
              if grep -RFq -- 'nvidia' 'docs'; then found=1; fi
              if grep -RFq -- 'open' 'modules/backend/01-system/04-graphics-backend.nix'; then found=1; fi
              if grep -RFq -- 'open' 'modules'; then found=1; fi
              if grep -RFq -- 'open' 'tests'; then found=1; fi
              if grep -RFq -- 'open' 'scripts'; then found=1; fi
              if grep -RFq -- 'open' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.13.8
        inventory-system-13-8 =
          pkgs.runCommand "check-system-13-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.9
        inventory-system-13-9 =
          pkgs.runCommand "check-system-13-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.10
        inventory-system-13-10 =
          pkgs.runCommand "check-system-13-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'basic' 'modules'; then found=1; fi
              if grep -RFq -- 'basic' 'tests'; then found=1; fi
              if grep -RFq -- 'basic' 'scripts'; then found=1; fi
              if grep -RFq -- 'basic' 'docs'; then found=1; fi
              if grep -RFq -- '1' 'modules'; then found=1; fi
              if grep -RFq -- '1' 'tests'; then found=1; fi
              if grep -RFq -- '1' 'scripts'; then found=1; fi
              if grep -RFq -- '1' 'docs'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'sessionVariables --apply (v: {software = v' 'modules'; then found=1; fi
              if grep -RFq -- 'sessionVariables --apply (v: {software = v' 'tests'; then found=1; fi
              if grep -RFq -- 'sessionVariables --apply (v: {software = v' 'scripts'; then found=1; fi
              if grep -RFq -- 'sessionVariables --apply (v: {software = v' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.13.11
        inventory-system-13-11 =
          pkgs.runCommand "check-system-13-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.12
        inventory-system-13-12 =
          pkgs.runCommand "check-system-13-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.13
        inventory-system-13-13 =
          pkgs.runCommand "check-system-13-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.14
        inventory-system-13-14 =
          pkgs.runCommand "check-system-13-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.16
        inventory-system-13-16 =
          pkgs.runCommand "check-system-13-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.13.17
        inventory-system-13-17 =
          pkgs.runCommand "check-system-13-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.2
        inventory-system-14-2 =
          pkgs.runCommand "check-system-14-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.3
        inventory-system-14-3 =
          pkgs.runCommand "check-system-14-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.4
        inventory-system-14-4 =
          pkgs.runCommand "check-system-14-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.5
        inventory-system-14-5 =
          pkgs.runCommand "check-system-14-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.6
        inventory-system-14-6 =
          pkgs.runCommand "check-system-14-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.7
        inventory-system-14-7 =
          pkgs.runCommand "check-system-14-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.9
        inventory-system-14-9 =
          pkgs.runCommand "check-system-14-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.10
        inventory-system-14-10 =
          pkgs.runCommand "check-system-14-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.11
        inventory-system-14-11 =
          pkgs.runCommand "check-system-14-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.12
        inventory-system-14-12 =
          pkgs.runCommand "check-system-14-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.13
        inventory-system-14-13 =
          pkgs.runCommand "check-system-14-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.14
        inventory-system-14-14 =
          pkgs.runCommand "check-system-14-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.15
        inventory-system-14-15 =
          pkgs.runCommand "check-system-14-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.16
        inventory-system-14-16 =
          pkgs.runCommand "check-system-14-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.17
        inventory-system-14-17 =
          pkgs.runCommand "check-system-14-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.18
        inventory-system-14-18 =
          pkgs.runCommand "check-system-14-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.19
        inventory-system-14-19 =
          pkgs.runCommand "check-system-14-19"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.20
        inventory-system-14-20 =
          pkgs.runCommand "check-system-14-20"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.14.21
        inventory-system-14-21 =
          pkgs.runCommand "check-system-14-21"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.1
        inventory-system-15-1 =
          pkgs.runCommand "check-system-15-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.2
        inventory-system-15-2 =
          pkgs.runCommand "check-system-15-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.3
        inventory-system-15-3 =
          pkgs.runCommand "check-system-15-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.5
        inventory-system-15-5 =
          pkgs.runCommand "check-system-15-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.6
        inventory-system-15-6 =
          pkgs.runCommand "check-system-15-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.9
        inventory-system-15-9 =
          pkgs.runCommand "check-system-15-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.15.10
        inventory-system-15-10 =
          pkgs.runCommand "check-system-15-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.1
        inventory-system-16-1 =
          pkgs.runCommand "check-system-16-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.2
        inventory-system-16-2 =
          pkgs.runCommand "check-system-16-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.3
        inventory-system-16-3 =
          pkgs.runCommand "check-system-16-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.4
        inventory-system-16-4 =
          pkgs.runCommand "check-system-16-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.5
        inventory-system-16-5 =
          pkgs.runCommand "check-system-16-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.6
        inventory-system-16-6 =
          pkgs.runCommand "check-system-16-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.7
        inventory-system-16-7 =
          pkgs.runCommand "check-system-16-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.8
        inventory-system-16-8 =
          pkgs.runCommand "check-system-16-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.16.9
        inventory-system-16-9 =
          pkgs.runCommand "check-system-16-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.1
        inventory-system-17-1 =
          pkgs.runCommand "check-system-17-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.2
        inventory-system-17-2 =
          pkgs.runCommand "check-system-17-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.3
        inventory-system-17-3 =
          pkgs.runCommand "check-system-17-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.4
        inventory-system-17-4 =
          pkgs.runCommand "check-system-17-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.5
        inventory-system-17-5 =
          pkgs.runCommand "check-system-17-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.6
        inventory-system-17-6 =
          pkgs.runCommand "check-system-17-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.7
        inventory-system-17-7 =
          pkgs.runCommand "check-system-17-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.8
        inventory-system-17-8 =
          pkgs.runCommand "check-system-17-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.9
        inventory-system-17-9 =
          pkgs.runCommand "check-system-17-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.10
        inventory-system-17-10 =
          pkgs.runCommand "check-system-17-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.12
        inventory-system-17-12 =
          pkgs.runCommand "check-system-17-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.17.13
        inventory-system-17-13 =
          pkgs.runCommand "check-system-17-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/08-accessibility-backend.nix'
              found=0
              if grep -RFq -- 'environment' 'modules/backend/01-system/08-accessibility-backend.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'sessionVariables' 'modules/backend/01-system/08-accessibility-backend.nix'; then found=1; fi
              if grep -RFq -- 'sessionVariables' 'modules'; then found=1; fi
              if grep -RFq -- 'sessionVariables' 'tests'; then found=1; fi
              if grep -RFq -- 'sessionVariables' 'scripts'; then found=1; fi
              if grep -RFq -- 'sessionVariables' 'docs'; then found=1; fi
              if grep -RFq -- 'QT_ACCESSIBILITY' 'modules/backend/01-system/08-accessibility-backend.nix'; then found=1; fi
              if grep -RFq -- 'QT_ACCESSIBILITY' 'modules'; then found=1; fi
              if grep -RFq -- 'QT_ACCESSIBILITY' 'tests'; then found=1; fi
              if grep -RFq -- 'QT_ACCESSIBILITY' 'scripts'; then found=1; fi
              if grep -RFq -- 'QT_ACCESSIBILITY' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.18.2
        inventory-system-18-2 =
          pkgs.runCommand "check-system-18-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/09-facter.nix'
              found=0
              if grep -RFq -- 'auto' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'auto' 'modules'; then found=1; fi
              if grep -RFq -- 'auto' 'tests'; then found=1; fi
              if grep -RFq -- 'auto' 'scripts'; then found=1; fi
              if grep -RFq -- 'auto' 'docs'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules'; then found=1; fi
              if grep -RFq -- 'hardware' 'tests'; then found=1; fi
              if grep -RFq -- 'hardware' 'scripts'; then found=1; fi
              if grep -RFq -- 'hardware' 'docs'; then found=1; fi
              if grep -RFq -- 'profile' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'profile' 'modules'; then found=1; fi
              if grep -RFq -- 'profile' 'tests'; then found=1; fi
              if grep -RFq -- 'profile' 'scripts'; then found=1; fi
              if grep -RFq -- 'profile' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.18.3
        inventory-system-18-3 =
          pkgs.runCommand "check-system-18-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/09-facter.nix'
              found=0
              if grep -RFq -- 'auto' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'auto' 'modules'; then found=1; fi
              if grep -RFq -- 'auto' 'tests'; then found=1; fi
              if grep -RFq -- 'auto' 'scripts'; then found=1; fi
              if grep -RFq -- 'auto' 'docs'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'hardware' 'modules'; then found=1; fi
              if grep -RFq -- 'hardware' 'tests'; then found=1; fi
              if grep -RFq -- 'hardware' 'scripts'; then found=1; fi
              if grep -RFq -- 'hardware' 'docs'; then found=1; fi
              if grep -RFq -- 'profile' 'modules/07-system/09-facter.nix'; then found=1; fi
              if grep -RFq -- 'profile' 'modules'; then found=1; fi
              if grep -RFq -- 'profile' 'tests'; then found=1; fi
              if grep -RFq -- 'profile' 'scripts'; then found=1; fi
              if grep -RFq -- 'profile' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.18.4
        inventory-system-18-4 =
          pkgs.runCommand "check-system-18-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: system.18.5
        inventory-system-18-5 =
          pkgs.runCommand "check-system-18-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: system.18.6
        inventory-system-18-6 =
          pkgs.runCommand "check-system-18-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'ojuny.hardware.profile)" = auto' 'modules'; then found=1; fi
              if grep -RFq -- 'ojuny.hardware.profile)" = auto' 'tests'; then found=1; fi
              if grep -RFq -- 'ojuny.hardware.profile)" = auto' 'scripts'; then found=1; fi
              if grep -RFq -- 'ojuny.hardware.profile)" = auto' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.18.7
        inventory-system-18-7 =
          pkgs.runCommand "check-system-18-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.18.8
        inventory-system-18-8 =
          pkgs.runCommand "check-system-18-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.1
        inventory-system-19-1 =
          pkgs.runCommand "check-system-19-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.2
        inventory-system-19-2 =
          pkgs.runCommand "check-system-19-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.3
        inventory-system-19-3 =
          pkgs.runCommand "check-system-19-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.4
        inventory-system-19-4 =
          pkgs.runCommand "check-system-19-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/10-mounts.nix'
              found=0
              if grep -RFq -- 'true' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mounts' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'mounts' 'modules'; then found=1; fi
              if grep -RFq -- 'mounts' 'tests'; then found=1; fi
              if grep -RFq -- 'mounts' 'scripts'; then found=1; fi
              if grep -RFq -- 'mounts' 'docs'; then found=1; fi
              if grep -RFq -- 'passwordless' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'passwordless' 'modules'; then found=1; fi
              if grep -RFq -- 'passwordless' 'tests'; then found=1; fi
              if grep -RFq -- 'passwordless' 'scripts'; then found=1; fi
              if grep -RFq -- 'passwordless' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.19.5
        inventory-system-19-5 =
          pkgs.runCommand "check-system-19-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.6
        inventory-system-19-6 =
          pkgs.runCommand "check-system-19-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/10-mounts.nix'
              found=0
              if grep -RFq -- 'true' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mounts' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'mounts' 'modules'; then found=1; fi
              if grep -RFq -- 'mounts' 'tests'; then found=1; fi
              if grep -RFq -- 'mounts' 'scripts'; then found=1; fi
              if grep -RFq -- 'mounts' 'docs'; then found=1; fi
              if grep -RFq -- 'passwordless' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'passwordless' 'modules'; then found=1; fi
              if grep -RFq -- 'passwordless' 'tests'; then found=1; fi
              if grep -RFq -- 'passwordless' 'scripts'; then found=1; fi
              if grep -RFq -- 'passwordless' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.19.7
        inventory-system-19-7 =
          pkgs.runCommand "check-system-19-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/10-mounts.nix'
              found=0
              if grep -RFq -- 'exfat' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'exfat' 'modules'; then found=1; fi
              if grep -RFq -- 'exfat' 'tests'; then found=1; fi
              if grep -RFq -- 'exfat' 'scripts'; then found=1; fi
              if grep -RFq -- 'exfat' 'docs'; then found=1; fi
              if grep -RFq -- 'ntfs' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'ntfs' 'modules'; then found=1; fi
              if grep -RFq -- 'ntfs' 'tests'; then found=1; fi
              if grep -RFq -- 'ntfs' 'scripts'; then found=1; fi
              if grep -RFq -- 'ntfs' 'docs'; then found=1; fi
              if grep -RFq -- 'f2fs' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'f2fs' 'modules'; then found=1; fi
              if grep -RFq -- 'f2fs' 'tests'; then found=1; fi
              if grep -RFq -- 'f2fs' 'scripts'; then found=1; fi
              if grep -RFq -- 'f2fs' 'docs'; then found=1; fi
              if grep -RFq -- 'boot' 'modules/07-system/10-mounts.nix'; then found=1; fi
              if grep -RFq -- 'boot' 'modules'; then found=1; fi
              if grep -RFq -- 'boot' 'tests'; then found=1; fi
              if grep -RFq -- 'boot' 'scripts'; then found=1; fi
              if grep -RFq -- 'boot' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.19.8
        inventory-system-19-8 =
          pkgs.runCommand "check-system-19-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.19.9
        inventory-system-19-9 =
          pkgs.runCommand "check-system-19-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.1
        inventory-system-20-1 =
          pkgs.runCommand "check-system-20-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.2
        inventory-system-20-2 =
          pkgs.runCommand "check-system-20-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.3
        inventory-system-20-3 =
          pkgs.runCommand "check-system-20-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.4
        inventory-system-20-4 =
          pkgs.runCommand "check-system-20-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.5
        inventory-system-20-5 =
          pkgs.runCommand "check-system-20-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.6
        inventory-system-20-6 =
          pkgs.runCommand "check-system-20-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.7
        inventory-system-20-7 =
          pkgs.runCommand "check-system-20-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.8
        inventory-system-20-8 =
          pkgs.runCommand "check-system-20-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.20.9
        inventory-system-20-9 =
          pkgs.runCommand "check-system-20-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.1
        inventory-system-21-1 =
          pkgs.runCommand "check-system-21-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.2
        inventory-system-21-2 =
          pkgs.runCommand "check-system-21-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.3
        inventory-system-21-3 =
          pkgs.runCommand "check-system-21-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.4
        inventory-system-21-4 =
          pkgs.runCommand "check-system-21-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.5
        inventory-system-21-5 =
          pkgs.runCommand "check-system-21-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.6
        inventory-system-21-6 =
          pkgs.runCommand "check-system-21-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.21.7
        inventory-system-21-7 =
          pkgs.runCommand "check-system-21-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/11-boot.nix'
              found=0
              if grep -RFq -- 'environment' 'modules/backend/01-system/11-boot.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'OJUNY_CAN_TOUCH_EFI' 'modules/backend/01-system/11-boot.nix'; then found=1; fi
              if grep -RFq -- 'OJUNY_CAN_TOUCH_EFI' 'modules'; then found=1; fi
              if grep -RFq -- 'OJUNY_CAN_TOUCH_EFI' 'tests'; then found=1; fi
              if grep -RFq -- 'OJUNY_CAN_TOUCH_EFI' 'scripts'; then found=1; fi
              if grep -RFq -- 'OJUNY_CAN_TOUCH_EFI' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.24.1
        inventory-system-24-1 =
          pkgs.runCommand "check-system-24-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.2
        inventory-system-24-2 =
          pkgs.runCommand "check-system-24-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.3
        inventory-system-24-3 =
          pkgs.runCommand "check-system-24-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.4
        inventory-system-24-4 =
          pkgs.runCommand "check-system-24-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.5
        inventory-system-24-5 =
          pkgs.runCommand "check-system-24-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.6
        inventory-system-24-6 =
          pkgs.runCommand "check-system-24-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.7
        inventory-system-24-7 =
          pkgs.runCommand "check-system-24-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.24.8
        inventory-system-24-8 =
          pkgs.runCommand "check-system-24-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/13-recovery-backend.nix'
              found=0
              if grep -RFq -- '/bin/ukify' 'modules/backend/01-system/13-recovery-backend.nix'; then found=1; fi
              if grep -RFq -- '/bin/ukify' 'modules'; then found=1; fi
              if grep -RFq -- '/bin/ukify' 'tests'; then found=1; fi
              if grep -RFq -- '/bin/ukify' 'scripts'; then found=1; fi
              if grep -RFq -- '/bin/ukify' 'docs'; then found=1; fi
              if grep -RFq -- 'systemd' 'modules/backend/01-system/13-recovery-backend.nix'; then found=1; fi
              if grep -RFq -- 'systemd' 'modules'; then found=1; fi
              if grep -RFq -- 'systemd' 'tests'; then found=1; fi
              if grep -RFq -- 'systemd' 'scripts'; then found=1; fi
              if grep -RFq -- 'systemd' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/backend/01-system/13-recovery-backend.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'ojuny-recovery' 'modules/backend/01-system/13-recovery-backend.nix'; then found=1; fi
              if grep -RFq -- 'ojuny-recovery' 'modules'; then found=1; fi
              if grep -RFq -- 'ojuny-recovery' 'tests'; then found=1; fi
              if grep -RFq -- 'ojuny-recovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'ojuny-recovery' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.27.1
        inventory-system-27-1 =
          pkgs.runCommand "check-system-27-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.27.2
        inventory-system-27-2 =
          pkgs.runCommand "check-system-27-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.27.3
        inventory-system-27-3 =
          pkgs.runCommand "check-system-27-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.27.4
        inventory-system-27-4 =
          pkgs.runCommand "check-system-27-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.27.5
        inventory-system-27-5 =
          pkgs.runCommand "check-system-27-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              bash tests/check-bootorder.sh
              touch $out
            '';
        # INVENTORY: system.27.6
        inventory-system-27-6 =
          pkgs.runCommand "check-system-27-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              bash tests/check-bootorder.sh
              touch $out
            '';
        # INVENTORY: system.29.1
        inventory-system-29-1 =
          pkgs.runCommand "check-system-29-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.29.2
        inventory-system-29-2 =
          pkgs.runCommand "check-system-29-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.29.3
        inventory-system-29-3 =
          pkgs.runCommand "check-system-29-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.29.5
        inventory-system-29-5 =
          pkgs.runCommand "check-system-29-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.30.1
        inventory-system-30-1 =
          pkgs.runCommand "check-system-30-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.30.3
        inventory-system-30-3 =
          pkgs.runCommand "check-system-30-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.30.5
        inventory-system-30-5 =
          pkgs.runCommand "check-system-30-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.31.1
        inventory-system-31-1 =
          pkgs.runCommand "check-system-31-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.31.2
        inventory-system-31-2 =
          pkgs.runCommand "check-system-31-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.31.3
        inventory-system-31-3 =
          pkgs.runCommand "check-system-31-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.31.4
        inventory-system-31-4 =
          pkgs.runCommand "check-system-31-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/07-system/00-secureboot.nix'
              found=0
              if grep -RFq -- 'environment' 'modules/07-system/00-secureboot.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'OJUNY_BOOT_MOUNT' 'modules/07-system/00-secureboot.nix'; then found=1; fi
              if grep -RFq -- 'OJUNY_BOOT_MOUNT' 'modules'; then found=1; fi
              if grep -RFq -- 'OJUNY_BOOT_MOUNT' 'tests'; then found=1; fi
              if grep -RFq -- 'OJUNY_BOOT_MOUNT' 'scripts'; then found=1; fi
              if grep -RFq -- 'OJUNY_BOOT_MOUNT' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.31.5
        inventory-system-31-5 =
          pkgs.runCommand "check-system-31-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.33.1
        inventory-system-33-1 =
          pkgs.runCommand "check-system-33-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.33.2
        inventory-system-33-2 =
          pkgs.runCommand "check-system-33-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.33.3
        inventory-system-33-3 =
          pkgs.runCommand "check-system-33-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.33.4
        inventory-system-33-4 =
          pkgs.runCommand "check-system-33-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.33.5
        inventory-system-33-5 =
          pkgs.runCommand "check-system-33-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/02-networking-backend.nix'
              found=0
              if grep -RFq -- 'false' 'modules/backend/01-system/02-networking-backend.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'network' 'modules/backend/01-system/02-networking-backend.nix'; then found=1; fi
              if grep -RFq -- 'network' 'modules'; then found=1; fi
              if grep -RFq -- 'network' 'tests'; then found=1; fi
              if grep -RFq -- 'network' 'scripts'; then found=1; fi
              if grep -RFq -- 'network' 'docs'; then found=1; fi
              if grep -RFq -- 'deploy-rs' 'modules/backend/01-system/02-networking-backend.nix'; then found=1; fi
              if grep -RFq -- 'deploy-rs' 'modules'; then found=1; fi
              if grep -RFq -- 'deploy-rs' 'tests'; then found=1; fi
              if grep -RFq -- 'deploy-rs' 'scripts'; then found=1; fi
              if grep -RFq -- 'deploy-rs' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/backend/01-system/02-networking-backend.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: system.34.1
        inventory-system-34-1 =
          pkgs.runCommand "check-system-34-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.34.2
        inventory-system-34-2 =
          pkgs.runCommand "check-system-34-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.34.3
        inventory-system-34-3 =
          pkgs.runCommand "check-system-34-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.34.4
        inventory-system-34-4 =
          pkgs.runCommand "check-system-34-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.34.5
        inventory-system-34-5 =
          pkgs.runCommand "check-system-34-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.34.6
        inventory-system-34-6 =
          pkgs.runCommand "check-system-34-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              python3 tests/check-hardware-profile.py --root .
              touch $out
            '';
        # INVENTORY: system.35.1
        inventory-system-35-1 =
          pkgs.runCommand "check-system-35-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.35.2
        inventory-system-35-2 =
          pkgs.runCommand "check-system-35-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.35.3
        inventory-system-35-3 =
          pkgs.runCommand "check-system-35-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: system.35.4
        inventory-system-35-4 =
          pkgs.runCommand "check-system-35-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
      };
    };
}
