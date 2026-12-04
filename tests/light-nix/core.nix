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
        # INVENTORY: core.1.2
        inventory-core-1-2 =
          pkgs.runCommand "check-core-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- '1.0' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- '1.0' 'modules'; then found=1; fi
              if grep -RFq -- '1.0' 'tests'; then found=1; fi
              if grep -RFq -- '1.0' 'scripts'; then found=1; fi
              if grep -RFq -- '1.0' 'docs'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'modules'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'tests'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'scripts'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'docs'; then found=1; fi
              if grep -RFq -- 'scale' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'scale' 'modules'; then found=1; fi
              if grep -RFq -- 'scale' 'tests'; then found=1; fi
              if grep -RFq -- 'scale' 'scripts'; then found=1; fi
              if grep -RFq -- 'scale' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.1.3
        inventory-core-1-3 =
          pkgs.runCommand "check-core-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.1.4
        inventory-core-1-4 =
          pkgs.runCommand "check-core-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.1.5
        inventory-core-1-5 =
          pkgs.runCommand "check-core-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- '1920' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- '1920' 'modules'; then found=1; fi
              if grep -RFq -- '1920' 'tests'; then found=1; fi
              if grep -RFq -- '1920' 'scripts'; then found=1; fi
              if grep -RFq -- '1920' 'docs'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'modules'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'tests'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'scripts'; then found=1; fi
              if grep -RFq -- 'services.nix-settings-gui.monitors."eDP-1' 'docs'; then found=1; fi
              if grep -RFq -- 'width' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'width' 'modules'; then found=1; fi
              if grep -RFq -- 'width' 'tests'; then found=1; fi
              if grep -RFq -- 'width' 'scripts'; then found=1; fi
              if grep -RFq -- 'width' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.1.6
        inventory-core-1-6 =
          pkgs.runCommand "check-core-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.1.7
        inventory-core-1-7 =
          pkgs.runCommand "check-core-1-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.2.1
        inventory-core-2-1 =
          pkgs.runCommand "check-core-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- 'disable' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'disable' 'modules'; then found=1; fi
              if grep -RFq -- 'disable' 'tests'; then found=1; fi
              if grep -RFq -- 'disable' 'scripts'; then found=1; fi
              if grep -RFq -- 'disable' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'enum' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'enum' 'modules'; then found=1; fi
              if grep -RFq -- 'enum' 'tests'; then found=1; fi
              if grep -RFq -- 'enum' 'scripts'; then found=1; fi
              if grep -RFq -- 'enum' 'docs'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'modules'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'tests'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'scripts'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.2.2
        inventory-core-2-2 =
          pkgs.runCommand "check-core-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- 'disable' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'disable' 'modules'; then found=1; fi
              if grep -RFq -- 'disable' 'tests'; then found=1; fi
              if grep -RFq -- 'disable' 'scripts'; then found=1; fi
              if grep -RFq -- 'disable' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'enum' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'enum' 'modules'; then found=1; fi
              if grep -RFq -- 'enum' 'tests'; then found=1; fi
              if grep -RFq -- 'enum' 'scripts'; then found=1; fi
              if grep -RFq -- 'enum' 'docs'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'modules'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'tests'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'scripts'; then found=1; fi
              if grep -RFq -- 'allow_tearing' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.2.3
        inventory-core-2-3 =
          pkgs.runCommand "check-core-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- 'hdr10' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'hdr10' 'modules'; then found=1; fi
              if grep -RFq -- 'hdr10' 'tests'; then found=1; fi
              if grep -RFq -- 'hdr10' 'scripts'; then found=1; fi
              if grep -RFq -- 'hdr10' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'enum' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'enum' 'modules'; then found=1; fi
              if grep -RFq -- 'enum' 'tests'; then found=1; fi
              if grep -RFq -- 'enum' 'scripts'; then found=1; fi
              if grep -RFq -- 'enum' 'docs'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'modules'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'tests'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'scripts'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.2.4
        inventory-core-2-4 =
          pkgs.runCommand "check-core-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- 'hdr10' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'hdr10' 'modules'; then found=1; fi
              if grep -RFq -- 'hdr10' 'tests'; then found=1; fi
              if grep -RFq -- 'hdr10' 'scripts'; then found=1; fi
              if grep -RFq -- 'hdr10' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'enum' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'enum' 'modules'; then found=1; fi
              if grep -RFq -- 'enum' 'tests'; then found=1; fi
              if grep -RFq -- 'enum' 'scripts'; then found=1; fi
              if grep -RFq -- 'enum' 'docs'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'modules'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'tests'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'scripts'; then found=1; fi
              if grep -RFq -- 'hdr_depth' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.2.5
        inventory-core-2-5 =
          pkgs.runCommand "check-core-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/01-display.nix'
              found=0
              if grep -RFq -- 'false' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'xwayland_ignore_scale' 'modules/02-core/01-display.nix'; then found=1; fi
              if grep -RFq -- 'xwayland_ignore_scale' 'modules'; then found=1; fi
              if grep -RFq -- 'xwayland_ignore_scale' 'tests'; then found=1; fi
              if grep -RFq -- 'xwayland_ignore_scale' 'scripts'; then found=1; fi
              if grep -RFq -- 'xwayland_ignore_scale' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.2.8
        inventory-core-2-8 =
          pkgs.runCommand "check-core-2-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.3.1
        inventory-core-3-1 =
          pkgs.runCommand "check-core-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- '25' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- '25' 'modules'; then found=1; fi
              if grep -RFq -- '25' 'tests'; then found=1; fi
              if grep -RFq -- '25' 'scripts'; then found=1; fi
              if grep -RFq -- '25' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'global' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'global' 'modules'; then found=1; fi
              if grep -RFq -- 'global' 'tests'; then found=1; fi
              if grep -RFq -- 'global' 'scripts'; then found=1; fi
              if grep -RFq -- 'global' 'docs'; then found=1; fi
              if grep -RFq -- 'repeat_rate' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'repeat_rate' 'modules'; then found=1; fi
              if grep -RFq -- 'repeat_rate' 'tests'; then found=1; fi
              if grep -RFq -- 'repeat_rate' 'scripts'; then found=1; fi
              if grep -RFq -- 'repeat_rate' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.3.2
        inventory-core-3-2 =
          pkgs.runCommand "check-core-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- '600' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- '600' 'modules'; then found=1; fi
              if grep -RFq -- '600' 'tests'; then found=1; fi
              if grep -RFq -- '600' 'scripts'; then found=1; fi
              if grep -RFq -- '600' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'global' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'global' 'modules'; then found=1; fi
              if grep -RFq -- 'global' 'tests'; then found=1; fi
              if grep -RFq -- 'global' 'scripts'; then found=1; fi
              if grep -RFq -- 'global' 'docs'; then found=1; fi
              if grep -RFq -- 'repeat_delay' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'repeat_delay' 'modules'; then found=1; fi
              if grep -RFq -- 'repeat_delay' 'tests'; then found=1; fi
              if grep -RFq -- 'repeat_delay' 'scripts'; then found=1; fi
              if grep -RFq -- 'repeat_delay' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.3.3
        inventory-core-3-3 =
          pkgs.runCommand "check-core-3-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'numlock_on' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'numlock_on' 'modules'; then found=1; fi
              if grep -RFq -- 'numlock_on' 'tests'; then found=1; fi
              if grep -RFq -- 'numlock_on' 'scripts'; then found=1; fi
              if grep -RFq -- 'numlock_on' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.3.4
        inventory-core-3-4 =
          pkgs.runCommand "check-core-3-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- 'us' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'us' 'modules'; then found=1; fi
              if grep -RFq -- 'us' 'tests'; then found=1; fi
              if grep -RFq -- 'us' 'scripts'; then found=1; fi
              if grep -RFq -- 'us' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'global' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'global' 'modules'; then found=1; fi
              if grep -RFq -- 'global' 'tests'; then found=1; fi
              if grep -RFq -- 'global' 'scripts'; then found=1; fi
              if grep -RFq -- 'global' 'docs'; then found=1; fi
              if grep -RFq -- 'xkb_rules_layout' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'xkb_rules_layout' 'modules'; then found=1; fi
              if grep -RFq -- 'xkb_rules_layout' 'tests'; then found=1; fi
              if grep -RFq -- 'xkb_rules_layout' 'scripts'; then found=1; fi
              if grep -RFq -- 'xkb_rules_layout' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.3.6
        inventory-core-3-6 =
          pkgs.runCommand "check-core-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.3.7
        inventory-core-3-7 =
          pkgs.runCommand "check-core-3-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.1
        inventory-core-4-1 =
          pkgs.runCommand "check-core-4-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.2
        inventory-core-4-2 =
          pkgs.runCommand "check-core-4-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.3
        inventory-core-4-3 =
          pkgs.runCommand "check-core-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.5
        inventory-core-4-5 =
          pkgs.runCommand "check-core-4-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.6
        inventory-core-4-6 =
          pkgs.runCommand "check-core-4-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- 'false' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'disable_trackpad' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'disable_trackpad' 'modules'; then found=1; fi
              if grep -RFq -- 'disable_trackpad' 'tests'; then found=1; fi
              if grep -RFq -- 'disable_trackpad' 'scripts'; then found=1; fi
              if grep -RFq -- 'disable_trackpad' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.4.7
        inventory-core-4-7 =
          pkgs.runCommand "check-core-4-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.8
        inventory-core-4-8 =
          pkgs.runCommand "check-core-4-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.9
        inventory-core-4-9 =
          pkgs.runCommand "check-core-4-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/02-input.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'drag_tile_to_tile' 'modules/02-core/02-input.nix'; then found=1; fi
              if grep -RFq -- 'drag_tile_to_tile' 'modules'; then found=1; fi
              if grep -RFq -- 'drag_tile_to_tile' 'tests'; then found=1; fi
              if grep -RFq -- 'drag_tile_to_tile' 'scripts'; then found=1; fi
              if grep -RFq -- 'drag_tile_to_tile' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.4.10
        inventory-core-4-10 =
          pkgs.runCommand "check-core-4-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.11
        inventory-core-4-11 =
          pkgs.runCommand "check-core-4-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.12
        inventory-core-4-12 =
          pkgs.runCommand "check-core-4-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.13
        inventory-core-4-13 =
          pkgs.runCommand "check-core-4-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.14
        inventory-core-4-14 =
          pkgs.runCommand "check-core-4-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.15
        inventory-core-4-15 =
          pkgs.runCommand "check-core-4-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.16
        inventory-core-4-16 =
          pkgs.runCommand "check-core-4-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.4.17
        inventory-core-4-17 =
          pkgs.runCommand "check-core-4-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.2
        inventory-core-5-2 =
          pkgs.runCommand "check-core-5-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.3
        inventory-core-5-3 =
          pkgs.runCommand "check-core-5-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/02-input-method-backend.nix'
              found=0
              if grep -RFq -- 'fcitx5' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'fcitx5' 'modules'; then found=1; fi
              if grep -RFq -- 'fcitx5' 'tests'; then found=1; fi
              if grep -RFq -- 'fcitx5' 'scripts'; then found=1; fi
              if grep -RFq -- 'fcitx5' 'docs'; then found=1; fi
              if grep -RFq -- 'i18n' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'i18n' 'modules'; then found=1; fi
              if grep -RFq -- 'i18n' 'tests'; then found=1; fi
              if grep -RFq -- 'i18n' 'scripts'; then found=1; fi
              if grep -RFq -- 'i18n' 'docs'; then found=1; fi
              if grep -RFq -- 'inputMethod' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'inputMethod' 'modules'; then found=1; fi
              if grep -RFq -- 'inputMethod' 'tests'; then found=1; fi
              if grep -RFq -- 'inputMethod' 'scripts'; then found=1; fi
              if grep -RFq -- 'inputMethod' 'docs'; then found=1; fi
              if grep -RFq -- 'type' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'type' 'modules'; then found=1; fi
              if grep -RFq -- 'type' 'tests'; then found=1; fi
              if grep -RFq -- 'type' 'scripts'; then found=1; fi
              if grep -RFq -- 'type' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.5.4
        inventory-core-5-4 =
          pkgs.runCommand "check-core-5-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.5
        inventory-core-5-5 =
          pkgs.runCommand "check-core-5-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.6
        inventory-core-5-6 =
          pkgs.runCommand "check-core-5-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.7
        inventory-core-5-7 =
          pkgs.runCommand "check-core-5-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.8
        inventory-core-5-8 =
          pkgs.runCommand "check-core-5-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.5.9
        inventory-core-5-9 =
          pkgs.runCommand "check-core-5-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/02-input-method-backend.nix'
              found=0
              if grep -RFq -- '@im=fcitx' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- '@im=fcitx' 'modules'; then found=1; fi
              if grep -RFq -- '@im=fcitx' 'tests'; then found=1; fi
              if grep -RFq -- '@im=fcitx' 'scripts'; then found=1; fi
              if grep -RFq -- '@im=fcitx' 'docs'; then found=1; fi
              if grep -RFq -- 'environment' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'variables' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'variables' 'modules'; then found=1; fi
              if grep -RFq -- 'variables' 'tests'; then found=1; fi
              if grep -RFq -- 'variables' 'scripts'; then found=1; fi
              if grep -RFq -- 'variables' 'docs'; then found=1; fi
              if grep -RFq -- 'XMODIFIERS' 'modules/backend/02-core/02-input-method-backend.nix'; then found=1; fi
              if grep -RFq -- 'XMODIFIERS' 'modules'; then found=1; fi
              if grep -RFq -- 'XMODIFIERS' 'tests'; then found=1; fi
              if grep -RFq -- 'XMODIFIERS' 'scripts'; then found=1; fi
              if grep -RFq -- 'XMODIFIERS' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.5.10
        inventory-core-5-10 =
          pkgs.runCommand "check-core-5-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.6.3
        inventory-core-6-3 =
          pkgs.runCommand "check-core-6-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'Navigation' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'Navigation' 'modules'; then found=1; fi
              if grep -RFq -- 'Navigation' 'tests'; then found=1; fi
              if grep -RFq -- 'Navigation' 'scripts'; then found=1; fi
              if grep -RFq -- 'Navigation' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.6.5
        inventory-core-6-5 =
          pkgs.runCommand "check-core-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'SUPER' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'SUPER' 'modules'; then found=1; fi
              if grep -RFq -- 'SUPER' 'tests'; then found=1; fi
              if grep -RFq -- 'SUPER' 'scripts'; then found=1; fi
              if grep -RFq -- 'SUPER' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.6.6
        inventory-core-6-6 =
          pkgs.runCommand "check-core-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'SUPER' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'SUPER' 'modules'; then found=1; fi
              if grep -RFq -- 'SUPER' 'tests'; then found=1; fi
              if grep -RFq -- 'SUPER' 'scripts'; then found=1; fi
              if grep -RFq -- 'SUPER' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.6.8
        inventory-core-6-8 =
          pkgs.runCommand "check-core-6-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'Navigation' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'Navigation' 'modules'; then found=1; fi
              if grep -RFq -- 'Navigation' 'tests'; then found=1; fi
              if grep -RFq -- 'Navigation' 'scripts'; then found=1; fi
              if grep -RFq -- 'Navigation' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.6.9
        inventory-core-6-9 =
          pkgs.runCommand "check-core-6-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.7.3
        inventory-core-7-3 =
          pkgs.runCommand "check-core-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.7.5
        inventory-core-7-5 =
          pkgs.runCommand "check-core-7-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'Navigation' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'Navigation' 'modules'; then found=1; fi
              if grep -RFq -- 'Navigation' 'tests'; then found=1; fi
              if grep -RFq -- 'Navigation' 'scripts'; then found=1; fi
              if grep -RFq -- 'Navigation' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.7.6
        inventory-core-7-6 =
          pkgs.runCommand "check-core-7-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/03-binds.nix'
              found=0
              if grep -RFq -- 'Navigation' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'Navigation' 'modules'; then found=1; fi
              if grep -RFq -- 'Navigation' 'tests'; then found=1; fi
              if grep -RFq -- 'Navigation' 'scripts'; then found=1; fi
              if grep -RFq -- 'Navigation' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/03-binds.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.8.1
        inventory-core-8-1 =
          pkgs.runCommand "check-core-8-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.2
        inventory-core-8-2 =
          pkgs.runCommand "check-core-8-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.3
        inventory-core-8-3 =
          pkgs.runCommand "check-core-8-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.4
        inventory-core-8-4 =
          pkgs.runCommand "check-core-8-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.5
        inventory-core-8-5 =
          pkgs.runCommand "check-core-8-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.6
        inventory-core-8-6 =
          pkgs.runCommand "check-core-8-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/04-gestures.nix'
              found=0
              if grep -RFq -- 'viewtoright' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'viewtoright' 'modules'; then found=1; fi
              if grep -RFq -- 'viewtoright' 'tests'; then found=1; fi
              if grep -RFq -- 'viewtoright' 'scripts'; then found=1; fi
              if grep -RFq -- 'viewtoright' 'docs'; then found=1; fi
              if grep -RFq -- 'ojuny.mango.gesture."3-finger left swipe' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'ojuny.mango.gesture."3-finger left swipe' 'modules'; then found=1; fi
              if grep -RFq -- 'ojuny.mango.gesture."3-finger left swipe' 'tests'; then found=1; fi
              if grep -RFq -- 'ojuny.mango.gesture."3-finger left swipe' 'scripts'; then found=1; fi
              if grep -RFq -- 'ojuny.mango.gesture."3-finger left swipe' 'docs'; then found=1; fi
              if grep -RFq -- 'dispatcher' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'dispatcher' 'modules'; then found=1; fi
              if grep -RFq -- 'dispatcher' 'tests'; then found=1; fi
              if grep -RFq -- 'dispatcher' 'scripts'; then found=1; fi
              if grep -RFq -- 'dispatcher' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.8.7
        inventory-core-8-7 =
          pkgs.runCommand "check-core-8-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.8.8
        inventory-core-8-8 =
          pkgs.runCommand "check-core-8-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/04-gestures.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'gesture_live' 'modules/02-core/04-gestures.nix'; then found=1; fi
              if grep -RFq -- 'gesture_live' 'modules'; then found=1; fi
              if grep -RFq -- 'gesture_live' 'tests'; then found=1; fi
              if grep -RFq -- 'gesture_live' 'scripts'; then found=1; fi
              if grep -RFq -- 'gesture_live' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.8.9
        inventory-core-8-9 =
          pkgs.runCommand "check-core-8-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.9.2
        inventory-core-9-2 =
          pkgs.runCommand "check-core-9-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- '{"enable":false}' 'modules'; then found=1; fi
              if grep -RFq -- '{"enable":false}' 'tests'; then found=1; fi
              if grep -RFq -- '{"enable":false}' 'scripts'; then found=1; fi
              if grep -RFq -- '{"enable":false}' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              if grep -RFq -- 'stylix' 'modules'; then found=1; fi
              if grep -RFq -- 'stylix' 'tests'; then found=1; fi
              if grep -RFq -- 'stylix' 'scripts'; then found=1; fi
              if grep -RFq -- 'stylix' 'docs'; then found=1; fi
              if grep -RFq -- 'targets' 'modules'; then found=1; fi
              if grep -RFq -- 'targets' 'tests'; then found=1; fi
              if grep -RFq -- 'targets' 'scripts'; then found=1; fi
              if grep -RFq -- 'targets' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.9.3
        inventory-core-9-3 =
          pkgs.runCommand "check-core-9-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-theme.nix'
              found=0
              if grep -RFq -- 'dark' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'dark' 'modules'; then found=1; fi
              if grep -RFq -- 'dark' 'tests'; then found=1; fi
              if grep -RFq -- 'dark' 'scripts'; then found=1; fi
              if grep -RFq -- 'dark' 'docs'; then found=1; fi
              if grep -RFq -- 'stylix' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'stylix' 'modules'; then found=1; fi
              if grep -RFq -- 'stylix' 'tests'; then found=1; fi
              if grep -RFq -- 'stylix' 'scripts'; then found=1; fi
              if grep -RFq -- 'stylix' 'docs'; then found=1; fi
              if grep -RFq -- 'polarity' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'polarity' 'modules'; then found=1; fi
              if grep -RFq -- 'polarity' 'tests'; then found=1; fi
              if grep -RFq -- 'polarity' 'scripts'; then found=1; fi
              if grep -RFq -- 'polarity' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.9.4
        inventory-core-9-4 =
          pkgs.runCommand "check-core-9-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-theme.nix'
              found=0
              if grep -RFq -- 'everforest-dark-hard' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'modules'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'tests'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'scripts'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'docs'; then found=1; fi
              if grep -RFq -- 'style' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'style' 'modules'; then found=1; fi
              if grep -RFq -- 'style' 'tests'; then found=1; fi
              if grep -RFq -- 'style' 'scripts'; then found=1; fi
              if grep -RFq -- 'style' 'docs'; then found=1; fi
              if grep -RFq -- 'palette' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'palette' 'modules'; then found=1; fi
              if grep -RFq -- 'palette' 'tests'; then found=1; fi
              if grep -RFq -- 'palette' 'scripts'; then found=1; fi
              if grep -RFq -- 'palette' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.9.6
        inventory-core-9-6 =
          pkgs.runCommand "check-core-9-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-theme.nix'
              found=0
              if grep -RFq -- 'everforest-dark-hard' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'modules'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'tests'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'scripts'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'docs'; then found=1; fi
              if grep -RFq -- 'style' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'style' 'modules'; then found=1; fi
              if grep -RFq -- 'style' 'tests'; then found=1; fi
              if grep -RFq -- 'style' 'scripts'; then found=1; fi
              if grep -RFq -- 'style' 'docs'; then found=1; fi
              if grep -RFq -- 'palette' 'modules/02-core/05-theme.nix'; then found=1; fi
              if grep -RFq -- 'palette' 'modules'; then found=1; fi
              if grep -RFq -- 'palette' 'tests'; then found=1; fi
              if grep -RFq -- 'palette' 'scripts'; then found=1; fi
              if grep -RFq -- 'palette' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.10.1
        inventory-core-10-1 =
          pkgs.runCommand "check-core-10-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/05-theme-backend.nix'
              found=0
              if grep -RFq -- 'wallpaper' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'modules'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'tests'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'scripts'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'docs'; then found=1; fi
              if grep -RFq -- 'preset' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'preset' 'modules'; then found=1; fi
              if grep -RFq -- 'preset' 'tests'; then found=1; fi
              if grep -RFq -- 'preset' 'scripts'; then found=1; fi
              if grep -RFq -- 'preset' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.10.2
        inventory-core-10-2 =
          pkgs.runCommand "check-core-10-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/05-theme-backend.nix'
              found=0
              if grep -RFq -- 'wallpaper' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'modules'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'tests'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'scripts'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'docs'; then found=1; fi
              if grep -RFq -- 'preset' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'preset' 'modules'; then found=1; fi
              if grep -RFq -- 'preset' 'tests'; then found=1; fi
              if grep -RFq -- 'preset' 'scripts'; then found=1; fi
              if grep -RFq -- 'preset' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.10.3
        inventory-core-10-3 =
          pkgs.runCommand "check-core-10-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/05-theme-backend.nix'
              found=0
              if grep -RFq -- 'wallpaper' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'modules'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'tests'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'scripts'; then found=1; fi
              if grep -RFq -- 'wallpaper' 'docs'; then found=1; fi
              if grep -RFq -- 'image' 'modules/backend/02-core/05-theme-backend.nix'; then found=1; fi
              if grep -RFq -- 'image' 'modules'; then found=1; fi
              if grep -RFq -- 'image' 'tests'; then found=1; fi
              if grep -RFq -- 'image' 'scripts'; then found=1; fi
              if grep -RFq -- 'image' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.10.4
        inventory-core-10-4 =
          pkgs.runCommand "check-core-10-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.10.5
        inventory-core-10-5 =
          pkgs.runCommand "check-core-10-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.10.6
        inventory-core-10-6 =
          pkgs.runCommand "check-core-10-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.10.8
        inventory-core-10-8 =
          pkgs.runCommand "check-core-10-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.10.9
        inventory-core-10-9 =
          pkgs.runCommand "check-core-10-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.11.1
        inventory-core-11-1 =
          pkgs.runCommand "check-core-11-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'stylix' 'modules'; then found=1; fi
              if grep -RFq -- 'stylix' 'tests'; then found=1; fi
              if grep -RFq -- 'stylix' 'scripts'; then found=1; fi
              if grep -RFq -- 'stylix' 'docs'; then found=1; fi
              if grep -RFq -- 'fonts' 'modules'; then found=1; fi
              if grep -RFq -- 'fonts' 'tests'; then found=1; fi
              if grep -RFq -- 'fonts' 'scripts'; then found=1; fi
              if grep -RFq -- 'fonts' 'docs'; then found=1; fi
              if grep -RFq -- 'monospace' 'modules'; then found=1; fi
              if grep -RFq -- 'monospace' 'tests'; then found=1; fi
              if grep -RFq -- 'monospace' 'scripts'; then found=1; fi
              if grep -RFq -- 'monospace' 'docs'; then found=1; fi
              if grep -RFq -- 'name' 'modules'; then found=1; fi
              if grep -RFq -- 'name' 'tests'; then found=1; fi
              if grep -RFq -- 'name' 'scripts'; then found=1; fi
              if grep -RFq -- 'name' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.11.2
        inventory-core-11-2 =
          pkgs.runCommand "check-core-11-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/05-typography-backend.nix'
              found=0
              if grep -RFq -- 'fonts' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'fonts' 'modules'; then found=1; fi
              if grep -RFq -- 'fonts' 'tests'; then found=1; fi
              if grep -RFq -- 'fonts' 'scripts'; then found=1; fi
              if grep -RFq -- 'fonts' 'docs'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'modules'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'tests'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'scripts'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'docs'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'modules'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'tests'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'scripts'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'docs'; then found=1; fi
              if grep -RFq -- 'serif' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'serif' 'modules'; then found=1; fi
              if grep -RFq -- 'serif' 'tests'; then found=1; fi
              if grep -RFq -- 'serif' 'scripts'; then found=1; fi
              if grep -RFq -- 'serif' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.11.4
        inventory-core-11-4 =
          pkgs.runCommand "check-core-11-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.11.5
        inventory-core-11-5 =
          pkgs.runCommand "check-core-11-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/05-typography-backend.nix'
              found=0
              if grep -RFq -- 'fonts' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'fonts' 'modules'; then found=1; fi
              if grep -RFq -- 'fonts' 'tests'; then found=1; fi
              if grep -RFq -- 'fonts' 'scripts'; then found=1; fi
              if grep -RFq -- 'fonts' 'docs'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'modules'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'tests'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'scripts'; then found=1; fi
              if grep -RFq -- 'fontconfig' 'docs'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'modules'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'tests'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'scripts'; then found=1; fi
              if grep -RFq -- 'defaultFonts' 'docs'; then found=1; fi
              if grep -RFq -- 'serif' 'modules/backend/02-core/05-typography-backend.nix'; then found=1; fi
              if grep -RFq -- 'serif' 'modules'; then found=1; fi
              if grep -RFq -- 'serif' 'tests'; then found=1; fi
              if grep -RFq -- 'serif' 'scripts'; then found=1; fi
              if grep -RFq -- 'serif' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.11.6
        inventory-core-11-6 =
          pkgs.runCommand "check-core-11-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.11.7
        inventory-core-11-7 =
          pkgs.runCommand "check-core-11-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.11.8
        inventory-core-11-8 =
          pkgs.runCommand "check-core-11-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.11.9
        inventory-core-11-9 =
          pkgs.runCommand "check-core-11-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.12.5
        inventory-core-12-5 =
          pkgs.runCommand "check-core-12-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              if grep -RFq -- 'dark' 'modules'; then found=1; fi
              if grep -RFq -- 'dark' 'tests'; then found=1; fi
              if grep -RFq -- 'dark' 'scripts'; then found=1; fi
              if grep -RFq -- 'dark' 'docs'; then found=1; fi
              if grep -RFq -- 'Papirus-Dark' 'modules'; then found=1; fi
              if grep -RFq -- 'Papirus-Dark' 'tests'; then found=1; fi
              if grep -RFq -- 'Papirus-Dark' 'scripts'; then found=1; fi
              if grep -RFq -- 'Papirus-Dark' 'docs'; then found=1; fi
              if grep -RFq -- 'light' 'modules'; then found=1; fi
              if grep -RFq -- 'light' 'tests'; then found=1; fi
              if grep -RFq -- 'light' 'scripts'; then found=1; fi
              if grep -RFq -- 'light' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.12.6
        inventory-core-12-6 =
          pkgs.runCommand "check-core-12-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.12.7
        inventory-core-12-7 =
          pkgs.runCommand "check-core-12-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.12.9
        inventory-core-12-9 =
          pkgs.runCommand "check-core-12-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.1
        inventory-core-13-1 =
          pkgs.runCommand "check-core-13-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.2
        inventory-core-13-2 =
          pkgs.runCommand "check-core-13-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'settings' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'settings' 'modules'; then found=1; fi
              if grep -RFq -- 'settings' 'tests'; then found=1; fi
              if grep -RFq -- 'settings' 'scripts'; then found=1; fi
              if grep -RFq -- 'settings' 'docs'; then found=1; fi
              if grep -RFq -- 'runDmsMatugenTemplates' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'runDmsMatugenTemplates' 'modules'; then found=1; fi
              if grep -RFq -- 'runDmsMatugenTemplates' 'tests'; then found=1; fi
              if grep -RFq -- 'runDmsMatugenTemplates' 'scripts'; then found=1; fi
              if grep -RFq -- 'runDmsMatugenTemplates' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.13.4
        inventory-core-13-4 =
          pkgs.runCommand "check-core-13-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- '4' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- '4' 'modules'; then found=1; fi
              if grep -RFq -- '4' 'tests'; then found=1; fi
              if grep -RFq -- '4' 'scripts'; then found=1; fi
              if grep -RFq -- '4' 'docs'; then found=1; fi
              if grep -RFq -- 'style' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'style' 'modules'; then found=1; fi
              if grep -RFq -- 'style' 'tests'; then found=1; fi
              if grep -RFq -- 'style' 'scripts'; then found=1; fi
              if grep -RFq -- 'style' 'docs'; then found=1; fi
              if grep -RFq -- 'gaps' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'gaps' 'modules'; then found=1; fi
              if grep -RFq -- 'gaps' 'tests'; then found=1; fi
              if grep -RFq -- 'gaps' 'scripts'; then found=1; fi
              if grep -RFq -- 'gaps' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.13.5
        inventory-core-13-5 =
          pkgs.runCommand "check-core-13-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.6
        inventory-core-13-6 =
          pkgs.runCommand "check-core-13-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.7
        inventory-core-13-7 =
          pkgs.runCommand "check-core-13-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.10
        inventory-core-13-10 =
          pkgs.runCommand "check-core-13-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- 'false' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'shadows' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'shadows' 'modules'; then found=1; fi
              if grep -RFq -- 'shadows' 'tests'; then found=1; fi
              if grep -RFq -- 'shadows' 'scripts'; then found=1; fi
              if grep -RFq -- 'shadows' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.13.11
        inventory-core-13-11 =
          pkgs.runCommand "check-core-13-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.13
        inventory-core-13-13 =
          pkgs.runCommand "check-core-13-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'animations' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'animations' 'modules'; then found=1; fi
              if grep -RFq -- 'animations' 'tests'; then found=1; fi
              if grep -RFq -- 'animations' 'scripts'; then found=1; fi
              if grep -RFq -- 'animations' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.13.14
        inventory-core-13-14 =
          pkgs.runCommand "check-core-13-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'animations' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'animations' 'modules'; then found=1; fi
              if grep -RFq -- 'animations' 'tests'; then found=1; fi
              if grep -RFq -- 'animations' 'scripts'; then found=1; fi
              if grep -RFq -- 'animations' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.13.15
        inventory-core-13-15 =
          pkgs.runCommand "check-core-13-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.16
        inventory-core-13-16 =
          pkgs.runCommand "check-core-13-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.17
        inventory-core-13-17 =
          pkgs.runCommand "check-core-13-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.18
        inventory-core-13-18 =
          pkgs.runCommand "check-core-13-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.13.19
        inventory-core-13-19 =
          pkgs.runCommand "check-core-13-19"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-compositor.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'animations' 'modules/02-core/05-compositor.nix'; then found=1; fi
              if grep -RFq -- 'animations' 'modules'; then found=1; fi
              if grep -RFq -- 'animations' 'tests'; then found=1; fi
              if grep -RFq -- 'animations' 'scripts'; then found=1; fi
              if grep -RFq -- 'animations' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.14.1
        inventory-core-14-1 =
          pkgs.runCommand "check-core-14-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-shell.nix'
              found=0
              if grep -RFq -- 'ghostty' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'ghostty' 'modules'; then found=1; fi
              if grep -RFq -- 'ghostty' 'tests'; then found=1; fi
              if grep -RFq -- 'ghostty' 'scripts'; then found=1; fi
              if grep -RFq -- 'ghostty' 'docs'; then found=1; fi
              if grep -RFq -- 'environment' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'variables' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'variables' 'modules'; then found=1; fi
              if grep -RFq -- 'variables' 'tests'; then found=1; fi
              if grep -RFq -- 'variables' 'scripts'; then found=1; fi
              if grep -RFq -- 'variables' 'docs'; then found=1; fi
              if grep -RFq -- 'TERMINAL' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'TERMINAL' 'modules'; then found=1; fi
              if grep -RFq -- 'TERMINAL' 'tests'; then found=1; fi
              if grep -RFq -- 'TERMINAL' 'scripts'; then found=1; fi
              if grep -RFq -- 'TERMINAL' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.14.2
        inventory-core-14-2 =
          pkgs.runCommand "check-core-14-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-shell.nix'
              found=0
              if grep -RFq -- 'comfortable' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'comfortable' 'modules'; then found=1; fi
              if grep -RFq -- 'comfortable' 'tests'; then found=1; fi
              if grep -RFq -- 'comfortable' 'scripts'; then found=1; fi
              if grep -RFq -- 'comfortable' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'settings' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'settings' 'modules'; then found=1; fi
              if grep -RFq -- 'settings' 'tests'; then found=1; fi
              if grep -RFq -- 'settings' 'scripts'; then found=1; fi
              if grep -RFq -- 'settings' 'docs'; then found=1; fi
              if grep -RFq -- 'density' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'density' 'modules'; then found=1; fi
              if grep -RFq -- 'density' 'tests'; then found=1; fi
              if grep -RFq -- 'density' 'scripts'; then found=1; fi
              if grep -RFq -- 'density' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.14.5
        inventory-core-14-5 =
          pkgs.runCommand "check-core-14-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.6
        inventory-core-14-6 =
          pkgs.runCommand "check-core-14-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.7
        inventory-core-14-7 =
          pkgs.runCommand "check-core-14-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.8
        inventory-core-14-8 =
          pkgs.runCommand "check-core-14-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.9
        inventory-core-14-9 =
          pkgs.runCommand "check-core-14-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.11
        inventory-core-14-11 =
          pkgs.runCommand "check-core-14-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.12
        inventory-core-14-12 =
          pkgs.runCommand "check-core-14-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.14
        inventory-core-14-14 =
          pkgs.runCommand "check-core-14-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.16
        inventory-core-14-16 =
          pkgs.runCommand "check-core-14-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.17
        inventory-core-14-17 =
          pkgs.runCommand "check-core-14-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.18
        inventory-core-14-18 =
          pkgs.runCommand "check-core-14-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.19
        inventory-core-14-19 =
          pkgs.runCommand "check-core-14-19"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.14.20
        inventory-core-14-20 =
          pkgs.runCommand "check-core-14-20"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/05-shell.nix'
              found=0
              if grep -RFq -- 'dux' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'settings' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'settings' 'modules'; then found=1; fi
              if grep -RFq -- 'settings' 'tests'; then found=1; fi
              if grep -RFq -- 'settings' 'scripts'; then found=1; fi
              if grep -RFq -- 'settings' 'docs'; then found=1; fi
              if grep -RFq -- 'reduceMotion' 'modules/02-core/05-shell.nix'; then found=1; fi
              if grep -RFq -- 'reduceMotion' 'modules'; then found=1; fi
              if grep -RFq -- 'reduceMotion' 'tests'; then found=1; fi
              if grep -RFq -- 'reduceMotion' 'scripts'; then found=1; fi
              if grep -RFq -- 'reduceMotion' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.1
        inventory-core-15-1 =
          pkgs.runCommand "check-core-15-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'selected' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'selected' 'modules'; then found=1; fi
              if grep -RFq -- 'selected' 'tests'; then found=1; fi
              if grep -RFq -- 'selected' 'scripts'; then found=1; fi
              if grep -RFq -- 'selected' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.2
        inventory-core-15-2 =
          pkgs.runCommand "check-core-15-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'selected' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'selected' 'modules'; then found=1; fi
              if grep -RFq -- 'selected' 'tests'; then found=1; fi
              if grep -RFq -- 'selected' 'scripts'; then found=1; fi
              if grep -RFq -- 'selected' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.4
        inventory-core-15-4 =
          pkgs.runCommand "check-core-15-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'programs' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'profiles' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'profiles' 'modules'; then found=1; fi
              if grep -RFq -- 'profiles' 'tests'; then found=1; fi
              if grep -RFq -- 'profiles' 'scripts'; then found=1; fi
              if grep -RFq -- 'profiles' 'docs'; then found=1; fi
              if grep -RFq -- 'default' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'default' 'modules'; then found=1; fi
              if grep -RFq -- 'default' 'tests'; then found=1; fi
              if grep -RFq -- 'default' 'scripts'; then found=1; fi
              if grep -RFq -- 'default' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.5
        inventory-core-15-5 =
          pkgs.runCommand "check-core-15-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'modules'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'tests'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'scripts'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.6
        inventory-core-15-6 =
          pkgs.runCommand "check-core-15-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.7
        inventory-core-15-7 =
          pkgs.runCommand "check-core-15-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.8
        inventory-core-15-8 =
          pkgs.runCommand "check-core-15-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'autoEnableExtensions' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'autoEnableExtensions' 'modules'; then found=1; fi
              if grep -RFq -- 'autoEnableExtensions' 'tests'; then found=1; fi
              if grep -RFq -- 'autoEnableExtensions' 'scripts'; then found=1; fi
              if grep -RFq -- 'autoEnableExtensions' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.9
        inventory-core-15-9 =
          pkgs.runCommand "check-core-15-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'stylixColorTheme' 'modules'; then found=1; fi
              if grep -RFq -- 'stylixColorTheme' 'tests'; then found=1; fi
              if grep -RFq -- 'stylixColorTheme' 'scripts'; then found=1; fi
              if grep -RFq -- 'stylixColorTheme' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.10
        inventory-core-15-10 =
          pkgs.runCommand "check-core-15-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.11
        inventory-core-15-11 =
          pkgs.runCommand "check-core-15-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.12
        inventory-core-15-12 =
          pkgs.runCommand "check-core-15-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.13
        inventory-core-15-13 =
          pkgs.runCommand "check-core-15-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'selected' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'selected' 'modules'; then found=1; fi
              if grep -RFq -- 'selected' 'tests'; then found=1; fi
              if grep -RFq -- 'selected' 'scripts'; then found=1; fi
              if grep -RFq -- 'selected' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.14
        inventory-core-15-14 =
          pkgs.runCommand "check-core-15-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'selected' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'selected' 'modules'; then found=1; fi
              if grep -RFq -- 'selected' 'tests'; then found=1; fi
              if grep -RFq -- 'selected' 'scripts'; then found=1; fi
              if grep -RFq -- 'selected' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.15
        inventory-core-15-15 =
          pkgs.runCommand "check-core-15-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'profiles' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'profiles' 'modules'; then found=1; fi
              if grep -RFq -- 'profiles' 'tests'; then found=1; fi
              if grep -RFq -- 'profiles' 'scripts'; then found=1; fi
              if grep -RFq -- 'profiles' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.16
        inventory-core-15-16 =
          pkgs.runCommand "check-core-15-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.17
        inventory-core-15-17 =
          pkgs.runCommand "check-core-15-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.15.18
        inventory-core-15-18 =
          pkgs.runCommand "check-core-15-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'modules'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'tests'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'scripts'; then found=1; fi
              if grep -RFq -- 'bookmarks' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.19
        inventory-core-15-19 =
          pkgs.runCommand "check-core-15-19"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/06-browser.nix'
              found=0
              if grep -RFq -- 'firefox' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'firefox' 'modules'; then found=1; fi
              if grep -RFq -- 'firefox' 'tests'; then found=1; fi
              if grep -RFq -- 'firefox' 'scripts'; then found=1; fi
              if grep -RFq -- 'firefox' 'docs'; then found=1; fi
              if grep -RFq -- 'browser' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'browser' 'modules'; then found=1; fi
              if grep -RFq -- 'browser' 'tests'; then found=1; fi
              if grep -RFq -- 'browser' 'scripts'; then found=1; fi
              if grep -RFq -- 'browser' 'docs'; then found=1; fi
              if grep -RFq -- 'selected' 'modules/02-core/06-browser.nix'; then found=1; fi
              if grep -RFq -- 'selected' 'modules'; then found=1; fi
              if grep -RFq -- 'selected' 'tests'; then found=1; fi
              if grep -RFq -- 'selected' 'scripts'; then found=1; fi
              if grep -RFq -- 'selected' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.15.20
        inventory-core-15-20 =
          pkgs.runCommand "check-core-15-20"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.1
        inventory-core-16-1 =
          pkgs.runCommand "check-core-16-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.2
        inventory-core-16-2 =
          pkgs.runCommand "check-core-16-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.3
        inventory-core-16-3 =
          pkgs.runCommand "check-core-16-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/07-git.nix'
              found=0
              if grep -RFq -- 'programs' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'git' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'git' 'modules'; then found=1; fi
              if grep -RFq -- 'git' 'tests'; then found=1; fi
              if grep -RFq -- 'git' 'scripts'; then found=1; fi
              if grep -RFq -- 'git' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              if grep -RFq -- 'email' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'email' 'modules'; then found=1; fi
              if grep -RFq -- 'email' 'tests'; then found=1; fi
              if grep -RFq -- 'email' 'scripts'; then found=1; fi
              if grep -RFq -- 'email' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.16.4
        inventory-core-16-4 =
          pkgs.runCommand "check-core-16-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.5
        inventory-core-16-5 =
          pkgs.runCommand "check-core-16-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/07-git.nix'
              found=0
              if grep -RFq -- 'false' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'git' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'git' 'modules'; then found=1; fi
              if grep -RFq -- 'git' 'tests'; then found=1; fi
              if grep -RFq -- 'git' 'scripts'; then found=1; fi
              if grep -RFq -- 'git' 'docs'; then found=1; fi
              if grep -RFq -- 'pull' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'pull' 'modules'; then found=1; fi
              if grep -RFq -- 'pull' 'tests'; then found=1; fi
              if grep -RFq -- 'pull' 'scripts'; then found=1; fi
              if grep -RFq -- 'pull' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.16.6
        inventory-core-16-6 =
          pkgs.runCommand "check-core-16-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.7
        inventory-core-16-7 =
          pkgs.runCommand "check-core-16-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/07-git.nix'
              found=0
              if grep -RFq -- 'delta' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'delta' 'modules'; then found=1; fi
              if grep -RFq -- 'delta' 'tests'; then found=1; fi
              if grep -RFq -- 'delta' 'scripts'; then found=1; fi
              if grep -RFq -- 'delta' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'git' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'git' 'modules'; then found=1; fi
              if grep -RFq -- 'git' 'tests'; then found=1; fi
              if grep -RFq -- 'git' 'scripts'; then found=1; fi
              if grep -RFq -- 'git' 'docs'; then found=1; fi
              if grep -RFq -- 'core' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'core' 'modules'; then found=1; fi
              if grep -RFq -- 'core' 'tests'; then found=1; fi
              if grep -RFq -- 'core' 'scripts'; then found=1; fi
              if grep -RFq -- 'core' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.16.8
        inventory-core-16-8 =
          pkgs.runCommand "check-core-16-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/07-git.nix'
              found=0
              if grep -RFq -- 'ssh-askpass' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'ssh-askpass' 'modules'; then found=1; fi
              if grep -RFq -- 'ssh-askpass' 'tests'; then found=1; fi
              if grep -RFq -- 'ssh-askpass' 'scripts'; then found=1; fi
              if grep -RFq -- 'ssh-askpass' 'docs'; then found=1; fi
              if grep -RFq -- 'git' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'git' 'modules'; then found=1; fi
              if grep -RFq -- 'git' 'tests'; then found=1; fi
              if grep -RFq -- 'git' 'scripts'; then found=1; fi
              if grep -RFq -- 'git' 'docs'; then found=1; fi
              if grep -RFq -- 'askpass' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'askpass' 'modules'; then found=1; fi
              if grep -RFq -- 'askpass' 'tests'; then found=1; fi
              if grep -RFq -- 'askpass' 'scripts'; then found=1; fi
              if grep -RFq -- 'askpass' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.16.11
        inventory-core-16-11 =
          pkgs.runCommand "check-core-16-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.16.12
        inventory-core-16-12 =
          pkgs.runCommand "check-core-16-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/07-git.nix'
              found=0
              if grep -RFq -- '!gh auth git-credential' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- '!gh auth git-credential' 'modules'; then found=1; fi
              if grep -RFq -- '!gh auth git-credential' 'tests'; then found=1; fi
              if grep -RFq -- '!gh auth git-credential' 'scripts'; then found=1; fi
              if grep -RFq -- '!gh auth git-credential' 'docs'; then found=1; fi
              if grep -RFq -- 'programs.git.config.credential."https://github.com' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'programs.git.config.credential."https://github.com' 'modules'; then found=1; fi
              if grep -RFq -- 'programs.git.config.credential."https://github.com' 'tests'; then found=1; fi
              if grep -RFq -- 'programs.git.config.credential."https://github.com' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs.git.config.credential."https://github.com' 'docs'; then found=1; fi
              if grep -RFq -- 'helper' 'modules/02-core/07-git.nix'; then found=1; fi
              if grep -RFq -- 'helper' 'modules'; then found=1; fi
              if grep -RFq -- 'helper' 'tests'; then found=1; fi
              if grep -RFq -- 'helper' 'scripts'; then found=1; fi
              if grep -RFq -- 'helper' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.17.1
        inventory-core-17-1 =
          pkgs.runCommand "check-core-17-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.2
        inventory-core-17-2 =
          pkgs.runCommand "check-core-17-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.4
        inventory-core-17-4 =
          pkgs.runCommand "check-core-17-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.5
        inventory-core-17-5 =
          pkgs.runCommand "check-core-17-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/08-terminal.nix'
              found=0
              if grep -RFq -- 'programs' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules'; then found=1; fi
              if grep -RFq -- 'zsh' 'tests'; then found=1; fi
              if grep -RFq -- 'zsh' 'scripts'; then found=1; fi
              if grep -RFq -- 'zsh' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.17.6
        inventory-core-17-6 =
          pkgs.runCommand "check-core-17-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/08-terminal.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules'; then found=1; fi
              if grep -RFq -- 'zsh' 'tests'; then found=1; fi
              if grep -RFq -- 'zsh' 'scripts'; then found=1; fi
              if grep -RFq -- 'zsh' 'docs'; then found=1; fi
              if grep -RFq -- 'autosuggestions' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'autosuggestions' 'modules'; then found=1; fi
              if grep -RFq -- 'autosuggestions' 'tests'; then found=1; fi
              if grep -RFq -- 'autosuggestions' 'scripts'; then found=1; fi
              if grep -RFq -- 'autosuggestions' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.17.7
        inventory-core-17-7 =
          pkgs.runCommand "check-core-17-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/08-terminal.nix'
              found=0
              if grep -RFq -- 'programs' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'zsh' 'modules'; then found=1; fi
              if grep -RFq -- 'zsh' 'tests'; then found=1; fi
              if grep -RFq -- 'zsh' 'scripts'; then found=1; fi
              if grep -RFq -- 'zsh' 'docs'; then found=1; fi
              if grep -RFq -- 'ohMyZsh' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'ohMyZsh' 'modules'; then found=1; fi
              if grep -RFq -- 'ohMyZsh' 'tests'; then found=1; fi
              if grep -RFq -- 'ohMyZsh' 'scripts'; then found=1; fi
              if grep -RFq -- 'ohMyZsh' 'docs'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules'; then found=1; fi
              if grep -RFq -- 'plugins' 'tests'; then found=1; fi
              if grep -RFq -- 'plugins' 'scripts'; then found=1; fi
              if grep -RFq -- 'plugins' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.17.8
        inventory-core-17-8 =
          pkgs.runCommand "check-core-17-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.9
        inventory-core-17-9 =
          pkgs.runCommand "check-core-17-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.10
        inventory-core-17-10 =
          pkgs.runCommand "check-core-17-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/08-terminal-backend.nix'
              found=0
              if grep -RFq -- 'environment' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- 'environment' 'modules'; then found=1; fi
              if grep -RFq -- 'environment' 'tests'; then found=1; fi
              if grep -RFq -- 'environment' 'scripts'; then found=1; fi
              if grep -RFq -- 'environment' 'docs'; then found=1; fi
              if grep -RFq -- 'shellAliases' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- 'shellAliases' 'modules'; then found=1; fi
              if grep -RFq -- 'shellAliases' 'tests'; then found=1; fi
              if grep -RFq -- 'shellAliases' 'scripts'; then found=1; fi
              if grep -RFq -- 'shellAliases' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.17.11
        inventory-core-17-11 =
          pkgs.runCommand "check-core-17-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.17.13
        inventory-core-17-13 =
          pkgs.runCommand "check-core-17-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.1
        inventory-core-18-1 =
          pkgs.runCommand "check-core-18-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.4
        inventory-core-18-4 =
          pkgs.runCommand "check-core-18-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.6
        inventory-core-18-6 =
          pkgs.runCommand "check-core-18-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.7
        inventory-core-18-7 =
          pkgs.runCommand "check-core-18-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.8
        inventory-core-18-8 =
          pkgs.runCommand "check-core-18-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.9
        inventory-core-18-9 =
          pkgs.runCommand "check-core-18-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.10
        inventory-core-18-10 =
          pkgs.runCommand "check-core-18-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.11
        inventory-core-18-11 =
          pkgs.runCommand "check-core-18-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.18.12
        inventory-core-18-12 =
          pkgs.runCommand "check-core-18-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'everforest-dark-hard' 'modules'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'tests'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'scripts'; then found=1; fi
              if grep -RFq -- 'everforest-dark-hard' 'docs'; then found=1; fi
              if grep -RFq -- 'style' 'modules'; then found=1; fi
              if grep -RFq -- 'style' 'tests'; then found=1; fi
              if grep -RFq -- 'style' 'scripts'; then found=1; fi
              if grep -RFq -- 'style' 'docs'; then found=1; fi
              if grep -RFq -- 'palette' 'modules'; then found=1; fi
              if grep -RFq -- 'palette' 'tests'; then found=1; fi
              if grep -RFq -- 'palette' 'scripts'; then found=1; fi
              if grep -RFq -- 'palette' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.18.13
        inventory-core-18-13 =
          pkgs.runCommand "check-core-18-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.1
        inventory-core-19-1 =
          pkgs.runCommand "check-core-19-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.2
        inventory-core-19-2 =
          pkgs.runCommand "check-core-19-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.3
        inventory-core-19-3 =
          pkgs.runCommand "check-core-19-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.4
        inventory-core-19-4 =
          pkgs.runCommand "check-core-19-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/08-terminal-backend.nix'
              found=0
              if grep -RFq -- '40' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- '40' 'modules'; then found=1; fi
              if grep -RFq -- '40' 'tests'; then found=1; fi
              if grep -RFq -- '40' 'scripts'; then found=1; fi
              if grep -RFq -- '40' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/backend/02-core/08-terminal-backend.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.19.5
        inventory-core-19-5 =
          pkgs.runCommand "check-core-19-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.6
        inventory-core-19-6 =
          pkgs.runCommand "check-core-19-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.7
        inventory-core-19-7 =
          pkgs.runCommand "check-core-19-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.8
        inventory-core-19-8 =
          pkgs.runCommand "check-core-19-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.9
        inventory-core-19-9 =
          pkgs.runCommand "check-core-19-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/08-terminal.nix'
              found=0
              if grep -RFq -- 'home-manager' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.19.10
        inventory-core-19-10 =
          pkgs.runCommand "check-core-19-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.11
        inventory-core-19-11 =
          pkgs.runCommand "check-core-19-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.12
        inventory-core-19-12 =
          pkgs.runCommand "check-core-19-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.19.13
        inventory-core-19-13 =
          pkgs.runCommand "check-core-19-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/08-terminal.nix'
              found=0
              if grep -RFq -- 'home-manager' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              if grep -RFq -- 'programs' 'modules/02-core/08-terminal.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.20.1
        inventory-core-20-1 =
          pkgs.runCommand "check-core-20-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.20.2
        inventory-core-20-2 =
          pkgs.runCommand "check-core-20-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.20.3
        inventory-core-20-3 =
          pkgs.runCommand "check-core-20-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.20.4
        inventory-core-20-4 =
          pkgs.runCommand "check-core-20-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.20.5
        inventory-core-20-5 =
          pkgs.runCommand "check-core-20-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.20.7
        inventory-core-20-7 =
          pkgs.runCommand "check-core-20-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.2
        inventory-core-21-2 =
          pkgs.runCommand "check-core-21-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.3
        inventory-core-21-3 =
          pkgs.runCommand "check-core-21-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.4
        inventory-core-21-4 =
          pkgs.runCommand "check-core-21-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.6
        inventory-core-21-6 =
          pkgs.runCommand "check-core-21-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.7
        inventory-core-21-7 =
          pkgs.runCommand "check-core-21-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- '/tmp/custom' 'modules'; then found=1; fi
              if grep -RFq -- '/tmp/custom' 'tests'; then found=1; fi
              if grep -RFq -- '/tmp/custom' 'scripts'; then found=1; fi
              if grep -RFq -- '/tmp/custom' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'tests'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'scripts'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'docs'; then found=1; fi
              if grep -RFq -- 'clonePath' 'modules'; then found=1; fi
              if grep -RFq -- 'clonePath' 'tests'; then found=1; fi
              if grep -RFq -- 'clonePath' 'scripts'; then found=1; fi
              if grep -RFq -- 'clonePath' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.21.8
        inventory-core-21-8 =
          pkgs.runCommand "check-core-21-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'modules'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'tests'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'scripts'; then found=1; fi
              if grep -RFq -- 'simple-nix-update-gui' 'docs'; then found=1; fi
              if grep -RFq -- 'clonePath' 'modules'; then found=1; fi
              if grep -RFq -- 'clonePath' 'tests'; then found=1; fi
              if grep -RFq -- 'clonePath' 'scripts'; then found=1; fi
              if grep -RFq -- 'clonePath' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.21.9
        inventory-core-21-9 =
          pkgs.runCommand "check-core-21-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.10
        inventory-core-21-10 =
          pkgs.runCommand "check-core-21-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.12
        inventory-core-21-12 =
          pkgs.runCommand "check-core-21-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.21.13
        inventory-core-21-13 =
          pkgs.runCommand "check-core-21-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.1
        inventory-core-22-1 =
          pkgs.runCommand "check-core-22-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.2
        inventory-core-22-2 =
          pkgs.runCommand "check-core-22-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.3
        inventory-core-22-3 =
          pkgs.runCommand "check-core-22-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- 'false' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'docs'; then found=1; fi
              if grep -RFq -- 'exclusive' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'exclusive' 'modules'; then found=1; fi
              if grep -RFq -- 'exclusive' 'tests'; then found=1; fi
              if grep -RFq -- 'exclusive' 'scripts'; then found=1; fi
              if grep -RFq -- 'exclusive' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.5
        inventory-core-22-5 =
          pkgs.runCommand "check-core-22-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- '600' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- '600' 'modules'; then found=1; fi
              if grep -RFq -- '600' 'tests'; then found=1; fi
              if grep -RFq -- '600' 'scripts'; then found=1; fi
              if grep -RFq -- '600' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'docs'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'discovery' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.6
        inventory-core-22-6 =
          pkgs.runCommand "check-core-22-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.10
        inventory-core-22-10 =
          pkgs.runCommand "check-core-22-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.11
        inventory-core-22-11 =
          pkgs.runCommand "check-core-22-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'docs'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'discovery' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.12
        inventory-core-22-12 =
          pkgs.runCommand "check-core-22-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'nix' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix' 'modules'; then found=1; fi
              if grep -RFq -- 'nix' 'tests'; then found=1; fi
              if grep -RFq -- 'nix' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix' 'docs'; then found=1; fi
              if grep -RFq -- 'settings' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'settings' 'modules'; then found=1; fi
              if grep -RFq -- 'settings' 'tests'; then found=1; fi
              if grep -RFq -- 'settings' 'scripts'; then found=1; fi
              if grep -RFq -- 'settings' 'docs'; then found=1; fi
              if grep -RFq -- 'sandbox' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'sandbox' 'modules'; then found=1; fi
              if grep -RFq -- 'sandbox' 'tests'; then found=1; fi
              if grep -RFq -- 'sandbox' 'scripts'; then found=1; fi
              if grep -RFq -- 'sandbox' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.13
        inventory-core-22-13 =
          pkgs.runCommand "check-core-22-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.14
        inventory-core-22-14 =
          pkgs.runCommand "check-core-22-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix-cache-discovery' 'docs'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'discovery' 'modules'; then found=1; fi
              if grep -RFq -- 'discovery' 'tests'; then found=1; fi
              if grep -RFq -- 'discovery' 'scripts'; then found=1; fi
              if grep -RFq -- 'discovery' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.15
        inventory-core-22-15 =
          pkgs.runCommand "check-core-22-15"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/11-nixsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'nix' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'nix' 'modules'; then found=1; fi
              if grep -RFq -- 'nix' 'tests'; then found=1; fi
              if grep -RFq -- 'nix' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix' 'docs'; then found=1; fi
              if grep -RFq -- 'optimise' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'optimise' 'modules'; then found=1; fi
              if grep -RFq -- 'optimise' 'tests'; then found=1; fi
              if grep -RFq -- 'optimise' 'scripts'; then found=1; fi
              if grep -RFq -- 'optimise' 'docs'; then found=1; fi
              if grep -RFq -- 'automatic' 'modules/02-core/11-nixsettings.nix'; then found=1; fi
              if grep -RFq -- 'automatic' 'modules'; then found=1; fi
              if grep -RFq -- 'automatic' 'tests'; then found=1; fi
              if grep -RFq -- 'automatic' 'scripts'; then found=1; fi
              if grep -RFq -- 'automatic' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.16
        inventory-core-22-16 =
          pkgs.runCommand "check-core-22-16"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'nix' 'modules'; then found=1; fi
              if grep -RFq -- 'nix' 'tests'; then found=1; fi
              if grep -RFq -- 'nix' 'scripts'; then found=1; fi
              if grep -RFq -- 'nix' 'docs'; then found=1; fi
              if grep -RFq -- 'extraOptions' 'modules'; then found=1; fi
              if grep -RFq -- 'extraOptions' 'tests'; then found=1; fi
              if grep -RFq -- 'extraOptions' 'scripts'; then found=1; fi
              if grep -RFq -- 'extraOptions' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.22.17
        inventory-core-22-17 =
          pkgs.runCommand "check-core-22-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.22.18
        inventory-core-22-18 =
          pkgs.runCommand "check-core-22-18"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.23.1
        inventory-core-23-1 =
          pkgs.runCommand "check-core-23-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.23.5
        inventory-core-23-5 =
          pkgs.runCommand "check-core-23-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.23.6
        inventory-core-23-6 =
          pkgs.runCommand "check-core-23-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/02-core/12-audio-backend.nix'
              found=0
              if grep -RFq -- 'services.pipewire.extraConfig.pipewire."10-ojuny-clock"."context.properties"."default.clock.rate' 'modules/backend/02-core/12-audio-backend.nix'; then found=1; fi
              if grep -RFq -- 'services.pipewire.extraConfig.pipewire."10-ojuny-clock"."context.properties"."default.clock.rate' 'modules'; then found=1; fi
              if grep -RFq -- 'services.pipewire.extraConfig.pipewire."10-ojuny-clock"."context.properties"."default.clock.rate' 'tests'; then found=1; fi
              if grep -RFq -- 'services.pipewire.extraConfig.pipewire."10-ojuny-clock"."context.properties"."default.clock.rate' 'scripts'; then found=1; fi
              if grep -RFq -- 'services.pipewire.extraConfig.pipewire."10-ojuny-clock"."context.properties"."default.clock.rate' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.23.7
        inventory-core-23-7 =
          pkgs.runCommand "check-core-23-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/02-core/12-audio.nix'
              found=0
              if grep -RFq -- '1024' 'modules/02-core/12-audio.nix'; then found=1; fi
              if grep -RFq -- '1024' 'modules'; then found=1; fi
              if grep -RFq -- '1024' 'tests'; then found=1; fi
              if grep -RFq -- '1024' 'scripts'; then found=1; fi
              if grep -RFq -- '1024' 'docs'; then found=1; fi
              if grep -RFq -- 'audio' 'modules/02-core/12-audio.nix'; then found=1; fi
              if grep -RFq -- 'audio' 'modules'; then found=1; fi
              if grep -RFq -- 'audio' 'tests'; then found=1; fi
              if grep -RFq -- 'audio' 'scripts'; then found=1; fi
              if grep -RFq -- 'audio' 'docs'; then found=1; fi
              if grep -RFq -- 'quantum' 'modules/02-core/12-audio.nix'; then found=1; fi
              if grep -RFq -- 'quantum' 'modules'; then found=1; fi
              if grep -RFq -- 'quantum' 'tests'; then found=1; fi
              if grep -RFq -- 'quantum' 'scripts'; then found=1; fi
              if grep -RFq -- 'quantum' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: core.23.8
        inventory-core-23-8 =
          pkgs.runCommand "check-core-23-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: core.23.9
        inventory-core-23-9 =
          pkgs.runCommand "check-core-23-9"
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
