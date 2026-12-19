{ ... }: {

  flake.modules.nixos.desktop-dux-files-backend =
    { lib, ... }:
    {
      options.ojuny.tools.duxFiles = {
        themeMode = lib.mkOption {
          type = lib.types.enum [ "auto" "dark" "light" ];
          default = "auto";
          description = "Dux Files theme mode.";
        };
        defaultView = lib.mkOption {
          type = lib.types.enum [ "list" "grid" ];
          default = "list";
          description = "Default file view.";
        };
        showTitleBar = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Show the Dux Files top bar. The app default is on.";
        };
        density = lib.mkOption {
          type = lib.types.enum [ "spacious" "comfortable" "compact" "dense" ];
          default = "comfortable";
          description = "Interface density.";
        };
        defaultSort = lib.mkOption {
          type = lib.types.enum [ "name" "size" "mtime" "type" ];
          default = "name";
          description = "Default sort key.";
        };
        defaultSortDescending = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Sort in descending order by default.";
        };
        showHidden = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Show hidden files.";
        };
        showExtensions = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show file extensions in the name column.";
        };
        foldersFirst = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Sort folders before files.";
        };
        rememberFolderViews = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Remember the view and sort per folder.";
        };
        folderCounts = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show item counts on folders.";
        };
        confirmTrash = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Ask before moving files to the trash.";
        };
        clickToOpen = lib.mkOption {
          type = lib.types.enum [ "single" "double" ];
          default = "double";
          description = "Open files with a single or double click.";
        };
        thumbnails = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show image and video thumbnails.";
        };
        thumbnailSizeLimitMb = lib.mkOption {
          type = lib.types.int;
          default = 64;
          description = "Largest file that gets a thumbnail, in megabytes.";
        };
        terminal = lib.mkOption {
          type = lib.types.str;
          default = "";
          description = "Terminal Dux Files opens. An empty value auto-detects one.";
        };
        registerFileManager = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Register Dux Files as the session file manager.";
        };
        recentFiles = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show recent files.";
        };
        sidebarCollapsed = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Collapse the sidebar by default.";
        };
        showDevicesSidebar = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the devices section in the sidebar.";
        };
        showNetworkSidebar = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the network section in the sidebar.";
        };
        showGamesSidebar = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Show the games section in the sidebar.";
        };
        closeBehavior = lib.mkOption {
          type = lib.types.enum [ "hide" "quit" ];
          default = "quit";
          description = "What closing the window does.";
        };
        opener = lib.mkOption {
          type = lib.types.str;
          default = "";
          description = "Program used to open files. Empty uses the default application.";
        };
        vimKeys = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enable Vim-style navigation keys.";
        };
        searchExcludes = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Names or paths excluded from search.";
        };
      };
    };

  flake.modules.homeManager.dux-files =
    {
      lib,
      pkgs,
      osConfig ? { },
      ...
    }:
    let
      duxFiles = (osConfig.ojuny.tools or { }).duxFiles or { };
      filesPolicy = {
        themeMode = duxFiles.themeMode or "auto";
        defaultView = duxFiles.defaultView or "list";
        showHidden = duxFiles.showHidden or false;
        foldersFirst = duxFiles.foldersFirst or true;
        confirmTrash = duxFiles.confirmTrash or false;
        terminal = duxFiles.terminal or "";
        registerFileManager = duxFiles.registerFileManager or true;
        recentFiles = duxFiles.recentFiles or true;
        searchExcludes = duxFiles.searchExcludes or [ ];
        defaultSort = duxFiles.defaultSort or "name";
        defaultSortDescending = duxFiles.defaultSortDescending or false;
        showTitleBar = duxFiles.showTitleBar or false;
        density = duxFiles.density or "comfortable";
        showExtensions = duxFiles.showExtensions or true;
        rememberFolderViews = duxFiles.rememberFolderViews or true;
        folderCounts = duxFiles.folderCounts or true;
        clickToOpen = duxFiles.clickToOpen or "double";
        thumbnails = duxFiles.thumbnails or true;
        thumbnailSizeLimitMb = duxFiles.thumbnailSizeLimitMb or 64;
        sidebarCollapsed = duxFiles.sidebarCollapsed or false;
        showDevicesSidebar = duxFiles.showDevicesSidebar or true;
        showNetworkSidebar = duxFiles.showNetworkSidebar or true;
        showGamesSidebar = duxFiles.showGamesSidebar or true;
        closeBehavior = duxFiles.closeBehavior or "quit";
        opener = duxFiles.opener or "";
        vimKeys = duxFiles.vimKeys or false;
      };
    in
    {
      config.home.activation.duxFilesSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        FILES_POLICY=${lib.escapeShellArg (builtins.toJSON filesPolicy)} \
          ${pkgs.python3}/bin/python3 - <<'PY'
        import json
        import os
        import pathlib
        import stat
        import sys
        import tempfile

        path = pathlib.Path(os.environ["HOME"]) / ".config/dfiles/ui-settings.json"
        policy = json.loads(os.environ["FILES_POLICY"])
        try:
            with path.open() as handle:
                settings = json.load(handle)
        except FileNotFoundError:
            settings = {}
        except (OSError, json.JSONDecodeError) as error:
            print(f"dux-files: keeping {path}: {error}", file=sys.stderr)
            raise SystemExit(0)

        if not isinstance(settings, dict):
            print(f"dux-files: keeping {path}: not a JSON object", file=sys.stderr)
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
