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
      wine = pkgs.wineWow64Packages.stableFull;
      winetricks = pkgs.winetricks;
      dxvk = pkgs.dxvk;
      vkd3d = import ../../../packages/vkd3d-proton-windows.nix { inherit pkgs; };
      vkd3d32 = import ../../../packages/vkd3d-proton-windows.nix {
        inherit pkgs;
        cross = pkgs.pkgsCross.mingw-msvcrt-i686;
      };
      wineasio = pkgs.wineasio;
      pipewireJack = pkgs.pipewire.jack;
      prefixDefault = "$HOME/.local/share/ojuny/wine/prefix";

      wineEnv =
        ''
          export WINEPREFIX="$prefix" WINEARCH=win64 WINEFSYNC=1
          export WINEDLLOVERRIDES="winemenubuilder.exe=d;msvcp140=b''${WINEDLLOVERRIDES:+;$WINEDLLOVERRIDES}"
        ''
        + lib.optionalString cfg.vstAsio ''
          export WINEDLLPATH="$HOME/.local/share/ojuny/wine/dlls''${WINEDLLPATH:+:$WINEDLLPATH}"
          export LD_LIBRARY_PATH="${pipewireJack}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
        '';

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
          media_root="/run/media/$win_user"
          to_windows() {
            printf '%s:\\%s\n' "$1" "$(printf '%s' "$2" | sed 's|/|\\|g')"
          }
          case "$host_file" in
            "$prefix"/drive_c/*)
              to_windows C "''${host_file#"$prefix"/drive_c/}"
              ;;
            "$HOME"/*)
              to_windows C "users\\$win_user\\''${host_file#"$HOME"/}"
              ;;
            "$media_root"/*)
              to_windows D "''${host_file#"$media_root"/}"
              ;;
            /media/*)
              to_windows E "''${host_file#/media/}"
              ;;
            /mnt/*)
              to_windows F "''${host_file#/mnt/}"
              ;;
            *)
              echo "ojuny-wine: $host_file is outside the Wine drives" >&2
              exit 2
              ;;
          esac
        '';
      };

      wineDepsApply = pkgs.writeShellApplication {
        name = "ojuny-wine-deps-apply";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          marker="$prefix/.ojuny-deps"
          if [ "''${1:-}" != "--force" ] && [ -f "$marker" ]; then
            exit 0
          fi
          export PATH="${wine}/bin:$PATH"
          ${winetricks}/bin/winetricks -q corefonts vcrun2019 vcrun2022 msxml6 riched20 quicktime72
          touch "$marker"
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
          mkdir -p "$prefix/drive_c"
          ${wineEnv}
          cd "$prefix/drive_c"
          win_user="$(id -un)"
          state_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/wine"
          mkdir -p "$state_dir"
          profile="$prefix/drive_c/users/$win_user"
          mkdir -p "$prefix/drive_c/users"
          if [ -e "$profile" ] && [ ! -L "$profile" ]; then
            mv "$profile" "$profile.before-ojuny.$(date +%Y%m%d-%H%M%S)"
          fi
          ln -sfn "$HOME" "$profile"
          if [ ! -f "$prefix/system.reg" ]; then
            ${wine}/bin/wineboot -u
          fi

          ${wineDepsApply}/bin/ojuny-wine-deps-apply >> "$state_dir/deps.log" 2>&1 || true

          dxvk_marker="$prefix/.ojuny-dxvk"
          if [ "$(cat "$dxvk_marker" 2>/dev/null)" != "${dxvk}" ]; then
            if PATH="${wine}/bin:$PATH" ${dxvk}/bin/setup_dxvk.sh install --ignore-obsolete >> "$state_dir/dxvk.log" 2>&1; then
              printf '%s\n' "${dxvk}" > "$dxvk_marker"
            fi
          fi

          vkd3d_marker="$prefix/.ojuny-vkd3d"
          if [ "$(cat "$vkd3d_marker" 2>/dev/null)" != "${vkd3d} ${vkd3d32}" ]; then
            if install -m 644 ${vkd3d}/bin/d3d12.dll ${vkd3d}/bin/d3d12core.dll "$prefix/drive_c/windows/system32/" \
              && install -m 644 ${vkd3d32}/bin/d3d12.dll ${vkd3d32}/bin/d3d12core.dll "$prefix/drive_c/windows/syswow64/"; then
              ${wine}/bin/wine reg add 'HKEY_CURRENT_USER\Software\Wine\DllOverrides' /v d3d12 /d native /f >/dev/null 2>&1 || true
              ${wine}/bin/wine reg add 'HKEY_CURRENT_USER\Software\Wine\DllOverrides' /v d3d12core /d native /f >/dev/null 2>&1 || true
              printf '%s\n' "${vkd3d} ${vkd3d32}" > "$vkd3d_marker"
            fi
          fi

          ${lib.optionalString cfg.vstAsio ''
            dll_dir="$HOME/.local/share/ojuny/wine/dlls"
            mkdir -p "$dll_dir"
            ln -sfn ${wineasio}/lib/wine/x86_64-unix/wineasio64.dll.so "$dll_dir/wineasio.dll.so"
            ln -sfn ${wineasio}/lib/wine/x86_64-unix/wineasio64.dll.so "$dll_dir/wineasio64.dll.so"
            asio_marker="$prefix/.ojuny-wineasio"
            if [ "$(cat "$asio_marker" 2>/dev/null)" != "${wineasio}" ]; then
              if install -m 644 ${wineasio}/lib/wine/x86_64-windows/wineasio64.dll "$prefix/drive_c/windows/system32/"; then
                if WINEDEBUG=+loaddll ${wine}/bin/wine regsvr32 wineasio64.dll >> "$state_dir/wineasio.log" 2>&1; then
                  printf '%s\n' "${wineasio}" > "$asio_marker"
                else
                  echo "WineASIO registration failed; see $state_dir/wineasio.log" >&2
                fi
              fi
            fi
            mkdir -p "$prefix/drive_c/Program Files/Common Files/VST3" \
              "$prefix/drive_c/Program Files/VstPlugins" \
              "$prefix/drive_c/Program Files/Steinberg/VSTPlugins" \
              "$prefix/drive_c/Program Files (x86)/VstPlugins"
          ''}

          if [ ! -L "$profile" ]; then
            if [ -e "$profile" ]; then
              mv "$profile" "$profile.before-ojuny.$(date +%Y%m%d-%H%M%S)"
            fi
            ln -sfn "$HOME" "$profile"
          fi
          rm -f "$prefix/dosdevices/z:"
          mkdir -p "$prefix/dosdevices"
          ln -sfn "/run/media/$win_user" "$prefix/dosdevices/d:"
          ln -sfn /media "$prefix/dosdevices/e:"
          ln -sfn /mnt "$prefix/dosdevices/f:"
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
          ${wineEnv}
          cd "$prefix/drive_c"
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
          ${wineEnv}
          cd "$prefix/drive_c"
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
          ${wineEnv}
          cd "$prefix/drive_c"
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
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          export PATH="${wine}/bin:$PATH"
          exec ${winetricks}/bin/winetricks "$@"
        '';
      };

      wineDeps = pkgs.writeShellApplication {
        name = "ojuny-wine-deps";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          exec ${wineDepsApply}/bin/ojuny-wine-deps-apply --force
        '';
      };

      wineCmd = pkgs.writeShellApplication {
        name = "ojuny-wine-cmd";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          exec ${wine}/bin/wine cmd "$@"
        '';
      };

      winePowerShell = pkgs.writeShellApplication {
        name = "ojuny-wine-powershell";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          if [ -f "$prefix/drive_c/Program Files/PowerShell/7/pwsh.exe" ]; then
            exec ${wine}/bin/wine "$prefix/drive_c/Program Files/PowerShell/7/pwsh.exe" "$@"
          fi
          if [ -f "$prefix/drive_c/windows/system32/WindowsPowerShell/v1.0/powershell.exe" ]; then
            exec ${wine}/bin/wine powershell "$@"
          fi
          echo "PowerShell is not installed in the Wine prefix. Install it with the .msi handler or winetricks." >&2
          exit 1
        '';
      };

      wineCfg = pkgs.writeShellApplication {
        name = "ojuny-winecfg";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          exec ${wine}/bin/winecfg "$@"
        '';
      };

      wineRegedit = pkgs.writeShellApplication {
        name = "ojuny-wine-regedit";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          ${wineInit}/bin/ojuny-wine-init
          exec ${wine}/bin/wine regedit "$@"
        '';
      };

      wineRestart = pkgs.writeShellApplication {
        name = "ojuny-wine-restart";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          export WINEPREFIX="$prefix"
          ${wine}/bin/wineserver -k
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

      wineDepsDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-deps";
        exec = "${wineDeps}/bin/ojuny-wine-deps";
        desktopName = "Install common Windows dependencies";
        genericName = "Wine dependency baseline";
        comment = "Re-runs the baseline winetricks set (corefonts, vcrun2019, vcrun2022, msxml6, riched20, quicktime72) against the shared prefix.";
        icon = "system-software-install";
        categories = [
          "Settings"
          "Utility"
        ];
      };

      wineRegeditDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-regedit";
        exec = "${wineRegedit}/bin/ojuny-wine-regedit";
        desktopName = "Registry editor";
        genericName = "Wine registry editor";
        comment = "Opens regedit for the shared Wine prefix.";
        icon = "preferences-system";
        categories = [
          "Settings"
          "Utility"
        ];
      };

      wineRestartDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-restart";
        exec = "${wineRestart}/bin/ojuny-wine-restart";
        desktopName = "Restart Wine prefix";
        genericName = "Wine session control";
        comment = "Ends every Windows process in the shared Wine prefix.";
        icon = "view-refresh";
        categories = [
          "Settings"
          "Utility"
        ];
      };

      wineCmdDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-cmd";
        exec = "${wineCmd}/bin/ojuny-wine-cmd";
        desktopName = "Command prompt";
        genericName = "Windows command prompt";
        comment = "Opens cmd.exe in the shared Wine prefix.";
        terminal = true;
        icon = "utilities-terminal";
        categories = [ "Utility" ];
      };

      winePowerShellDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wine-powershell";
        exec = "${winePowerShell}/bin/ojuny-wine-powershell";
        desktopName = "PowerShell";
        genericName = "Windows PowerShell";
        comment = "Opens PowerShell in the shared Wine prefix when it is installed.";
        terminal = true;
        icon = "utilities-terminal";
        categories = [ "Utility" ];
      };

      wineAsioSettings = pkgs.writeShellApplication {
        name = "ojuny-wineasio-settings";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          prefix="''${WINEPREFIX:-${prefixDefault}}"
          ${wineEnv}
          cd "$prefix/drive_c"
          exec ${wineasio}/bin/wineasio-settings "$@"
        '';
      };

      wineAsioSettingsDesktop = pkgs.makeDesktopItem {
        name = "ojuny-wineasio-settings";
        exec = "${wineAsioSettings}/bin/ojuny-wineasio-settings";
        desktopName = "WineASIO settings";
        genericName = "ASIO driver settings";
        comment = "Configures WineASIO for the shared Wine prefix.";
        icon = "audio-card";
        categories = [
          "Settings"
          "AudioVideo"
        ];
      };
    in
    {
      config = {
        environment.systemPackages = lib.mkIf (cfg.engine == "wine") ([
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
          wineDeps
          wineDepsDesktop
          wineCmd
          wineCmdDesktop
          winePowerShell
          winePowerShellDesktop
          wineCfg
          wineCfgDesktop
          wineRegedit
          wineRegeditDesktop
          wineRestart
          wineRestartDesktop
        ] ++ lib.optionals cfg.vstAsio [
          wineAsioSettings
          wineAsioSettingsDesktop
        ]);

        boot.kernelModules = lib.mkIf cfg.vstAsio [ "snd-virmidi" ];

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
