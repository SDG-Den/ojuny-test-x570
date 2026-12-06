{ ... }: {

  flake.modules.nixos.applications-appimage-wine-backend =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.ojuny.windows;
      wine = pkgs.wineWow64Packages.stable;
      winetricks = pkgs.winetricks;
      prefixDefault = "$HOME/.local/share/ojuny/wine/prefix";

      windowsShortcuts = import ../../../packages/windows-shortcuts.nix {
        inherit pkgs;
        name = "ojuny-wine-refresh";
        inherit prefixDefault;
        prefixEnv = "WINEPREFIX";
        launcherCommand = "/run/current-system/sw/bin/ojuny-wine";
        desktopPrefix = "ojuny-wine";
        comment = "Installed Windows application (Wine)";
      };

      winePath = pkgs.writeShellApplication {
        name = "ojuny-wine-path";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
        ];
        text = ''
          if [ "$#" -ne 1 ]; then
            echo "usage: ojuny-wine-path FILE" >&2
            exit 2
          fi
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          host_file="$(realpath -- "$1")"
          win_user="$(id -un)"
          case "$host_file" in
            "$prefix"/drive_c/*)
              printf 'C:\\%s\n' "$(printf '%s' "''${host_file#"$prefix"/drive_c/}" | sed 's|/|\\|g')"
              ;;
            "$HOME"/*)
              printf 'C:\\users\\%s\\%s\n' "$win_user" "$(printf '%s' "''${host_file#"$HOME"/}" | sed 's|/|\\|g')"
              ;;
            *)
              echo "ojuny-wine: $host_file is outside the Wine prefix and $HOME" >&2
              exit 2
              ;;
          esac
        '';
      };

      wineInit = pkgs.writeShellApplication {
        name = "ojuny-wine-init";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
        ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          win_user="$(id -un)"
          profile="$prefix/drive_c/users/$win_user"
          mkdir -p "$prefix/drive_c/users"
          if [ -e "$profile" ] && [ ! -L "$profile" ]; then
            mv "$profile" "$profile.before-ojuny.$(date +%Y%m%d-%H%M%S)"
          fi
          ln -sfn "$HOME" "$profile"
          if [ ! -f "$prefix/system.reg" ]; then
            ${wine}/bin/wineboot -u
          fi
          if [ ! -L "$profile" ]; then
            if [ -e "$profile" ]; then
              mv "$profile" "$profile.before-ojuny.$(date +%Y%m%d-%H%M%S)"
            fi
            ln -sfn "$HOME" "$profile"
          fi
          rm -f "$prefix/dosdevices/z:"
        '';
      };

      wineRun = pkgs.writeShellApplication {
        name = "ojuny-wine";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-wine FILE.exe" >&2
            exit 2
          fi
          host_file="$(realpath -- "$1")"
          shift
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/wine"
          mkdir -p "$log_dir"
          log="$log_dir/last.log"
          ${wineInit}/bin/ojuny-wine-init
          win_file="$(${winePath}/bin/ojuny-wine-path "$host_file")"
          {
            echo "Wine launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
          } > "$log"
          set +e
          if [ -t 1 ] || [ -t 2 ]; then
            ${wine}/bin/wine "$win_file" "$@" 2>&1 | tee -a "$log"
            status="''${PIPESTATUS[0]}"
          else
            ${wine}/bin/wine "$win_file" "$@" >> "$log" 2>&1
            status=$?
          fi
          set -e
          echo "Exit status: $status" >> "$log"
          if [ "$status" -eq 0 ]; then
            ${windowsShortcuts}/bin/ojuny-wine-refresh >/dev/null 2>&1 || true
          fi
          exit "$status"
        '';
      };

      wineMsiRun = pkgs.writeShellApplication {
        name = "ojuny-wine-msi";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-wine-msi FILE.msi" >&2
            exit 2
          fi
          host_file="$(realpath -- "$1")"
          shift
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/wine"
          mkdir -p "$log_dir"
          log="$log_dir/last-msi.log"
          ${wineInit}/bin/ojuny-wine-init
          win_file="$(${winePath}/bin/ojuny-wine-path "$host_file")"
          {
            echo "Wine MSI launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
          } > "$log"
          set +e
          if [ -t 1 ] || [ -t 2 ]; then
            ${wine}/bin/wine msiexec /i "$win_file" "$@" 2>&1 | tee -a "$log"
            status="''${PIPESTATUS[0]}"
          else
            ${wine}/bin/wine msiexec /i "$win_file" "$@" >> "$log" 2>&1
            status=$?
          fi
          set -e
          echo "Exit status: $status" >> "$log"
          if [ "$status" -eq 0 ]; then
            ${windowsShortcuts}/bin/ojuny-wine-refresh >/dev/null 2>&1 || true
          fi
          exit "$status"
        '';
      };

      wineBatRun = pkgs.writeShellApplication {
        name = "ojuny-wine-bat";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-wine-bat FILE.bat" >&2
            exit 2
          fi
          host_file="$(realpath -- "$1")"
          shift
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/wine"
          mkdir -p "$log_dir"
          log="$log_dir/last-bat.log"
          ${wineInit}/bin/ojuny-wine-init
          win_file="$(${winePath}/bin/ojuny-wine-path "$host_file")"
          {
            echo "Wine batch launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
          } > "$log"
          set +e
          if [ -t 1 ] || [ -t 2 ]; then
            ${wine}/bin/wine cmd /c "$win_file" "$@" 2>&1 | tee -a "$log"
            status="''${PIPESTATUS[0]}"
          else
            ${wine}/bin/wine cmd /c "$win_file" "$@" >> "$log" 2>&1
            status=$?
          fi
          set -e
          echo "Exit status: $status" >> "$log"
          if [ "$status" -eq 0 ]; then
            ${windowsShortcuts}/bin/ojuny-wine-refresh >/dev/null 2>&1 || true
          fi
          exit "$status"
        '';
      };

      wineTools = pkgs.writeShellApplication {
        name = "ojuny-wine-tools";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          ${wineInit}/bin/ojuny-wine-init
          export PATH="${wine}/bin:$PATH"
          exec ${winetricks}/bin/winetricks "$@"
        '';
      };

      wineCfg = pkgs.writeShellApplication {
        name = "ojuny-winecfg";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix" WINEARCH=win64
          ${wineInit}/bin/ojuny-wine-init
          exec ${wine}/bin/winecfg "$@"
        '';
      };

      wineDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine";
        exec = "${wineRun}/bin/ojuny-wine %f";
        desktopName = "Wine";
        genericName = "Windows application runtime";
        comment = "Runs Windows .exe files in a shared Wine prefix.";
        noDisplay = true;
        icon = "application-x-executable";
        mimeTypes = [
          "application/x-ms-dos-executable"
          "application/vnd.microsoft.portable-executable"
          "application/x-msdownload"
        ];
        categories = [ "Utility" ];
      };

      wineMsiDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-msi";
        exec = "${wineMsiRun}/bin/ojuny-wine-msi %f";
        desktopName = "Wine MSI installer";
        genericName = "Windows Installer package";
        comment = "Runs Windows .msi packages in a shared Wine prefix.";
        noDisplay = true;
        icon = "application-x-executable";
        mimeTypes = [ "application/x-msi" ];
        categories = [ "Utility" ];
      };

      wineBatDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-bat";
        exec = "${wineBatRun}/bin/ojuny-wine-bat %f";
        desktopName = "Wine batch file";
        genericName = "Windows batch file";
        comment = "Runs Windows .bat files in a shared Wine prefix.";
        noDisplay = true;
        terminal = true;
        icon = "application-x-executable";
        mimeTypes = [ "application/x-bat" ];
        categories = [ "Utility" ];
      };

      wineToolsDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-tools";
        exec = "${wineTools}/bin/ojuny-wine-tools";
        desktopName = "Install Windows dependencies";
        genericName = "Wine prefix tools";
        comment = "Runs winetricks against the shared Wine prefix.";
        icon = "system-software-install";
        categories = [
          "Settings"
          "Utility"
        ];
      };

      wineCfgDesktop = pkgs.makeDesktopItem {
        name = "ojuny-winecfg";
        exec = "${wineCfg}/bin/ojuny-winecfg";
        desktopName = "Wine configuration";
        genericName = "Wine prefix settings";
        comment = "Opens winecfg for the shared Wine prefix.";
        icon = "preferences-system";
        categories = [
          "Settings"
          "Utility"
        ];
      };
    in
    {
      config = {
        environment.systemPackages = lib.mkIf (cfg.engine == "wine") [
          wine
          winetricks
          windowsShortcuts
          wineRun
          wineDesktop
          wineMsiRun
          wineMsiDesktop
          wineBatRun
          wineBatDesktop
          wineTools
          wineToolsDesktop
          wineCfg
          wineCfgDesktop
        ];

        system.activationScripts.ojuny-wine-refresh = lib.mkIf (cfg.engine == "wine") {
          deps = [ "users" ];
          text = lib.concatMapStrings (user: ''
            if [ -d ${lib.escapeShellArg user.home} ]; then
              ${pkgs.util-linux}/bin/runuser -u ${lib.escapeShellArg user.name} -- ${pkgs.coreutils}/bin/env HOME=${lib.escapeShellArg user.home} ${windowsShortcuts}/bin/ojuny-wine-refresh >/dev/null 2>&1 || true
            fi
          '') (lib.filter (user: user.isNormalUser && user.home != "/") (lib.attrValues config.users.users));
        };

        xdg.mime.defaultApplications = lib.mkIf (cfg.engine == "wine") {
          "application/x-ms-dos-executable" = lib.mkDefault "ojuny-wine.desktop";
          "application/vnd.microsoft.portable-executable" = lib.mkDefault "ojuny-wine.desktop";
          "application/x-msdownload" = lib.mkDefault "ojuny-wine.desktop";
          "application/x-msi" = lib.mkDefault "ojuny-wine-msi.desktop";
          "application/x-bat" = lib.mkDefault "ojuny-wine-bat.desktop";
        };
      };
    };

}
