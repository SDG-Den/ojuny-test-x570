/*
  @menu
  displayname = "Dux Files";
  icon = "system-file-manager-symbolic";
  order = 20;
  description = "Dux Files file manager";
  category = "06-Utility";
*/

{ self, ... }: {

  flake.modules.nixos.desktop-dux-files =
    { ... }:
    {
      imports = [ self.modules.nixos.desktop-dux-files-backend ];

      config = {
        # @option widget = "dropdown"; label = "Theme"; group = "Files"; groupOrder = 20; order = 10; choices = [ "auto" "dark" "light" ];
        ojuny.tools.duxFiles.themeMode = "auto";

        # @option widget = "switch"; label = "Show title bar"; group = "Files"; groupOrder = 20; order = 15; description = "The Dux Files top bar is off by default. The app default is on.";
        ojuny.tools.duxFiles.showTitleBar = false;

        # @option widget = "dropdown"; label = "Default view"; group = "Files"; groupOrder = 20; order = 20; choices = [ "list" "grid" ];
        ojuny.tools.duxFiles.defaultView = "list";

        # @option widget = "switch"; label = "Show hidden files"; group = "Files"; groupOrder = 20; order = 30;
        ojuny.tools.duxFiles.showHidden = true;

        # @option widget = "switch"; label = "Folders first"; group = "Files"; groupOrder = 20; order = 40;
        ojuny.tools.duxFiles.foldersFirst = true;

        # @option widget = "switch"; label = "Confirm trash"; group = "Files"; groupOrder = 20; order = 50;
        ojuny.tools.duxFiles.confirmTrash = false;

        # @option widget = "text"; label = "Terminal"; group = "Files"; groupOrder = 20; order = 60; description = "Leave empty to auto-detect a terminal.";
        ojuny.tools.duxFiles.terminal = "ghostty";

        # @option widget = "switch"; label = "Register file manager"; group = "Files"; groupOrder = 20; order = 70;
        ojuny.tools.duxFiles.registerFileManager = true;

        # @option widget = "switch"; label = "Recent files"; group = "Files"; groupOrder = 20; order = 80;
        ojuny.tools.duxFiles.recentFiles = true;

        # @option widget = "list"; label = "Search excludes"; group = "Files"; groupOrder = 20; order = 90; advanced = true; itemLabel = "Name or path"; addLabel = "Add exclude";
        ojuny.tools.duxFiles.searchExcludes = [ ];

        # @option widget = "dropdown"; label = "Sort by"; group = "Files"; groupOrder = 20; order = 100; choices = [ "name" "size" "mtime" "type" ];
        ojuny.tools.duxFiles.defaultSort = "size";

        # @option widget = "switch"; label = "Sort descending"; group = "Files"; groupOrder = 20; order = 110;
        ojuny.tools.duxFiles.defaultSortDescending = true;

        # @option widget = "dropdown"; label = "Density"; group = "Files"; groupOrder = 20; order = 120; choices = [ "spacious" "comfortable" "compact" "dense" ];
        ojuny.tools.duxFiles.density = "comfortable";

        # @option widget = "switch"; label = "Show extensions"; group = "Files"; groupOrder = 20; order = 130;
        ojuny.tools.duxFiles.showExtensions = true;

        # @option widget = "switch"; label = "Remember folder views"; group = "Files"; groupOrder = 20; order = 140;
        ojuny.tools.duxFiles.rememberFolderViews = true;

        # @option widget = "switch"; label = "Folder counts"; group = "Files"; groupOrder = 20; order = 150;
        ojuny.tools.duxFiles.folderCounts = true;

        # @option widget = "dropdown"; label = "Click to open"; group = "Files"; groupOrder = 20; order = 160; choices = [ "single" "double" ];
        ojuny.tools.duxFiles.clickToOpen = "double";

        # @option widget = "switch"; label = "Thumbnails"; group = "Files"; groupOrder = 20; order = 170;
        ojuny.tools.duxFiles.thumbnails = true;

        # @option widget = "spin"; label = "Thumbnail size limit"; group = "Files"; groupOrder = 20; order = 180; min = 1; max = 10240; unit = "MB"; visibleWhen.path = "ojuny.tools.duxFiles.thumbnails"; visibleWhen.equals = true;
        ojuny.tools.duxFiles.thumbnailSizeLimitMb = 64;

        # @option widget = "switch"; label = "Collapse sidebar"; group = "Files"; groupOrder = 20; order = 190;
        ojuny.tools.duxFiles.sidebarCollapsed = false;

        # @option widget = "switch"; label = "Devices sidebar"; group = "Files"; groupOrder = 20; order = 200;
        ojuny.tools.duxFiles.showDevicesSidebar = true;

        # @option widget = "switch"; label = "Network sidebar"; group = "Files"; groupOrder = 20; order = 210;
        ojuny.tools.duxFiles.showNetworkSidebar = true;

        # @option widget = "switch"; label = "Games sidebar"; group = "Files"; groupOrder = 20; order = 220;
        ojuny.tools.duxFiles.showGamesSidebar = true;

        # @option widget = "dropdown"; label = "Close behavior"; group = "Files"; groupOrder = 20; order = 230; choices = [ "hide" "quit" ];
        ojuny.tools.duxFiles.closeBehavior = "quit";

        # @option widget = "text"; label = "Opener"; group = "Files"; groupOrder = 20; order = 240; description = "Leave empty to use the default application.";
        ojuny.tools.duxFiles.opener = "";

        # @option widget = "switch"; label = "Vim keys"; group = "Files"; groupOrder = 20; order = 250;
        ojuny.tools.duxFiles.vimKeys = false;
      };
    };

}
