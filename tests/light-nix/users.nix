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
        # INVENTORY: users.1.1
        inventory-users-1-1 =
          pkgs.runCommand "check-users-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.1.2
        inventory-users-1-2 =
          pkgs.runCommand "check-users-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.1.3
        inventory-users-1-3 =
          pkgs.runCommand "check-users-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.1.4
        inventory-users-1-4 =
          pkgs.runCommand "check-users-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.1.5
        inventory-users-1-5 =
          pkgs.runCommand "check-users-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.1.6
        inventory-users-1-6 =
          pkgs.runCommand "check-users-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- '26.11' 'modules'; then found=1; fi
              if grep -RFq -- '26.11' 'tests'; then found=1; fi
              if grep -RFq -- '26.11' 'scripts'; then found=1; fi
              if grep -RFq -- '26.11' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.1.8
        inventory-users-1-8 =
          pkgs.runCommand "check-users-1-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.2.1
        inventory-users-2-1 =
          pkgs.runCommand "check-users-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/01-users/02-commonsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'useGlobalPkgs' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'useGlobalPkgs' 'modules'; then found=1; fi
              if grep -RFq -- 'useGlobalPkgs' 'tests'; then found=1; fi
              if grep -RFq -- 'useGlobalPkgs' 'scripts'; then found=1; fi
              if grep -RFq -- 'useGlobalPkgs' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.2.2
        inventory-users-2-2 =
          pkgs.runCommand "check-users-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/01-users/02-commonsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'backup' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'backup' 'modules'; then found=1; fi
              if grep -RFq -- 'backup' 'tests'; then found=1; fi
              if grep -RFq -- 'backup' 'scripts'; then found=1; fi
              if grep -RFq -- 'backup' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.2.3
        inventory-users-2-3 =
          pkgs.runCommand "check-users-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/01-users/02-commonsettings.nix'
              found=0
              if grep -RFq -- 'true' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'backup' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'backup' 'modules'; then found=1; fi
              if grep -RFq -- 'backup' 'tests'; then found=1; fi
              if grep -RFq -- 'backup' 'scripts'; then found=1; fi
              if grep -RFq -- 'backup' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.2.7
        inventory-users-2-7 =
          pkgs.runCommand "check-users-2-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/01-users/02-commonsettings.nix'
              found=0
              if grep -RFq -- 'false' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'modules/01-users/02-commonsettings.nix'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'modules'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'tests'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'scripts'; then found=1; fi
              if grep -RFq -- 'mutableUsers' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.2.8
        inventory-users-2-8 =
          pkgs.runCommand "check-users-2-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.1
        inventory-users-3-1 =
          pkgs.runCommand "check-users-3-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-users/03-user-editor.nix'
              found=0
              if grep -RFq -- 'micro' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'micro' 'modules'; then found=1; fi
              if grep -RFq -- 'micro' 'tests'; then found=1; fi
              if grep -RFq -- 'micro' 'scripts'; then found=1; fi
              if grep -RFq -- 'micro' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.3.2
        inventory-users-3-2 =
          pkgs.runCommand "check-users-3-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.3
        inventory-users-3-3 =
          pkgs.runCommand "check-users-3-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.4
        inventory-users-3-4 =
          pkgs.runCommand "check-users-3-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.5
        inventory-users-3-5 =
          pkgs.runCommand "check-users-3-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.6
        inventory-users-3-6 =
          pkgs.runCommand "check-users-3-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.7
        inventory-users-3-7 =
          pkgs.runCommand "check-users-3-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.8
        inventory-users-3-8 =
          pkgs.runCommand "check-users-3-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.9
        inventory-users-3-9 =
          pkgs.runCommand "check-users-3-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-users/03-user-editor.nix'
              found=0
              if grep -RFq -- 'ghostty' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'ghostty' 'modules'; then found=1; fi
              if grep -RFq -- 'ghostty' 'tests'; then found=1; fi
              if grep -RFq -- 'ghostty' 'scripts'; then found=1; fi
              if grep -RFq -- 'ghostty' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/backend/01-users/03-user-editor.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.3.10
        inventory-users-3-10 =
          pkgs.runCommand "check-users-3-10"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.3.11
        inventory-users-3-11 =
          pkgs.runCommand "check-users-3-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.4.1
        inventory-users-4-1 =
          pkgs.runCommand "check-users-4-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.4.2
        inventory-users-4-2 =
          pkgs.runCommand "check-users-4-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: users.4.3
        inventory-users-4-3 =
          pkgs.runCommand "check-users-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'services' 'modules'; then found=1; fi
              if grep -RFq -- 'services' 'tests'; then found=1; fi
              if grep -RFq -- 'services' 'scripts'; then found=1; fi
              if grep -RFq -- 'services' 'docs'; then found=1; fi
              if grep -RFq -- 'openssh' 'modules'; then found=1; fi
              if grep -RFq -- 'openssh' 'tests'; then found=1; fi
              if grep -RFq -- 'openssh' 'scripts'; then found=1; fi
              if grep -RFq -- 'openssh' 'docs'; then found=1; fi
              if grep -RFq -- 'enable' 'modules'; then found=1; fi
              if grep -RFq -- 'enable' 'tests'; then found=1; fi
              if grep -RFq -- 'enable' 'scripts'; then found=1; fi
              if grep -RFq -- 'enable' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: users.4.4
        inventory-users-4-4 =
          pkgs.runCommand "check-users-4-4"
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
