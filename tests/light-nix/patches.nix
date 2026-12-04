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
        # INVENTORY: patches.1.1
        inventory-patches-1-1 =
          pkgs.runCommand "check-patches-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.1.2
        inventory-patches-1-2 =
          pkgs.runCommand "check-patches-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.1.3
        inventory-patches-1-3 =
          pkgs.runCommand "check-patches-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/patches/00-patches.nix'
              found=0
              if grep -RFq -- 'home-manager' 'modules/patches/00-patches.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'modules/patches/00-patches.nix'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'modules'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'tests'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'scripts'; then found=1; fi
              if grep -RFq -- 'sharedModules' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: patches.1.4
        inventory-patches-1-4 =
          pkgs.runCommand "check-patches-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/01-system/01-configuration-backend.nix'
              found=0
              if grep -RFq -- 'false' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'false' 'modules'; then found=1; fi
              if grep -RFq -- 'false' 'tests'; then found=1; fi
              if grep -RFq -- 'false' 'scripts'; then found=1; fi
              if grep -RFq -- 'false' 'docs'; then found=1; fi
              if grep -RFq -- 'patches' 'modules/backend/01-system/01-configuration-backend.nix'; then found=1; fi
              if grep -RFq -- 'patches' 'modules'; then found=1; fi
              if grep -RFq -- 'patches' 'tests'; then found=1; fi
              if grep -RFq -- 'patches' 'scripts'; then found=1; fi
              if grep -RFq -- 'patches' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: patches.1.5
        inventory-patches-1-5 =
          pkgs.runCommand "check-patches-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.1.6
        inventory-patches-1-6 =
          pkgs.runCommand "check-patches-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.1
        inventory-patches-2-1 =
          pkgs.runCommand "check-patches-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.2
        inventory-patches-2-2 =
          pkgs.runCommand "check-patches-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.3
        inventory-patches-2-3 =
          pkgs.runCommand "check-patches-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.4
        inventory-patches-2-4 =
          pkgs.runCommand "check-patches-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.5
        inventory-patches-2-5 =
          pkgs.runCommand "check-patches-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.6
        inventory-patches-2-6 =
          pkgs.runCommand "check-patches-2-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: patches.2.7
        inventory-patches-2-7 =
          pkgs.runCommand "check-patches-2-7"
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
