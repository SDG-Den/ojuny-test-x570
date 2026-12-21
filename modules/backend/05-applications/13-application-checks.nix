{ self, inputs, ... }:
{
  perSystem =
    { pkgs, lib, ... }:
    let
      source = pkgs.lib.cleanSource ../../..;
      fixture =
        self.nixosConfigurations.fixture
          or (import ../../../tests/fixture-system.nix {
            inherit self inputs;
            system = pkgs.stdenv.hostPlatform.system;
          });

      oskAuto = import ../../../packages/osk-auto.nix {
        inherit pkgs;
        default = true;
      };

      ravenReportTest = pkgs.writeShellApplication {
        name = "test-ojuny-raven-report";
        runtimeInputs = [ pkgs.coreutils ];
        text = builtins.readFile ../../../scripts/ojuny-raven-report.sh;
      };

      windowsFor =
        engine:
        fixture.extendModules {
          modules = [ { ojuny.windows.engine = lib.mkForce engine; } ];
        };

      wineVst = fixture.extendModules {
        modules = [
          { ojuny.windows.engine = lib.mkForce "wine"; }
          { ojuny.windows.vstAsio = lib.mkForce true; }
        ];
      };

      wineWrappers =
        name: cfg:
        builtins.filter (package: lib.hasPrefix name (lib.getName package)) cfg.environment.systemPackages;

      windowsEngine =
        let
          wine = windowsFor "wine";
          raven = windowsFor "raven";
          none = windowsFor "none";
          hasPackage =
            name: cfg: builtins.any (package: lib.getName package == name) cfg.environment.systemPackages;
        in
        pkgs.writeText "windows-engine.json" (
          builtins.toJSON (
            {
              wine = {
                exe = wine.config.xdg.mime.defaultApplications."application/x-ms-dos-executable" or null;
                msi = wine.config.xdg.mime.defaultApplications."application/x-msi" or null;
                bat = wine.config.xdg.mime.defaultApplications."application/x-bat" or null;
                hasWine = hasPackage "ojuny-wine" wine.config;
                hasWinetricks = hasPackage "winetricks" wine.config;
                hasRaven = hasPackage "ojuny-raven" wine.config;
                ravenEnabled = wine.config.programs.raven.enable;
                refresh = wine.config.system.activationScripts ? ojuny-wine-refresh;
              };
              none = {
                exe = none.config.xdg.mime.defaultApplications."application/x-ms-dos-executable" or null;
              };
            }
            // lib.optionalAttrs pkgs.stdenv.hostPlatform.isx86_64 {
              raven = {
                exe = raven.config.xdg.mime.defaultApplications."application/x-ms-dos-executable" or null;
                msi = raven.config.xdg.mime.defaultApplications."application/x-msi" or null;
                bat = raven.config.xdg.mime.defaultApplications."application/x-bat" or null;
                hasWine = hasPackage "ojuny-wine" raven.config;
                hasRaven = hasPackage "ojuny-raven" raven.config;
                ravenEnabled = raven.config.programs.raven.enable;
                refresh = raven.config.system.activationScripts ? ojuny-raven-refresh;
              };
            }
          )
        );

      mountImageMime =
        let
          cfg = fixture.config;
          expected = [
            "application/vnd.efi.img"
            "application/vnd.efi.iso"
            "application/x-apple-diskimage"
            "application/x-cd-image"
            "application/x-iso9660-image"
            "application/x-raw-disk-image"
            "application/x-raw-disk-image-xz-compressed"
          ];
        in
        pkgs.writeText "mount-image-mime.json" (
          builtins.toJSON (lib.genAttrs expected (type: cfg.xdg.mime.defaultApplications.${type} or null))
        );

      withKeyboard = fixture.extendModules {
        modules = [ { ojuny.accessibility.onScreenKeyboard.enable = pkgs.lib.mkForce true; } ];
      };

      withoutKeyboard = fixture.extendModules {
        modules = [ { ojuny.accessibility.onScreenKeyboard.enable = pkgs.lib.mkForce false; } ];
      };

      oskServices = pkgs.writeText "osk-services.json" (
        builtins.toJSON {
          keyboard = withKeyboard.config.systemd.user.services ? ojuny-osk;
          tray = withKeyboard.config.systemd.user.services ? ojuny-osk-tray;
          wantedBy = withKeyboard.config.systemd.user.services.ojuny-osk.wantedBy;
          partOf = withKeyboard.config.systemd.user.services.ojuny-osk.partOf;
          keyboardArgs = withKeyboard.config.desktop.ojuny.mango.binds.common.accessibilityKeyboard.args;
          runnerExecStart = withKeyboard.config.systemd.user.services.ojuny-osk.serviceConfig.ExecStart;
          trayExecStart = withKeyboard.config.systemd.user.services.ojuny-osk-tray.serviceConfig.ExecStart;
          traySource = builtins.readFile ../../../scripts/ojuny-osk-tray.py;
          menuAuto = withKeyboard.config.desktop.ojuny.dankMenu.menu ? "setup.accessibility.auto-popup";
          menuAutoChecked =
            withKeyboard.config.desktop.ojuny.dankMenu.menu."setup.accessibility.auto-popup".checked;
          menuAutoAction =
            withKeyboard.config.desktop.ojuny.dankMenu.menu."setup.accessibility.auto-popup".action;
          disabledKeyboard = withoutKeyboard.config.systemd.user.services ? ojuny-osk;
          disabledTray = withoutKeyboard.config.systemd.user.services ? ojuny-osk-tray;
          defaultKeyboard = fixture.config.systemd.user.services ? ojuny-osk;
          defaultTray = fixture.config.systemd.user.services ? ojuny-osk-tray;
          defaultAuto = fixture.config.ojuny.accessibility.onScreenKeyboard.auto;
        }
      );
    in
    {
      checks.osk-service =
        pkgs.runCommand "check-osk-service"
          {
            nativeBuildInputs = [ pkgs.jq ];
          }
          ''
            jq -e '
              .keyboard == true and
              .tray == true and
              .wantedBy == [ "mango-session.target" ] and
              .partOf == [ "mango-session.target" ] and
              (.keyboardArgs | endswith("/bin/ojuny-osk-toggle")) and
              (.runnerExecStart | endswith("/bin/ojuny-osk-run")) and
              (.trayExecStart | endswith("/bin/ojuny-osk-tray")) and
              (.traySource | contains("org.kde.StatusNotifierItem")) and
              (.traySource | contains("RegisterStatusNotifierItem")) and
              .menuAuto == true and
              (.menuAutoChecked | endswith("/bin/ojuny-osk-auto-status")) and
              (.menuAutoAction | endswith("/bin/ojuny-osk-auto-toggle")) and
              .disabledKeyboard == false and
              .disabledTray == false and
              .defaultKeyboard == false and
              .defaultTray == false and
              .defaultAuto == false
            ' ${oskServices} >/dev/null
            touch $out
          '';

      checks.osk-tray =
        pkgs.runCommand "check-osk-tray"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.dbus
              pkgs.gnugrep
              (pkgs.python3.withPackages (packages: [ packages.pydbus ]))
            ];
          }
          ''
            dbus-run-session --config-file=${pkgs.dbus}/share/dbus-1/session.conf -- bash ${source}/tests/check-osk-tray.sh ${source}/scripts/ojuny-osk-tray.py
            touch $out
          '';

      checks.osk-auto =
        pkgs.runCommand "check-osk-auto"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.gnugrep
            ];
          }
          ''
            bash ${source}/tests/check-osk-auto.sh ${oskAuto.status}/bin/ojuny-osk-auto-status ${oskAuto.toggle}/bin/ojuny-osk-auto-toggle
            touch $out
          '';

      checks.qr-capture =
        pkgs.runCommand "check-qr-capture"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.gnugrep
            ];
          }
          ''
            bash ${
              builtins.path {
                path = ../../../tests/check-qr.sh;
                name = "check-qr.sh";
              }
            } ${source}
            touch $out
          '';

      checks.raven-report =
        pkgs.runCommand "check-raven-report"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.diffutils
              pkgs.gnugrep
            ];
          }
          ''
            bash ${
              builtins.path {
                path = ../../../tests/check-raven-report.sh;
                name = "check-raven-report.sh";
              }
            } ${ravenReportTest}/bin/test-ojuny-raven-report ${source}/scripts/ojuny-raven-report.sh
            touch $out
          '';

      checks.windows-engine =
        pkgs.runCommand "check-windows-engine"
          {
            nativeBuildInputs = [ pkgs.jq ];
          }
          ''
            jq -e '
              .wine.exe == "ojuny-wine.desktop" and
              .wine.msi == "ojuny-wine-msi.desktop" and
              .wine.bat == "ojuny-wine-bat.desktop" and
              .wine.hasWine == true and
              .wine.hasWinetricks == true and
              .wine.hasRaven == false and
              .wine.ravenEnabled == false and
              .wine.refresh == true and
              .none.exe == null
            ' ${windowsEngine} >/dev/null
            ${
              if pkgs.stdenv.hostPlatform.isx86_64 then
                ''
                  jq -e '
                    .raven.exe == "ojuny-raven.desktop" and
                    .raven.msi == "ojuny-raven-msi.desktop" and
                    .raven.bat == "ojuny-raven-bat.desktop" and
                    .raven.hasWine == false and
                    .raven.hasRaven == true and
                    .raven.ravenEnabled == true and
                    .raven.refresh == true
                  ' ${windowsEngine} >/dev/null
                ''
              else
                ''
                  jq -e '.raven == null' ${windowsEngine} >/dev/null
                ''
            }
            touch $out
          '';

      checks.wine-wrappers =
        pkgs.runCommand "check-wine-wrappers"
          {
            nativeBuildInputs =
              wineWrappers "ojuny-wine" (windowsFor "wine").config ++ wineWrappers "ojuny-wine" wineVst.config;
          }
          ''
            touch $out
          '';

      checks.mount-image =
        pkgs.runCommand "check-mount-image"
          {
            nativeBuildInputs = [
              pkgs.e2fsprogs
              pkgs.file
              pkgs.python3
              pkgs.util-linux
              pkgs.xorriso
            ];
          }
          ''
            python3 ${
              builtins.path {
                path = ../../../tests/check-mount-image.py;
                name = "check-mount-image.py";
              }
            } ${source}
            touch $out
          '';

      checks.mount-image-mime =
        pkgs.runCommand "check-mount-image-mime"
          {
            nativeBuildInputs = [ pkgs.jq ];
          }
          ''
            jq -e 'all(.[]; . == "ojuny-mount-image.desktop")' ${mountImageMime} >/dev/null
            touch $out
          '';
    };
}
