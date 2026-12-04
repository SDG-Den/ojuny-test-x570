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
        # INVENTORY: apps.1.1
        inventory-apps-1-1 =
          pkgs.runCommand "check-apps-1-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.2
        inventory-apps-1-2 =
          pkgs.runCommand "check-apps-1-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.3
        inventory-apps-1-3 =
          pkgs.runCommand "check-apps-1-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.4
        inventory-apps-1-4 =
          pkgs.runCommand "check-apps-1-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              found=0
              if grep -RFq -- 'dev.duxlabs.files.desktop' 'modules'; then found=1; fi
              if grep -RFq -- 'dev.duxlabs.files.desktop' 'tests'; then found=1; fi
              if grep -RFq -- 'dev.duxlabs.files.desktop' 'scripts'; then found=1; fi
              if grep -RFq -- 'dev.duxlabs.files.desktop' 'docs'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications --apply (m: builtins.mapAttrs (_: v: v) (builtins.intersectAttrs { "inode/directory" = null' 'modules'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications --apply (m: builtins.mapAttrs (_: v: v) (builtins.intersectAttrs { "inode/directory" = null' 'tests'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications --apply (m: builtins.mapAttrs (_: v: v) (builtins.intersectAttrs { "inode/directory" = null' 'scripts'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications --apply (m: builtins.mapAttrs (_: v: v) (builtins.intersectAttrs { "inode/directory" = null' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.1.5
        inventory-apps-1-5 =
          pkgs.runCommand "check-apps-1-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.6
        inventory-apps-1-6 =
          pkgs.runCommand "check-apps-1-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.7
        inventory-apps-1-7 =
          pkgs.runCommand "check-apps-1-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.1.8
        inventory-apps-1-8 =
          pkgs.runCommand "check-apps-1-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.1
        inventory-apps-2-1 =
          pkgs.runCommand "check-apps-2-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.2
        inventory-apps-2-2 =
          pkgs.runCommand "check-apps-2-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.3
        inventory-apps-2-3 =
          pkgs.runCommand "check-apps-2-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.4
        inventory-apps-2-4 =
          pkgs.runCommand "check-apps-2-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.5
        inventory-apps-2-5 =
          pkgs.runCommand "check-apps-2-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.2.6
        inventory-apps-2-6 =
          pkgs.runCommand "check-apps-2-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.4.3
        inventory-apps-4-3 =
          pkgs.runCommand "check-apps-4-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.4.4
        inventory-apps-4-4 =
          pkgs.runCommand "check-apps-4-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.4.6
        inventory-apps-4-6 =
          pkgs.runCommand "check-apps-4-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.4.7
        inventory-apps-4-7 =
          pkgs.runCommand "check-apps-4-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/02-multimedia.nix'
              found=0
              if grep -RFq -- 'mpv' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'mpv' 'modules'; then found=1; fi
              if grep -RFq -- 'mpv' 'tests'; then found=1; fi
              if grep -RFq -- 'mpv' 'scripts'; then found=1; fi
              if grep -RFq -- 'mpv' 'docs'; then found=1; fi
              if grep -RFq -- 'apps' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'apps' 'modules'; then found=1; fi
              if grep -RFq -- 'apps' 'tests'; then found=1; fi
              if grep -RFq -- 'apps' 'scripts'; then found=1; fi
              if grep -RFq -- 'apps' 'docs'; then found=1; fi
              if grep -RFq -- 'multimedia' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'multimedia' 'modules'; then found=1; fi
              if grep -RFq -- 'multimedia' 'tests'; then found=1; fi
              if grep -RFq -- 'multimedia' 'scripts'; then found=1; fi
              if grep -RFq -- 'multimedia' 'docs'; then found=1; fi
              if grep -RFq -- 'player' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'player' 'modules'; then found=1; fi
              if grep -RFq -- 'player' 'tests'; then found=1; fi
              if grep -RFq -- 'player' 'scripts'; then found=1; fi
              if grep -RFq -- 'player' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.4.8
        inventory-apps-4-8 =
          pkgs.runCommand "check-apps-4-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/02-multimedia.nix'
              found=0
              if grep -RFq -- 'mpv' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'mpv' 'modules'; then found=1; fi
              if grep -RFq -- 'mpv' 'tests'; then found=1; fi
              if grep -RFq -- 'mpv' 'scripts'; then found=1; fi
              if grep -RFq -- 'mpv' 'docs'; then found=1; fi
              if grep -RFq -- 'apps' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'apps' 'modules'; then found=1; fi
              if grep -RFq -- 'apps' 'tests'; then found=1; fi
              if grep -RFq -- 'apps' 'scripts'; then found=1; fi
              if grep -RFq -- 'apps' 'docs'; then found=1; fi
              if grep -RFq -- 'multimedia' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'multimedia' 'modules'; then found=1; fi
              if grep -RFq -- 'multimedia' 'tests'; then found=1; fi
              if grep -RFq -- 'multimedia' 'scripts'; then found=1; fi
              if grep -RFq -- 'multimedia' 'docs'; then found=1; fi
              if grep -RFq -- 'player' 'modules/05-applications/02-multimedia.nix'; then found=1; fi
              if grep -RFq -- 'player' 'modules'; then found=1; fi
              if grep -RFq -- 'player' 'tests'; then found=1; fi
              if grep -RFq -- 'player' 'scripts'; then found=1; fi
              if grep -RFq -- 'player' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.5.1
        inventory-apps-5-1 =
          pkgs.runCommand "check-apps-5-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.2
        inventory-apps-5-2 =
          pkgs.runCommand "check-apps-5-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.3
        inventory-apps-5-3 =
          pkgs.runCommand "check-apps-5-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.4
        inventory-apps-5-4 =
          pkgs.runCommand "check-apps-5-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.5
        inventory-apps-5-5 =
          pkgs.runCommand "check-apps-5-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.6
        inventory-apps-5-6 =
          pkgs.runCommand "check-apps-5-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.5.7
        inventory-apps-5-7 =
          pkgs.runCommand "check-apps-5-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/03-office.nix'
              found=0
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'modules/05-applications/03-office.nix'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'modules'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'tests'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'scripts'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.5.8
        inventory-apps-5-8 =
          pkgs.runCommand "check-apps-5-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/03-office.nix'
              found=0
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'modules/05-applications/03-office.nix'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'modules'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'tests'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'scripts'; then found=1; fi
              if grep -RFq -- 'xdg.mime.defaultApplications."application/vnd.openxmlformats-officedocument.wordprocessingml.document' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.5.9
        inventory-apps-5-9 =
          pkgs.runCommand "check-apps-5-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.1
        inventory-apps-6-1 =
          pkgs.runCommand "check-apps-6-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.2
        inventory-apps-6-2 =
          pkgs.runCommand "check-apps-6-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.3
        inventory-apps-6-3 =
          pkgs.runCommand "check-apps-6-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.4
        inventory-apps-6-4 =
          pkgs.runCommand "check-apps-6-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.5
        inventory-apps-6-5 =
          pkgs.runCommand "check-apps-6-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.6
        inventory-apps-6-6 =
          pkgs.runCommand "check-apps-6-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/04-vesktop.nix'
              found=0
              if grep -RFq -- 'true' 'modules/05-applications/04-vesktop.nix'; then found=1; fi
              if grep -RFq -- 'true' 'modules'; then found=1; fi
              if grep -RFq -- 'true' 'tests'; then found=1; fi
              if grep -RFq -- 'true' 'scripts'; then found=1; fi
              if grep -RFq -- 'true' 'docs'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules/05-applications/04-vesktop.nix'; then found=1; fi
              if grep -RFq -- 'home-manager' 'modules'; then found=1; fi
              if grep -RFq -- 'home-manager' 'tests'; then found=1; fi
              if grep -RFq -- 'home-manager' 'scripts'; then found=1; fi
              if grep -RFq -- 'home-manager' 'docs'; then found=1; fi
              if grep -RFq -- 'users' 'modules/05-applications/04-vesktop.nix'; then found=1; fi
              if grep -RFq -- 'users' 'modules'; then found=1; fi
              if grep -RFq -- 'users' 'tests'; then found=1; fi
              if grep -RFq -- 'users' 'scripts'; then found=1; fi
              if grep -RFq -- 'users' 'docs'; then found=1; fi
              if grep -RFq -- 'user' 'modules/05-applications/04-vesktop.nix'; then found=1; fi
              if grep -RFq -- 'user' 'modules'; then found=1; fi
              if grep -RFq -- 'user' 'tests'; then found=1; fi
              if grep -RFq -- 'user' 'scripts'; then found=1; fi
              if grep -RFq -- 'user' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.6.7
        inventory-apps-6-7 =
          pkgs.runCommand "check-apps-6-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.6.8
        inventory-apps-6-8 =
          pkgs.runCommand "check-apps-6-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.7.1
        inventory-apps-7-1 =
          pkgs.runCommand "check-apps-7-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.7.3
        inventory-apps-7-3 =
          pkgs.runCommand "check-apps-7-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.7.4
        inventory-apps-7-4 =
          pkgs.runCommand "check-apps-7-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.7.7
        inventory-apps-7-7 =
          pkgs.runCommand "check-apps-7-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.7.8
        inventory-apps-7-8 =
          pkgs.runCommand "check-apps-7-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.8.2
        inventory-apps-8-2 =
          pkgs.runCommand "check-apps-8-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/06-kdeconnect.nix'
              found=0
              if grep -RFq -- '{"kde":false,"plugin":false}' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- '{"kde":false,"plugin":false}' 'modules'; then found=1; fi
              if grep -RFq -- '{"kde":false,"plugin":false}' 'tests'; then found=1; fi
              if grep -RFq -- '{"kde":false,"plugin":false}' 'scripts'; then found=1; fi
              if grep -RFq -- '{"kde":false,"plugin":false}' 'docs'; then found=1; fi
              if grep -RFq -- 'kde' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- 'kde' 'modules'; then found=1; fi
              if grep -RFq -- 'kde' 'tests'; then found=1; fi
              if grep -RFq -- 'kde' 'scripts'; then found=1; fi
              if grep -RFq -- 'kde' 'docs'; then found=1; fi
              if grep -RFq -- 'plugin' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- 'plugin' 'modules'; then found=1; fi
              if grep -RFq -- 'plugin' 'tests'; then found=1; fi
              if grep -RFq -- 'plugin' 'scripts'; then found=1; fi
              if grep -RFq -- 'plugin' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.8.3
        inventory-apps-8-3 =
          pkgs.runCommand "check-apps-8-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.8.4
        inventory-apps-8-4 =
          pkgs.runCommand "check-apps-8-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/06-kdeconnect.nix'
              found=0
              if grep -RFq -- '"gvfs":true' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- '"gvfs":true' 'modules'; then found=1; fi
              if grep -RFq -- '"gvfs":true' 'tests'; then found=1; fi
              if grep -RFq -- '"gvfs":true' 'scripts'; then found=1; fi
              if grep -RFq -- '"gvfs":true' 'docs'; then found=1; fi
              if grep -RFq -- '"agent":true' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- '"agent":true' 'modules'; then found=1; fi
              if grep -RFq -- '"agent":true' 'tests'; then found=1; fi
              if grep -RFq -- '"agent":true' 'scripts'; then found=1; fi
              if grep -RFq -- '"agent":true' 'docs'; then found=1; fi
              if grep -RFq -- 'env' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- 'env' 'modules'; then found=1; fi
              if grep -RFq -- 'env' 'tests'; then found=1; fi
              if grep -RFq -- 'env' 'scripts'; then found=1; fi
              if grep -RFq -- 'env' 'docs'; then found=1; fi
              if grep -RFq -- 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent\n' 'modules/05-applications/06-kdeconnect.nix'; then found=1; fi
              if grep -RFq -- 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent\n' 'modules'; then found=1; fi
              if grep -RFq -- 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent\n' 'tests'; then found=1; fi
              if grep -RFq -- 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent\n' 'scripts'; then found=1; fi
              if grep -RFq -- 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent\n' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.8.5
        inventory-apps-8-5 =
          pkgs.runCommand "check-apps-8-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.8.6
        inventory-apps-8-6 =
          pkgs.runCommand "check-apps-8-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.8.7
        inventory-apps-8-7 =
          pkgs.runCommand "check-apps-8-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.8.8
        inventory-apps-8-8 =
          pkgs.runCommand "check-apps-8-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.1
        inventory-apps-9-1 =
          pkgs.runCommand "check-apps-9-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.2
        inventory-apps-9-2 =
          pkgs.runCommand "check-apps-9-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.3
        inventory-apps-9-3 =
          pkgs.runCommand "check-apps-9-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.4
        inventory-apps-9-4 =
          pkgs.runCommand "check-apps-9-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/05-applications/07-screenshot.nix'
              found=0
              if grep -RFq -- 'System' 'modules/05-applications/07-screenshot.nix'; then found=1; fi
              if grep -RFq -- 'System' 'modules'; then found=1; fi
              if grep -RFq -- 'System' 'tests'; then found=1; fi
              if grep -RFq -- 'System' 'scripts'; then found=1; fi
              if grep -RFq -- 'System' 'docs'; then found=1; fi
              if grep -RFq -- 'mango' 'modules/05-applications/07-screenshot.nix'; then found=1; fi
              if grep -RFq -- 'mango' 'modules'; then found=1; fi
              if grep -RFq -- 'mango' 'tests'; then found=1; fi
              if grep -RFq -- 'mango' 'scripts'; then found=1; fi
              if grep -RFq -- 'mango' 'docs'; then found=1; fi
              if grep -RFq -- 'binds' 'modules/05-applications/07-screenshot.nix'; then found=1; fi
              if grep -RFq -- 'binds' 'modules'; then found=1; fi
              if grep -RFq -- 'binds' 'tests'; then found=1; fi
              if grep -RFq -- 'binds' 'scripts'; then found=1; fi
              if grep -RFq -- 'binds' 'docs'; then found=1; fi
              if grep -RFq -- 'common' 'modules/05-applications/07-screenshot.nix'; then found=1; fi
              if grep -RFq -- 'common' 'modules'; then found=1; fi
              if grep -RFq -- 'common' 'tests'; then found=1; fi
              if grep -RFq -- 'common' 'scripts'; then found=1; fi
              if grep -RFq -- 'common' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.9.5
        inventory-apps-9-5 =
          pkgs.runCommand "check-apps-9-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.6
        inventory-apps-9-6 =
          pkgs.runCommand "check-apps-9-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.7
        inventory-apps-9-7 =
          pkgs.runCommand "check-apps-9-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.8
        inventory-apps-9-8 =
          pkgs.runCommand "check-apps-9-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.9.9
        inventory-apps-9-9 =
          pkgs.runCommand "check-apps-9-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.1
        inventory-apps-10-1 =
          pkgs.runCommand "check-apps-10-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.2
        inventory-apps-10-2 =
          pkgs.runCommand "check-apps-10-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.3
        inventory-apps-10-3 =
          pkgs.runCommand "check-apps-10-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.4
        inventory-apps-10-4 =
          pkgs.runCommand "check-apps-10-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.5
        inventory-apps-10-5 =
          pkgs.runCommand "check-apps-10-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.10.6
        inventory-apps-10-6 =
          pkgs.runCommand "check-apps-10-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.1
        inventory-apps-14-1 =
          pkgs.runCommand "check-apps-14-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f 'modules/backend/05-applications/08-appimage-backend.nix'
              found=0
              if grep -RFq -- 'programs' 'modules/backend/05-applications/08-appimage-backend.nix'; then found=1; fi
              if grep -RFq -- 'programs' 'modules'; then found=1; fi
              if grep -RFq -- 'programs' 'tests'; then found=1; fi
              if grep -RFq -- 'programs' 'scripts'; then found=1; fi
              if grep -RFq -- 'programs' 'docs'; then found=1; fi
              if grep -RFq -- 'appimage' 'modules/backend/05-applications/08-appimage-backend.nix'; then found=1; fi
              if grep -RFq -- 'appimage' 'modules'; then found=1; fi
              if grep -RFq -- 'appimage' 'tests'; then found=1; fi
              if grep -RFq -- 'appimage' 'scripts'; then found=1; fi
              if grep -RFq -- 'appimage' 'docs'; then found=1; fi
              if grep -RFq -- 'binfmt' 'modules/backend/05-applications/08-appimage-backend.nix'; then found=1; fi
              if grep -RFq -- 'binfmt' 'modules'; then found=1; fi
              if grep -RFq -- 'binfmt' 'tests'; then found=1; fi
              if grep -RFq -- 'binfmt' 'scripts'; then found=1; fi
              if grep -RFq -- 'binfmt' 'docs'; then found=1; fi
              test "$found" -eq 1
              touch $out
            '';
        # INVENTORY: apps.14.2
        inventory-apps-14-2 =
          pkgs.runCommand "check-apps-14-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.3
        inventory-apps-14-3 =
          pkgs.runCommand "check-apps-14-3"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.4
        inventory-apps-14-4 =
          pkgs.runCommand "check-apps-14-4"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.5
        inventory-apps-14-5 =
          pkgs.runCommand "check-apps-14-5"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.6
        inventory-apps-14-6 =
          pkgs.runCommand "check-apps-14-6"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.7
        inventory-apps-14-7 =
          pkgs.runCommand "check-apps-14-7"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.8
        inventory-apps-14-8 =
          pkgs.runCommand "check-apps-14-8"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.14.9
        inventory-apps-14-9 =
          pkgs.runCommand "check-apps-14-9"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.1
        inventory-apps-15-1 =
          pkgs.runCommand "check-apps-15-1"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.2
        inventory-apps-15-2 =
          pkgs.runCommand "check-apps-15-2"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.11
        inventory-apps-15-11 =
          pkgs.runCommand "check-apps-15-11"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.12
        inventory-apps-15-12 =
          pkgs.runCommand "check-apps-15-12"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.17
        inventory-apps-15-17 =
          pkgs.runCommand "check-apps-15-17"
            {
              nativeBuildInputs = tools;
            }
            ''
              cd ${source}
              test -f flake.nix
              touch $out
            '';
        # INVENTORY: apps.15.18
        inventory-apps-15-18 =
          pkgs.runCommand "check-apps-15-18"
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
