{ inputs, ... }: {

  flake.modules.nixos.desktop-dux-calendar-backend =
    { lib, ... }:
    {
      options.ojuny.tools.calendar = {
        enable = lib.mkEnableOption "Dux Calendar";
        timeFormat = lib.mkOption {
          type = lib.types.enum [ "auto" "12h" "24h" ];
          default = "auto";
          description = "Clock format.";
        };
        firstDayOfWeek = lib.mkOption {
          type = lib.types.int;
          default = -1;
          description = "First day of the week, 0 Sunday to 6 Saturday. -1 follows the locale.";
        };
        showTasks = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the tasks view.";
        };
        remindersEnabled = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable event reminders.";
        };
        defaultReminderMinutes = lib.mkOption {
          type = lib.types.int;
          default = 10;
          description = "Default reminder lead time in minutes.";
        };
        snoozeMinutes = lib.mkOption {
          type = lib.types.int;
          default = 5;
          description = "Default snooze time in minutes.";
        };
        notificationSounds = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Play a sound with reminders.";
        };
        showWeekNumbers = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Show week numbers.";
        };
        defaultEventDurationMinutes = lib.mkOption {
          type = lib.types.int;
          default = 30;
          description = "Default new event length in minutes.";
        };
        reminderPersist = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Keep reminders until they are dismissed.";
        };
        allDayReminders = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Send reminders for all-day events.";
        };
        allDayReminderTime = lib.mkOption {
          type = lib.types.str;
          default = "09:00";
          description = "Local time an all-day reminder fires, as HH:mm.";
        };
        closeBehavior = lib.mkOption {
          type = lib.types.enum [ "minimize" "quit" ];
          default = "minimize";
          description = "What closing the window does.";
        };
      };
    };

  flake.modules.homeManager.dux-calendar =
    {
      lib,
      pkgs,
      osConfig ? { },
      ...
    }:
    let
      calendar = (osConfig.ojuny.tools or { }).calendar or { };
      calendarPolicy = {
        timeFormat = calendar.timeFormat or "auto";
        firstDayOfWeek = calendar.firstDayOfWeek or (-1);
        remindersEnabled = calendar.remindersEnabled or true;
        defaultReminderMinutes = calendar.defaultReminderMinutes or 10;
        snoozeMinutes = calendar.snoozeMinutes or 5;
        notificationSounds = calendar.notificationSounds or false;
        showWeekNumbers = calendar.showWeekNumbers or false;
        showTasks = calendar.showTasks or true;
        defaultEventDurationMinutes = calendar.defaultEventDurationMinutes or 30;
        reminderPersist = calendar.reminderPersist or true;
        allDayReminders = calendar.allDayReminders or false;
        allDayReminderTime = calendar.allDayReminderTime or "09:00";
        closeBehavior = calendar.closeBehavior or "minimize";
      };
    in
    {
      imports = [ inputs.ojuny-desktop.inputs.dux-calendar.homeModules.default ];

      config.programs.dank-calendar = lib.mkIf (calendar.enable or false) {
        enable = true;
      };

      config.home.activation.duxCalendarSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        CALENDAR_POLICY=${lib.escapeShellArg (builtins.toJSON calendarPolicy)} \
          ${pkgs.python3}/bin/python3 - <<'PY'
        import json
        import os
        import pathlib
        import stat
        import sys
        import tempfile

        path = pathlib.Path(os.environ["HOME"]) / ".config/dankcal/ui-settings.json"
        policy = json.loads(os.environ["CALENDAR_POLICY"])
        try:
            with path.open() as handle:
                settings = json.load(handle)
        except FileNotFoundError:
            settings = {}
        except (OSError, json.JSONDecodeError) as error:
            print(f"dux-calendar: keeping {path}: {error}", file=sys.stderr)
            raise SystemExit(0)

        if not isinstance(settings, dict):
            print(f"dux-calendar: keeping {path}: not a JSON object", file=sys.stderr)
            raise SystemExit(0)

        settings.update(policy)
        path.parent.mkdir(parents=True, exist_ok=True)
        mode = stat.S_IMODE(path.stat().st_mode) if path.exists() and not path.is_symlink() else 0o600
        mode |= stat.S_IWUSR
        descriptor, temporary = tempfile.mkstemp(dir=path.parent, prefix=path.name + ".", suffix=".tmp")
        try:
            with os.fdopen(descriptor, "w") as handle:
                json.dump(settings, handle, indent=2, sort_keys=True)
                handle.write("\n")
            os.chmod(temporary, mode)
            os.replace(temporary, path)
        except BaseException:
            os.unlink(temporary)
            raise
        PY
      '';
    };

}
