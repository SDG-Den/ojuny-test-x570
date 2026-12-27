/*
  @menu
  displayname = "Dock";
  icon = "view-app-grid-symbolic";
  order = 20;
  description = "Dock appearance and behaviour";
  category = "04-GUI";
*/

/*
  Dock widget catalog. Instance ids match the DMS widget ids so
  DockConfig.js withAppSlots stops injecting duplicate launcher/trash rows.
*/
/*
  @widget-preset
  id = "dockLauncher"; label = "Launcher"; description = "App launcher button";
  icon = "system-run-symbolic"; sections = [ "dock" ]; hasSettings = false;
*/
/*
  @widget-preset
  id = "appsDock"; label = "Apps"; description = "Pinned and running apps";
  icon = "view-list-symbolic"; sections = [ "dock" ]; hasSettings = false;
*/
/*
  @widget-preset
  id = "dockTrash"; label = "Trash"; description = "Trash and recent files";
  icon = "user-trash-symbolic"; sections = [ "dock" ]; hasSettings = false;
*/

{ self, inputs, ... }: {

  flake.modules.nixos.desktop-dock =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {

      options.ojuny.dux.dockFullWidth = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Stretch the dock across the whole screen edge instead of keeping it compact.";
      };

      config = {

        # @option widget = "switch"; label = "Full width"; group = "Dock"; groupOrder = 10; description = "Stretch the dock across the whole screen edge instead of keeping it compact.";
        ojuny.dux.dockFullWidth = false;

        # Dock
        # @option widget = "dock"; label = "Dock";
        desktop.ojuny.dux.dockConfigs.dock = {
          widgets = {
            dockLauncher = {
              enabled = true;
              _order = 10;
            };
            appsDock = {
              enabled = true;
              _order = 20;
            };
            dockTrash = {
              enabled = true;
              _order = 30;
            };
          };
          enabled = true;
          name = "Dock";
          _order = 10;
          position = 1;
          screenPreferences = [ "all" ];
          isolateDisplays = true;
          showOnLastDisplay = true;
          showOnFullscreen = false;
          openOnOverview = false;
          useOverlayLayer = true;
          order = [ ];
          autoHide = false;
          smartAutoHide = false;
          groupByApp = true;
          separatePinnedAndRunningApps = true;
          showOverflowBadge = true;
          editOnRightClick = false;
          restoreSpecialWorkspaceOnClick = false;
          mode = if config.ojuny.dux.dockFullWidth then "taskbar" else "compact";
          indicatorStyle = "line";
          widgetExpansion = "popout";
          maxVisibleApps = 0;
          maxVisibleRunningApps = 0;
          taskbarAlign = "center";
          iconSize = 40;
          spacing = 7;
          itemSpacing = 4;
          margin = 0;
          bottomGap = 0;
          transparency = 1.00;
          followInterfaceStyle = true;
          borderEnabled = true;
          borderColor = "secondary";
          borderOpacity = 1.00;
          magnification = false;
          magnificationScale = 130;
          magnificationProfile = "parabolic";
          magnificationExpand = false;
          launcherEnabled = true;
          launcherLogoMode = "os";
          launcherLogoCustomPath = "";
          launcherLogoColorOverride = "primary";
          launcherLogoBrightness = 0.50;
          launcherLogoContrast = 1.00;
          launcherLogoSizeOffset = 0;
          showTrash = false;
          trashFileManager = "default";
          trashCustomCommand = "";
        };
      };

    };

}
