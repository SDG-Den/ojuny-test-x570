/*
  @menu
  displayname = "Calendar";
  icon = "x-office-calendar-symbolic";
  order = 30;
  description = "Calendar and tasks";
  category = "06-Utility";
*/

{ self, ... }: {

  flake.modules.nixos.desktop-dux-calendar =
    { ... }:
    {
      imports = [ self.modules.nixos.desktop-dux-calendar-backend ];

      config = {
        # @option widget = "switch"; label = "Enable Dux Calendar"; group = "Calendar"; groupOrder = 30; order = 10; description = "Run the calendar daemon and install its session service.";
        ojuny.tools.calendar.enable = true;

        # @option widget = "dropdown"; label = "Time format"; group = "Calendar"; groupOrder = 30; order = 20; choices = [ "auto" "12h" "24h" ];
        ojuny.tools.calendar.timeFormat = "auto";

        # @option widget = "dropdown"; label = "First day of week"; group = "Calendar"; groupOrder = 30; order = 30; choices = [ "-1" "0" "1" "2" "3" "4" "5" "6" ]; description = "-1 follows the locale, 0 Sunday to 6 Saturday.";
        ojuny.tools.calendar.firstDayOfWeek = -1;

        # @option widget = "switch"; label = "Show tasks"; group = "Calendar"; groupOrder = 30; order = 40;
        ojuny.tools.calendar.showTasks = true;

        # @option widget = "switch"; label = "Reminders"; group = "Calendar"; groupOrder = 30; order = 50;
        ojuny.tools.calendar.remindersEnabled = true;

        # @option widget = "spin"; label = "Default reminder"; group = "Calendar"; groupOrder = 30; order = 60; min = 0; max = 1440; unit = "min";
        ojuny.tools.calendar.defaultReminderMinutes = 10;

        # @option widget = "spin"; label = "Snooze"; group = "Calendar"; groupOrder = 30; order = 70; min = 1; max = 1440; unit = "min";
        ojuny.tools.calendar.snoozeMinutes = 5;

        # @option widget = "switch"; label = "Notification sounds"; group = "Calendar"; groupOrder = 30; order = 80;
        ojuny.tools.calendar.notificationSounds = false;

        # @option widget = "switch"; label = "Week numbers"; group = "Calendar"; groupOrder = 30; order = 90;
        ojuny.tools.calendar.showWeekNumbers = false;

        # @option widget = "spin"; label = "Default event duration"; group = "Calendar"; groupOrder = 30; order = 100; min = 5; max = 1440; unit = "min";
        ojuny.tools.calendar.defaultEventDurationMinutes = 30;

        # @option widget = "switch"; label = "Persistent reminders"; group = "Calendar"; groupOrder = 30; order = 110;
        ojuny.tools.calendar.reminderPersist = true;

        # @option widget = "switch"; label = "All-day reminders"; group = "Calendar"; groupOrder = 30; order = 120;
        ojuny.tools.calendar.allDayReminders = false;

        # @option widget = "text"; label = "All-day reminder time"; group = "Calendar"; groupOrder = 30; order = 130; visibleWhen.path = "ojuny.tools.calendar.allDayReminders"; visibleWhen.equals = true; description = "Local time as HH:mm.";
        ojuny.tools.calendar.allDayReminderTime = "09:00";

        # @option widget = "dropdown"; label = "Close behavior"; group = "Calendar"; groupOrder = 30; order = 140; choices = [ "minimize" "quit" ];
        ojuny.tools.calendar.closeBehavior = "minimize";
      };
    };

}
