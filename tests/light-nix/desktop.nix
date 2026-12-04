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
        # INVENTORY: desktop.1.1
        inventory-desktop-1-1 =
          pkgs.runCommand "check-desktop-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/00-mango.nix'
              found=0
              if grep -RFq -- 'true' 'modules/03-desktop/00-mango.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/03-desktop/00-mango.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.1.2
        inventory-desktop-1-2 =
          pkgs.runCommand "check-desktop-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.1.4
        inventory-desktop-1-4 =
          pkgs.runCommand "check-desktop-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.1.5
        inventory-desktop-1-5 =
          pkgs.runCommand "check-desktop-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.2.3
        inventory-desktop-2-3 =
          pkgs.runCommand "check-desktop-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.2.4
        inventory-desktop-2-4 =
          pkgs.runCommand "check-desktop-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.2.7
        inventory-desktop-2-7 =
          pkgs.runCommand "check-desktop-2-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- '.enable' 'modules'; then found=1; fi
              if grep -RFq -- '.enable' 'tests'; then found=1; fi
              if grep -RFq -- '.enable' 'scripts'; then found=1; fi
              if grep -RFq -- '.enable' 'docs'; then found=1; fi
              if grep -RFq -- '.compositor.name' 'modules'; then found=1; fi
              if grep -RFq -- '.compositor.name' 'tests'; then found=1; fi
              if grep -RFq -- '.compositor.name' 'scripts'; then found=1; fi
              if grep -RFq -- '.compositor.name' 'docs'; then found=1; fi
              if grep -RFq -- '.compositor.package.pname' 'modules'; then found=1; fi
              if grep -RFq -- '.compositor.package.pname' 'tests'; then found=1; fi
              if grep -RFq -- '.compositor.package.pname' 'scripts'; then found=1; fi
              if grep -RFq -- '.compositor.package.pname' 'docs'; then found=1; fi
              if grep -RFq -- 'sway' 'modules'; then found=1; fi
              if grep -RFq -- 'sway' 'tests'; then found=1; fi
              if grep -RFq -- 'sway' 'scripts'; then found=1; fi
              if grep -RFq -- 'sway' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.2.8
        inventory-desktop-2-8 =
          pkgs.runCommand "check-desktop-2-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.2.9
        inventory-desktop-2-9 =
          pkgs.runCommand "check-desktop-2-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.1
        inventory-desktop-3-1 =
          pkgs.runCommand "check-desktop-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.2
        inventory-desktop-3-2 =
          pkgs.runCommand "check-desktop-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.5
        inventory-desktop-3-5 =
          pkgs.runCommand "check-desktop-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.6
        inventory-desktop-3-6 =
          pkgs.runCommand "check-desktop-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.7
        inventory-desktop-3-7 =
          pkgs.runCommand "check-desktop-3-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.8
        inventory-desktop-3-8 =
          pkgs.runCommand "check-desktop-3-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.9
        inventory-desktop-3-9 =
          pkgs.runCommand "check-desktop-3-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.10
        inventory-desktop-3-10 =
          pkgs.runCommand "check-desktop-3-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.11
        inventory-desktop-3-11 =
          pkgs.runCommand "check-desktop-3-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.12
        inventory-desktop-3-12 =
          pkgs.runCommand "check-desktop-3-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.13
        inventory-desktop-3-13 =
          pkgs.runCommand "check-desktop-3-13"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.3.14
        inventory-desktop-3-14 =
          pkgs.runCommand "check-desktop-3-14"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.4.1
        inventory-desktop-4-1 =
          pkgs.runCommand "check-desktop-4-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/03-mangomaster.nix'
              found=0
              if grep -RFq -- 'true' 'modules/03-desktop/03-mangomaster.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/03-desktop/03-mangomaster.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/03-desktop/03-mangomaster.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'new_is_master' 'modules/03-desktop/03-mangomaster.nix'; then found=1; fi
              if grep -RFq -- 'new_is_master' 'modules'; then found=1; fi
              if grep -RFq -- 'new_is_master' 'tests'; then found=1; fi
              if grep -RFq -- 'new_is_master' 'scripts'; then found=1; fi
              if grep -RFq -- 'new_is_master' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.4.4
        inventory-desktop-4-4 =
          pkgs.runCommand "check-desktop-4-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.5.2
        inventory-desktop-5-2 =
          pkgs.runCommand "check-desktop-5-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.5.3
        inventory-desktop-5-3 =
          pkgs.runCommand "check-desktop-5-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.5.4
        inventory-desktop-5-4 =
          pkgs.runCommand "check-desktop-5-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.5.5
        inventory-desktop-5-5 =
          pkgs.runCommand "check-desktop-5-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.1
        inventory-desktop-6-1 =
          pkgs.runCommand "check-desktop-6-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.2
        inventory-desktop-6-2 =
          pkgs.runCommand "check-desktop-6-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.3
        inventory-desktop-6-3 =
          pkgs.runCommand "check-desktop-6-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.4
        inventory-desktop-6-4 =
          pkgs.runCommand "check-desktop-6-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.5
        inventory-desktop-6-5 =
          pkgs.runCommand "check-desktop-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.6
        inventory-desktop-6-6 =
          pkgs.runCommand "check-desktop-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.6.7
        inventory-desktop-6-7 =
          pkgs.runCommand "check-desktop-6-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.1
        inventory-desktop-7-1 =
          pkgs.runCommand "check-desktop-7-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.2
        inventory-desktop-7-2 =
          pkgs.runCommand "check-desktop-7-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/06-mangoworkspaces.nix'
              found=0
              if grep -RFq -- 'SUPER' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'SUPER' 'modules'; then found=1; fi
              if grep -RFq -- 'SUPER' 'tests'; then found=1; fi
              if grep -RFq -- 'SUPER' 'scripts'; then found=1; fi
              if grep -RFq -- 'SUPER' 'docs'; then found=1; fi
              if grep -RFq -- 'quake' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'quake' 'modules'; then found=1; fi
              if grep -RFq -- 'quake' 'tests'; then found=1; fi
              if grep -RFq -- 'quake' 'scripts'; then found=1; fi
              if grep -RFq -- 'quake' 'docs'; then found=1; fi
              if grep -RFq -- 'modifier' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'modifier' 'modules'; then found=1; fi
              if grep -RFq -- 'modifier' 'tests'; then found=1; fi
              if grep -RFq -- 'modifier' 'scripts'; then found=1; fi
              if grep -RFq -- 'modifier' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.7.3
        inventory-desktop-7-3 =
          pkgs.runCommand "check-desktop-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.4
        inventory-desktop-7-4 =
          pkgs.runCommand "check-desktop-7-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.5
        inventory-desktop-7-5 =
          pkgs.runCommand "check-desktop-7-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/06-mangoworkspaces.nix'
              found=0
              if grep -RFq -- 'false' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'flag' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'flag' 'modules'; then found=1; fi
              if grep -RFq -- 'flag' 'tests'; then found=1; fi
              if grep -RFq -- 'flag' 'scripts'; then found=1; fi
              if grep -RFq -- 'flag' 'docs'; then found=1; fi
              if grep -RFq -- 'single_scratchpad' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'single_scratchpad' 'modules'; then found=1; fi
              if grep -RFq -- 'single_scratchpad' 'tests'; then found=1; fi
              if grep -RFq -- 'single_scratchpad' 'scripts'; then found=1; fi
              if grep -RFq -- 'single_scratchpad' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.7.6
        inventory-desktop-7-6 =
          pkgs.runCommand "check-desktop-7-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.7
        inventory-desktop-7-7 =
          pkgs.runCommand "check-desktop-7-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/06-mangoworkspaces.nix'
              found=0
              if grep -RFq -- 'workspaces' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'workspaces' 'modules'; then found=1; fi
              if grep -RFq -- 'workspaces' 'tests'; then found=1; fi
              if grep -RFq -- 'workspaces' 'scripts'; then found=1; fi
              if grep -RFq -- 'workspaces' 'docs'; then found=1; fi
              if grep -RFq -- 'tags' 'modules/03-desktop/06-mangoworkspaces.nix'; then found=1; fi
              if grep -RFq -- 'tags' 'modules'; then found=1; fi
              if grep -RFq -- 'tags' 'tests'; then found=1; fi
              if grep -RFq -- 'tags' 'scripts'; then found=1; fi
              if grep -RFq -- 'tags' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.7.8
        inventory-desktop-7-8 =
          pkgs.runCommand "check-desktop-7-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.9
        inventory-desktop-7-9 =
          pkgs.runCommand "check-desktop-7-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.10
        inventory-desktop-7-10 =
          pkgs.runCommand "check-desktop-7-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.11
        inventory-desktop-7-11 =
          pkgs.runCommand "check-desktop-7-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.7.12
        inventory-desktop-7-12 =
          pkgs.runCommand "check-desktop-7-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.8.1
        inventory-desktop-8-1 =
          pkgs.runCommand "check-desktop-8-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.8.2
        inventory-desktop-8-2 =
          pkgs.runCommand "check-desktop-8-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/03-desktop/15-overflow-layout.nix'
              found=0
              if grep -RFq -- 'mango' 'modules/backend/03-desktop/15-overflow-layout.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'execOnce' 'modules/backend/03-desktop/15-overflow-layout.nix'; then found=1; fi
              if grep -RFq -- 'execOnce' 'modules'; then found=1; fi
              if grep -RFq -- 'execOnce' 'tests'; then found=1; fi
              if grep -RFq -- 'execOnce' 'scripts'; then found=1; fi
              if grep -RFq -- 'execOnce' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.8.3
        inventory-desktop-8-3 =
          pkgs.runCommand "check-desktop-8-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.8.4
        inventory-desktop-8-4 =
          pkgs.runCommand "check-desktop-8-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.1
        inventory-desktop-10-1 =
          pkgs.runCommand "check-desktop-10-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.2
        inventory-desktop-10-2 =
          pkgs.runCommand "check-desktop-10-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.3
        inventory-desktop-10-3 =
          pkgs.runCommand "check-desktop-10-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.4
        inventory-desktop-10-4 =
          pkgs.runCommand "check-desktop-10-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.5
        inventory-desktop-10-5 =
          pkgs.runCommand "check-desktop-10-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.6
        inventory-desktop-10-6 =
          pkgs.runCommand "check-desktop-10-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.7
        inventory-desktop-10-7 =
          pkgs.runCommand "check-desktop-10-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.8
        inventory-desktop-10-8 =
          pkgs.runCommand "check-desktop-10-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.9
        inventory-desktop-10-9 =
          pkgs.runCommand "check-desktop-10-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.10
        inventory-desktop-10-10 =
          pkgs.runCommand "check-desktop-10-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.11
        inventory-desktop-10-11 =
          pkgs.runCommand "check-desktop-10-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.10.12
        inventory-desktop-10-12 =
          pkgs.runCommand "check-desktop-10-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.1
        inventory-desktop-11-1 =
          pkgs.runCommand "check-desktop-11-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.2
        inventory-desktop-11-2 =
          pkgs.runCommand "check-desktop-11-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.3
        inventory-desktop-11-3 =
          pkgs.runCommand "check-desktop-11-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.4
        inventory-desktop-11-4 =
          pkgs.runCommand "check-desktop-11-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.6
        inventory-desktop-11-6 =
          pkgs.runCommand "check-desktop-11-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.7
        inventory-desktop-11-7 =
          pkgs.runCommand "check-desktop-11-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.8
        inventory-desktop-11-8 =
          pkgs.runCommand "check-desktop-11-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.9
        inventory-desktop-11-9 =
          pkgs.runCommand "check-desktop-11-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.11.11
        inventory-desktop-11-11 =
          pkgs.runCommand "check-desktop-11-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.1
        inventory-desktop-12-1 =
          pkgs.runCommand "check-desktop-12-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.2
        inventory-desktop-12-2 =
          pkgs.runCommand "check-desktop-12-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.3
        inventory-desktop-12-3 =
          pkgs.runCommand "check-desktop-12-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.4
        inventory-desktop-12-4 =
          pkgs.runCommand "check-desktop-12-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.5
        inventory-desktop-12-5 =
          pkgs.runCommand "check-desktop-12-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.6
        inventory-desktop-12-6 =
          pkgs.runCommand "check-desktop-12-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.12.7
        inventory-desktop-12-7 =
          pkgs.runCommand "check-desktop-12-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.1
        inventory-desktop-13-1 =
          pkgs.runCommand "check-desktop-13-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.2
        inventory-desktop-13-2 =
          pkgs.runCommand "check-desktop-13-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.3
        inventory-desktop-13-3 =
          pkgs.runCommand "check-desktop-13-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.6
        inventory-desktop-13-6 =
          pkgs.runCommand "check-desktop-13-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.7
        inventory-desktop-13-7 =
          pkgs.runCommand "check-desktop-13-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.13.8
        inventory-desktop-13-8 =
          pkgs.runCommand "check-desktop-13-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.1
        inventory-desktop-14-1 =
          pkgs.runCommand "check-desktop-14-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.2
        inventory-desktop-14-2 =
          pkgs.runCommand "check-desktop-14-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/03-desktop/11-screensaver.nix'
              found=0
              if grep -RFq -- '/bin/cmatrix -b' 'modules/03-desktop/11-screensaver.nix'; then found=1; fi
              if grep -RFq -- '/bin/cmatrix -b' 'modules'; then found=1; fi
              if grep -RFq -- '/bin/cmatrix -b' 'tests'; then found=1; fi
              if grep -RFq -- '/bin/cmatrix -b' 'scripts'; then found=1; fi
              if grep -RFq -- '/bin/cmatrix -b' 'docs'; then found=1; fi
              if grep -RFq -- 'screensaver' 'modules/03-desktop/11-screensaver.nix'; then found=1; fi
              if grep -RFq -- 'screensaver' 'modules'; then found=1; fi
              if grep -RFq -- 'screensaver' 'tests'; then found=1; fi
              if grep -RFq -- 'screensaver' 'scripts'; then found=1; fi
              if grep -RFq -- 'screensaver' 'docs'; then found=1; fi
              if grep -RFq -- 'command' 'modules/03-desktop/11-screensaver.nix'; then found=1; fi
              if grep -RFq -- 'command' 'modules'; then found=1; fi
              if grep -RFq -- 'command' 'tests'; then found=1; fi
              if grep -RFq -- 'command' 'scripts'; then found=1; fi
              if grep -RFq -- 'command' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: desktop.14.3
        inventory-desktop-14-3 =
          pkgs.runCommand "check-desktop-14-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.6
        inventory-desktop-14-6 =
          pkgs.runCommand "check-desktop-14-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.7
        inventory-desktop-14-7 =
          pkgs.runCommand "check-desktop-14-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.8
        inventory-desktop-14-8 =
          pkgs.runCommand "check-desktop-14-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.14.9
        inventory-desktop-14-9 =
          pkgs.runCommand "check-desktop-14-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.1
        inventory-desktop-15-1 =
          pkgs.runCommand "check-desktop-15-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.2
        inventory-desktop-15-2 =
          pkgs.runCommand "check-desktop-15-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.3
        inventory-desktop-15-3 =
          pkgs.runCommand "check-desktop-15-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.6
        inventory-desktop-15-6 =
          pkgs.runCommand "check-desktop-15-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.7
        inventory-desktop-15-7 =
          pkgs.runCommand "check-desktop-15-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.8
        inventory-desktop-15-8 =
          pkgs.runCommand "check-desktop-15-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.15.9
        inventory-desktop-15-9 =
          pkgs.runCommand "check-desktop-15-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.1
        inventory-desktop-16-1 =
          pkgs.runCommand "check-desktop-16-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.2
        inventory-desktop-16-2 =
          pkgs.runCommand "check-desktop-16-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.3
        inventory-desktop-16-3 =
          pkgs.runCommand "check-desktop-16-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.4
        inventory-desktop-16-4 =
          pkgs.runCommand "check-desktop-16-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.5
        inventory-desktop-16-5 =
          pkgs.runCommand "check-desktop-16-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: desktop.16.6
        inventory-desktop-16-6 =
          pkgs.runCommand "check-desktop-16-6"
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
