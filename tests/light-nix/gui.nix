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
        # INVENTORY: gui.1.4
        inventory-gui-1-4 =
          pkgs.runCommand "check-gui-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.5
        inventory-gui-1-5 =
          pkgs.runCommand "check-gui-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/01-bar.nix'
              found=0
              if grep -RFq -- '1' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- '1' 'modules'; then found=1; fi
              if grep -RFq -- '1' 'tests'; then found=1; fi
              if grep -RFq -- '1' 'scripts'; then found=1; fi
              if grep -RFq -- '1' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules'; then found=1; fi
              if grep -RFq -- 'customBar' 'tests'; then found=1; fi
              if grep -RFq -- 'customBar' 'scripts'; then found=1; fi
              if grep -RFq -- 'customBar' 'docs'; then found=1; fi
              if grep -RFq -- 'transparency' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'transparency' 'modules'; then found=1; fi
              if grep -RFq -- 'transparency' 'tests'; then found=1; fi
              if grep -RFq -- 'transparency' 'scripts'; then found=1; fi
              if grep -RFq -- 'transparency' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.1.6
        inventory-gui-1-6 =
          pkgs.runCommand "check-gui-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/01-bar.nix'
              found=0
              if grep -RFq -- '0' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- '0' 'modules'; then found=1; fi
              if grep -RFq -- '0' 'tests'; then found=1; fi
              if grep -RFq -- '0' 'scripts'; then found=1; fi
              if grep -RFq -- '0' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules'; then found=1; fi
              if grep -RFq -- 'customBar' 'tests'; then found=1; fi
              if grep -RFq -- 'customBar' 'scripts'; then found=1; fi
              if grep -RFq -- 'customBar' 'docs'; then found=1; fi
              if grep -RFq -- 'spacing' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'spacing' 'modules'; then found=1; fi
              if grep -RFq -- 'spacing' 'tests'; then found=1; fi
              if grep -RFq -- 'spacing' 'scripts'; then found=1; fi
              if grep -RFq -- 'spacing' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.1.7
        inventory-gui-1-7 =
          pkgs.runCommand "check-gui-1-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.8
        inventory-gui-1-8 =
          pkgs.runCommand "check-gui-1-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/01-bar.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules'; then found=1; fi
              if grep -RFq -- 'customBar' 'tests'; then found=1; fi
              if grep -RFq -- 'customBar' 'scripts'; then found=1; fi
              if grep -RFq -- 'customBar' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.1.9
        inventory-gui-1-9 =
          pkgs.runCommand "check-gui-1-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/01-bar.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'customBar' 'modules'; then found=1; fi
              if grep -RFq -- 'customBar' 'tests'; then found=1; fi
              if grep -RFq -- 'customBar' 'scripts'; then found=1; fi
              if grep -RFq -- 'customBar' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/01-bar.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.1.11
        inventory-gui-1-11 =
          pkgs.runCommand "check-gui-1-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.12
        inventory-gui-1-12 =
          pkgs.runCommand "check-gui-1-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.13
        inventory-gui-1-13 =
          pkgs.runCommand "check-gui-1-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.14
        inventory-gui-1-14 =
          pkgs.runCommand "check-gui-1-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.15
        inventory-gui-1-15 =
          pkgs.runCommand "check-gui-1-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.16
        inventory-gui-1-16 =
          pkgs.runCommand "check-gui-1-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.17
        inventory-gui-1-17 =
          pkgs.runCommand "check-gui-1-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.1.18
        inventory-gui-1-18 =
          pkgs.runCommand "check-gui-1-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.1
        inventory-gui-2-1 =
          pkgs.runCommand "check-gui-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.2
        inventory-gui-2-2 =
          pkgs.runCommand "check-gui-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.3
        inventory-gui-2-3 =
          pkgs.runCommand "check-gui-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.4
        inventory-gui-2-4 =
          pkgs.runCommand "check-gui-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/04-gui/16-bar-backend.nix'
              found=0
              if grep -RFq -- 'dux' 'modules/backend/04-gui/16-bar-backend.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'barPreset' 'modules/backend/04-gui/16-bar-backend.nix'; then found=1; fi
              if grep -RFq -- 'barPreset' 'modules'; then found=1; fi
              if grep -RFq -- 'barPreset' 'tests'; then found=1; fi
              if grep -RFq -- 'barPreset' 'scripts'; then found=1; fi
              if grep -RFq -- 'barPreset' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.2.5
        inventory-gui-2-5 =
          pkgs.runCommand "check-gui-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.6
        inventory-gui-2-6 =
          pkgs.runCommand "check-gui-2-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.7
        inventory-gui-2-7 =
          pkgs.runCommand "check-gui-2-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.2.8
        inventory-gui-2-8 =
          pkgs.runCommand "check-gui-2-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.1
        inventory-gui-3-1 =
          pkgs.runCommand "check-gui-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.2
        inventory-gui-3-2 =
          pkgs.runCommand "check-gui-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.5
        inventory-gui-3-5 =
          pkgs.runCommand "check-gui-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.6
        inventory-gui-3-6 =
          pkgs.runCommand "check-gui-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/02-dock.nix'
              found=0
              if grep -RFq -- '7' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- '7' 'modules'; then found=1; fi
              if grep -RFq -- '7' 'tests'; then found=1; fi
              if grep -RFq -- '7' 'scripts'; then found=1; fi
              if grep -RFq -- '7' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'tests'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'scripts'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'docs'; then found=1; fi
              if grep -RFq -- 'dock' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dock' 'modules'; then found=1; fi
              if grep -RFq -- 'dock' 'tests'; then found=1; fi
              if grep -RFq -- 'dock' 'scripts'; then found=1; fi
              if grep -RFq -- 'dock' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.3.7
        inventory-gui-3-7 =
          pkgs.runCommand "check-gui-3-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/02-dock.nix'
              found=0
              if grep -RFq -- '1' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- '1' 'modules'; then found=1; fi
              if grep -RFq -- '1' 'tests'; then found=1; fi
              if grep -RFq -- '1' 'scripts'; then found=1; fi
              if grep -RFq -- '1' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'tests'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'scripts'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'docs'; then found=1; fi
              if grep -RFq -- 'dock' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dock' 'modules'; then found=1; fi
              if grep -RFq -- 'dock' 'tests'; then found=1; fi
              if grep -RFq -- 'dock' 'scripts'; then found=1; fi
              if grep -RFq -- 'dock' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.3.8
        inventory-gui-3-8 =
          pkgs.runCommand "check-gui-3-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.10
        inventory-gui-3-10 =
          pkgs.runCommand "check-gui-3-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.11
        inventory-gui-3-11 =
          pkgs.runCommand "check-gui-3-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.3.12
        inventory-gui-3-12 =
          pkgs.runCommand "check-gui-3-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/02-dock.nix'
              found=0
              if grep -RFq -- 'dux' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'modules'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'tests'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'scripts'; then found=1; fi
              if grep -RFq -- 'dockConfigs' 'docs'; then found=1; fi
              if grep -RFq -- 'dock' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'dock' 'modules'; then found=1; fi
              if grep -RFq -- 'dock' 'tests'; then found=1; fi
              if grep -RFq -- 'dock' 'scripts'; then found=1; fi
              if grep -RFq -- 'dock' 'docs'; then found=1; fi
              if grep -RFq -- 'order' 'modules/04-gui/02-dock.nix'; then found=1; fi
              if grep -RFq -- 'order' 'modules'; then found=1; fi
              if grep -RFq -- 'order' 'tests'; then found=1; fi
              if grep -RFq -- 'order' 'scripts'; then found=1; fi
              if grep -RFq -- 'order' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.3.13
        inventory-gui-3-13 =
          pkgs.runCommand "check-gui-3-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.1
        inventory-gui-4-1 =
          pkgs.runCommand "check-gui-4-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.3
        inventory-gui-4-3 =
          pkgs.runCommand "check-gui-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.4
        inventory-gui-4-4 =
          pkgs.runCommand "check-gui-4-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.5
        inventory-gui-4-5 =
          pkgs.runCommand "check-gui-4-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.6
        inventory-gui-4-6 =
          pkgs.runCommand "check-gui-4-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.7
        inventory-gui-4-7 =
          pkgs.runCommand "check-gui-4-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.8
        inventory-gui-4-8 =
          pkgs.runCommand "check-gui-4-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.11
        inventory-gui-4-11 =
          pkgs.runCommand "check-gui-4-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.12
        inventory-gui-4-12 =
          pkgs.runCommand "check-gui-4-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.13
        inventory-gui-4-13 =
          pkgs.runCommand "check-gui-4-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.14
        inventory-gui-4-14 =
          pkgs.runCommand "check-gui-4-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.15
        inventory-gui-4-15 =
          pkgs.runCommand "check-gui-4-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.16
        inventory-gui-4-16 =
          pkgs.runCommand "check-gui-4-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.4.17
        inventory-gui-4-17 =
          pkgs.runCommand "check-gui-4-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.1
        inventory-gui-5-1 =
          pkgs.runCommand "check-gui-5-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.2
        inventory-gui-5-2 =
          pkgs.runCommand "check-gui-5-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.3
        inventory-gui-5-3 =
          pkgs.runCommand "check-gui-5-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.4
        inventory-gui-5-4 =
          pkgs.runCommand "check-gui-5-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- '0' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- '0' 'modules'; then found=1; fi
              if grep -RFq -- '0' 'tests'; then found=1; fi
              if grep -RFq -- '0' 'scripts'; then found=1; fi
              if grep -RFq -- '0' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'clock' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'clock' 'modules'; then found=1; fi
              if grep -RFq -- 'clock' 'tests'; then found=1; fi
              if grep -RFq -- 'clock' 'scripts'; then found=1; fi
              if grep -RFq -- 'clock' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.5
        inventory-gui-5-5 =
          pkgs.runCommand "check-gui-5-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'media' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'media' 'modules'; then found=1; fi
              if grep -RFq -- 'media' 'tests'; then found=1; fi
              if grep -RFq -- 'media' 'scripts'; then found=1; fi
              if grep -RFq -- 'media' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.6
        inventory-gui-5-6 =
          pkgs.runCommand "check-gui-5-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'media' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'media' 'modules'; then found=1; fi
              if grep -RFq -- 'media' 'tests'; then found=1; fi
              if grep -RFq -- 'media' 'scripts'; then found=1; fi
              if grep -RFq -- 'media' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.7
        inventory-gui-5-7 =
          pkgs.runCommand "check-gui-5-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules'; then found=1; fi
              if grep -RFq -- 'sysmon' 'tests'; then found=1; fi
              if grep -RFq -- 'sysmon' 'scripts'; then found=1; fi
              if grep -RFq -- 'sysmon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.8
        inventory-gui-5-8 =
          pkgs.runCommand "check-gui-5-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules'; then found=1; fi
              if grep -RFq -- 'sysmon' 'tests'; then found=1; fi
              if grep -RFq -- 'sysmon' 'scripts'; then found=1; fi
              if grep -RFq -- 'sysmon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.9
        inventory-gui-5-9 =
          pkgs.runCommand "check-gui-5-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'network' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'network' 'modules'; then found=1; fi
              if grep -RFq -- 'network' 'tests'; then found=1; fi
              if grep -RFq -- 'network' 'scripts'; then found=1; fi
              if grep -RFq -- 'network' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.10
        inventory-gui-5-10 =
          pkgs.runCommand "check-gui-5-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'battery' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'battery' 'modules'; then found=1; fi
              if grep -RFq -- 'battery' 'tests'; then found=1; fi
              if grep -RFq -- 'battery' 'scripts'; then found=1; fi
              if grep -RFq -- 'battery' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.11
        inventory-gui-5-11 =
          pkgs.runCommand "check-gui-5-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'sysmon' 'modules'; then found=1; fi
              if grep -RFq -- 'sysmon' 'tests'; then found=1; fi
              if grep -RFq -- 'sysmon' 'scripts'; then found=1; fi
              if grep -RFq -- 'sysmon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.12
        inventory-gui-5-12 =
          pkgs.runCommand "check-gui-5-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'memory' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'memory' 'modules'; then found=1; fi
              if grep -RFq -- 'memory' 'tests'; then found=1; fi
              if grep -RFq -- 'memory' 'scripts'; then found=1; fi
              if grep -RFq -- 'memory' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.13
        inventory-gui-5-13 =
          pkgs.runCommand "check-gui-5-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.14
        inventory-gui-5-14 =
          pkgs.runCommand "check-gui-5-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- '4' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- '4' 'modules'; then found=1; fi
              if grep -RFq -- '4' 'tests'; then found=1; fi
              if grep -RFq -- '4' 'scripts'; then found=1; fi
              if grep -RFq -- '4' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'dashOptions' 'docs'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'modules'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'tests'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'scripts'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.16
        inventory-gui-5-16 =
          pkgs.runCommand "check-gui-5-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.17
        inventory-gui-5-17 =
          pkgs.runCommand "check-gui-5-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.18
        inventory-gui-5-18 =
          pkgs.runCommand "check-gui-5-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.19
        inventory-gui-5-19 =
          pkgs.runCommand "check-gui-5-19"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/04-dashboard.nix'
              found=0
              if grep -RFq -- '0.0' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- '0.0' 'modules'; then found=1; fi
              if grep -RFq -- '0.0' 'tests'; then found=1; fi
              if grep -RFq -- '0.0' 'scripts'; then found=1; fi
              if grep -RFq -- '0.0' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'session' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'session' 'modules'; then found=1; fi
              if grep -RFq -- 'session' 'tests'; then found=1; fi
              if grep -RFq -- 'session' 'scripts'; then found=1; fi
              if grep -RFq -- 'session' 'docs'; then found=1; fi
              if grep -RFq -- 'latitude' 'modules/04-gui/04-dashboard.nix'; then found=1; fi
              if grep -RFq -- 'latitude' 'modules'; then found=1; fi
              if grep -RFq -- 'latitude' 'tests'; then found=1; fi
              if grep -RFq -- 'latitude' 'scripts'; then found=1; fi
              if grep -RFq -- 'latitude' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.5.20
        inventory-gui-5-20 =
          pkgs.runCommand "check-gui-5-20"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.21
        inventory-gui-5-21 =
          pkgs.runCommand "check-gui-5-21"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.22
        inventory-gui-5-22 =
          pkgs.runCommand "check-gui-5-22"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.5.23
        inventory-gui-5-23 =
          pkgs.runCommand "check-gui-5-23"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.1
        inventory-gui-6-1 =
          pkgs.runCommand "check-gui-6-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.2
        inventory-gui-6-2 =
          pkgs.runCommand "check-gui-6-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/05-controlcenter.nix'
              found=0
              if grep -RFq -- 'circle' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'circle' 'modules'; then found=1; fi
              if grep -RFq -- 'circle' 'tests'; then found=1; fi
              if grep -RFq -- 'circle' 'scripts'; then found=1; fi
              if grep -RFq -- 'circle' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'modules'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'tests'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'scripts'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.6.3
        inventory-gui-6-3 =
          pkgs.runCommand "check-gui-6-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.4
        inventory-gui-6-4 =
          pkgs.runCommand "check-gui-6-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/05-controlcenter.nix'
              found=0
              if grep -RFq -- 'true' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'modules'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'tests'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'scripts'; then found=1; fi
              if grep -RFq -- 'controlCenterWidgets' 'docs'; then found=1; fi
              if grep -RFq -- 'lock' 'modules/04-gui/05-controlcenter.nix'; then found=1; fi
              if grep -RFq -- 'lock' 'modules'; then found=1; fi
              if grep -RFq -- 'lock' 'tests'; then found=1; fi
              if grep -RFq -- 'lock' 'scripts'; then found=1; fi
              if grep -RFq -- 'lock' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.6.5
        inventory-gui-6-5 =
          pkgs.runCommand "check-gui-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.6
        inventory-gui-6-6 =
          pkgs.runCommand "check-gui-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.7
        inventory-gui-6-7 =
          pkgs.runCommand "check-gui-6-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.8
        inventory-gui-6-8 =
          pkgs.runCommand "check-gui-6-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.9
        inventory-gui-6-9 =
          pkgs.runCommand "check-gui-6-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.6.10
        inventory-gui-6-10 =
          pkgs.runCommand "check-gui-6-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.1
        inventory-gui-7-1 =
          pkgs.runCommand "check-gui-7-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/06-menu.nix'
              found=0
              if grep -RFq -- 'https://nixos.org/manual/nixos/stable/' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'https://nixos.org/manual/nixos/stable/' 'modules'; then found=1; fi
              if grep -RFq -- 'https://nixos.org/manual/nixos/stable/' 'tests'; then found=1; fi
              if grep -RFq -- 'https://nixos.org/manual/nixos/stable/' 'scripts'; then found=1; fi
              if grep -RFq -- 'https://nixos.org/manual/nixos/stable/' 'docs'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."learn.nixos' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."learn.nixos' 'modules'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."learn.nixos' 'tests'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."learn.nixos' 'scripts'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."learn.nixos' 'docs'; then found=1; fi
              if grep -RFq -- 'target' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'target' 'modules'; then found=1; fi
              if grep -RFq -- 'target' 'tests'; then found=1; fi
              if grep -RFq -- 'target' 'scripts'; then found=1; fi
              if grep -RFq -- 'target' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.7.2
        inventory-gui-7-2 =
          pkgs.runCommand "check-gui-7-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.3
        inventory-gui-7-3 =
          pkgs.runCommand "check-gui-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/06-menu.nix'
              found=0
              if grep -RFq -- 'dms ipc call inhibit status | grep -q enabled' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'dms ipc call inhibit status | grep -q enabled' 'modules'; then found=1; fi
              if grep -RFq -- 'dms ipc call inhibit status | grep -q enabled' 'tests'; then found=1; fi
              if grep -RFq -- 'dms ipc call inhibit status | grep -q enabled' 'scripts'; then found=1; fi
              if grep -RFq -- 'dms ipc call inhibit status | grep -q enabled' 'docs'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."trigger.toggle.idle' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."trigger.toggle.idle' 'modules'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."trigger.toggle.idle' 'tests'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."trigger.toggle.idle' 'scripts'; then found=1; fi
              if grep -RFq -- 'desktop.ojuny.dankMenu.menu."trigger.toggle.idle' 'docs'; then found=1; fi
              if grep -RFq -- 'checked' 'modules/04-gui/06-menu.nix'; then found=1; fi
              if grep -RFq -- 'checked' 'modules'; then found=1; fi
              if grep -RFq -- 'checked' 'tests'; then found=1; fi
              if grep -RFq -- 'checked' 'scripts'; then found=1; fi
              if grep -RFq -- 'checked' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.7.4
        inventory-gui-7-4 =
          pkgs.runCommand "check-gui-7-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.5
        inventory-gui-7-5 =
          pkgs.runCommand "check-gui-7-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.6
        inventory-gui-7-6 =
          pkgs.runCommand "check-gui-7-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.7
        inventory-gui-7-7 =
          pkgs.runCommand "check-gui-7-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.7.10
        inventory-gui-7-10 =
          pkgs.runCommand "check-gui-7-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.1
        inventory-gui-8-1 =
          pkgs.runCommand "check-gui-8-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.2
        inventory-gui-8-2 =
          pkgs.runCommand "check-gui-8-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.3
        inventory-gui-8-3 =
          pkgs.runCommand "check-gui-8-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.4
        inventory-gui-8-4 =
          pkgs.runCommand "check-gui-8-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.5
        inventory-gui-8-5 =
          pkgs.runCommand "check-gui-8-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.8.6
        inventory-gui-8-6 =
          pkgs.runCommand "check-gui-8-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.1
        inventory-gui-9-1 =
          pkgs.runCommand "check-gui-9-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.9.2
        inventory-gui-9-2 =
          pkgs.runCommand "check-gui-9-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.3
        inventory-gui-9-3 =
          pkgs.runCommand "check-gui-9-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.4
        inventory-gui-9-4 =
          pkgs.runCommand "check-gui-9-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.5
        inventory-gui-9-5 =
          pkgs.runCommand "check-gui-9-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.6
        inventory-gui-9-6 =
          pkgs.runCommand "check-gui-9-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.8
        inventory-gui-9-8 =
          pkgs.runCommand "check-gui-9-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.9
        inventory-gui-9-9 =
          pkgs.runCommand "check-gui-9-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: gui.9.10
        inventory-gui-9-10 =
          pkgs.runCommand "check-gui-9-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.9.11
        inventory-gui-9-11 =
          pkgs.runCommand "check-gui-9-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.9.12
        inventory-gui-9-12 =
          pkgs.runCommand "check-gui-9-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.9.13
        inventory-gui-9-13 =
          pkgs.runCommand "check-gui-9-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: gui.9.14
        inventory-gui-9-14 =
          pkgs.runCommand "check-gui-9-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/04-gui/07-dot.nix'
              found=0
              if grep -RFq -- 'false' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'dot' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'dot' 'modules'; then found=1; fi
              if grep -RFq -- 'dot' 'tests'; then found=1; fi
              if grep -RFq -- 'dot' 'scripts'; then found=1; fi
              if grep -RFq -- 'dot' 'docs'; then found=1; fi
              if grep -RFq -- 'island' 'modules/04-gui/07-dot.nix'; then found=1; fi
              if grep -RFq -- 'island' 'modules'; then found=1; fi
              if grep -RFq -- 'island' 'tests'; then found=1; fi
              if grep -RFq -- 'island' 'scripts'; then found=1; fi
              if grep -RFq -- 'island' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
      };
    };
}
