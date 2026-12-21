{ inputs, ... }: {

  flake.modules.nixos.applications-appimage-raven-backend =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.ojuny.windows;
      platform = import ../../../packages/platform-package.nix { inherit inputs pkgs; };

      ravenDiagnostics = ''
        echo "Raven revision: ${inputs.raven.rev or "unknown"}"
        echo "Raven package: ${config.programs.raven.package.unwrapped.version or "unknown"}"
        echo "System:"
        echo "  Architecture: $(uname -m)"
        echo "  Kernel: $(uname -srm)"
        grep -E '^(PRETTY_NAME|VERSION_ID|ID|ID_LIKE)=' /etc/os-release | sed 's/^/  /' || true
        echo "  CPU: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2- | sed 's/^ *//')"
        grep -E '^(MemTotal|MemAvailable):' /proc/meminfo | sed 's/^/  /' || true
        lspci -nn 2>/dev/null | grep -Ei 'vga|3d|display' | sed 's/^/  GPU: /' || true
        echo "  Compositor: ''${XDG_CURRENT_DESKTOP:-unknown}"
        echo "  Session: ''${XDG_SESSION_TYPE:-unknown}"
        echo "Environment:"
        env | LC_ALL=C sort | grep -E '^(RAVEN_|WAYLAND_|XDG_|DISPLAY=|HOME=|PATH=|LANG=|LC_|DESKTOP_|DBUS_SESSION_BUS_ADDRESS=)' | sed 's/^/  /' || true
      '';

      ravenSandboxLog = ''
        prefix="''${RAVEN_PREFIX:-$HOME/.local/share/raven/default}"
        if [ -f "$prefix/sandbox.log" ]; then
          app_name="$(basename -- "$host_file")"
          launch="$(sed -n 's/^Time: //p' "$log" | head -n 1)"
          launch="''${launch%%+*}"
          launch="''${launch%%Z*}"
          {
            echo
            echo "--- sandbox refusals ---"
            awk -F '\t' -v app="$app_name" -v since_raw="$launch" '
              function epoch(value, parts) {
                gsub(/[-:T]/, " ", value)
                split(value, parts, " ")
                return mktime(parts[1] " " parts[2] " " parts[3] " " parts[4] " " parts[5] " " parts[6])
              }
              BEGIN { since = since_raw == "" ? 0 : epoch(since_raw) }
              {
                name = tolower($2)
                sub(/.*\\/, "", name)
                if (name == tolower(app) && epoch($1) >= since) print
              }
            ' "$prefix/sandbox.log"
          } >> "$report"
        fi
      '';

      ravenReport = import ../../../packages/raven-report.nix { inherit pkgs; };

      ravenRefresh = import ../../../packages/windows-shortcuts.nix {
        inherit pkgs;
        name = "ojuny-raven-refresh";
        prefixDefault = "$HOME/.local/share/raven/default";
        prefixEnv = "RAVEN_PREFIX";
        launcherCommand = "/run/current-system/sw/bin/ojuny-raven";
        desktopPrefix = "ojuny-raven";
        comment = "Installed Windows application (Raven)";
      };

      ravenRun = pkgs.writeShellApplication {
        name = "ojuny-raven";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnused
          pkgs.gnugrep
          pkgs.pciutils
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-raven FILE.exe" >&2
            exit 2
          fi
          original_args=("$@")
          host_file="$(realpath -- "$1")"
          shift
          win_dir="Z:$(dirname -- "$host_file" | sed 's|/|\\|g')"
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/raven"
          mkdir -p "$log_dir"
          log="$log_dir/last.log"
          exit_log="$log_dir/last-exit.log"
          {
            echo "Raven launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
            echo "Wrapper: $0"
            echo "Raven command: ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory=$win_dir $host_file -- $*"
            ${ravenDiagnostics}
            echo "Report this at https://github.com/mirkobrombin/raven/issues"
            echo
            echo "--- output ---"
          } > "$log"
          running_log="$log_dir/$(date +%Y%m%d-%H%M%S)-running.log"
          cp "$log" "$running_log"

          exec 3>"$exit_log"
          if [ -t 1 ] || [ -t 2 ]; then
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" "$host_file" -- "$@" 2>&1 | tee -a "$log" "$running_log"
            status="''${PIPESTATUS[0]}"
            set -e
          else
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" "$host_file" -- "$@" >> "$log" 2>&1
            status=$?
            set -e
          fi
          exec 3>&-
          guest_status="$(od -An -tu4 -N4 "$exit_log" 2>/dev/null | tr -d ' \n' || true)"
          guest_signed="$(od -An -td4 -N4 "$exit_log" 2>/dev/null | tr -d ' \n' || true)"

          if [ "$status" -eq 0 ]; then
            rm -f "$running_log"
            ${ravenRefresh}/bin/ojuny-raven-refresh >/dev/null 2>&1 || true
            exit 0
          fi
          echo "Exit status: $status" >> "$log"
          echo "Guest exit code: ''${guest_status:-unknown} (signed ''${guest_signed:-unknown})" >> "$log"
          if [ -t 1 ] || [ -t 2 ]; then
            exit "$status"
          fi
          report="$log_dir/$(date +%Y%m%d-%H%M%S)-failure.log"
          cp "$log" "$report"
          ${ravenSandboxLog}
          echo "Report file: $report" >> "$report"
          ${ravenReport}/bin/ojuny-raven-report "$report" "$host_file" "$0" "$status" "''${original_args[@]}"
          exit "$status"
        '';
      };

      ravenDesktop = pkgs.makeDesktopItem {
        name = "ojuny-raven";
        exec = "${ravenRun}/bin/ojuny-raven %f";
        desktopName = "Raven (experimental)";
        genericName = "Windows application runtime";
        comment = "Optional experimental runtime for Windows .exe files. Not guaranteed to run a given program.";
        noDisplay = true;
        icon = "application-x-executable";
        mimeTypes = [
          "application/x-ms-dos-executable"
          "application/vnd.microsoft.portable-executable"
          "application/x-msdownload"
        ];
        categories = [ "Utility" ];
      };

      ravenControlRun = pkgs.writeShellApplication {
        name = "ojuny-raven-control";
        text = ''
          exec ${config.programs.raven.package}/bin/raven --run-process --execution=native --desktop=wayland --timeout-ms=86400000 ${config.programs.raven.package.unwrapped}/libexec/raven/control.exe
        '';
      };

      ravenControlDesktop = pkgs.makeDesktopItem {
        name = "ojuny-raven-control";
        exec = "${ravenControlRun}/bin/ojuny-raven-control";
        desktopName = "Raven control panel (experimental)";
        genericName = "Windows application runtime settings";
        comment = "Folders, network access, refusals, snapshots and layers of the Raven prefix.";
        icon = "preferences-system";
        categories = [
          "Settings"
          "Utility"
        ];
      };

      ravenMsiRun = pkgs.writeShellApplication {
        name = "ojuny-raven-msi";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnused
          pkgs.gnugrep
          pkgs.pciutils
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-raven-msi FILE.msi" >&2
            exit 2
          fi
          original_args=("$@")
          host_file="$(realpath -- "$1")"
          host_dir="$(dirname -- "$host_file")"
          shift
          win_file="Z:$(printf '%s' "$host_file" | sed 's|/|\\|g')"
          win_dir="Z:$(dirname -- "$host_file" | sed 's|/|\\|g')"
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/raven"
          mkdir -p "$log_dir"
          log="$log_dir/last-msi.log"
          exit_log="$log_dir/last-msi-exit.log"
          {
            echo "Raven MSI launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
            echo "Wrapper: $0"
            echo "Raven command: ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory=$win_dir --grant-read=$host_dir ${config.programs.raven.package.unwrapped}/libexec/raven/msiexec.exe -- /i $win_file"
            ${ravenDiagnostics}
            echo "Report this at https://github.com/mirkobrombin/raven/issues"
            echo
            echo "--- output ---"
          } > "$log"

          exec 3>"$exit_log"
          if [ -t 1 ] || [ -t 2 ]; then
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" --grant-read="$host_dir" ${config.programs.raven.package.unwrapped}/libexec/raven/msiexec.exe -- /i "$win_file" 2>&1 | tee -a "$log"
            status="''${PIPESTATUS[0]}"
            set -e
          else
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" --grant-read="$host_dir" ${config.programs.raven.package.unwrapped}/libexec/raven/msiexec.exe -- /i "$win_file" >> "$log" 2>&1
            status=$?
            set -e
          fi
          exec 3>&-
          guest_status="$(cat "$exit_log" 2>/dev/null || true)"

          if [ "$status" -eq 0 ]; then
            ${ravenRefresh}/bin/ojuny-raven-refresh >/dev/null 2>&1 || true
            exit 0
          fi
          echo "Exit status: $status" >> "$log"
          echo "Guest exit code: ''${guest_status:-unknown}" >> "$log"
          if [ -t 1 ] || [ -t 2 ]; then
            exit "$status"
          fi
          report="$log_dir/$(date +%Y%m%d-%H%M%S)-msi-failure.log"
          cp "$log" "$report"
          ${ravenSandboxLog}
          echo "Report file: $report" >> "$report"
          ${ravenReport}/bin/ojuny-raven-report "$report" "$host_file" "$0" "$status" "''${original_args[@]}"
          exit "$status"
        '';
      };

      ravenMsiDesktop = pkgs.makeDesktopItem {
        name = "ojuny-raven-msi";
        exec = "${ravenMsiRun}/bin/ojuny-raven-msi %f";
        desktopName = "Raven MSI installer (experimental)";
        genericName = "Windows Installer package";
        comment = "Optional experimental Raven handler for .msi packages. Not guaranteed to run a given installer.";
        noDisplay = true;
        icon = "application-x-executable";
        mimeTypes = [ "application/x-msi" ];
        categories = [ "Utility" ];
      };

      ravenBatRun = pkgs.writeShellApplication {
        name = "ojuny-raven-bat";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.gnused
          pkgs.gnugrep
          pkgs.pciutils
        ];
        text = ''
          if [ "$#" -eq 0 ]; then
            echo "usage: ojuny-raven-bat FILE.bat" >&2
            exit 2
          fi
          original_args=("$@")
          host_file="$(realpath -- "$1")"
          host_dir="$(dirname -- "$host_file")"
          shift
          win_file="Z:$(printf '%s' "$host_file" | sed 's|/|\\|g')"
          win_dir="Z:$(dirname -- "$host_file" | sed 's|/|\\|g')"
          log_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/ojuny/raven"
          mkdir -p "$log_dir"
          log="$log_dir/last-bat.log"
          exit_log="$log_dir/last-bat-exit.log"
          {
            echo "Raven batch launch"
            echo "Time: $(date -Is)"
            echo "Application: $host_file"
            echo "Wrapper: $0"
            echo "Raven command: ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory=$win_dir --grant-write=$host_dir ${config.programs.raven.package.unwrapped}/libexec/raven/cmd.exe -- /c $win_file"
            ${ravenDiagnostics}
            echo "Report this at https://github.com/mirkobrombin/raven/issues"
            echo
            echo "--- output ---"
          } > "$log"

          exec 3>"$exit_log"
          if [ -t 1 ] || [ -t 2 ]; then
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" --grant-write="$host_dir" ${config.programs.raven.package.unwrapped}/libexec/raven/cmd.exe -- /c "$win_file" 2>&1 | tee -a "$log"
            status="''${PIPESTATUS[0]}"
            set -e
          else
            set +e
            ${config.programs.raven.package}/bin/raven --run-process --execution=native --exit-code-fd=3 --timeout-ms=86400000 --desktop=wayland --directory="$win_dir" --grant-write="$host_dir" ${config.programs.raven.package.unwrapped}/libexec/raven/cmd.exe -- /c "$win_file" >> "$log" 2>&1
            status=$?
            set -e
          fi
          exec 3>&-
          guest_status="$(cat "$exit_log" 2>/dev/null || true)"

          if [ "$status" -eq 0 ]; then
            ${ravenRefresh}/bin/ojuny-raven-refresh >/dev/null 2>&1 || true
            exit 0
          fi
          echo "Exit status: $status" >> "$log"
          echo "Guest exit code: ''${guest_status:-unknown}" >> "$log"
          if [ -t 1 ] || [ -t 2 ]; then
            exit "$status"
          fi
          report="$log_dir/$(date +%Y%m%d-%H%M%S)-bat-failure.log"
          cp "$log" "$report"
          ${ravenSandboxLog}
          echo "Report file: $report" >> "$report"
          ${ravenReport}/bin/ojuny-raven-report "$report" "$host_file" "$0" "$status" "''${original_args[@]}"
          exit "$status"
        '';
      };

      ravenBatDesktop = pkgs.makeDesktopItem {
        name = "ojuny-raven-bat";
        exec = "${ravenBatRun}/bin/ojuny-raven-bat %f";
        desktopName = "Raven batch file (experimental)";
        genericName = "Windows batch file";
        comment = "Optional experimental Raven handler for .bat files. Interactive scripts need a terminal and behavior is not guaranteed.";
        noDisplay = true;
        terminal = true;
        icon = "application-x-executable";
        mimeTypes = [ "application/x-bat" ];
        categories = [ "Utility" ];
      };
    in
    {
      config = {
        assertions = [
          {
            assertion = cfg.engine != "raven" || pkgs.stdenv.hostPlatform.isx86_64;
            message = "The Raven Windows engine is only supported on x86_64-linux.";
          }
        ];

        programs.raven.enable = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64) true;

        programs.raven.package = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64 && (config.ojuny.raven.printers || config.ojuny.raven.vst3))
          (platform.mkOverride inputs.raven "raven" {
            withPrinters = config.ojuny.raven.printers;
            withVst3 = config.ojuny.raven.vst3;
          });

        desktop.ojuny.mango.rules.window_rule = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64) [
          {
            app_id = "ojuny-raven-report";
            is_floating = 1;
          }
        ];

        environment.systemPackages = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64) [
          ravenRefresh
          ravenReport
          ravenRun
          ravenDesktop
          ravenControlRun
          ravenControlDesktop
          ravenMsiRun
          ravenMsiDesktop
          ravenBatRun
          ravenBatDesktop
        ];

        system.activationScripts.ojuny-raven-refresh = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64) {
          deps = [ "users" ];
          text = lib.concatMapStrings (user: ''
            if [ -d ${lib.escapeShellArg user.home} ]; then
              ${pkgs.util-linux}/bin/runuser -u ${lib.escapeShellArg user.name} -- ${pkgs.coreutils}/bin/env HOME=${lib.escapeShellArg user.home} ${ravenRefresh}/bin/ojuny-raven-refresh >/dev/null 2>&1 || true
            fi
          '') (lib.filter (user: user.isNormalUser && user.home != "/") (lib.attrValues config.users.users));
        };

        xdg.mime.defaultApplications = lib.mkIf (cfg.engine == "raven" && pkgs.stdenv.hostPlatform.isx86_64) {
          "application/x-ms-dos-executable" = lib.mkDefault "ojuny-raven.desktop";
          "application/vnd.microsoft.portable-executable" = lib.mkDefault "ojuny-raven.desktop";
          "application/x-msdownload" = lib.mkDefault "ojuny-raven.desktop";
          "application/x-msi" = lib.mkDefault "ojuny-raven-msi.desktop";
          "application/x-bat" = lib.mkDefault "ojuny-raven-bat.desktop";
        };
      };
    };

}
