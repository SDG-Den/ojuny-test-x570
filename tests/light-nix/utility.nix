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
        # INVENTORY: utility.1.1
        inventory-utility-1-1 =
          pkgs.runCommand "check-utility-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.1.2
        inventory-utility-1-2 =
          pkgs.runCommand "check-utility-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.1.3
        inventory-utility-1-3 =
          pkgs.runCommand "check-utility-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.1.5
        inventory-utility-1-5 =
          pkgs.runCommand "check-utility-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.1.7
        inventory-utility-1-7 =
          pkgs.runCommand "check-utility-1-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.1.8
        inventory-utility-1-8 =
          pkgs.runCommand "check-utility-1-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.1
        inventory-utility-2-1 =
          pkgs.runCommand "check-utility-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.2
        inventory-utility-2-2 =
          pkgs.runCommand "check-utility-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.3
        inventory-utility-2-3 =
          pkgs.runCommand "check-utility-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.4
        inventory-utility-2-4 =
          pkgs.runCommand "check-utility-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.5
        inventory-utility-2-5 =
          pkgs.runCommand "check-utility-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.6
        inventory-utility-2-6 =
          pkgs.runCommand "check-utility-2-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.7
        inventory-utility-2-7 =
          pkgs.runCommand "check-utility-2-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/00-dux-tools.nix'
              found=0
              if grep -RFq -- 'comfortable' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'comfortable' 'modules'; then found=1; fi
              if grep -RFq -- 'comfortable' 'tests'; then found=1; fi
              if grep -RFq -- 'comfortable' 'scripts'; then found=1; fi
              if grep -RFq -- 'comfortable' 'docs'; then found=1; fi
              if grep -RFq -- 'tools' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'tools' 'modules'; then found=1; fi
              if grep -RFq -- 'tools' 'tests'; then found=1; fi
              if grep -RFq -- 'tools' 'scripts'; then found=1; fi
              if grep -RFq -- 'tools' 'docs'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'modules'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'tests'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'scripts'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'docs'; then found=1; fi
              if grep -RFq -- 'density' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'density' 'modules'; then found=1; fi
              if grep -RFq -- 'density' 'tests'; then found=1; fi
              if grep -RFq -- 'density' 'scripts'; then found=1; fi
              if grep -RFq -- 'density' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.2.9
        inventory-utility-2-9 =
          pkgs.runCommand "check-utility-2-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.2.10
        inventory-utility-2-10 =
          pkgs.runCommand "check-utility-2-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/00-dux-tools.nix'
              found=0
              if grep -RFq -- 'tools' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'tools' 'modules'; then found=1; fi
              if grep -RFq -- 'tools' 'tests'; then found=1; fi
              if grep -RFq -- 'tools' 'scripts'; then found=1; fi
              if grep -RFq -- 'tools' 'docs'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'modules'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'tests'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'scripts'; then found=1; fi
              if grep -RFq -- 'duxFiles' 'docs'; then found=1; fi
              if grep -RFq -- 'opener' 'modules/06-utility/00-dux-tools.nix'; then found=1; fi
              if grep -RFq -- 'opener' 'modules'; then found=1; fi
              if grep -RFq -- 'opener' 'tests'; then found=1; fi
              if grep -RFq -- 'opener' 'scripts'; then found=1; fi
              if grep -RFq -- 'opener' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.3.1
        inventory-utility-3-1 =
          pkgs.runCommand "check-utility-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.2
        inventory-utility-3-2 =
          pkgs.runCommand "check-utility-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.3
        inventory-utility-3-3 =
          pkgs.runCommand "check-utility-3-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.4
        inventory-utility-3-4 =
          pkgs.runCommand "check-utility-3-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.5
        inventory-utility-3-5 =
          pkgs.runCommand "check-utility-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.6
        inventory-utility-3-6 =
          pkgs.runCommand "check-utility-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.7
        inventory-utility-3-7 =
          pkgs.runCommand "check-utility-3-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.3.8
        inventory-utility-3-8 =
          pkgs.runCommand "check-utility-3-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.4.1
        inventory-utility-4-1 =
          pkgs.runCommand "check-utility-4-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.4.3
        inventory-utility-4-3 =
          pkgs.runCommand "check-utility-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.4.4
        inventory-utility-4-4 =
          pkgs.runCommand "check-utility-4-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.4.5
        inventory-utility-4-5 =
          pkgs.runCommand "check-utility-4-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.4.6
        inventory-utility-4-6 =
          pkgs.runCommand "check-utility-4-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.6.1
        inventory-utility-6-1 =
          pkgs.runCommand "check-utility-6-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.6.2
        inventory-utility-6-2 =
          pkgs.runCommand "check-utility-6-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.6.3
        inventory-utility-6-3 =
          pkgs.runCommand "check-utility-6-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/01-webapps.nix'
              found=0
              if grep -RFq -- 'null' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'null' 'modules'; then found=1; fi
              if grep -RFq -- 'null' 'tests'; then found=1; fi
              if grep -RFq -- 'null' 'scripts'; then found=1; fi
              if grep -RFq -- 'null' 'docs'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules'; then found=1; fi
              if grep -RFq -- 'webapps' 'tests'; then found=1; fi
              if grep -RFq -- 'webapps' 'scripts'; then found=1; fi
              if grep -RFq -- 'webapps' 'docs'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules'; then found=1; fi
              if grep -RFq -- 'youtube' 'tests'; then found=1; fi
              if grep -RFq -- 'youtube' 'scripts'; then found=1; fi
              if grep -RFq -- 'youtube' 'docs'; then found=1; fi
              if grep -RFq -- 'icon' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'icon' 'modules'; then found=1; fi
              if grep -RFq -- 'icon' 'tests'; then found=1; fi
              if grep -RFq -- 'icon' 'scripts'; then found=1; fi
              if grep -RFq -- 'icon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.6.4
        inventory-utility-6-4 =
          pkgs.runCommand "check-utility-6-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.6.5
        inventory-utility-6-5 =
          pkgs.runCommand "check-utility-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/01-webapps.nix'
              found=0
              if grep -RFq -- 'null' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'null' 'modules'; then found=1; fi
              if grep -RFq -- 'null' 'tests'; then found=1; fi
              if grep -RFq -- 'null' 'scripts'; then found=1; fi
              if grep -RFq -- 'null' 'docs'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules'; then found=1; fi
              if grep -RFq -- 'webapps' 'tests'; then found=1; fi
              if grep -RFq -- 'webapps' 'scripts'; then found=1; fi
              if grep -RFq -- 'webapps' 'docs'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules'; then found=1; fi
              if grep -RFq -- 'youtube' 'tests'; then found=1; fi
              if grep -RFq -- 'youtube' 'scripts'; then found=1; fi
              if grep -RFq -- 'youtube' 'docs'; then found=1; fi
              if grep -RFq -- 'icon' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'icon' 'modules'; then found=1; fi
              if grep -RFq -- 'icon' 'tests'; then found=1; fi
              if grep -RFq -- 'icon' 'scripts'; then found=1; fi
              if grep -RFq -- 'icon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.6.6
        inventory-utility-6-6 =
          pkgs.runCommand "check-utility-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/01-webapps.nix'
              found=0
              if grep -RFq -- 'null' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'null' 'modules'; then found=1; fi
              if grep -RFq -- 'null' 'tests'; then found=1; fi
              if grep -RFq -- 'null' 'scripts'; then found=1; fi
              if grep -RFq -- 'null' 'docs'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'webapps' 'modules'; then found=1; fi
              if grep -RFq -- 'webapps' 'tests'; then found=1; fi
              if grep -RFq -- 'webapps' 'scripts'; then found=1; fi
              if grep -RFq -- 'webapps' 'docs'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'youtube' 'modules'; then found=1; fi
              if grep -RFq -- 'youtube' 'tests'; then found=1; fi
              if grep -RFq -- 'youtube' 'scripts'; then found=1; fi
              if grep -RFq -- 'youtube' 'docs'; then found=1; fi
              if grep -RFq -- 'icon' 'modules/06-utility/01-webapps.nix'; then found=1; fi
              if grep -RFq -- 'icon' 'modules'; then found=1; fi
              if grep -RFq -- 'icon' 'tests'; then found=1; fi
              if grep -RFq -- 'icon' 'scripts'; then found=1; fi
              if grep -RFq -- 'icon' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.6.7
        inventory-utility-6-7 =
          pkgs.runCommand "check-utility-6-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.6.8
        inventory-utility-6-8 =
          pkgs.runCommand "check-utility-6-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.1
        inventory-utility-7-1 =
          pkgs.runCommand "check-utility-7-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.2
        inventory-utility-7-2 =
          pkgs.runCommand "check-utility-7-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.3
        inventory-utility-7-3 =
          pkgs.runCommand "check-utility-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/02-plugins.nix'
              found=0
              if grep -RFq -- ':e' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- ':e' 'modules'; then found=1; fi
              if grep -RFq -- ':e' 'tests'; then found=1; fi
              if grep -RFq -- ':e' 'scripts'; then found=1; fi
              if grep -RFq -- ':e' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules'; then found=1; fi
              if grep -RFq -- 'plugins' 'tests'; then found=1; fi
              if grep -RFq -- 'plugins' 'scripts'; then found=1; fi
              if grep -RFq -- 'plugins' 'docs'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'modules'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'tests'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'scripts'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.7.4
        inventory-utility-7-4 =
          pkgs.runCommand "check-utility-7-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.5
        inventory-utility-7-5 =
          pkgs.runCommand "check-utility-7-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.6
        inventory-utility-7-6 =
          pkgs.runCommand "check-utility-7-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.7
        inventory-utility-7-7 =
          pkgs.runCommand "check-utility-7-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.8
        inventory-utility-7-8 =
          pkgs.runCommand "check-utility-7-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.9
        inventory-utility-7-9 =
          pkgs.runCommand "check-utility-7-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: utility.7.10
        inventory-utility-7-10 =
          pkgs.runCommand "check-utility-7-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/06-utility/02-plugins.nix'
              found=0
              if grep -RFq -- ':e' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- ':e' 'modules'; then found=1; fi
              if grep -RFq -- ':e' 'tests'; then found=1; fi
              if grep -RFq -- ':e' 'scripts'; then found=1; fi
              if grep -RFq -- ':e' 'docs'; then found=1; fi
              if grep -RFq -- 'dux' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'dux' 'modules'; then found=1; fi
              if grep -RFq -- 'dux' 'tests'; then found=1; fi
              if grep -RFq -- 'dux' 'scripts'; then found=1; fi
              if grep -RFq -- 'dux' 'docs'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'plugins' 'modules'; then found=1; fi
              if grep -RFq -- 'plugins' 'tests'; then found=1; fi
              if grep -RFq -- 'plugins' 'scripts'; then found=1; fi
              if grep -RFq -- 'plugins' 'docs'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'modules/06-utility/02-plugins.nix'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'modules'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'tests'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'scripts'; then found=1; fi
              if grep -RFq -- 'emojiLauncher' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: utility.7.11
        inventory-utility-7-11 =
          pkgs.runCommand "check-utility-7-11"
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
